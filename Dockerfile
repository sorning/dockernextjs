# ==============================
# 使用 Ubuntu 24.04 LTS 作为基础镜像
# ==============================
FROM ubuntu:24.04

# 避免交互式安装卡住
ENV DEBIAN_FRONTEND=noninteractive

# 安装必要工具（curl、git、build-essential）
RUN apt-get update && \
    apt-get install -y curl git build-essential && \
    rm -rf /var/lib/apt/lists/*

# 安装 Node.js 最新 LTS（20.x）
RUN curl -fsSL https://deb.nodesource.com/setup_lts.x | bash - && \
    apt-get install -y nodejs && \
    npm install -g npm

# 设置容器内工作目录
WORKDIR /myapp

# 暴露 Next.js 默认端口
EXPOSE 3000

# 默认命令为 bash，开发/生产模式由 docker-compose 控制
CMD ["/bin/bash"]
