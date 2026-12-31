<p align="center">
  <a href="https://raw.githubusercontent.com/Kfri-cloud/saeip/main/docs/images/Saeip-logo.png"><img src="docs/images/Saeip-logo.png" width="112" height="112" alt="새잎 로고 · 연두색 잎사귀 속 음성 파형"></a>
</p>

# 새잎 · 웹페이지 읽기와 드래그 사전

Chrome에서 단어를 드래그하면 **그 위치부터 소리 내어 읽거나, 선택한 단어의 뜻을 보여 줍니다.** 한국어와 영어 음성 합성, 사전 검색 모두 PC에서 실행됩니다.

**[Windows x64용 새잎 v2.1.0 다운로드](https://github.com/Kfri-cloud/saeip/releases/download/v2.1.0/Saeip-v2.1.0-win-x64.zip)** · [릴리스와 체크섬](https://github.com/Kfri-cloud/saeip/releases/latest) · [그림 사용법](docs/guide.md) · [연습용 웹페이지](docs/practice.md)

![새잎 v2.1.0 상단 바. 왼쪽부터 잎사귀, 읽기 시작, 배속, 모드, 음량, 사전, 종료](docs/images/bar21.png)

## 처음 사용하기

1. ZIP **전체**를 풀고 Saeip 폴더의 **새잎.exe**를 실행하세요. Python과 음성 모델이 포함돼 있어 별도 계정이나 API 키가 필요 없습니다.
2. **프로그램 아이콘 표시**를 선택하면 위와 같은 상단 바가 열립니다. 스피커에 ×가 보이면 음소거를 먼저 해제하세요.
3. [연습용 글](docs/practice.md)에서 아래 동작을 해 보세요.

| 하고 싶은 일 | 상단 바에서 | Chrome에서 |
| --- | --- | --- |
| 본문 듣기 | **▶ 읽기 시작** 클릭 | ‘천천히’를 드래그하면 ‘천천히 걸었다’부터 이어서 읽습니다. |
| 단어 뜻 찾기 | **Esc**로 읽기 정지 → 모드 선택 → **사전** 열기 | 단어나 짧은 표현을 드래그하면 검색 결과가 바뀝니다. |
| 평소처럼 글 선택하기 | **Esc**로 읽기 정지 → 사전 닫기 | 글을 선택해 복사할 수 있습니다. |

사전이 열려 있어도 읽기를 켜면 낭독이 우선합니다. 드래그를 놓쳤다면 글을 선택한 상태에서 **Ctrl + Alt + R**을 누르세요. 첫 재생은 음성 모델을 준비하느라 몇 초 걸릴 수 있습니다.

## 모드별 사전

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

## 시작 방식과 종료

![프로그램 아이콘 표시와 백그라운드 실행 선택 창](docs/images/boot21.png)

- **프로그램 아이콘 표시**를 고르면 상단 바와 작업 표시줄 아이콘이 나타납니다.
- **백그라운드 실행**을 고르면 Windows 알림 영역에만 남습니다. 숨겨진 아이콘에서 새잎을 클릭하면 상단 바가 열립니다.
- **이 선택 기억하기**를 체크하면 다음 실행부터 바로 적용됩니다. 잎사귀를 우클릭하고 **시작 방식 변경 → 매번 묻기**로 되돌릴 수 있습니다.
- 사용 중 숨기려면 모드 메뉴에서 **백그라운드로 보내기**를 누르세요. 읽기가 멈추고 사전이 닫힙니다. **×**는 앱을 종료합니다.

## 웹페이지와 GitHub README 읽기

읽는 문단에 연두색 배경이 표시됩니다. 문단이 아래로 내려가면 화면 가운데로 오도록 스크롤합니다. 자동 스크롤은 아래로만 이동하므로 앞부분을 다시 들으려면 직접 위로 올린 뒤 드래그하세요.

컴공 모드에서는 링크에 표시된 글을 읽고 단독 웹 주소와 제목 옆 Permalink를 건너뜁니다. 링크 클릭은 브라우저에서 페이지를 이동시킬 수 있으니 일반 텍스트에서 드래그를 시작하세요. [v2.0.0의 스크롤 개선과 테스트](https://github.com/Kfri-cloud/saeip/releases/tag/v2.0.0)

<details>
<summary>문단 강조 예시 보기</summary>

![읽는 문단이 연두색으로 표시된 예시](docs/images/preview.png)

이 예시와 아래 설정 그림은 v1.0.0 화면을 기반으로 만들었습니다.

</details>

## 목소리와 읽기 설정

배속 메뉴에서 **0.75~2배**, 목소리 10종, 자동 스크롤을 설정합니다. 스피커로 새잎의 음량만 조절할 수 있습니다. 영어 공부 모드에서는 구간 반복을 켤 수 있고 **＋ 새 모드 만들기**로 나만의 발음 규칙도 추가할 수 있습니다.

<details>
<summary>배속 · 목소리 · 음량 · 자동 스크롤</summary>

![배속과 음량 설정 방법](docs/images/sound.png)

</details>

<details>
<summary>새 모드 만들기 · 나만의 발음 등록</summary>

![디자인 모드 발음 규칙 등록 예시](docs/images/custom.png)

</details>

[상세 사용법과 문제 해결 보기](docs/guide.md)

## 실행 환경과 제한

- Windows x64와 .NET Framework 4.8을 권장합니다. 앱은 코드 서명되지 않았습니다. 배포 파일의 SHA-256 값은 릴리스에 있습니다.
- 모델은 PC에서 실행됩니다. 읽는 글을 음성 합성 서버로 보내지 않습니다. 설정과 직접 추가한 발음 규칙은 압축을 푼 폴더 안에 저장됩니다.
- Windows 접근성 기능이 제공하는 텍스트와 서식에 따라 읽기, 강조, 스크롤 범위가 달라집니다. 이미지 속 글자, 일부 PDF와 특수 편집기는 지원되지 않을 수 있습니다. 본문 이후 댓글까지 읽을 수 있습니다.
- 업데이트할 때는 기존 앱을 종료하고 새 ZIP을 다른 폴더에 푸세요. 기존 data/settings.txt, data/modes.txt, data/startup.txt 중 있는 파일만 새 data 폴더로 옮기면 설정을 유지합니다.

## 음성 모델과 사전 이용 조건

새잎의 목소리는 AI 합성 음성입니다. 포함된 [Supertonic 3](https://huggingface.co/Supertone/supertonic-3) 모델은 수정하지 않았습니다. 모델의 사용 및 재배포에는 [BigScience Open RAIL-M 라이선스](MODEL-LICENSE.txt) 전체가 적용되며, 제5조 및 부속서 A의 사용 제한을 준수해야 합니다. 조건에 동의하지 않으면 모델을 사용하지 마세요. 라이선스 원문은 압축 파일의 data/model/LICENSE에도 포함되어 있습니다.

미국 영어 발음 자료는 [CMUdict](https://github.com/cmusphinx/cmudict)를 사용합니다. [구성 요소와 라이선스 안내](NOTICE.txt)를 확인하세요.

일반 어휘는 국립국어원 한국어기초사전 기반 [Literate Korean dictionary](https://literatelanguages.com/korean/dictionary/)를 변환했습니다. 해당 데이터베이스에는 [CC BY-SA 2.0 KR](https://creativecommons.org/licenses/by-sa/2.0/kr/)이 적용됩니다.
