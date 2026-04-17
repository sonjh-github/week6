# 1. 리눅스 환경(Ubuntu) 이미지 사용
FROM ubuntu:latest

# 2. 필수 패키지(gcc, make) 설치
RUN apt-get update && apt-get install -y \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# 3. 작업 디렉토리 설정
WORKDIR /usr/src/app

# 4. 컴파일 및 실행 명령어 (파일명을 cafeThread.c라고 가정)
CMD gcc -o cafeThread cafeThread.c -lpthread && ./cafeThread