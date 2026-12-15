@echo off
chcp 65001 >nul
title Minecraft Forge 1.20.1 Modpack Auto Updater
set "MODPACK_BAT_PATH=%~f0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$code = [System.IO.File]::ReadAllText($env:MODPACK_BAT_PATH, [System.Text.Encoding]::UTF8); $idx = $code.LastIndexOf('#__PS_START__'); if ($idx -lt 0) { Write-Error 'Script marker not found'; exit 1 }; $ps = $code.Substring($idx); [ScriptBlock]::Create($ps).Invoke()"
set "EXIT_CODE=%ERRORLEVEL%"
echo.
pause
exit /b %EXIT_CODE%

#__PS_START__
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Add-Type -AssemblyName System.IO.Compression.FileSystem
Add-Type -AssemblyName System.Windows.Forms

$RepoOwner = 'gitzzang11'
$RepoName = 'minecraft-forge-modlist'
$ApiLatestUrl = "https://api.github.com/repos/$RepoOwner/$RepoName/releases/latest"
$ModlistRawUrl = "https://raw.githubusercontent.com/$RepoOwner/$RepoName/main/modlist.json"

$ConfigDir = Join-Path $env:LOCALAPPDATA 'MinecraftModpackUpdater'
$ConfigFile = Join-Path $ConfigDir "$RepoOwner-$RepoName.txt"

$ObsoleteModIds = @(
    'watervision',
    'watermedia_youtube_plugin',
    'teleport_animation',
    'mezz_config',
    'managerwhispers',
    'containeraudit'
)

function Write-Step([string]$Msg, [string]$Color = 'Cyan') {
    Write-Host ""
    Write-Host "============================================================" -ForegroundColor DarkGray
    Write-Host " $Msg" -ForegroundColor $Color
    Write-Host "============================================================" -ForegroundColor DarkGray
}

function Get-FileSha256([string]$Path) {
    $sha = [System.Security.Cryptography.SHA256]::Create()
    $stream = [System.IO.File]::OpenRead($Path)
    try {
        $hashBytes = $sha.ComputeHash($stream)
        return ([System.BitConverter]::ToString($hashBytes) -replace '-', '').ToLowerInvariant()
    } finally {
        $stream.Dispose()
        $sha.Dispose()
    }
}

function Get-JarModIds([string]$JarPath) {
    $ids = New-Object System.Collections.Generic.HashSet[string]
    try {
        $zip = [System.IO.Compression.ZipFile]::OpenRead($JarPath)
        try {
            foreach ($entry in $zip.Entries) {
                $normName = ($entry.FullName -replace '\\', '/').TrimStart('/')
                if ($normName -in @('META-INF/mods.toml', 'META-INF/neoforge.mods.toml')) {
                    $sr = New-Object System.IO.StreamReader($entry.Open(), [System.Text.Encoding]::UTF8)
                    $toml = $sr.ReadToEnd()
                    $sr.Dispose()
                    $inMods = $false
                    foreach ($rawLine in ($toml -split "`r?`n")) {
                        $line = ($rawLine -replace '#.*$', '').Trim()
                        if ($line -match '^\[\[mods\]\]') {
                            $inMods = $true
                            continue
                        }
                        if ($line -match '^\[\[dependencies') {
                            $inMods = $false
                            continue
                        }
                        if ($inMods -and $line -match '^modId\s*=\s*["'']([^"'']+)["'']') {
                            [void]$ids.Add($Matches[1].Trim().ToLowerInvariant())
                        }
                    }
                }
            }
        } finally {
            $zip.Dispose()
        }
    } catch {
        # Ignore unreadable/non-standard jars
    }
    return $ids
}

function Test-MinecraftInstance([string]$Dir) {
    if ([string]::IsNullOrWhiteSpace($Dir) -or -not (Test-Path -LiteralPath $Dir -PathType Container)) {
        return $false
    }
    $hasMods = Test-Path -LiteralPath (Join-Path $Dir 'mods') -PathType Container
    $hasCfMeta = Test-Path -LiteralPath (Join-Path $Dir 'minecraftinstance.json') -PathType Leaf
    $hasOptions = Test-Path -LiteralPath (Join-Path $Dir 'options.txt') -PathType Leaf
    $hasRp = Test-Path -LiteralPath (Join-Path $Dir 'resourcepacks') -PathType Container
    return ($hasMods -or $hasCfMeta -or $hasOptions -or $hasRp)
}

