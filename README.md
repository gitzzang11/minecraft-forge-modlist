# ⚡ Minecraft Forge 1.20.1 Server Modpack

<p align="center">
  <img src="https://img.shields.io/badge/Minecraft-1.20.1-2ea44f?style=for-the-badge&logo=minecraft&logoColor=white" alt="Minecraft 1.20.1" />
  <img src="https://img.shields.io/badge/Forge-47.4.10-orange?style=for-the-badge" alt="Forge 47.4.10" />
  <img src="https://img.shields.io/badge/Total_Mods-163개-0284c7?style=for-the-badge" alt="Total Mods" />
  <img src="https://img.shields.io/badge/Total_Size-895.50_MB-6366f1?style=for-the-badge" alt="Total Size" />
  <img src="https://img.shields.io/badge/Java-17_LTS-b45309?style=for-the-badge" alt="Java 17" />
</p>

마인크래프트 **Forge 1.20.1** 전용 공식 서버 모드팩 저장소입니다.  
서버 접속에 필요한 공통 모드와 클라이언트 의존성을 포함합니다. 배포 ZIP의 각 JAR는 원본과 SHA-256으로 대조합니다.

---

## 📥 원클릭 모드팩 다운로드 & 자동 업데이터

<p align="center">
  <a href="https://github.com/gitzzang11/minecraft-forge-modlist/releases/latest/download/update-modpack.bat">
    <img src="https://img.shields.io/badge/⚡_원클릭_자동_업데이터_다운로드-update--modpack.bat-F59E0B?style=for-the-badge" alt="Auto Updater" />
  </a>
  <a href="https://github.com/gitzzang11/minecraft-forge-modlist/releases/latest/download/mods-forge-1.20.1.zip">
    <img src="https://img.shields.io/badge/📦_mods--forge--1.20.1.zip_다이렉트_다운로드-853MB-10B981?style=for-the-badge" alt="Direct Download" />
  </a>
  <a href="https://github.com/gitzzang11/minecraft-forge-modlist/releases/latest/download/KoreanModTranslations-1.20.1.zip">
    <img src="https://img.shields.io/badge/🎨_KoreanModTranslations--1.20.1.zip_한글패치_다운로드-338KB-3B82F6?style=for-the-badge" alt="Korean Translation Pack" />
  </a>
</p>

