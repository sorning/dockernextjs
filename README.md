🔹 初始化步骤（只需一次）

在 ~/Desktop/vscode/SopWebApp 目录下运行以下命令：
# 1. 构建镜像
docker compose build

# 2. 启动容器并进入交互模式
docker compose run --rm sop_web_app bash

进入容器后执行：
# 3. 在容器内初始化 Next.js 项目（目录 app 已挂载到宿主机）
npx create-next-app@latest .

# 回答提示（推荐配置）：
# ✔ Would you like to use TypeScript? … No
# ✔ Would you like to use ESLint? … Yes
# ✔ Would you like to use Tailwind CSS? … Yes
# ✔ Would you like to use `src/` directory? … No
# ✔ Would you like to use App Router? (recommended) … Yes
# ✔ Would you like to customize the default import alias (@/*)? … No

初始化完成后，退出容器：
exit


🔹 初始化步骤（只需一次）
🔹 启动项目
开发模式（热重载）
./dev.sh


生产模式（优化构建）
./prod.sh
