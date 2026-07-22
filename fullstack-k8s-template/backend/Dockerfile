FROM python:3.12-slim

WORKDIR /code

# Python이 .pyc 파일을 만들지 않게 합니다.
ENV PYTHONDONTWRITEBYTECODE=1

# Python 로그가 버퍼링되지 않고 바로 출력되게 합니다.
ENV PYTHONUNBUFFERED=1

# requirements를 먼저 복사해서 Docker build cache를 활용합니다.
COPY requirements.txt /code/requirements.txt

RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir --upgrade -r /code/requirements.txt

# 애플리케이션 코드를 복사합니다.
COPY app /code/app

EXPOSE 8000

# exec form을 사용합니다.
# FastAPI CLI는 내부적으로 Uvicorn을 사용합니다.
CMD ["fastapi", "run", "app/main.py", "--host", "0.0.0.0", "--port", "8000"]
