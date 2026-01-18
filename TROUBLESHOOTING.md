# VoiceMode 트러블슈팅 가이드

## 문제: 음성 대화가 안 될 때

### 해결 방법

1. **MCP 설정 확인**
   ```bash
   /mcp
   ```
   voicemode 서버가 "Connected" 상태인지 확인하세요.

2. **OpenAI API 키 확인**
   ```bash
   echo $OPENAI_API_KEY
   ```
   API 키가 `sk-proj-`로 시작하는지 확인하세요.

3. **.env 파일 확인**
   ```bash
   cat .env | grep OPENAI_API_KEY
   ```

## 문제: "OPENAI_API_KEY not found" 오류

### 해결 방법

```bash
# 프로젝트별 .env 파일
echo "OPENAI_API_KEY=sk-proj-xxxxxxxxxxxxxx" > .env

# 또는 전역 설정
echo 'export OPENAI_API_KEY=sk-proj-xxxxxxxxxxxxxx' >> ~/.bashrc
source ~/.bashrc
```

## 문제: 음성 인식이 안 될 때

### 해결 방법

1. **FFmpeg 설치 확인**
   ```bash
   which ffmpeg
   ```
   
   설치되어 있지 않으면:
   ```bash
   # Ubuntu/Debian
   sudo apt update && sudo apt install ffmpeg
   
   # macOS
   brew install ffmpeg
   ```

2. **오디오 장치 확인**
   ```bash
   voicemode diag devices
   ```

3. **마이크 권한 확인**
   - 시스템 설정에서 마이크 권한을 허용하세요
   - 다른 앱에서 마이크가 사용 중인지 확인하세요

## 문제: 로컬 서비스가 작동하지 않을 때

### 해결 방법

```bash
# 서비스 로그 확인
voicemode whisper logs --tail 50
voicemode kokoro logs --tail 50

# 서비스 재시작
voicemode whisper restart
voicemode kokoro restart

# 서비스 상태 확인
voicemode whisper status
voicemode kokoro status
```

## 문제: WSL에서 블루투스 이어폰이 작동하지 않음

### 원인
WSL은 블루투스 오디오 장치를 직접 지원하지 않습니다.

### 해결 방법

1. **유선 마이크 사용** (권장)
   - USB 마이크 또는 PC 내장 마이크 사용

2. **Windows 네이티브 환경 사용**
   - Windows에서 직접 Claude Code 실행

3. **WSL2 PulseAudio 연결** (고급)
   - Windows와 WSL2 사이의 오디오 연결 설정

## 문제: 음성 응답이 너무 느림

### 해결 방법

1. **OpenAI 클라우드 사용** (더 빠름)
   ```bash
   voicemode whisper stop
   voicemode kokoro stop
   ```

2. **음성 속도 조절**
   ```bash
   /voicemode:converse speed="1.5"
   ```

## 문제: 비용이 너무 많이 발생함

### 해결 방법

1. **로컬 서비스 사용** (무료)
   ```bash
   voicemode whisper start
   voicemode kokoro start
   ```

2. **사用量 모니터링**
   - OpenAI 대시보드에서 사용량 확인: https://platform.openai.com/usage

3. **하이브리드 사용**
   - 로컬 서비스를 실행하면 자동으로 로컬을 사용합니다
   - 로컬 서비스가 중지되면 OpenAI 클라우드를 사용합니다

## 추가 도움이 필요하신가요?

- [VoiceMode GitHub Issues](https://github.com/mbailey/voicemode/issues)
- [Claude Code Documentation](https://claude.ai/code)
