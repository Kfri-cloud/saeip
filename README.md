<p align="center">
  <a href="https://raw.githubusercontent.com/Kfri-cloud/saeip/main/docs/images/Saeip-logo.png"><img src="docs/images/Saeip-logo.png" width="112" height="112" alt="새잎 로고 · 연두색 잎사귀 속 음성 파형"></a>
</p>

# 새잎 · 웹페이지 TTS 읽기

Chrome에서 읽기 시작할 단어를 드래그하면 새잎이 그 위치부터 소리 내어 읽습니다. 지금 읽는 문단은 연두색으로 표시하고 문장이 화면 가운데 오도록 스크롤합니다.

**[Windows x64 배포판 다운로드](https://github.com/Kfri-cloud/saeip/releases/download/v2.1.0/Saeip-v2.1.0-win-x64.zip)** · [릴리스와 체크섬](https://github.com/Kfri-cloud/saeip/releases/latest)

**[그림으로 보는 상세 사용법](docs/guide.md)** · [Chrome에서 예문으로 연습하기](docs/practice.md) · [로고 원본 PNG](https://raw.githubusercontent.com/Kfri-cloud/saeip/main/docs/images/Saeip-logo.png)

![새잎 읽기 예시. 천천히를 선택하면 그 단어부터 읽고 해당 문단 전체에 연두색이 표시됩니다.](docs/images/preview.png)

*새잎 1.0.0 상단 바 캡처에 예문과 선택 영역을 함께 배치한 사용 예시입니다.*

## v2.1.0 · 드래그 사전과 시작 방식

처음 실행할 때 **프로그램 아이콘 표시**를 선택하면 상단 바가 열립니다. **백그라운드 실행**은 알림 영역에만 표시합니다. 알림 영역의 새잎을 클릭하면 상단 바가 열립니다. 잎사귀를 우클릭하면 다음 시작 방식을 변경할 수 있습니다.

**Esc로 본문 읽기를 멈추고 사전을 연 뒤** Chrome에서 단어나 짧은 표현을 드래그하세요. 사전이 닫혀 있으면 일반 선택으로 동작합니다. 읽기를 켜면 드래그한 위치부터 본문을 읽습니다.

| 모드 | 사전에서 찾아보기 |
| --- | --- |
| 컴공 CS · 245개 | CPU, BFS, pwd, git status, SQL |
| 머신러닝 · 84개 + 수학·통계 · 41개 | CNN, 역전파, 과적합, 분산, variance, σ² |
| 영어 공부 | apple ↔ 사과, 한국어기초사전 기반 49,849개 항목과 학습 카드 150개 |

머신러닝은 **ML + 수학**으로 열립니다. 분류에서 머신러닝 또는 수학·통계만 고를 수도 있습니다. 전공 분류에서 검색창을 비우고 검색하면 목록 전체가 나옵니다. 일반 단어까지 찾으려면 **전체**를 선택하세요. 영어 뜻을 역으로 검색하므로 일부 영어 표현이나 활용형은 나오지 않을 수 있습니다.

![머신러닝 모드에서 분산 검색](docs/images/ml21.png)

## v2.0.0에서 바뀐 점

컴공 모드에서 GitHub README의 링크는 화면에 보이는 문구로 읽습니다. 단독 웹 주소와 제목 옆의 숨은 Permalink 문구를 건너뜁니다. 재생과 자동 스크롤을 분리해 화면 위치를 계산하는 동안에도 음성을 재생합니다.

자동 스크롤은 읽는 방향으로만 내려갑니다. 앞부분을 다시 들으려면 해당 문장을 직접 드래그하세요. [업데이트 방법과 검증 내용](https://github.com/Kfri-cloud/saeip/releases/tag/v2.0.0)

## 처음 사용하기

1. Windows 10 또는 11 x64에서 ZIP 전체를 쓰기 가능한 짧은 경로에 풉니다. 실행 파일과 옆의 폴더들을 함께 두세요.
2. Saeip 폴더 안의 **새잎.exe**를 실행하고 **프로그램 아이콘 표시**를 고릅니다. Python과 음성 모델이 포함되어 있어 별도 계정이나 API 키가 필요 없습니다.
3. 화면 위 **▶ 읽기 시작**을 누르고 Chrome 본문에서 시작할 단어를 몇 글자 드래그합니다. 처음에는 모델을 준비하는 데 시간이 걸릴 수 있습니다.
4. 드래그를 놓쳤다면 글을 선택한 상태에서 **Ctrl + Alt + R**을 누릅니다. **Esc** 또는 **■ 읽기 정지**로 멈춥니다. **×**로 종료합니다.

![읽기 시작을 누르고 단어를 드래그한 다음 Esc로 멈추는 순서](docs/images/start.png)

**직접 해 보기** · [이 글](docs/practice.md)에서 ‘천천히’를 선택하세요. 선택한 부분부터 다음 문단까지 이어서 들을 수 있습니다.

## 상단 바

| 버튼 | 할 수 있는 일 |
| --- | --- |
| 잎사귀 | 드래그로 이동, 우클릭으로 시작 방식 변경 |
| 배속 | 0.75~2배, 목소리 10종, 미리 듣기, 자동 스크롤 설정 |
| 컴공 | 명령어와 전공 용어 발음, 영어 공부 모드 전환, 사용자 발음 규칙 만들기 |
| 영어 공부 | 구간 반복, 미국 영어 발음 검색, 뜻과 예문이 있는 학습 카드 150개 |
| 머신러닝 | 머신러닝과 수학·통계 용어 검색, 기호 읽기 |
| 사전 | 사전 열기와 닫기, 본문 정지 중 드래그 검색 |
| 스피커 | 새잎 음량 조절, 음소거 |

## 설정별 화면 보기

아래 제목을 누르면 실제 메뉴와 입력 예시가 펼쳐집니다.

<details>
<summary>배속 · 목소리 · 음량 · 자동 스크롤</summary>

![배속과 음량 설정 방법](docs/images/sound.png)

</details>

<details>
<summary>영어 공부 · 반복 듣기 · 영어 사전</summary>

![영어 사전에서 apple 검색](docs/images/apple21.png)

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
- 기존 새잎이 실행 중이면 먼저 종료하세요. 이 저장소는 Windows 배포판을 제공합니다.

## 음성 모델 이용 조건

새잎의 목소리는 AI 합성 음성입니다. 포함된 [Supertonic 3](https://huggingface.co/Supertone/supertonic-3) 모델은 수정하지 않았습니다. 모델의 사용 및 재배포에는 [BigScience Open RAIL-M 라이선스](MODEL-LICENSE.txt) 전체가 적용되며, 제5조 및 부속서 A의 사용 제한을 준수해야 합니다. 조건에 동의하지 않으면 모델을 사용하지 마세요. 라이선스 원문은 압축 파일의 data/model/LICENSE에도 포함되어 있습니다.

미국 영어 발음 자료는 [CMUdict](https://github.com/cmusphinx/cmudict)를 사용합니다. [구성 요소와 라이선스 안내](NOTICE.txt)를 확인하세요.

일반 어휘는 국립국어원 한국어기초사전 기반 [Literate Korean dictionary](https://literatelanguages.com/korean/dictionary/)를 변환했습니다. 해당 데이터베이스에는 [CC BY-SA 2.0 KR](https://creativecommons.org/licenses/by-sa/2.0/kr/)이 적용됩니다.