function Find-CandidateInstances {
    $candidates = New-Object System.Collections.Generic.List[object]
    $seen = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)

    $roots = New-Object System.Collections.Generic.List[string]
    $roots.Add((Join-Path $env:USERPROFILE 'curseforge\minecraft\Instances'))
    foreach ($drv in (Get-PSDrive -PSProvider FileSystem -ErrorAction SilentlyContinue)) {
        if ($drv.Root -and (Test-Path -LiteralPath $drv.Root -ErrorAction SilentlyContinue)) {
            $roots.Add((Join-Path $drv.Root 'CurseForge\Instances'))
            $roots.Add((Join-Path $drv.Root 'CurseForge\minecraft\Instances'))
        }
    }
    $roots.Add((Join-Path $env:APPDATA '.minecraft'))

    foreach ($root in $roots) {
        if (-not (Test-Path -LiteralPath $root -PathType Container)) { continue }
        if ($root -like '*\.minecraft') {
            if ((Test-MinecraftInstance $root) -and $seen.Add($root)) {
                $candidates.Add([PSCustomObject]@{ Path = $root; Label = '.minecraft'; Score = 1 })
            }
            continue
        }
        foreach ($sub in (Get-ChildItem -LiteralPath $root -Directory -ErrorAction SilentlyContinue)) {
            $dir = $sub.FullName
            if (-not (Test-MinecraftInstance $dir)) { continue }
            $score = 0
            $label = $sub.Name
            $cfJson = Join-Path $dir 'minecraftinstance.json'
            if (Test-Path -LiteralPath $cfJson -PathType Leaf) {
                try {
                    $meta = Get-Content -LiteralPath $cfJson -Raw -Encoding UTF8 | ConvertFrom-Json
                    if ($meta.name) { $label = "$($meta.name) ($($sub.Name))" }
                    if ($meta.gameVersion -eq '1.20.1') { $score += 2 }
                    if ($meta.baseModLoader -and ($meta.baseModLoader.name -like 'forge-47*')) { $score += 2 }
                } catch {}
            }
            $modsDir = Join-Path $dir 'mods'
            if (Test-Path -LiteralPath $modsDir -PathType Container) {
                if (Test-Path -LiteralPath (Join-Path $modsDir '.modpack-release-tag.txt') -PathType Leaf) { $score += 10 }
                if ((Get-ChildItem -LiteralPath $modsDir -Filter '*countriesdelight*' -ErrorAction SilentlyContinue) -or
                    (Get-ChildItem -LiteralPath $modsDir -Filter '*korean-delight*' -ErrorAction SilentlyContinue) -or
                    (Get-ChildItem -LiteralPath $modsDir -Filter '*dreamdisplays*' -ErrorAction SilentlyContinue)) {
                    $score += 5
                }
                if (Get-ChildItem -LiteralPath $modsDir -Filter '*waterframes*' -ErrorAction SilentlyContinue) {
                    $score += 3
                }
                if ((Get-ChildItem -LiteralPath $modsDir -Filter '*create-*' -ErrorAction SilentlyContinue) -or
                    (Get-ChildItem -LiteralPath $modsDir -Filter '*alexscaves*' -ErrorAction SilentlyContinue)) {
                    $score += 2
                }
            }
            if ($score -ge 2 -and $seen.Add($dir)) {
                $candidates.Add([PSCustomObject]@{ Path = $dir; Label = $label; Score = $score })
            }
        }
    }
    return @($candidates | Sort-Object -Property Score -Descending)
}