- ⚡ **[추천] 원클릭 자동 업데이터:** [update-modpack.bat](https://github.com/gitzzang11/minecraft-forge-modlist/releases/latest/download/update-modpack.bat) (저장소 파일: [`update-modpack.bat`](update-modpack.bat))
- 🔗 **최신 릴리즈 페이지:** [GitHub Releases Latest](https://github.com/gitzzang11/minecraft-forge-modlist/releases/latest)
- 💾 **모드팩 수동 다운로드:** [mods-forge-1.20.1.zip](https://github.com/gitzzang11/minecraft-forge-modlist/releases/latest/download/mods-forge-1.20.1.zip)
- 🎨 **한국어 번역 리소스팩 다운로드:** [KoreanModTranslations-1.20.1.zip](https://github.com/gitzzang11/minecraft-forge-modlist/releases/latest/download/KoreanModTranslations-1.20.1.zip) (저장소 경로: [`resourcepacks/KoreanModTranslations-1.20.1.zip`](resourcepacks/KoreanModTranslations-1.20.1.zip))

> ### ⚡ [가장 쉬운 방법] 자동 업데이터 사용법 (Windows)
> 1. 위 **`update-modpack.bat`** 버튼을 눌러 파일을 다운로드합니다. *(최초 1회만 받으면 됩니다!)*
> 2. 마인크래프트가 꺼진 상태에서 `update-modpack.bat`을 **더블클릭**합니다.
>    - Windows에서 "PC 보호(SmartScreen)" 창이 뜨면 **`추가 정보` → `실행`**을 누르세요.
> 3. 자동으로 CurseForge Forge 1.20.1 프로필 폴더를 찾아 표시해 줍니다. (번호 선택 또는 폴더 직접 선택, 다음부터는 자동 기억)
> 4. 구버전/충돌 모드만 백업 폴더로 치우고 **최신 모드 163개를 설치**합니다. 한글 리소스팩(`KoreanModTranslations-1.20.1.zip`)은 설치 여부를 선택(`[Y/n]`)할 수 있습니다.
> 5. 이후 서버 모드가 업데이트될 때마다 **저장해 둔 `update-modpack.bat`을 다시 더블클릭**하기만 하면 됩니다!

> ### 🛠️ 수동 설치 가이드 (직접 ZIP 받아서 넣을 경우)
> 1. 위 버튼 또는 링크를 눌러 `mods-forge-1.20.1.zip` 파일을 다운로드합니다.
> 2. 실제 사용하는 Forge/CurseForge 프로필의 게임 폴더를 엽니다. CurseForge에서는 해당 프로필의 우측 메뉴 **폴더 열기(Open Folder)**를 사용하세요.
> 3. **[🚨 필수] 기존 `mods` 폴더를 완전히 비우세요!**
>    - 기존 `mods` 폴더 안의 모든 파일을 삭제(또는 백업 후 비우기)하여 빈 폴더로 만듭니다.
>    - **기존 폴더에 그대로 덮어쓰기하면 절대로 안 됩니다!** 구버전 잔여 파일(예: `CreativeCore`, `JEI`, `Sophisticated` 등)과 신버전이 공존하여 서버 접속 시 `mismatched mod list` 오류로 즉시 튕깁니다.
> 4. **[🚨 필수] ZIP 압축을 풀어서 넣으세요!**
>    - `mods-forge-1.20.1.zip` 파일 통째로 넣으면 게임이 모드를 인식하지 못합니다.
>    - 압축 해제 후 나온 **163개의 `.jar` 파일들을 `mods` 폴더 안에 직접** 넣습니다.
> 5. **[🚨 금지] CurseForge에서 '모두 업데이트(Update All)'를 누르지 마세요!**
>    - 업데이트를 누르면 서버와 모드 채널 규격이 어긋나 접속이 차단됩니다.
> 6. 마인크래프트 실행기에서 **Forge 1.20.1 (47.4.10 권장)** 프로필로 실행하여 서버에 접속합니다.
> 7. **[🎨 선택/권장] 한국어 번역 리소스팩 적용:**
>    - `KoreanModTranslations-1.20.1.zip`을 다운로드하여 게임 폴더의 `resourcepacks` 폴더에 넣습니다. (압축 해제 금지)
>    - 게임 실행 후 **[설정] > [리소스 팩]**에서 활성화하면 97개 주요 모드의 한글화가 적용됩니다.
> 
> 💡 **메모리(RAM) 권장 설정:** 마인크래프트 런처 프로필 설정에서 JVM 메모리를 **6GB ~ 8GB** (예: -Xmx8G) 할당하면 훨씬 부드럽게 플레이할 수 있습니다.

---

### 2026-12-26 청크 보호 모드 & Chunk Shop 제거 릴리스 (163개 모드)

- **제거된 모드 2종**
  - **Open Parties and Claims** (`open-parties-and-claims-forge-1.20.1-0.34.1.jar`) 제거
  - **Chunk Shop `2.0.0`** (`chunk-shop-2.0.0.jar`) 제거
  - *(기존에 구매했던 플레이어들의 다이아몬드는 전액 환불 지급 완료, **`Locks Reforged` 자물쇠 모드는 유지**)*
- **모드 구성 (총 163개):** 서버 공통 161개 + 클라이언트 전용 2개(`Loot Journal 7.1.0`, `WATERMeDIA: Binaries 3.0.4` / 서버 전용 `Manager Whispers`, `Container Audit` 제외)
- 임시 월드 서버 부팅 테스트 통과 (`Done (33.595s)`, 정상 종료) 및 163개 JAR SHA-256 무결성 검증 완료

---

### 2026-12-26 Chunk Shop 2.0 청크 상점 & 보호 설정 GUI 추가 릴리스 (165개 모드)

- **신규 공통 모드 1종 추가 (클라이언트 + 서버 필수, Forge 47.4.10 호환)**
  - **Chunk Shop `2.0.0`** (`chunk-shop-2.0.0.jar`) — **기본 키 `F9`** (또는 `/land`, `/buychunk gui`)로 여는 한국어 전용 GUI
    - **청크 슬롯 구매:** 다이아몬드 및 다이아몬드 블록(1개=9개 자동 환산, 남은 거스름돈 반환)으로 `Open Parties and Claims` 보호 청크 **+1개씩** 구매 (`8 → 16 → 32 → 64 → ...` 순수 2배 무한 증가)
    - **간편 보호 설정:** 원클릭 프리셋(`느슨함(기본)` / `보통` / `철통`), 서 있는 청크별 **그룹(subConfig) 전환·생성**, 10개 상호작용 카테고리 버튼 클릭 전환(`전체` → `파티` → `차단`)
- **서버 기본 규칙 적용:** 기본 보호 청크 `0개`(구매 필요), 강제 로딩 청크 `2개`, 문·화덕·작업대·침대·버튼 등 생활 상호작용은 기본 허용(파괴/설치·상자/배럴/호퍼·액자·가축·작물·폭발·화재 차단)
- **모드 구성 (총 165개):** 서버 공통 163개 + 클라이언트 전용 2개(`Loot Journal 7.1.0`, `WATERMeDIA: Binaries 3.0.4` / 서버 전용 `Manager Whispers`, `Container Audit` 제외)
- 임시 월드 서버 부팅 테스트 통과 (`Done (34.015s)`, 정상 종료) 및 165개 JAR SHA-256 무결성 검증 완료

---

### 2026-12-26 상자 잠금 & 청크 보호 모드 2종 추가 릴리스 (164개 모드)

- **신규 모드 2종 추가 (필수 의존성 없음, Forge 47.4.10 호환)**
  - **Open Parties and Claims** (`open-parties-and-claims-forge-1.20.1-0.34.1.jar`, Beta) — `Xaero's World Map / Minimap` 연동 청크 보호·파티 시스템 (`Sophisticated Storage` 전 등급 및 `Create 6` 연동, 파괴/폭발/`Carry On` 차단)
  - **Locks Reforged** (`locks_reforged-1.7.3.jar`) — 바닐라·모드 상자/배럴/문에 범용 자물쇠와 열쇠 장착 (`Carry On` 및 `Curios` 자체 호환 포함)
- **모드 구성 (총 164개):** 서버 공통 162개 + 클라이언트 전용 2개(`Loot Journal 7.1.0`, `WATERMeDIA: Binaries 3.0.4` / 서버 전용 `Manager Whispers`, `Container Audit` 제외)
- 임시 월드 서버 부팅 테스트 통과 (`Done (53.460s)`, 정상 종료) 및 164개 JAR SHA-256 무결성 검증 완료

---

### 2026-12-26 Korean Delight 1.0.1 음식 효과 & 투명 갑옷 모드 추가 릴리스 (162개 모드)

- **Korean Delight `1.0.1-forge-1.20.1` 업데이트** (`korean-delight-1.0.1-forge-1.20.1.jar`)
  - 완성 요리 **11종**에 컨셉 맞춤 버프·디버프 해제 효과 및 **클라이언트 툴팁 표시** 추가 (기존 `Nourishment`/화염 저항 등 유지)
  - 서버 **`config/korean_food_effects.json`**에서 효과·시간·레벨·확률·해제 목록을 수정하고 **`/koreanfood reload`**로 재시작 없이 모든 유저 툴팁까지 즉시 동기화
- **신규 모드 2종 추가 (Forge 47.4.10 호환)**
  - **Cosmetic Armor Reworked** (`cosmeticarmorreworked-1.20.1-v1a.jar`) — 코스메틱 갑옷 슬롯 및 부위별 갑옷 숨김 버튼 (다른 유저에게도 적용)
  - **Corpse x Cosmetic Armor Reworked Compat** (`cosmeticcorpsecompat-1.20.1-Forge-4.0.1.jar`) — 사망 시 코스메틱 슬롯 아이템을 `Corpse` 시체에 보존
- **모드 구성 (총 162개):** 서버 공통 160개 + 클라이언트 전용 2개(`Loot Journal 7.1.0`, `WATERMeDIA: Binaries 3.0.4` / 서버 전용 `Manager Whispers`, `Container Audit` 제외)
- 임시 월드 서버 부팅 테스트 통과 (`Done (52.670s)`, 정상 종료) 및 162개 JAR SHA-256 무결성 검증 완료

---

### 2026-12-25 네온 조명/간판 2종 & Simple Voice Chat 추가 릴리스 (160개 모드)

- **신규 모드 3종 추가 (필수 의존성 없음, Forge 47.4.10 호환)**
  - **Neon Light** (`NeonLight-1.4.jar`) — 모던·사이버펑크 건축용 컬러 네온 조명 블록 추가
  - **Neon Signs Unlimited** (`neon-signs-unlimited-0.9.5-v1.20.1-forge.jar`) — 직접 문구를 입력하는 커스텀 네온 간판(폰트·밝기·깜빡임·레드스톤 연동) 및 전원 전달용 건축 블록 88종 추가
  - **Simple Voice Chat** (`voicechat-forge-1.20.1-2.6.28.jar`) — 근접 음성 채팅 지원 (서버 호스트는 방화벽/공유기에서 **UDP `24454`** 포트 개방 필요)
- **모드 구성 (총 160개):** 서버 공통 158개 + 클라이언트 전용 2개(`Loot Journal 7.1.0`, `WATERMeDIA: Binaries 3.0.4` / 서버 전용 `Manager Whispers`, `Container Audit` 제외)
- 임시 월드 서버 부팅 테스트 통과 (`Done (38.317s)`, 정상 종료) 및 160개 JAR SHA-256 무결성 검증 완료

---

### 2026-12-24 가구 & 인테리어 장식 모드 3종 추가 릴리스 (157개 모드)

- **신규 장식/가구 모드 3종 + 필수 의존성 라이브러리 2종 추가 (총 5개 JAR)**
  - **MOA DECOR: BATH** (`MOAdecor BATH 1.20.1.jar`) — 욕조, 세면대, 변기, 수건 등 욕실 인테리어 장식 블록 추가
  - **Urban Decor** (`forge-urban_decor-1.20.1-1.0.6.jar`) — 모던·어반 감성의 다양한 가구 및 건축 장식 블록 추가 (+ 필수 의존성 **RunicLib** `4.3.11`)
  - **MrCrayfish's Furniture Mod: Refurbished** (`refurbished_furniture-forge-1.20.1-1.0.20.jar`) — 전력 시스템 및 작동형 가전·주방·거실 가구를 포함한 리퍼비시드 가구 모드 (+ 필수 의존성 **Framework** `0.8.0`)
- **한글 번역 리소스팩 최신화 반영:** 12/20 대량 업데이트 키가 추가된 최신 `KoreanModTranslations-1.20.1.zip` (`302 KB`) 동봉
- **모드 구성 (총 157개):** 서버 공통 155개 + 클라이언트 전용 2개(`Loot Journal 7.1.0`, `WATERMeDIA: Binaries 3.0.4` / 서버 전용 `Manager Whispers`, `Container Audit` 제외)
- 임시 월드 서버 부팅 테스트 통과 (`Done (43.472s)`, 정상 종료) 및 157개 JAR SHA-256 무결성 검증 완료

---

### 2026-12-20 전체 모드 최신화 릴리스 (152개 모드)

- **공통 모드 44개 업데이트 + 신규 필수 의존성 2개 추가 + 클라이언트 전용 `Loot Journal` 7.1.0 업데이트** (사용자 PC 전용 모드 3종 포함 총 50건 최신화)
  - 주요 업데이트: **Dream Displays** `1.10.13`, **Create: Steam 'n' Rails** `1.7.4` (Create 6 정식 호환), **Create: Enchantment Industry** `2.5.4b` (+ **Create: Dragons Plus** `1.11.9`), **Create: Copycats+** `3.0.10`, **Create: Connected** `1.2.4`, **Create: Central Kitchen** `1.5.1`, **Create Stuff 'N Additions** `2.1.5a`, **JEI** `15.75.0.244` (+ **MezzConfig** `0.7.6`), **Fragmentum** `5.6.0` + **Aquamirae** `7.1.14` + **Loot Journal** `7.1.0`, **Sophisticated Core `1.5.49` / Backpacks `3.26.27` / Storage `1.5.31`**, **Simply Swords** `1.70.2`, **Iron's Spells** `3.16.5` + **Iron's Lib** `2.5.0` + **GeckoLib** `4.8.6`, **Farmer's Delight** `1.3.4`, **ModernFix** `5.28.14`, **Xaero's Minimap `26.6.0` / World Map `1.47.0`**, **Backported Spears** `1.6.0`, **Supplementaries** `3.1.45` + **Moonlight** `2.16.39`, **Waystones** `14.1.21` + **Balm** `7.3.44`, **Jade** `11.13.4`, **CreativeCore** `2.12.44`, **Cloth Config** `11.1.165`, **Puzzles Lib** `8.1.36`, **Kotlin for Forge** `4.13.0` 등
  - **Forge 47.4.10 호환 유지:** `Amber`, `Liteminer`(+`Konfig`)는 Forge `47.4.16+`를 요구하여 기존 런처 프로필 호환성을 위해 현재 버전을 유지했습니다.
  - **`update-modpack.bat` 갱신:** 이제 JEI `15.75+` 필수 의존성인 `mezz_config`를 구버전 제거 목록에서 제외했습니다.
- **모드 구성 (총 152개):** 서버 공통 150개 + 클라이언트 전용 2개(`Loot Journal 7.1.0`, `WATERMeDIA: Binaries 3.0.4` / 서버 전용 `Manager Whispers`, `Container Audit` 제외)
- 임시 월드 서버 부팅 테스트 통과 (`Done (33.035s)`, 정상 종료) 및 152개 JAR SHA-256 무결성 검증 완료

---

### 2026-12-14 Dream Displays & WATERFrAMES 3.0 업그레이드 및 신규 모드 동기화 릴리스

- **유튜브 재생 복구 & 멀티미디어 업그레이드:**
  - **WATERFrAMES** `v3.0.0-alpha.2` + **WATERMeDIA** `3.0.4` + **WATERMeDIA: Binaries** `3.0.4` 업그레이드 (기존 구버전 `watermedia_youtube_plugin 2.1.2` 제거 및 FFmpeg/`yt-dlp` 기반 유튜브 재생 복구, 비호환 `WaterVision` 제외)
  - **Dream Displays** (`dreamdisplays-forge-1.20.1-1.10.12.jar`) 신규 추가 — 검은색 콘크리트 + 다이아몬드 도끼 + `/display create`로 치트/OP 없이 서바이벌에서도 유튜브·트위치·디스플레이 생성 및 시청 가능
- **전투/이동 연출 백포트 모드 포함 (총 150개 완벽 동기화):**
  - **Mace Combat Backport** `3.0.4`, **Backported Spears** `1.5.2`, **Grand Teleport** `build300` 포함
  - 서버 구동 공통 모드 148개 + 클라이언트 전용 2개(`Loot Journal 6.2.1`, `WATERMeDIA: Binaries 3.0.4` / 서버 전용 `Manager Whispers`, `Container Audit` 제외)
- 릴리스의 `SHA256SUMS.txt`와 `mods-manifest-sha256.json`으로 ZIP, 리소스팩 및 150개 개별 JAR를 검증할 수 있습니다.

---

### 2026-11-19 Korean Delight & 한국어 번역 리소스팩 추가 릴리스

- **신규 모드 추가:** **Korean Delight** (`korean-delight-1.0.0-forge-1.20.1.jar`)
  - 한국 전통 요리, 작물(마늘, 고추, 참깨 등), 양념 및 Farmer's Delight 연계 압착기를 추가하는 한국 요리 모드
- **한국어 번역 리소스팩 배포:** **`KoreanModTranslations-1.20.1.zip`**
  - Korean Delight, Countries Delight, Alex's Mobs, Create 애드온 등 80여 개 주요 모드 한국어 번역 통합 패키지 동봉
- **모드 구성 (총 147개):**
  - 서버 구동 모드 144개 + 클라이언트 전용 3개(WATERMeDIA 2.1.37, YouTube Extension 2.1.2, Loot Journal 6.2.1 / 서버 전용 Manager Whispers 제외)
- 릴리스의 `SHA256SUMS.txt`와 `mods-manifest-sha256.json`으로 ZIP, 리소스팩 및 147개 개별 JAR를 검증할 수 있습니다.

---

### 2026-11-17 Countries Delight 요리 모드 추가 릴리스

- **신규 모드 추가:** **Countries Delight** (`countriesdelight-1.0.7-korea-lunar.jar`)
  - 세계 각국의 전통 요리, 식재료 및 음식 블록(한국의 떡국/붕어빵/김치, 멕시코, 이탈리아, 일본 등)을 추가하는 Farmer's Delight 확장 모드
- **모드 구성 (총 146개):**
  - 서버 구동 모드 144개 + 클라이언트 전용 3개(WATERMeDIA 2.1.37, YouTube Extension 2.1.2, Loot Journal 6.2.1 / 서버 전용 Manager Whispers 제외)
  - 접속 차단 모드(mezz_config 등) 및 크래시 유발 모드 배제 완료
- 릴리스의 `SHA256SUMS.txt`와 `mods-manifest-sha256.json`으로 ZIP 및 146개 개별 JAR를 검증할 수 있습니다.

## ✨ 주요 모드 구성 (Feature Highlights)

본 모드팩은 **Create 공학 산업화**, **풍부한 던전 & 보스 탐험**, **힐링 요리/농사**, 그리고 **서버 최적화**를 균형 있게 결합했습니다.

| 분류 | 주요 모드 및 콘텐츠 |
| :--- | :--- |
| ⚙️ **Create 공학 & 에너지 기계화** | **Create**, **Powah! (Rerouted, 발전/저장/무선송전)**, Steam 'n' Rails(고속 철도), Crafts & Additions(전기/발전), Connected, Copycats+, Jetpack, Slice & Dice, Copper and Zinc |
| 🍳 **농사, 요리 & 라이프** | **Farmer's Delight**, **Korean Delight (한국 전통 요리/작물/압착기)**, **Countries Delight (세계 각국 요리/식재료)**, Nether's Delight, End's Delight, Ocean's Delight, Corn Delight, Cultural Delights, Brewin' And Chewin', Drink Beer Refill |
| ⚔️ **전투, 모험 & 보스** | **L_Ender's Cataclysm**, **Bosses Rise**, **Mowzie's Mobs**, **Born in Chaos**, **EEEAB's Mobs**, **Aquamirae**, Alex's Caves/Mobs, Iron's Spells, Simply Swords, More Bows and Arrows, Simply Bows, **Mace Combat Backport (철퇴/돌풍구)**, **Backported Spears (창)** |
| 🖼️ **멀티미디어 & 장식** | **Dream Displays** (유튜브·실시간 영상 스크린), **WATERFrAMES 3.0** + **WATERMeDIA 3.0.4** (영상·이미지 디스플레이 및 유튜브 재생), **MrCrayfish's Furniture Mod: Refurbished**, **Urban Decor**, **MOA DECOR: BATH**, **Neon Light**, **Neon Signs Unlimited** |
| 🌌 **차원 탐험 (Dimensions)** | **The Twilight Forest (황혼의 숲)**, **Blue Skies (에버스톤/에버브라이트)**, **Deeper and Darker (딥 다크/워든 차원)** |
| 📈 **난이도 조절 & 스케일링** | **Scaling Mobs**, **Champions Unofficial (엘리트 몹 챔피언)**, **Multiplayer Boss Attribute Modifier (다인원 보스 체력 보정)**, **Improved Mobs (AI 지능 강화)** |
| ⚡ **엔진 최적화 & 성능** | **Embeddium**, ModernFix, FerriteCore, Clumps(XP 구슬 렉 방지), FastSuite, FastFurnace, FastWorkbench, ServerCore, spark(성능 진단), Chunky(청크 사전 로딩) |
| 🎒 **편의성, 저장소 & 지도** | **Sophisticated Backpacks & Storage(대용량 가방/창고)**, Waystones(포탈/워프), **Grand Teleport (텔레포트 시네마틱 연출)**, Xaero's World Map & Minimap, Carry On, Jade, Corpse(시체 보관), **Cosmetic Armor Reworked (갑옷 숨김/코스메틱)**, **Locks Reforged (상자 자물쇠)**, Lootr(개인 보물상자), **Simple Voice Chat (근접 음성 채팅)** |

---

## 📋 전체 모드 상세 목록 (총 163개)

| # | 모드 이름 (공식 사이트 링크) | Mod ID | 파일명 (.jar) | 파일 크기 |
| :-: | :--- | :--- | :--- | :-: |
| 1 | [**Alex's Caves** 🔗](https://www.curseforge.com/minecraft/mc-mods/alexs-caves) | `alexscaves` | `alexscaves-2.0.2.jar` | 71.40 MB |
| 2 | [**Alex's Mobs** 🔗](https://www.curseforge.com/minecraft/mc-mods/alexs-mobs) | `alexsmobs` | `alexsmobs-1.22.9.jar` | 25.13 MB |
| 3 | [**Amber** 🔗](https://www.curseforge.com/minecraft/mc-mods/amber-lib) | `amber` | `amber-forge-1.20.1-1.3.0-beta.2+1.20.1.jar` | 0.08 MB |
| 4 | [**Amendments** 🔗](https://www.curseforge.com/minecraft/mc-mods/amendments) | `amendments` | `amendments-1.20-2.2.6.jar` | 1.25 MB |
| 5 | [**Apple Crates** 🔗](https://www.curseforge.com/minecraft/mc-mods/apple-crates) | `applecrates` | `applecrates-forge-1.20.1-3.2.1.jar` | 0.23 MB |
| 6 | [**AppleSkin** 🔗](https://www.curseforge.com/minecraft/mc-mods/appleskin) | `appleskin` | `appleskin-forge-mc1.20.1-2.5.1.jar` | 0.05 MB |
| 7 | [**Aquamirae** 🔗](https://www.curseforge.com/minecraft/mc-mods/aquamirae) | `aquamirae` | `aquamirae-forge-1.20.1-7.1.14.jar` | 24.72 MB |
| 8 | [**Architectury** 🔗](https://www.curseforge.com/minecraft/mc-mods/architectury-api) | `architectury` | `architectury-9.2.14-forge.jar` | 0.55 MB |
| 9 | [**Artifacts** 🔗](https://www.curseforge.com/minecraft/mc-mods/artifacts) | `artifacts` | `artifacts-forge-9.5.20.jar` | 0.81 MB |
| 10 | [**Backported Spears** 🔗](https://modrinth.com/mod/backported-spears) | `spears` | `spear-backport-forge-1.6.0-1.20.1.jar` | 0.99 MB |
| 11 | [**Balm** 🔗](https://www.curseforge.com/minecraft/mc-mods/balm) | `balm` | `balm-forge-1.20.1-7.3.44.jar` | 0.54 MB |
| 12 | [**Better Combat** 🔗](https://www.curseforge.com/minecraft/mc-mods/better-combat-by-daedelus) | `bettercombat` | `bettercombat-forge-1.9.0+1.20.1.jar` | 1.01 MB |
| 13 | [**Blue Skies** 🔗](https://www.curseforge.com/minecraft/mc-mods/blue-skies) | `blue_skies` | `blue_skies-1.20.1-1.3.31.jar` | 79.69 MB |
| 14 | [**Blueprint** 🔗](https://www.curseforge.com/minecraft/mc-mods/blueprint) | `blueprint` | `blueprint-1.20.1-7.1.5.jar` | 1.11 MB |
| 15 | [**Born in Chaos** 🔗](https://www.curseforge.com/minecraft/mc-mods/born-in-chaos) | `born_in_chaos_v1` | `born_in_chaos_[Forge]1.20.1_1.7.5.jar` | 11.29 MB |
| 16 | [**Bosses'Rise** 🔗](https://www.curseforge.com/minecraft/mc-mods/bossesrise) | `block_factorys_bosses` | `block_factorys_bosses-2.1.2-forge-1.20.1.jar` | 22.85 MB |
| 17 | [**Brewin' And Chewin'** 🔗](https://www.curseforge.com/minecraft/mc-mods/brewin-and-chewin) | `brewinandchewin` | `BrewinAndChewin-1.20.1-3.2.1.jar` | 1.15 MB |
| 18 | [**Caelus API** 🔗](https://www.curseforge.com/minecraft/mc-mods/caelus) | `caelus` | `caelus-forge-3.2.0+1.20.1.jar` | 0.04 MB |
| 19 | [**Carry On** 🔗](https://www.curseforge.com/minecraft/mc-mods/carry-on) | `carryon` | `carryon-forge-1.20.1-2.1.2.7.jar` | 0.42 MB |
| 20 | [**cataclysm** 🔗](https://www.curseforge.com/minecraft/mc-mods/l_enders-cataclysm) | `cataclysm` | `L_Enders_Cataclysm-3.31.jar` | 70.49 MB |
| 21 | [**Chalk** 🔗](https://www.curseforge.com/minecraft/mc-mods/chalk) | `chalk` | `chalk-1.20.1-1.6.7.jar` | 0.31 MB |
| 22 | [**Champions Unofficial** 🔗](https://www.curseforge.com/minecraft/mc-mods/champions-unofficial) | `champions` | `champions-forge-20.1.1.6.jar` | 0.57 MB |
| 23 | [**Chat Heads** 🔗](https://www.curseforge.com/minecraft/mc-mods/chat-heads) | `chat_heads` | `chat_heads-0.15.7-forge-1.20.jar` | 0.69 MB |
| 24 | [**Chimes** 🔗](https://www.curseforge.com/minecraft/mc-mods/chimes) | `chimes` | `Chimes-v2.1.1-1.20.1-Forge.jar` | 11.90 MB |
| 25 | [**Chunky** 🔗](https://modrinth.com/plugin/chunky) | `chunky` | `Chunky-1.3.146.jar` | 0.33 MB |
| 26 | [**Citadel** 🔗](https://www.curseforge.com/minecraft/mc-mods/citadel) | `citadel` | `citadel-2.6.3-1.20.1.jar` | 3.04 MB |
| 27 | [**Cloth Config v10 API** 🔗](https://www.curseforge.com/minecraft/mc-mods/cloth-config) | `cloth_config` | `cloth-config-11.1.165-forge.jar` | 1.13 MB |
| 28 | [**Clumps** 🔗](https://www.curseforge.com/minecraft/mc-mods/clumps) | `clumps` | `Clumps-forge-1.20.1-12.0.0.4.jar` | 0.02 MB |
| 29 | [**Collective** 🔗](https://www.curseforge.com/minecraft/mc-mods/collective) | `collective` | `collective-1.20.1-9.5.jar` | 1.18 MB |
| 30 | [**Collector's Reap** 🔗](https://www.curseforge.com/minecraft/mc-mods/collectors-reap) | `collectorsreap` | `collectorsreap-1.20.1-1.5.5.jar` | 1.48 MB |
| 31 | [**Colytra** 🔗](https://www.curseforge.com/minecraft/mc-mods/colytra) | `colytra` | `colytra-forge-6.2.2+1.20.1.jar` | 0.18 MB |
| 32 | [**Connectivity Mod** 🔗](https://www.curseforge.com/minecraft/mc-mods/connectivity) | `connectivity` | `connectivity-1.20.1-7.6.jar` | 0.12 MB |
| 33 | [**Construction Wand** 🔗](https://www.curseforge.com/minecraft/mc-mods/construction-wand) | `constructionwand` | `constructionwand-1.20.1-2.11.jar` | 0.20 MB |
| 34 | [**Controlling** 🔗](https://www.curseforge.com/minecraft/mc-mods/controlling) | `controlling` | `Controlling-forge-1.20.1-12.0.2.jar` | 0.11 MB |
| 35 | [**Corn Delight** 🔗](https://www.curseforge.com/minecraft/mc-mods/corn-delight) | `corn_delight` | `corn_delight-1.2.11-1.20.1.jar` | 0.17 MB |
| 36 | [**Corpse** 🔗](https://www.curseforge.com/minecraft/mc-mods/corpse) | `corpse` | `corpse-forge-1.20.1-1.0.23.jar` | 0.23 MB |
| 37 | [**Corpse x Cosmetic Armor Reworked Compat** 🔗](https://www.curseforge.com/minecraft/mc-mods/corpse-x-cosmetic-armor-reworked-compat) | `cosmeticcorpsecompat` | `cosmeticcorpsecompat-1.20.1-Forge-4.0.1.jar` | 0.01 MB |
| 38 | [**Cosmetic Armor Reworked** 🔗](https://www.curseforge.com/minecraft/mc-mods/cosmetic-armor-reworked) | `cosmeticarmorreworked` | `cosmeticarmorreworked-1.20.1-v1a.jar` | 0.08 MB |
| 39 | [**Countries Delight** 🔗](https://www.curseforge.com/minecraft/mc-mods/countries-delight) | `countriesdelight` | `countriesdelight-1.0.7-korea-lunar.jar` | 0.37 MB |
| 40 | [**CraftingTweaks** 🔗](https://www.curseforge.com/minecraft/mc-mods/crafting-tweaks) | `craftingtweaks` | `craftingtweaks-forge-1.20.1-18.2.9.jar` | 0.22 MB |
| 41 | [**Create** 🔗](https://www.curseforge.com/minecraft/mc-mods/create) | `create` | `create-1.20.1-6.0.8.jar` | 18.28 MB |
| 42 | [**Create Crafts & Additions** 🔗](https://www.curseforge.com/minecraft/mc-mods/createaddition) | `createaddition` | `createaddition-1.20.1-1.3.3.jar` | 1.50 MB |
| 43 | [**Create Enchantment Industry** 🔗](https://www.curseforge.com/minecraft/mc-mods/create-enchantment-industry) | `create_enchantment_industry` | `create-enchantment-industry-2.5.4b.jar` | 1.58 MB |
| 44 | [**Create Goggles** 🔗](https://www.curseforge.com/minecraft/mc-mods/create-goggles) | `creategoggles` | `creategoggles-1.20.1-6.1.1-FORGE.jar` | 0.37 MB |
| 45 | [**Create Jetpack** 🔗](https://www.curseforge.com/minecraft/mc-mods/create-jetpack) | `create_jetpack` | `create_jetpack-forge-4.4.6.jar` | 0.61 MB |
| 46 | [**Create Slice & Dice** 🔗](https://www.curseforge.com/minecraft/mc-mods/create-slice-dice) | `sliceanddice` | `sliceanddice-forge-3.6.0.jar` | 0.56 MB |
| 47 | [**Create Stuff 'N Additions** 🔗](https://www.curseforge.com/minecraft/mc-mods/create-stuff-additions) | `create_sa` | `create-stuff-additions_forge-1.20.1_v2.1.5a.jar` | 0.99 MB |
| 48 | [**Create: Bells & Whistles** 🔗](https://www.curseforge.com/minecraft/mc-mods/bellsandwhistles) | `bellsandwhistles` | `bellsandwhistles-0.4.5-1.20.x-Create6.0+.jar` | 0.19 MB |
| 49 | [**Create: Central Kitchen** 🔗](https://www.curseforge.com/minecraft/mc-mods/create-central-kitchen) | `create_central_kitchen` | `create_central_kitchen-1.20.1-for-create-6.0.8-1.5.1.jar` | 1.43 MB |
| 50 | [**Create: Connected** 🔗](https://www.curseforge.com/minecraft/mc-mods/create-connected) | `create_connected` | `create_connected-1.2.4-mc1.20.1-all.jar` | 6.48 MB |
| 51 | [**Create: Copper and Zinc** 🔗](https://www.curseforge.com/minecraft/mc-mods/create-copper-zinc) | `create_copper_and_zinc` | `create_copper_and_zinc-2.0.0-forge-1.20.1.jar` | 0.09 MB |
| 52 | [**Create: Copycats+** 🔗](https://www.curseforge.com/minecraft/mc-mods/copycats) | `copycats` | `copycats-3.0.10+mc.1.20.1-forge.jar` | 1.91 MB |
| 53 | [**Create: Dragons Plus** 🔗](https://modrinth.com/mod/create-dragons-plus) | `create_dragons_plus` | `CreateDragonsPlus-1.11.9.jar` | 0.94 MB |
| 54 | [**Create: Netherless** 🔗](https://www.curseforge.com/minecraft/mc-mods/create-netherless) | `create_netherless` | `create_netherless-2.0.0-1.20.1.jar` | 0.03 MB |
| 55 | [**Create: Power Loader** 🔗](https://www.curseforge.com/minecraft/mc-mods/create-power-loader) | `create_power_loader` | `create_power_loader-2.0.3-mc1.20.1.jar` | 0.22 MB |
| 56 | [**Create: Steam 'n' Rails** 🔗](https://www.curseforge.com/minecraft/mc-mods/create-steam-n-rails) | `railways` | `Steam_Rails-1.7.4+forge-mc1.20.1.jar` | 16.27 MB |
| 57 | [**Create: Totem Factory** 🔗](https://www.curseforge.com/minecraft/mc-mods/create-totem-factory) | `totemfactory` | `TotemFactory-1.1.2+mc1.20.1-Forge.jar` | 0.87 MB |
| 58 | [**Create: Trading Floor** 🔗](https://www.curseforge.com/minecraft/mc-mods/create-trading-floor) | `trading_floor` | `trading_floor-forge-1.20.1-2.0.5.jar` | 0.28 MB |
| 59 | [**CreateStuffAdditionsFix** 🔗](https://www.curseforge.com/minecraft/mc-mods/createstuffadditions-fix) | `createstuffadditionsfix` | `createstuffadditionsfix-forge-1.20.1-0.0.0.1.jar` | 0.00 MB |
| 60 | [**CreativeCore** 🔗](https://www.curseforge.com/minecraft/mc-mods/creativecore) | `creativecore` | `CreativeCore_FORGE_v2.12.44_mc1.20.1.jar` | 1.09 MB |
| 61 | [**Cultural Delights** 🔗](https://www.curseforge.com/minecraft/mc-mods/cultural-delights) | `culturaldelights` | `culturaldelights-0.16.7.jar` | 0.25 MB |
| 62 | [**Cupboard utilities** 🔗](https://www.curseforge.com/minecraft/mc-mods/cupboard) | `cupboard` | `cupboard-1.20.1-4.1.jar` | 0.03 MB |
| 63 | [**Curios API** 🔗](https://www.curseforge.com/minecraft/mc-mods/curios) | `curios` | `curios-forge-5.14.1+1.20.1.jar` | 0.38 MB |
| 64 | [**Deeper and Darker** 🔗](https://www.curseforge.com/minecraft/mc-mods/deeperdarker) | `deeperdarker` | `deeperdarker-forge-1.20.1-1.3.3.jar` | 17.02 MB |
| 65 | [**Default Skill Trees** 🔗](https://www.curseforge.com/minecraft/mc-mods/default-skill-trees) | `default_skill_trees` | `default_skill_trees-1.1.jar` | 0.01 MB |
| 66 | [**Delightful** 🔗](https://www.curseforge.com/minecraft/mc-mods/delightful) | `delightful` | `Delightful-1.20.1-3.8.1.jar` | 1.69 MB |
| 67 | [**Dream Displays** 🔗](https://modrinth.com/mod/dreamdisplays) | `dreamdisplays` | `dreamdisplays-forge-1.20.1-1.10.13.jar` | 25.14 MB |
| 68 | [**Drink Beer Refill** 🔗](https://www.curseforge.com/minecraft/mc-mods/drink-beer-refill) | `drinkbeer` | `drinkbeer-refill-1.20.1-1.0.5.jar` | 1.45 MB |
| 69 | [**EEEAB's Mobs** 🔗](https://www.curseforge.com/minecraft/mc-mods/eeeabs-mobs) | `eeeabsmobs` | `eeeabsmobs-1.20.1-0.98.1.jar` | 28.06 MB |
| 70 | [**Embeddium** 🔗](https://www.curseforge.com/minecraft/mc-mods/embeddium) | `embeddium` | `embeddium-0.3.31+mc1.20.1.jar` | 1.26 MB |
| 71 | [**Enchanting Infuser** 🔗](https://www.curseforge.com/minecraft/mc-mods/enchanting-infuser) | `enchantinginfuser` | `EnchantingInfuser-v8.0.3-1.20.1-Forge.jar` | 0.17 MB |
| 72 | [**End's Delight** 🔗](https://www.curseforge.com/minecraft/mc-mods/ends-delight) | `ends_delight` | `ends_delight-2.6.1+forge.1.20.1.jar` | 0.25 MB |
| 73 | [**ExpandAbility** 🔗](https://www.curseforge.com/minecraft/mc-mods/expandability) | `expandability` | `expandability-forge-9.0.4.jar` | 0.08 MB |
| 74 | [**Farmer's Delight** 🔗](https://www.curseforge.com/minecraft/mc-mods/farmers-delight) | `farmersdelight` | `FarmersDelight-1.20.1-1.3.4.jar` | 3.16 MB |
| 75 | [**Fast Suite** 🔗](https://www.curseforge.com/minecraft/mc-mods/fastsuite) | `fastsuite` | `FastSuite-1.20.1-5.1.2.jar` | 0.03 MB |
| 76 | [**Fast Workbench** 🔗](https://www.curseforge.com/minecraft/mc-mods/fastworkbench) | `fastbench` | `FastWorkbench-1.20.1-8.0.4.jar` | 0.03 MB |
| 77 | [**FastFurnace** 🔗](https://www.curseforge.com/minecraft/mc-mods/fastfurnace) | `fastfurnace` | `FastFurnace-1.20.1-8.0.2.jar` | 0.01 MB |
| 78 | [**Ferrite Core** 🔗](https://www.curseforge.com/minecraft/mc-mods/ferritecore) | `ferritecore` | `ferritecore-6.0.1-forge.jar` | 0.12 MB |
| 79 | **fragmentum-5.6.0+1.20.1-forge.jar** | `` | `fragmentum-5.6.0+1.20.1-forge.jar` | 8.45 MB |
| 80 | [**Framework** 🔗](https://www.curseforge.com/minecraft/mc-mods/framework) | `framework` | `framework-forge-1.20.1-0.8.0.jar` | 0.37 MB |
| 81 | [**Fzzy Config** 🔗](https://www.curseforge.com/minecraft/mc-mods/fzzy-config) | `fzzy_config` | `fzzy_config-0.7.7+1.20.1+forge.jar` | 2.29 MB |
| 82 | [**GeckoLib 4** 🔗](https://www.curseforge.com/minecraft/mc-mods/geckolib) | `geckolib` | `geckolib-forge-1.20.1-4.8.6.jar` | 1.00 MB |
| 83 | [**Grand Teleport** 🔗](https://modrinth.com/mod/gtp) | `gtalike_teleport` | `grand-teleport-forge-1.20.1-forge-build300.jar` | 1.10 MB |
| 84 | [**Improved Mobs Mod** 🔗](https://www.curseforge.com/minecraft/mc-mods/improved-mobs) | `improvedmobs` | `improvedmobs-1.20.1-1.13.7-forge.jar` | 0.32 MB |
| 85 | [**Infinite Trading** 🔗](https://www.curseforge.com/minecraft/mc-mods/infinite-trading) | `infinitetrading` | `infinitetrading-1.20.1-6.1.jar` | 0.05 MB |
| 86 | [**Integrated API** 🔗](https://www.curseforge.com/minecraft/mc-mods/integrated-api) | `integrated_api` | `integrated_api-forge-1.20.1-1.10.1.jar` | 0.70 MB |
| 87 | [**Integrated Dungeons and Structures** 🔗](https://www.curseforge.com/minecraft/mc-mods/idas) | `idas` | `idas_forge-1.13.0+1.20.1.jar` | 13.75 MB |
| 88 | [**Iron's Lib** 🔗](https://www.curseforge.com/minecraft/mc-mods/irons-library) | `irons_lib` | `irons_lib-1.20.1-2.5.0.jar` | 1.12 MB |
| 89 | [**Iron's Spells 'n Spellbooks** 🔗](https://www.curseforge.com/minecraft/mc-mods/irons-spells-n-spellbooks) | `irons_spellbooks` | `irons_spellbooks-1.20.1-3.16.5.jar` | 15.04 MB |
| 90 | [**Jade** 🔗](https://www.curseforge.com/minecraft/mc-mods/jade) | `jade` | `Jade-1.20.1-Forge-11.13.4.jar` | 0.53 MB |
| 91 | [**Jade Addons** 🔗](https://www.curseforge.com/minecraft/mc-mods/jade-addons) | `jadeaddons` | `JadeAddons-1.20.1-Forge-5.5.1.jar` | 0.09 MB |
| 92 | [**Just Enough Items** 🔗](https://www.curseforge.com/minecraft/mc-mods/jei) | `jei` | `jei-1.20.1-forge-15.75.0.244.jar` | 6.32 MB |
| 93 | [**Just Enough Resources** 🔗](https://www.curseforge.com/minecraft/mc-mods/just-enough-resources-jer) | `jeresources` | `JustEnoughResources-1.20.1-1.4.0.247.jar` | 0.26 MB |
| 94 | [**Korean Delight** 🔗](https://www.curseforge.com/minecraft/mc-mods/korean-delight) | `korean_food` | `korean-delight-1.0.1-forge-1.20.1.jar` | 0.53 MB |
| 95 | [**kotlinforforge-4.12.0-all** 🔗](https://www.curseforge.com/minecraft/mc-mods/kotlin-for-forge) | `kotlinforforge` | `kotlinforforge-4.13.0-all.jar` | 7.75 MB |
| 96 | [**Labels** 🔗](https://www.curseforge.com/minecraft/mc-mods/labels) | `labels` | `labels-1.20-2.0.0.jar` | 0.24 MB |
| 97 | [**LionfishAPI** 🔗](https://www.curseforge.com/minecraft/mc-mods/lionfish-api) | `lionfishapi` | `lionfishapi-3.0.jar` | 0.10 MB |
| 98 | [**Liteminer** 🔗](https://www.curseforge.com/minecraft/mc-mods/liteminer) | `liteminer` | `liteminer-forge-1.20.1-1.0.3+1.20.1.jar` | 0.07 MB |
| 99 | [**Lithostitched** 🔗](https://www.curseforge.com/minecraft/mc-mods/lithostitched) | `lithostitched` | `lithostitched-forge-1.20.1-1.4.12.jar` | 0.46 MB |
| 100 | [**Locks Reforged** 🔗](https://modrinth.com/mod/locks-reforged) | `locks` | `locks_reforged-1.7.3.jar` | 0.71 MB |
| 101 | **loot_journal-7.1.0+1.20.1-forge.jar** | `` | `loot_journal-7.1.0+1.20.1-forge.jar` | 0.57 MB |
| 102 | [**Lootr** 🔗](https://www.curseforge.com/minecraft/mc-mods/lootr) | `lootr` | `lootr-forge-1.20-0.7.35.94.jar` | 0.44 MB |
| 103 | [**Mace Combat Backport** 🔗](https://modrinth.com/mod/mace-combat-backport) | `mace_port` | `mace_port-3.0.4-1.20.1.jar` | 0.67 MB |
| 104 | [**MezzConfig** 🔗](https://modrinth.com/mod/mezzconfig) | `mezz_config` | `mezz_config-1.20.1-forge-0.7.6.jar` | 0.37 MB |
| 105 | [**MOA DECOR: BATH** 🔗](https://www.curseforge.com/minecraft/mc-mods/moa-decor-bath) | `moa_decor_bath` | `MOAdecor BATH 1.20.1.jar` | 1.14 MB |
| 106 | [**ModernFix** 🔗](https://www.curseforge.com/minecraft/mc-mods/modernfix) | `modernfix` | `modernfix-forge-5.28.14+mc1.20.1.jar` | 1.01 MB |
| 107 | [**MonoLib** 🔗](https://www.curseforge.com/minecraft/mc-mods/monolib) | `monolib` | `monolib-forge-1.20.1-4.1.2.jar` | 0.19 MB |
| 108 | [**Moonlight Library** 🔗](https://www.curseforge.com/minecraft/mc-mods/moonlight-lib) | `moonlight` | `moonlight-1.20-2.16.39-forge.jar` | 1.36 MB |
| 109 | [**More Bows and Arrows** 🔗](https://www.curseforge.com/minecraft/mc-mods/more-bows-and-arrows) | `more_bows_and_arrows` | `more_bows_and_arrows-merged-1.20.1-5.0.1.jar` | 0.41 MB |
| 110 | [**Mouse Tweaks** 🔗](https://www.curseforge.com/minecraft/mc-mods/mouse-tweaks) | `mousetweaks` | `MouseTweaks-forge-mc1.20.1-2.25.1.jar` | 0.07 MB |
| 111 | [**Mowzie's Mobs** 🔗](https://www.curseforge.com/minecraft/mc-mods/mowzies-mobs) | `mowziesmobs` | `mowziesmobs-1.8.2.jar` | 34.36 MB |
| 112 | [**MrCrayfish's Furniture Mod: Refurbished** 🔗](https://www.curseforge.com/minecraft/mc-mods/refurbished-furniture) | `refurbished_furniture` | `refurbished_furniture-forge-1.20.1-1.0.20.jar` | 6.38 MB |
| 113 | [**Multiplayer Boss Attribute Modifier** 🔗](https://www.curseforge.com/minecraft/mc-mods/multiplayer-boss-attribute-modifier) | `multiplayer_boss_fight` | `multiplayer_boss_fight-forge1.20.1-1.0.3.jar` | 0.02 MB |
| 114 | [**Mysterious Mountain Lib** 🔗](https://www.curseforge.com/minecraft/mc-mods/mysterious-mountain-lib) | `mysterious_mountain_lib` | `mysterious_mountain_lib-1.7.0-1.20.1.jar` | 0.31 MB |
| 115 | [**Narrow Zone** 🔗](https://www.curseforge.com/minecraft/mc-mods/narrow-zone) | `narrowzone` | `narrowzone-1.0-1.20.1.jar` | 0.09 MB |
| 116 | [**Neon Light** 🔗](https://www.curseforge.com/minecraft/mc-mods/neonlight) | `neon_light` | `NeonLight-1.4.jar` | 1.49 MB |
| 117 | [**Neon Signs Unlimited** 🔗](https://www.curseforge.com/minecraft/mc-mods/neon-signs-unlimited) | `neonsigns` | `neon-signs-unlimited-0.9.5-v1.20.1-forge.jar` | 0.39 MB |
| 118 | [**Nether's Delight** 🔗](https://www.curseforge.com/minecraft/mc-mods/nethers-delight) | `nethersdelight` | `nethersdelight-1.20.1-4.0.jar` | 0.35 MB |
| 119 | [**Night Lights** 🔗](https://www.curseforge.com/minecraft/mc-mods/night-lights) | `nightlights` | `nightlights-1.20.1-1.1.jar` | 0.36 MB |
| 120 | [**Ocean's Delight** 🔗](https://www.curseforge.com/minecraft/mc-mods/oceans-delight) | `oceansdelight` | `oceansdelight-1.0.2-1.20.jar` | 0.09 MB |
| 121 | [**Open Modular Turrets Reborn** 🔗](https://www.curseforge.com/minecraft/mc-mods/open-modular-turrets-reborn) | `omtreborn` | `omtreborn-1.1.0.jar` | 1.10 MB |
| 122 | [**Placebo** 🔗](https://www.curseforge.com/minecraft/mc-mods/placebo) | `placebo` | `Placebo-1.20.1-8.6.3.jar` | 0.27 MB |
| 123 | [**Playdate** 🔗](https://www.curseforge.com/minecraft/mc-mods/playdate) | `playdate` | `playdate-2.0.0-forge.jar` | 0.80 MB |
| 124 | [**Player Animator** 🔗](https://www.curseforge.com/minecraft/mc-mods/playeranimator) | `playeranimator` | `player-animation-lib-forge-1.0.2-rc1+1.20.jar` | 0.17 MB |
| 125 | [**Polymorph** 🔗](https://www.curseforge.com/minecraft/mc-mods/polymorph) | `polymorph` | `polymorph-forge-0.49.11+1.20.1.jar` | 0.29 MB |
| 126 | [**Powah! (Rerouted)** 🔗](https://modrinth.com/mod/powah) | `powah` | `Powah-5.0.11.jar` | 2.28 MB |
| 127 | [**Pufferfish's Attributes** 🔗](https://www.curseforge.com/minecraft/mc-mods/pufferfishs-attributes) | `puffish_attributes` | `puffish_attributes-0.8.4-1.20-forge.jar` | 0.23 MB |
| 128 | [**Pufferfish's Skills** 🔗](https://www.curseforge.com/minecraft/mc-mods/pufferfishs-skills) | `puffish_skills` | `puffish_skills-0.19.2-1.20-forge.jar` | 0.62 MB |
| 129 | [**Puzzles Lib** 🔗](https://www.curseforge.com/minecraft/mc-mods/puzzles-lib) | `puzzleslib` | `PuzzlesLib-v8.1.36-1.20.1-Forge.jar` | 1.71 MB |
| 130 | [**Quark** 🔗](https://www.curseforge.com/minecraft/mc-mods/quark) | `quark` | `Quark-4.0-462.jar` | 14.24 MB |
| 131 | [**Redwolf Music Expansion** 🔗](https://www.curseforge.com/minecraft/mc-mods/redwolf-music-expansion) | `red_exp` | `red_exp-2.0.4-forge-1.20.1.jar` | 52.66 MB |
| 132 | [**RunicLib** 🔗](https://modrinth.com/mod/runiclib) | `runiclib` | `forge-runiclib-1.20.1-4.3.11.jar` | 0.32 MB |
| 133 | [**ScalingMobs** 🔗](https://www.curseforge.com/minecraft/mc-mods/scaling-mobs) | `scalingmobs` | `scalingmobs-1.2-forge.jar` | 0.01 MB |
| 134 | [**Searchables** 🔗](https://www.curseforge.com/minecraft/mc-mods/searchables) | `searchables` | `Searchables-forge-1.20.1-1.0.3.jar` | 0.07 MB |
| 135 | [**ServerCore** 🔗](https://www.curseforge.com/minecraft/mc-mods/servercore) | `servercore` | `servercore-forge-1.5.2+1.20.1.jar` | 1.44 MB |
| 136 | [**Simple Voice Chat** 🔗](https://www.curseforge.com/minecraft/mc-mods/simple-voice-chat) | `voicechat` | `voicechat-forge-1.20.1-2.6.28.jar` | 4.71 MB |
| 137 | [**Simply Bows** 🔗](https://www.curseforge.com/minecraft/mc-mods/simply-bows) | `simplybows` | `simplybows-forge-neoforge-0.1.4.jar` | 3.86 MB |
| 138 | [**Simply Swords** 🔗](https://www.curseforge.com/minecraft/mc-mods/simply-swords) | `simplyswords` | `simplyswords-forge-neoforge-1.70.2-1.20.1.jar` | 15.04 MB |
| 139 | [**Simply Tooltips** 🔗](https://www.curseforge.com/minecraft/mc-mods/simply-tooltips) | `simplytooltips` | `SimplyTooltips-forge-0.1.5-1.20.1.jar` | 5.17 MB |
| 140 | [**Sooty Chimneys** 🔗](https://www.curseforge.com/minecraft/mc-mods/sooty-chimneys) | `sootychimneys` | `sootychimneys-forge-1.20.1-1.3.4.jar` | 0.35 MB |
| 141 | [**Sophisticated Backpacks** 🔗](https://www.curseforge.com/minecraft/mc-mods/sophisticated-backpacks) | `sophisticatedbackpacks` | `sophisticatedbackpacks-1.20.1-3.26.27.2293.jar` | 1.29 MB |
| 142 | [**Sophisticated Core** 🔗](https://www.curseforge.com/minecraft/mc-mods/sophisticated-core) | `sophisticatedcore` | `sophisticatedcore-1.20.1-1.5.49.2538.jar` | 1.73 MB |
| 143 | [**Sophisticated Storage** 🔗](https://www.curseforge.com/minecraft/mc-mods/sophisticated-storage) | `sophisticatedstorage` | `sophisticatedstorage-1.20.1-1.5.31.2279.jar` | 2.03 MB |
| 144 | [**spark** 🔗](https://www.curseforge.com/minecraft/mc-mods/spark) | `spark` | `spark-1.10.53-forge.jar` | 2.97 MB |
| 145 | [**Structure Gel API** 🔗](https://www.curseforge.com/minecraft/mc-mods/structure-gel-api) | `structure_gel` | `structure_gel-1.20.1-2.16.2.jar` | 0.92 MB |
| 146 | [**Supplementaries** 🔗](https://www.curseforge.com/minecraft/mc-mods/supplementaries) | `supplementaries` | `supplementaries-1.20-3.1.45-forge.jar` | 13.05 MB |
| 147 | [**Tectonic** 🔗](https://www.curseforge.com/minecraft/mc-mods/tectonic) | `tectonic` | `tectonic-3.0.17-forge-1.20.1.jar` | 0.31 MB |
| 148 | [**TenshiLib** 🔗](https://www.curseforge.com/minecraft/mc-mods/tenshilib) | `tenshilib` | `tenshilib-1.20.1-1.7.6-forge.jar` | 0.44 MB |
| 149 | [**Terralith** 🔗](https://www.curseforge.com/minecraft/mc-mods/terralith) | `terralith` | `Terralith_1.20.x_v2.5.4.jar` | 3.01 MB |
| 150 | [**The Twilight Forest** 🔗](https://www.curseforge.com/minecraft/mc-mods/the-twilight-forest) | `twilightforest` | `twilightforest-1.20.1-4.3.2508-universal.jar` | 22.25 MB |
| 151 | [**Urban Decor** 🔗](https://www.curseforge.com/minecraft/mc-mods/urban-decor) | `urban_decor` | `forge-urban_decor-1.20.1-1.0.6.jar` | 1.56 MB |
| 152 | [**Valhelsia Core** 🔗](https://www.curseforge.com/minecraft/mc-mods/valhelsia-core) | `valhelsia_core` | `valhelsia_core-forge-1.20.1-1.1.2.jar` | 0.19 MB |
| 153 | [**Valhelsia Furniture** 🔗](https://www.curseforge.com/minecraft/mc-mods/valhelsia-furniture) | `valhelsia_furniture` | `valhelsia_furniture-forge-1.20.1-1.1.3.jar` | 4.31 MB |
| 154 | [**Wares** 🔗](https://www.curseforge.com/minecraft/mc-mods/wares) | `wares` | `wares-1.20.1-1.2.10.jar` | 0.45 MB |
| 155 | [**WATERFrAMES** 🔗](https://modrinth.com/mod/waterframes) | `waterframes` | `waterframes-FORGE-mc1.20.1-v3.0.0-alpha.2.jar` | 0.55 MB |
| 156 | [**WATERMeDIA** 🔗](https://modrinth.com/mod/watermedia) | `watermedia` | `watermedia-3.0.4.jar` | 3.32 MB |
| 157 | [**WATERMeDIA: Binaries** 🔗](https://modrinth.com/mod/watermedia-binaries) | `watermedia_binaries` | `watermedia_binaries-3.0.4.jar` | 145.45 MB |
| 158 | [**Waystones** 🔗](https://www.curseforge.com/minecraft/mc-mods/waystones) | `waystones` | `waystones-forge-1.20.1-14.1.21.jar` | 0.51 MB |
| 159 | [**Xaero's Minimap** 🔗](https://www.curseforge.com/minecraft/mc-mods/xaeros-minimap) | `xaerominimap` | `xaerominimap-forge-1.20.1-26.6.0.jar` | 2.09 MB |
| 160 | [**Xaero's World Map** 🔗](https://www.curseforge.com/minecraft/mc-mods/xaeros-world-map) | `xaeroworldmap` | `xaeroworldmap-forge-1.20.1-1.47.0.jar` | 1.36 MB |
| 161 | [**YUNG's API** 🔗](https://www.curseforge.com/minecraft/mc-mods/yungs-api) | `yungsapi` | `YungsApi-1.20-Forge-4.0.6.jar` | 0.35 MB |
| 162 | [**YUNG's Better Dungeons** 🔗](https://www.curseforge.com/minecraft/mc-mods/yungs-better-dungeons) | `betterdungeons` | `YungsBetterDungeons-1.20-Forge-4.0.4.jar` | 0.76 MB |
| 163 | [**Zeta** 🔗](https://www.curseforge.com/minecraft/mc-mods/zeta) | `zeta` | `Zeta-1.0-31.jar` | 0.96 MB |






---

## 🔄 동기화 정보
- **최신 갱신 일시:** 2026-12-26 (KST)
- **동기화 방식:** 서버 엔진 통합 자동 빌드 & 동기화 파이프라인