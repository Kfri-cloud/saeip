<p align="center">
  <a href="https://raw.githubusercontent.com/Kfri-cloud/saeip/main/docs/images/Saeip-logo.png"><img src="docs/images/Saeip-logo.png" width="112" height="112" alt="새잎 로고 · 연두색 잎사귀 속 음성 파형"></a>
</p>

# 새잎 · Chrome 웹페이지 읽기

**▶ 읽기 시작**을 누르고 Chrome에서 단어를 드래그하세요. 그 위치부터 한국어와 영어로 읽고, 읽는 문단을 연두색으로 표시합니다. 음성 합성은 PC에서 실행됩니다.

[Windows·Mac 다운로드 모음](https://github.com/Kfri-cloud/saeip/releases/tag/v1.0.0) · 기존 v1.0.0 배포 페이지 상단에서 원하는 버전을 선택하세요.

## macOS 다운로드

**macOS에서는 현재 v2 확장판 베타만 제공합니다.** Windows에서는 v1 경량판과 v2 확장판 중에서 선택할 수 있습니다.

**[새잎 Mac v2 확장판 베타 1 다운로드 · ZIP 11.6 MB](https://github.com/Kfri-cloud/saeip/releases/download/mac-v2.2.0-beta.1/Saeip-macOS-universal.zip)** · [맥 설치와 사용법](mac/README.md) · [체크섬과 릴리스](https://github.com/Kfri-cloud/saeip/releases/tag/mac-v2.2.0-beta.1)

macOS 13 이상에서 Apple Silicon과 Intel 모두 같은 **새잎.app**을 사용합니다. 일반 읽기와 영어·컴공·머신러닝·수학·상식 사전을 한 앱에 담았습니다. macOS에 설치된 음성을 사용합니다.

ZIP을 풀고 **새잎.app**을 응용 프로그램으로 옮겨 실행하세요. Chrome에서 **보기 → 개발자 → Apple 이벤트의 자바스크립트 허용**을 켜고, 새잎에서 **읽기 시작**을 누른 뒤 Chrome 제어를 승인하세요. 이 설정은 다른 자동화 앱에도 영향을 줍니다. 베타는 임시 서명만 있고 Apple 공증은 없습니다. [실행이 차단될 때](mac/README.md#처음-실행하기)

아래 설치 과정과 시연 화면은 Windows판 기준입니다. Mac에서는 사전 창을 열고 단어를 선택하면 바로 검색합니다.

## Windows x64 다운로드

| 버전 | ZIP 다운로드 | 압축 해제 후 | 이런 분께 추천해요 |
| --- | ---: | ---: | --- |
| **[v1.1.1 Lite 경량판](https://github.com/Kfri-cloud/saeip/releases/download/v1.1.1/Saeip-Lite-v1.1.1-win-x64.zip)** | **416.8 MB** | 523.9 MB | 일반·컴공·영어 공부 모드로 웹 글을 듣고 싶은 분 |
| **[v2.2.0 확장판](https://github.com/Kfri-cloud/saeip/releases/download/v2.2.0/Saeip-v2.2.0-win-x64.zip)** | **427.0 MB** | 537.6 MB | 읽다가 단어와 전공 개념을 찾아보거나 백그라운드 실행이 필요한 분 |

**[상식 사전](#상식-사전)은 v2 확장판에서 제공합니다.** 한글·영어·약자로 13개 분야의 용어 156개를 검색할 수 있습니다.

**v1 Lite**는 실행하면 상단 바가 바로 열립니다. GitHub README를 읽다가 화면이 갑자기 위로 튀는 문제도 수정했습니다. 배속·음량·목소리 조절, 문단 강조, 자동 스크롤, 컴공 명령어 발음, 영어 반복 듣기를 지원합니다. 사전은 **영어 공부 ▾ → 영어 사전 · 예문 듣기** 한 가지입니다. 단어를 직접 입력해 발음을 확인하고 학습 카드 150개의 뜻과 예문을 볼 수 있습니다.

**v2는 기능과 사전 데이터가 늘어난 더 무거운 버전입니다.** ZIP은 약 10.2 MB, 압축을 풀면 약 13.7 MB 더 큽니다. 두 버전에 같은 오프라인 음성 모델이 들어 있어 경량판도 400 MB를 넘습니다. 용량은 1 MB를 100만 바이트로 계산한 파일 크기이며 실행 중 메모리 사용량은 비교하지 않았습니다.

| v2 확장판의 추가 기능 | 사용 예시 |
| --- | --- |
| 한영·영한 드래그 사전 | 읽기를 멈추고 사전을 열어 apple이나 사과를 드래그합니다. 일반 어휘 49,849개 항목을 검색합니다. |
| CS 사전 | CPU, BFS, git status 등 컴공 용어 245개의 발음과 뜻을 확인합니다. |
| 머신러닝 모드 | 머신러닝 개념 84개와 수학·통계 41개를 함께 찾습니다. 분산을 선택하면 variance와 계산 예시가 나옵니다. |
| 백그라운드 실행 | 시작할 때 상단 바를 띄우거나 알림 영역에만 표시할 수 있습니다. |

[경량판 릴리스와 체크섬](https://github.com/Kfri-cloud/saeip/releases/tag/v1.1.1) · [확장판 릴리스와 체크섬](https://github.com/Kfri-cloud/saeip/releases/tag/v2.2.0) · [v1 읽기 영상](#v1-lite-사용법) · [v2 사전 영상](#사전-사용법) · [그림 사용법](docs/guide.md) · [연습용 웹페이지](docs/practice.md)

## 처음 사용하기

1. 원하는 ZIP **전체**를 풀고 Saeip 폴더의 **새잎.exe**를 실행하세요. Python과 음성 모델이 포함돼 있어 별도 계정이나 API 키가 필요 없습니다.
2. **v1 Lite**는 바로 상단 바가 열립니다. **v2**는 시작 창에서 **프로그램 아이콘 표시**를 고르세요. 스피커에 ×가 보이면 음소거를 해제하세요.
3. **▶ 읽기 시작**을 누른 뒤 [연습용 글](docs/practice.md)에서 ‘천천히’를 드래그하세요. ‘천천히 걸었다’부터 들리면 **Esc**로 멈춰 보세요.

![새잎 v2 상단 바. v1 Lite에는 사전 버튼이 없습니다.](docs/images/bar21.png)

| 하고 싶은 일 | 상단 바에서 | Chrome에서 |
| --- | --- | --- |
| 본문 듣기 | **▶ 읽기 시작** 클릭 | ‘천천히’를 드래그하면 ‘천천히 걸었다’부터 이어서 읽습니다. |
| 단어 뜻 찾기 · v2 전용 | **Esc**로 읽기 정지 → 모드 선택 → **사전** 열기 | 단어나 짧은 표현을 드래그하면 검색 결과가 바뀝니다. |
| 평소처럼 글 선택하기 | **Esc**로 읽기 정지 → v2라면 열린 사전 닫기 | 글을 선택해 복사할 수 있습니다. |

사전이 열려 있어도 읽기를 켜면 낭독이 우선합니다. 드래그를 놓쳤다면 글을 선택한 상태에서 **Ctrl + Alt + R**을 누르세요. 첫 재생은 음성 모델을 준비하느라 몇 초 걸릴 수 있습니다.

## 상식 사전

**v2 확장판**에서는 현재 모드 이름을 누르고 **상식 사전 · 13개 분야**를 선택하세요. 사전 창의 분류 목록에서도 열 수 있습니다. 본문 읽기를 멈춘 뒤 Chrome에서 단어를 드래그하면 자동으로 검색합니다. **일반 어휘**는 한영·영한 검색용이고 **상식 사전**에는 개념별 짧은 설명이 있습니다.

![v2 확장판의 상식 사전에서 광년 검색](docs/images/general-full.png)

경제·금융, 국제·사회, 우주·천문, 지구·날씨, 환경·에너지, 생명·과학, 역사·지리, 문화·예술, 언어·문학, 물리·단위, 기술·미디어, 스포츠·생활, 수학·통계를 담았습니다. 분야별 12개 항목이며 한글 발음은 참고용입니다. [분야별 참고 자료](docs/general.md)

**직접 찾아보기**　GDP · 광년 · 훈민정음 · 인상주의 · CO₂ · 진앙

## v1 Lite 사용법

뉴스나 교양 글은 **일반**, 개발 문서는 **컴공**, 영어 지문은 **영어 공부**로 읽어 보세요. 일반 모드는 GDP, DNA, UNESCO 같은 약어의 읽는 법을 지원합니다.

**컴공 모드에서 CPU와 RAM이 섞인 한글 문장을 읽는 모습입니다.** [새잎의 실제 합성 음성과 함께 보기 · MP4](https://github.com/Kfri-cloud/saeip/raw/refs/heads/main/docs/images/lite-reading.mp4)

![v1 Lite에서 읽기 시작을 누르고 CPU를 드래그하면 연두색 표시가 캐시와 RAM을 설명하는 다음 문단으로 이동합니다.](docs/images/lite-reading.gif)

상단 바에서 **컴공**을 선택하고 **▶ 읽기 시작**을 누르세요. 아래 첫 문장의 **CPU**를 드래그하고 놓으면 그 위치부터 읽습니다. **파란색**은 선택한 단어, **연두색**은 지금 읽는 문단입니다. **Esc**로 멈출 수 있습니다.

> CPU는 캐시에서 필요한 데이터를 찾습니다.
>
> 캐시에 없으면 RAM에서 가져올 수 있습니다.
>
> 캐시는 데이터에 접근하는 시간을 줄여 줍니다.

## 사전 사용법

**더블클릭으로 단어 선택 → 선택된 글자 위에서 왼쪽 버튼을 꾹 누르기 → 왼쪽으로 당겨 놓기**

1. **v2 확장판**에서 **Esc**로 읽기를 멈추세요. 상단 바에서 원하는 모드를 고르고 **사전**을 엽니다.
2. Chrome에서 단어를 두 번 클릭하세요. 단어가 파랗게 선택되면 그 위에서 마우스 왼쪽 버튼을 다시 누르세요.
3. 누른 채 왼쪽으로 당겼다가 놓으면 오른쪽 사전에서 뜻을 볼 수 있습니다. **영어 발음 듣기**로 소리도 확인하세요.

영상에서 **①, ②**는 두 번의 클릭을, **주황색**은 왼쪽 버튼을 누른 상태를 나타냅니다. 네 예시 모두 사전 창과 단어를 한 화면에 담았습니다.

### 예시 1 · 영어 공부

**beautiful → 아름다운** · [16초 영상 보기 · MP4](https://github.com/Kfri-cloud/saeip/raw/refs/heads/main/docs/images/dictionary-full-view.mp4)

![영어 공부 모드에서 beautiful 단어를 두 번 클릭한 뒤 왼쪽으로 당겨 아름다운 검색 결과를 확인하는 모습](docs/images/dictionary-full-view.gif)

**직접 연습하기**　What a beautiful day!

### 예시 2 · 컴공 CS

**deadlock → 교착 상태** · [16초 영상 보기 · MP4](https://github.com/Kfri-cloud/saeip/raw/refs/heads/main/docs/images/dictionary-cs.mp4)

![컴공 CS 모드에서 deadlock 단어를 두 번 클릭한 뒤 왼쪽으로 당겨 교착 상태 검색 결과를 확인하는 모습](docs/images/dictionary-cs.gif)

**직접 연습하기**　Two processes are in a deadlock.

### 예시 3 · 머신러닝

**overfitting → 과적합** · [16초 영상 보기 · MP4](https://github.com/Kfri-cloud/saeip/raw/refs/heads/main/docs/images/dictionary-ml.mp4)

![머신러닝 모드에서 overfitting 단어를 두 번 클릭한 뒤 왼쪽으로 당겨 과적합 검색 결과를 확인하는 모습](docs/images/dictionary-ml.gif)

**직접 연습하기**　Early stopping can reduce overfitting.

### 예시 4 · 상식 사전

**inflation → 인플레이션** · [16초 영상 보기 · MP4](https://github.com/Kfri-cloud/saeip/raw/refs/heads/main/docs/images/dictionary-general.mp4)

현재 모드 이름을 누르고 **상식 사전 · 13개 분야**를 여세요. 아래 예문에서 inflation을 더블클릭한 뒤 선택된 단어를 왼쪽으로 당겨 놓으면 경제·금융 분야의 뜻풀이가 뜹니다.

![Chrome에서 inflation을 더블클릭하고 왼쪽으로 당겨 새잎 상식 사전으로 검색하는 모습](docs/images/dictionary-general.gif)

**직접 연습하기**　Inflation affects everyday prices.

## v2 확장판 · 모드별 사전

상단 바에서 **컴공 ▾** 등 현재 모드 이름을 눌러 바꿉니다. 아래 표의 검색어를 이 페이지에서 바로 드래그해 보세요.

| 모드 | 수록 내용 | 검색어 예시 |
| --- | --- | --- |
| 컴공 | 자료구조·알고리즘, 운영체제, 네트워크, DB, 명령어 등 CS 245개 | CPU, BFS, pwd, git status |
| 머신러닝 | 학습 방법·신경망·모델 평가 등 84개와 수학·통계 41개 | CNN, 과적합, 경사 하강법, variance, σ² |
| 영어 공부 | 한영·영한 검색, 일반 어휘 49,849개 항목과 학습 카드 150개 | apple, 사과, take your time |

**머신러닝**에서는 **ML + 수학**이 기본입니다. 예를 들어 **분산**을 선택하면 영어 이름 *variance*, 발음, 뜻, 계산 예시가 보입니다. **영어 발음 듣기**로 소리를 확인하세요.

| 머신러닝 개념 | 수학·통계 |
| --- | --- |
| ![CNN의 원어와 합성곱 신경망 설명](docs/images/cnn21.png) | ![variance의 영어 발음과 분산 계산 예시](docs/images/ml21.png) |

전공 분류에서 검색창을 비우고 **검색**을 누르면 전체 목록이 열립니다. 다른 분야까지 찾으려면 분류를 **전체**로 바꾸세요. 영한 검색은 한국어 표제어의 영어 풀이를 역으로 찾으므로 일부 표현이나 활용형은 나오지 않을 수 있습니다.

<details>
<summary>컴공과 영어 공부 사전 화면 보기</summary>

| 컴공 | 영어 공부 |
| --- | --- |
| ![CPU 뜻과 발음](docs/images/cs21.png) | ![apple의 한국어 뜻](docs/images/apple21.png) |

</details>

## v2 확장판 · 시작 방식과 종료

![프로그램 아이콘 표시와 백그라운드 실행 선택 창](docs/images/boot21.png)

- **프로그램 아이콘 표시**를 고르면 상단 바와 작업 표시줄 아이콘이 나타납니다.
- **백그라운드 실행**을 고르면 Windows 알림 영역에만 남습니다. 숨겨진 아이콘에서 새잎을 클릭하면 상단 바가 열립니다.
- **이 선택 기억하기**를 체크하면 다음 실행부터 바로 적용됩니다. 잎사귀를 우클릭하고 **시작 방식 변경 → 매번 묻기**로 되돌릴 수 있습니다.
- 사용 중 숨기려면 모드 메뉴에서 **백그라운드로 보내기**를 누르세요. 읽기가 멈추고 사전이 닫힙니다. **×**는 앱을 종료합니다.

## 웹페이지와 GitHub README 읽기

읽는 문단에 연두색 배경이 표시됩니다. 문단이 아래로 내려가면 화면 가운데로 오도록 스크롤합니다. 자동 스크롤은 아래로만 이동하므로 앞부분을 다시 들으려면 직접 위로 올린 뒤 드래그하세요.

v2 컴공 모드에서는 링크에 표시된 글을 읽고 단독 웹 주소와 제목 옆 Permalink를 건너뜁니다. 링크 클릭은 브라우저에서 페이지를 이동시킬 수 있으니 일반 텍스트에서 드래그를 시작하세요. [v2.0.0의 스크롤 개선과 테스트](https://github.com/Kfri-cloud/saeip/releases/tag/v2.0.0)

<details>
<summary>문단 강조 예시 보기</summary>

![읽는 문단이 연두색으로 표시된 예시](docs/images/preview.png)

이 예시와 아래 설정 그림은 v1.0.0 화면을 기반으로 만들었습니다.

</details>

## 목소리와 읽기 설정

배속 메뉴에서 **0.75~2배**, 목소리 10종, 자동 스크롤을 설정합니다. 스피커로 새잎의 음량만 조절할 수 있습니다. 영어 공부 모드에서는 구간 반복을 켤 수 있습니다. 이전 버전에서 저장한 모드는 계속 선택하고 발음을 편집할 수 있습니다.

<details>
<summary>배속 · 목소리 · 음량 · 자동 스크롤</summary>

![배속과 음량 설정 방법](docs/images/sound.png)

</details>

[상세 사용법과 문제 해결 보기](docs/guide.md)

## 실행 환경과 제한

- Windows x64와 .NET Framework 4.8을 권장합니다. 앱은 코드 서명되지 않았습니다. 배포 파일의 SHA-256 값은 릴리스에 있습니다.
- 모델은 PC에서 실행됩니다. 읽는 글을 음성 합성 서버로 보내지 않습니다. 설정과 직접 추가한 발음 규칙은 압축을 푼 폴더 안에 저장됩니다.
- Windows 접근성 기능이 제공하는 텍스트와 서식에 따라 읽기, 강조, 스크롤 범위가 달라집니다. 이미지 속 글자, 일부 PDF와 특수 편집기는 지원되지 않을 수 있습니다. 본문 이후 댓글까지 읽을 수 있습니다.
- 업데이트할 때는 기존 앱을 종료하고 새 ZIP을 다른 폴더에 푸세요. 같은 판의 기존 data/settings.txt, data/modes.txt, data/startup.txt(v2 전용) 중 있는 파일만 새 data 폴더로 옮기면 설정을 유지합니다.

## 음성 모델과 사전 이용 조건

새잎의 목소리는 AI 합성 음성입니다. 포함된 [Supertonic 3](https://huggingface.co/Supertone/supertonic-3) 모델은 수정하지 않았습니다. 모델의 사용 및 재배포에는 [BigScience Open RAIL-M 라이선스](MODEL-LICENSE.txt) 전체가 적용되며, 제5조 및 부속서 A의 사용 제한을 준수해야 합니다. 조건에 동의하지 않으면 모델을 사용하지 마세요. 라이선스 원문은 압축 파일의 data/model/LICENSE에도 포함되어 있습니다.

미국 영어 발음 자료는 [CMUdict](https://github.com/cmusphinx/cmudict)를 사용합니다. [구성 요소와 라이선스 안내](NOTICE.txt)를 확인하세요.

v2 일반 어휘는 국립국어원 한국어기초사전 기반 [Literate Korean dictionary](https://literatelanguages.com/korean/dictionary/)를 변환했습니다. 해당 데이터베이스에는 [CC BY-SA 2.0 KR](https://creativecommons.org/licenses/by-sa/2.0/kr/)이 적용됩니다.