function Select-InstanceFolder {
    # 1. Check current folder if script is placed inside instance
    $here = (Get-Location).Path
    if ((Test-Path -LiteralPath (Join-Path $here 'minecraftinstance.json')) -or
        ((Test-Path -LiteralPath (Join-Path $here 'mods')) -and (Test-Path -LiteralPath (Join-Path $here 'resourcepacks')))) {
        return $here
    }

    # 2. Check saved config
    if (Test-Path -LiteralPath $ConfigFile -PathType Leaf) {
        $saved = (Get-Content -LiteralPath $ConfigFile -Raw -Encoding UTF8).Trim()
        if (Test-MinecraftInstance $saved) {
            Write-Host "저장된 마인크래프트 인스턴스 폴더: $saved" -ForegroundColor Green
            $ans = Read-Host "이 폴더를 그대로 사용할까요? [Enter: 예 / N: 다른 폴더 선택]"
            if ([string]::IsNullOrWhiteSpace($ans) -or $ans -match '^[Yy]') {
                return $saved
            }
        }
    }

    # 3. Auto-discover CurseForge 1.20.1 instances
    $candidates = @(Find-CandidateInstances)
    if ($candidates.Count -gt 0) {
        Write-Host ""
        Write-Host "감지된 마인크래프트(Forge 1.20.1) 인스턴스 폴더:" -ForegroundColor Yellow
        for ($i = 0; $i -lt $candidates.Count; $i++) {
            Write-Host ("  [{0}] {1}" -f ($i + 1), $candidates[$i].Label)
            Write-Host ("      경로: {0}" -f $candidates[$i].Path) -ForegroundColor DarkGray
        }
        Write-Host "  [0] 직접 폴더 찾아보기 (탐색기 창 열기)"
        $choice = Read-Host "번호를 선택하세요 (기본값: 1)"
        if ([string]::IsNullOrWhiteSpace($choice)) { $choice = '1' }
        $num = 0
        if ([int]::TryParse($choice, [ref]$num) -and $num -ge 1 -and $num -le $candidates.Count) {
            return $candidates[$num - 1].Path
        }
    } else {
        Write-Host ""
        Write-Host "자동으로 Forge 1.20.1 인스턴스 폴더를 찾지 못했습니다." -ForegroundColor Yellow
        Write-Host "CurseForge에서 프로필 [폴더 열기] 했을 때 나오는 폴더(mods 폴더가 들어있는 상위 폴더)를 선택해 주세요."
    }

    # 4. GUI FolderBrowserDialog fallback
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = "CurseForge 프로필 폴더(mods 폴더가 있는 게임 폴더)를 선택하세요."
    $dlg.ShowNewFolderButton = $false
    if ($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        return $dlg.SelectedPath
    }
    throw "인스턴스 폴더 선택이 취소되었습니다."
}

function Download-WithProgress([string]$Url, [string]$DestPath, [string]$Label) {
    Write-Host "다운로드 중: $Label" -ForegroundColor Cyan
    $curl = Get-Command 'curl.exe' -ErrorAction SilentlyContinue
    if ($null -ne $curl) {
        $prevErr = $ErrorActionPreference
        $ErrorActionPreference = 'Continue'
        try {
            & $curl.Source -fL --retry 3 --retry-delay 2 --progress-bar $Url -o $DestPath
            $curlCode = $LASTEXITCODE
        } finally {
            $ErrorActionPreference = $prevErr
        }
        if ($curlCode -eq 0 -and (Test-Path -LiteralPath $DestPath -PathType Leaf)) {
            return
        }
        Write-Host "curl 다운로드 실패(코드 $curlCode) -> 기본 Windows 다운로드 방식으로 전환합니다..." -ForegroundColor DarkYellow
        if (Test-Path -LiteralPath $DestPath) { Remove-Item -LiteralPath $DestPath -Force -ErrorAction SilentlyContinue }
    }
    $req = [System.Net.HttpWebRequest]::Create($Url)
    $req.UserAgent = 'MinecraftModpackUpdater/1.0'
    $req.AllowAutoRedirect = $true
    $resp = $req.GetResponse()
    try {
        $total = $resp.ContentLength
        $inStream = $resp.GetResponseStream()
        $outStream = [System.IO.File]::Create($DestPath)
        try {
            $buf = New-Object byte[] 65536
            $readTotal = 0L
            $lastReport = [DateTime]::UtcNow
            while (($read = $inStream.Read($buf, 0, $buf.Length)) -gt 0) {
                $outStream.Write($buf, 0, $read)
                $readTotal += $read
                $now = [DateTime]::UtcNow
                if (($now - $lastReport).TotalMilliseconds -ge 500) {
                    $mb = [Math]::Round($readTotal / 1MB, 1)
                    if ($total -gt 0) {
                        $pct = [Math]::Round(($readTotal * 100.0) / $total, 1)
                        $totMb = [Math]::Round($total / 1MB, 1)
                        Write-Host ("`r  진행률: {0}% ({1} MB / {2} MB)   " -f $pct, $mb, $totMb) -NoNewline
                    } else {
                        Write-Host ("`r  다운로드: {0} MB   " -f $mb) -NoNewline
                    }
                    $lastReport = $now
                }
            }
            Write-Host ""
        } finally {
            $outStream.Dispose()
            $inStream.Dispose()
        }
    } finally {
        $resp.Dispose()
    }
}

