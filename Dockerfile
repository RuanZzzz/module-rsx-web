# 第一阶段：使用 Node 构建前台门户静态资源。
FROM node:22-alpine AS builder

WORKDIR /workspace

# 先复制依赖声明文件，让 npm ci 可以复用 Docker 层缓存。
COPY package.json package-lock.json ./

RUN npm ci

COPY . .

RUN npm run build

# 第二阶段：使用 nginx 承载门户页面，并转发公开 API。
FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=builder /workspace/dist /usr/share/nginx/html

EXPOSE 80
