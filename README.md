# Claude Code VoiceMode Setup Guide

Claude Code에서 음성으로 대화하는 VoiceMode를 설정하는 방법을 안내합니다.

## 📖 목차

- [빠른 시작](#빠른-시작)
- [설치 방법](#설치-방법)
- [OpenAI API 키 설정](#openai-api-키-설정)
- [사용 방법](#사용-방법)
- [트러블슈팅](#트러블슈팅)
- [WSL 주의사항](#wsl-주의사항)

## 🚀 빠른 시작

### 1단계: Plugin 설치 (가장 간단한 방법)

```bash
# Plugin 마켓플레이스 추가
claude plugin marketplace add https://github.com/mbailey/claude-plugins

# VoiceMode Plugin 설치
claude plugin install voicemode@mbailey

# OpenAI API 키 설정
echo "OPENAI_API_KEY=sk-proj-xxxxxxxxxxxxxx" >> .env

# 바로 음성 대화 시작!
/voicemode:converse
```

## 📦 설치 방법

### 방법 1: Plugin 방식 (★추천)

```bash
claude plugin marketplace add https://github.com/mbailey/claude-plugins
claude plugin install voicemode@mbailey
```

### 방법 2: MCP 서버 직접 추가

```bash
# UV 설치 (없는 경우)
curl -LsSf https://astral.sh/uv/install.sh | sh

# VoiceMode 설치
uvx voice-mode-install --yes

# Claude Code에 MCP 서버 추가
claude mcp add --scope user voicemode -- uvx --refresh voice-mode

# 설치 확인
claude mcp list | grep voicemode
```

## 🔑 OpenAI API 키 설정

### 방법 1: .env 파일 (프로젝트별, 추천)

```bash
# .env 파일 생성
echo "OPENAI_API_KEY=sk-proj-xxxxxxxxxxxxxx" > .env
```

### 방법 2: Shell 설정 파일 (전역)

```bash
# ~/.bashrc 또는 ~/.zshrc에 추가
echo 'export OPENAI_API_KEY=sk-proj-xxxxxxxxxxxxxx' >> ~/.bashrc
source ~/.bashrc
```

### API 키 발급 방법

1. https://platform.openai.com/api-keys 접속
2. "Create new secret key" 클릭
3. 키 이름 입력 (예: Claude Code VoiceMode)
4. 생성된 키 복사 (`sk-proj-`로 시작)

## 💰 이용 요금

OpenAI 클라우드를 사용할 경우 비용:

| 서비스 | 가격 | 예시 |
|--------|------|------|
| Whisper API (STT) | $0.006 / 분 | 1시간 = $0.36 (약 500원) |
| TTS API (TTS) | $15.0 / 1M 문자 | 1만 문자 = $0.15 (약 200원) |

**월간 예상 비용:**
- 가벼운 사용 (하루 30분): 월 $1 ~ $2
- 적극적 사용 (하루 2시간): 월 $5 ~ $10
- 파워 유저 (하루 4시간): 월 $10 ~ $20

## 🎯 사용 방법

### 기본 사용법

```bash
/voicemode:converse
```

### 백엔드 확인

```bash
# 로컬 서비스 상태 확인
voicemode whisper status
voicemode kokoro status

# 로컬 서비스가 실행 중이면 로컬 사용
# 로컬 서비스가 중지되어 있으면 OpenAI 클라우드 사용
```

### 고급 옵션

```bash
# 특정 음성으로 메시지 전송
/voicemode:converse message="안녕하세요" voice="nova" speed="1.2"
```

## 🖥️ 로컬 서비스 설치 (선택사항)

개인정보 보호가 중요하거나 오프라인 사용이 필요한 경우:

```bash
# Whisper (음성 인식)
voicemode whisper install
voicemode whisper start

# Kokoro (음성 합성)
voicemode kokoro install
voicemode kokoro start
```

## ⚠️ WSL 주의사항

**WSL(Windows Subsystem for Linux) 환경에서는 블루투스 이어폰을 사용할 수 없습니다.**

### 해결 방법

1. **유선 마이크 사용**: USB 마이크 또는 PC 내장 마이크 사용
2. **Windows 네이티브 환경 사용**: Windows에서 직접 Claude Code 실행
3. **WSL2 PulseAudio 연결**: 고급 사용자를 위한 설정

## 🔧 트러블슈팅

### 문제 1: 음성 대화가 안 될 때

```bash
# MCP 설정 확인
/mcp

# API 키 확인
echo $OPENAI_API_KEY

# voicemode 서버 상태 확인
claude mcp list | grep voicemode
```

### 문제 2: 음성 인식이 안 될 때

```bash
# FFmpeg 설치 확인
which ffmpeg

# 오디오 장치 확인
voicemode diag devices

# 마이크 권한 확인
# 시스템 설정에서 마이크 권한 허용
```

### 문제 3: 로컬 서비스 오류

```bash
# 서비스 로그 확인
voicemode whisper logs --tail 50
voicemode kokoro logs --tail 50

# 서비스 재시작
voicemode whisper restart
voicemode kokoro restart
```

## 📚 참고 자료

- [VoiceMode GitHub](https://github.com/mbailey/voicemode)
- [Claude Code Documentation](https://claude.ai/code)
- [OpenAI API Pricing](https://openai.com/pricing)

## 📝 라이선스

MIT License

## 🤝 기여

이 프로젝트에 기여하고 싶으시다면 Pull Request를 보내주세요!

---

**Made with ❤️ for Claude Code users**