function Invoke-ApiJson([string]$Url) {
    $headers = @{ 'User-Agent' = 'MinecraftModpackUpdater/1.0' }
    return Invoke-RestMethod -Uri $Url -Headers $headers -TimeoutSec 30
}

try {
    Write-Step "Minecraft Forge 1.20.1 모드팩 자동 업데이터 ($RepoOwner/$RepoName)" "Green"

    $instanceDir = Select-InstanceFolder
    if (-not (Test-MinecraftInstance $instanceDir)) {
        Write-Host "경고: 선택한 폴더에 mods 폴더가 없습니다. 새로 생성하여 진행합니다: $instanceDir" -ForegroundColor Yellow
    }

    New-Item -ItemType Directory -Path $ConfigDir -Force | Out-Null
    [System.IO.File]::WriteAllText($ConfigFile, $instanceDir, [System.Text.Encoding]::UTF8)

    $modsDir = Join-Path $instanceDir 'mods'
    $rpDir = Join-Path $instanceDir 'resourcepacks'
    New-Item -ItemType Directory -Path $modsDir -Force | Out-Null
    New-Item -ItemType Directory -Path $rpDir -Force | Out-Null

    Write-Step "[1/4] GitHub 최신 릴리스 정보 확인 중..."
    $release = Invoke-ApiJson $ApiLatestUrl
    $latestTag = $release.tag_name
    Write-Host "최신 릴리스: $latestTag ($($release.name))" -ForegroundColor Green

    $zipAsset = $release.assets | Where-Object { $_.name -eq 'mods-forge-1.20.1.zip' } | Select-Object -First 1
    $manifestAsset = $release.assets | Where-Object { $_.name -eq 'mods-manifest-sha256.json' } | Select-Object -First 1
    $sumsAsset = $release.assets | Where-Object { $_.name -eq 'SHA256SUMS.txt' } | Select-Object -First 1
    $rpAsset = $release.assets | Where-Object { $_.name -eq 'KoreanModTranslations-1.20.1.zip' } | Select-Object -First 1

    if ($null -eq $zipAsset -or $null -eq $manifestAsset -or $null -eq $sumsAsset) {
        throw "릴리스($latestTag)에서 필수 파일(mods-forge-1.20.1.zip / manifest / SHA256SUMS)을 찾을 수 없습니다."
    }

    # Check if Minecraft might lock jars
    $tempWork = Join-Path $env:TEMP ("mc-modpack-sync-" + [System.Guid]::NewGuid().ToString('N').Substring(0, 8))
    New-Item -ItemType Directory -Path $tempWork -Force | Out-Null

    try {
        $manifestPath = Join-Path $tempWork 'mods-manifest-sha256.json'
        $sumsPath = Join-Path $tempWork 'SHA256SUMS.txt'
        Download-WithProgress $manifestAsset.browser_download_url $manifestPath "모드 목록 매니페스트 (mods-manifest-sha256.json)"
        Download-WithProgress $sumsAsset.browser_download_url $sumsPath "무결성 검증 목록 (SHA256SUMS.txt)"

        $expectedSums = @{}
        foreach ($line in (Get-Content -LiteralPath $sumsPath -Encoding UTF8)) {
            if ($line -match '^([0-9a-fA-F]{64})\s+(.+)$') {
                $expectedSums[$Matches[2].Trim()] = $Matches[1].ToLowerInvariant()
            }
        }
        foreach ($a in $release.assets) {
            if ($a.digest -and ($a.digest -match '^sha256:([0-9a-fA-F]{64})$')) {
                $expectedSums[$a.name] = $Matches[1].ToLowerInvariant()
            }
        }

        $manifest = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
        $manifestByFile = @{}
        foreach ($item in $manifest) {
            $manifestByFile[$item.filename] = $item.sha256.ToLowerInvariant()
        }

        # Check current state
        Write-Step "[2/4] 현재 설치된 모드 및 리소스팩 상태 확인 중..."
        $needModsUpdate = $false
        $missingOrMismatch = 0
        foreach ($item in $manifest) {
            $localJar = Join-Path $modsDir $item.filename
            if (-not (Test-Path -LiteralPath $localJar -PathType Leaf)) {
                $missingOrMismatch++
            } else {
                $localHash = Get-FileSha256 $localJar
                if ($localHash -ne $item.sha256.ToLowerInvariant()) {
                    $missingOrMismatch++
                }
            }
        }
        if ($missingOrMismatch -gt 0) {
            $needModsUpdate = $true
            Write-Host "교체/설치가 필요한 모드 수: $missingOrMismatch / $($manifest.Count)" -ForegroundColor Yellow
        } else {
            Write-Host "모든 모드($($manifest.Count)개)가 이미 최신 SHA-256 해시와 일치합니다." -ForegroundColor Green
        }

        # Fetch modIds from modlist.json for safe duplicate/old version detection
        $knownModIds = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)
        foreach ($ob in $ObsoleteModIds) { [void]$knownModIds.Add($ob) }
        try {
            $modlistJson = Invoke-ApiJson $ModlistRawUrl
            foreach ($m in $modlistJson) {
                if (-not [string]::IsNullOrWhiteSpace($m.ModId)) {
                    [void]$knownModIds.Add($m.ModId.Trim().ToLowerInvariant())
                }
            }
        } catch {
            Write-Host "참고: modlist.json 조회를 건너뜁니다. (파일명/매니페스트 기준 정리)" -ForegroundColor DarkYellow
        }

        $prevInstalledFile = Join-Path $modsDir '.modpack-installed-files.json'
        $prevFiles = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)
        if (Test-Path -LiteralPath $prevInstalledFile -PathType Leaf) {
            try {
                foreach ($pf in (Get-Content -LiteralPath $prevInstalledFile -Raw -Encoding UTF8 | ConvertFrom-Json)) {
                    [void]$prevFiles.Add([string]$pf)
                }
            } catch {}
        }

        $existingJars = Get-ChildItem -LiteralPath $modsDir -Filter '*.jar' -File -ErrorAction SilentlyContinue
        $stalePackJars = New-Object System.Collections.Generic.List[System.IO.FileInfo]
        $extraClientJars = New-Object System.Collections.Generic.List[System.IO.FileInfo]

        foreach ($jar in $existingJars) {
            if ($manifestByFile.ContainsKey($jar.Name)) {
                $h = Get-FileSha256 $jar.FullName
                if ($h -ne $manifestByFile[$jar.Name]) {
                    $stalePackJars.Add($jar)
                }
                continue
            }
            $isPackMod = $prevFiles.Contains($jar.Name)
            if (-not $isPackMod) {
                $jarIds = Get-JarModIds $jar.FullName
                foreach ($jid in $jarIds) {
                    if ($knownModIds.Contains($jid)) {
                        $isPackMod = $true
                        break
                    }
                }
            }
            if ($isPackMod) {
                $stalePackJars.Add($jar)
            } else {
                $extraClientJars.Add($jar)
            }
        }

        if ($stalePackJars.Count -gt 0) {
            $needModsUpdate = $true
            Write-Host "정리가 필요한 구버전/비호환 서버 모드: $($stalePackJars.Count)개" -ForegroundColor Yellow
        }

        $removeExtra = $false
        if ($extraClientJars.Count -gt 0) {
            Write-Host ""
            Write-Host "모드팩 목록 외의 추가 모드($($extraClientJars.Count)개)가 감지되었습니다:" -ForegroundColor Yellow
            $preview = ($extraClientJars | Select-Object -First 10 | ForEach-Object { "  - $($_.Name)" }) -join "`n"
            Write-Host $preview
            if ($extraClientJars.Count -gt 10) {
                Write-Host "  ... 외 $($extraClientJars.Count - 10)개"
            }
            $ansExtra = Read-Host "개인 셰이더/편의 모드(Oculus 등)라면 유지(Y), 접속 오류가 난다면 백업 후 제거(N)를 권장합니다. 유지할까요? [Y/n]"
            if ($ansExtra -match '^[Nn]') {
                $removeExtra = $true
                $needModsUpdate = $true
            }
        }

        $needRpUpdate = $false
        if ($null -ne $rpAsset) {
            $localRp = Join-Path $rpDir 'KoreanModTranslations-1.20.1.zip'
            $rpExists = Test-Path -LiteralPath $localRp -PathType Leaf
            $rpOutdated = $false
            if (-not $rpExists) {
                $rpOutdated = $true
            } elseif ($expectedSums.ContainsKey('KoreanModTranslations-1.20.1.zip')) {
                if ((Get-FileSha256 $localRp) -ne $expectedSums['KoreanModTranslations-1.20.1.zip']) {
                    $rpOutdated = $true
                }
            }
            if ($rpOutdated) {
                Write-Host ""
                if ($rpExists) {
                    $ansRp = Read-Host "한국어 번역 리소스팩(KoreanModTranslations-1.20.1.zip)의 새 버전이 있습니다. 업데이트할까요? [Y/n]"
                } else {
                    $ansRp = Read-Host "한국어 번역 리소스팩(KoreanModTranslations-1.20.1.zip, 선택 사항)을 함께 설치할까요? [Y/n]"
                }
                if ([string]::IsNullOrWhiteSpace($ansRp) -or $ansRp -match '^[Yy]') {
                    $needRpUpdate = $true
                } else {
                    Write-Host "한국어 번역 리소스팩 다운로드를 건너뜁니다." -ForegroundColor DarkYellow
                }
            }
        }

        if (-not $needModsUpdate -and -not $needRpUpdate) {
            Write-Step "완료! 이미 최신 모드팩($latestTag)이 설치되어 있습니다." "Green"
            exit 0
        }

        # 3. Download ZIP & ResourcePack before modifying mods/
        Write-Step "[3/4] 최신 파일 다운로드 및 무결성 검증 중..."
        $zipPath = Join-Path $tempWork 'mods-forge-1.20.1.zip'
        if ($missingOrMismatch -gt 0) {
            Download-WithProgress $zipAsset.browser_download_url $zipPath "모드팩 패키지 ($($zipAsset.name), $([Math]::Round($zipAsset.size / 1MB, 1)) MB)"
            if ($expectedSums.ContainsKey('mods-forge-1.20.1.zip')) {
                Write-Host "ZIP SHA-256 검증 중..." -NoNewline
                $actualZipHash = Get-FileSha256 $zipPath
                if ($actualZipHash -ne $expectedSums['mods-forge-1.20.1.zip']) {
                    throw "ZIP 무결성 검증 실패! 다운로드가 손상되었습니다. (expected=$($expectedSums['mods-forge-1.20.1.zip']), actual=$actualZipHash)"
                }
                Write-Host " 통과!" -ForegroundColor Green
            }
        }

        $rpTmpPath = Join-Path $tempWork 'KoreanModTranslations-1.20.1.zip'
        if ($needRpUpdate) {
            Download-WithProgress $rpAsset.browser_download_url $rpTmpPath "한국어 번역 리소스팩 (KoreanModTranslations-1.20.1.zip)"
            if ($expectedSums.ContainsKey('KoreanModTranslations-1.20.1.zip')) {
                $actualRpHash = Get-FileSha256 $rpTmpPath
                if ($actualRpHash -ne $expectedSums['KoreanModTranslations-1.20.1.zip']) {
                    throw "리소스팩 무결성 검증 실패!"
                }
            }
        }

        # 4. Apply changes cleanly
        Write-Step "[4/4] 구버전 정리 및 새 모드 설치 중..."
        $toBackup = New-Object System.Collections.Generic.List[System.IO.FileInfo]
        foreach ($f in $stalePackJars) { $toBackup.Add($f) }
        if ($removeExtra) {
            foreach ($f in $extraClientJars) { $toBackup.Add($f) }
        }

        if ($toBackup.Count -gt 0) {
            $backupDir = Join-Path $instanceDir (".modpack-backup\" + (Get-Date -Format 'yyyyMMdd-HHmmss'))
            New-Item -ItemType Directory -Path $backupDir -Force | Out-Null
            foreach ($f in $toBackup) {
                try {
                    Move-Item -LiteralPath $f.FullName -Destination (Join-Path $backupDir $f.Name) -Force
                } catch {
                    throw "파일($($f.Name))을 이동할 수 없습니다. 마인크래프트가 실행 중이라면 완전히 종료한 뒤 다시 실행해 주세요."
                }
            }
            Write-Host "구버전/제외 파일 $($toBackup.Count)개를 백업 폴더로 이동했습니다: $backupDir" -ForegroundColor DarkYellow
        }

        if ($missingOrMismatch -gt 0) {
            $extractDir = Join-Path $tempWork 'extracted'
            New-Item -ItemType Directory -Path $extractDir -Force | Out-Null
            Write-Host "압축 해제 중 (약 5~15초 소요)..."
            [System.IO.Compression.ZipFile]::ExtractToDirectory($zipPath, $extractDir)

            $copied = 0
            foreach ($item in $manifest) {
                $srcJar = Join-Path $extractDir $item.filename
                $dstJar = Join-Path $modsDir $item.filename
                $needCopy = $true
                if (Test-Path -LiteralPath $dstJar -PathType Leaf) {
                    if ((Get-FileSha256 $dstJar) -eq $item.sha256.ToLowerInvariant()) {
                        $needCopy = $false
                    }
                }
                if ($needCopy) {
                    Copy-Item -LiteralPath $srcJar -Destination $dstJar -Force
                    $copied++
                }
            }
            Write-Host ("신규/변경 모드 {0}개 설치 완료! (총 {1}개 동기화)" -f $copied, $manifest.Count) -ForegroundColor Green
        }

        if ($needRpUpdate) {
            Copy-Item -LiteralPath $rpTmpPath -Destination (Join-Path $rpDir 'KoreanModTranslations-1.20.1.zip') -Force
            Write-Host "한국어 번역 리소스팩 설치 완료! (게임 내 [설정] > [리소스 팩]에서 활성화하세요)" -ForegroundColor Green
        }

        # Save metadata markers
        $manifestNames = @($manifest | ForEach-Object { $_.filename })
        [System.IO.File]::WriteAllText($prevInstalledFile, ($manifestNames | ConvertTo-Json), [System.Text.Encoding]::UTF8)
        [System.IO.File]::WriteAllText((Join-Path $modsDir '.modpack-release-tag.txt'), $latestTag, [System.Text.Encoding]::UTF8)

        Write-Step "업데이트 완료! ($latestTag / $($manifest.Count)개 모드)" "Green"
        Write-Host "이제 CurseForge에서 마인크래프트를 실행해 서버에 접속하시면 됩니다." -ForegroundColor White
        Write-Host "(주의: CurseForge의 '모두 업데이트' 버튼은 누르지 마세요!)" -ForegroundColor Yellow
    } finally {
        if (Test-Path -LiteralPath $tempWork) {
            Remove-Item -LiteralPath $tempWork -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
} catch {
    Write-Host ""
    Write-Host "[오류 발생] $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
