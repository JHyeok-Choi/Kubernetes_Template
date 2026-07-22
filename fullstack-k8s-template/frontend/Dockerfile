# 1단계: React 앱 빌드
FROM node:22-alpine AS build

WORKDIR /app

# Vite 환경변수는 build 시점에 정적 파일로 들어갑니다.
# 민감정보를 넣으면 안 됩니다.
ARG VITE_API_BASE_URL=http://api.lab
ENV VITE_API_BASE_URL=

# package.json과 package-lock.json을 먼저 복사합니다.
# 이렇게 하면 의존성이 바뀌지 않았을 때 Docker build cache를 활용할 수 있습니다.
COPY package*.json ./

RUN npm ci

# 나머지 소스코드를 복사합니다.
COPY . .

# Vite production build를 실행합니다.
RUN npm run build


# 2단계: nginx로 정적 파일 서빙
FROM nginx:stable-alpine

# 기본 nginx 설정을 제거하고, 우리가 작성한 설정을 넣습니다.
COPY nginx.conf /etc/nginx/conf.d/default.conf

# React build 결과물을 nginx 정적 파일 경로로 복사합니다.
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
