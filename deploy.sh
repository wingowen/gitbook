#!/bin/bash

# Docsify 部署脚本
# 支持 GitHub Pages 和 Gitee Pages

set -e

echo "=========================================="
echo "🚀 Docsify 部署脚本"
echo "=========================================="

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# 配置变量 - 请修改为你的仓库信息
# GitHub 配置
GITHUB_USER="wingowen"  # GitHub 用户名
GITHUB_REPO="gitbook"   # GitHub 仓库名

# Gitee 配置（备用）
GITEE_USER="wingowen"   # Gitee 用户名
GITEE_REPO="gitbook"    # Gitee 仓库名

# 部署目标: github 或 gitee
DEPLOY_TARGET="github"

# 检查 docsify
if ! command -v docsify &> /dev/null; then
    echo -e "${YELLOW}⚠️ docsify-cli 未全局安装，尝试使用 npx...${NC}"
    DOCSIFY_CMD="npx docsify-cli"
else
    DOCSIFY_CMD="docsify"
fi

# 步骤 1: 检查文件结构
echo -e "\n${YELLOW}📦 步骤 1: 检查文件结构...${NC}"
if [ ! -f "index.html" ]; then
    echo -e "${RED}❌ index.html 不存在${NC}"
    exit 1
fi
echo -e "${GREEN}✅ 文件结构检查通过${NC}"

# 步骤 2: 准备部署目录
echo -e "\n${YELLOW}📦 步骤 2: 准备部署...${NC}"

# 创建临时部署目录
DEPLOY_DIR="_deploy"
if [ -d "$DEPLOY_DIR" ]; then
    rm -rf "$DEPLOY_DIR"
fi
mkdir -p "$DEPLOY_DIR"

# 复制所有文件到部署目录（排除 node_modules 和 .git）
echo -e "${YELLOW}复制文件到部署目录...${NC}"
rsync -av --exclude='node_modules' --exclude='.git' --exclude='_deploy' --exclude='package*.json' --exclude='book.json' --exclude='SUMMARY.md' . "$DEPLOY_DIR/"

echo -e "${GREEN}✅ 文件准备完成${NC}"

# 步骤 3: 部署
echo -e "\n${YELLOW}📦 步骤 3: 部署到 $DEPLOY_TARGET...${NC}"
cd "$DEPLOY_DIR"

# 初始化 git 仓库
if [ ! -d ".git" ]; then
    git init
    git config user.name "Docsify Deploy"
    git config user.email "deploy@docsify.local"
fi

# 添加所有文件
git add -A

# 提交更改
git commit -m "Deploy Docsify: $(date '+%Y-%m-%d %H:%M:%S')" || echo "没有变更需要提交"

# 确保当前分支是 main
git branch -M main

# 根据目标部署到不同平台
if [ "$DEPLOY_TARGET" = "github" ]; then
    echo -e "\n${YELLOW}正在推送到 GitHub...${NC}"
    
    # 检查是否有 GITHUB_TOKEN 环境变量
    if [ -n "$GITHUB_TOKEN" ]; then
        git push -f "https://${GITHUB_TOKEN}@github.com/${GITHUB_USER}/${GITHUB_REPO}.git" main:gh-pages
    else
        echo -e "${YELLOW}提示: 首次部署需要输入 GitHub 用户名和密码/令牌${NC}"
        git push -f "https://github.com/${GITHUB_USER}/${GITHUB_REPO}.git" main:gh-pages
    fi
    
    echo -e "${GREEN}✅ 部署成功！${NC}"
    echo -e "\n${GREEN}==========================================${NC}"
    echo -e "${GREEN}🎉 Docsify 已部署到 GitHub:${NC}"
    echo -e "${GREEN}   仓库: https://github.com/${GITHUB_USER}/${GITHUB_REPO}${NC}"
    echo -e "${GREEN}   访问: https://${GITHUB_USER}.github.io/${GITHUB_REPO}/${NC}"
    echo -e "${GREEN}==========================================${NC}"
    
else
    echo -e "\n${YELLOW}正在推送到 Gitee...${NC}"
    
    # 检查是否有 GITEE_TOKEN 环境变量
    if [ -n "$GITEE_TOKEN" ]; then
        git push -f "https://oauth2:${GITEE_TOKEN}@gitee.com/${GITEE_USER}/${GITEE_REPO}.git" main:gh-pages
    else
        echo -e "${YELLOW}提示: 首次部署需要输入 Gitee 用户名和密码${NC}"
        git push -f "https://gitee.com/${GITEE_USER}/${GITEE_REPO}.git" main:gh-pages
    fi
    
    echo -e "${GREEN}✅ 部署成功！${NC}"
    echo -e "\n${GREEN}==========================================${NC}"
    echo -e "${GREEN}🎉 Docsify 已部署到 Gitee:${NC}"
    echo -e "${GREEN}   仓库: https://gitee.com/${GITEE_USER}/${GITEE_REPO}${NC}"
    echo -e "${GREEN}   访问: https://${GITEE_USER}.gitee.io/${GITEE_REPO}/${NC}"
    echo -e "${GREEN}==========================================${NC}"
fi

# 返回原目录
cd ..

# 清理部署目录
rm -rf "$DEPLOY_DIR"

echo -e "\n${YELLOW}📋 后续步骤:${NC}"
if [ "$DEPLOY_TARGET" = "github" ]; then
    echo "1. 登录 GitHub，进入仓库页面"
    echo "2. 点击 'Settings' -> 'Pages'"
    echo "3. 选择部署来源为 'Deploy from a branch'"
    echo "4. 选择 'gh-pages' 分支，点击 'Save'"
    echo "5. 等待几分钟后，即可通过 https://${GITHUB_USER}.github.io/${GITHUB_REPO}/ 访问"
else
    echo "1. 登录 Gitee，进入仓库页面"
    echo "2. 点击 '服务' -> 'Gitee Pages'"
    echo "3. 选择部署来源为 'gh-pages 分支'"
    echo "4. 点击 '启动' 按钮"
fi

echo -e "\n${YELLOW}💡 提示:${NC}"
echo "- 如需自动部署，可设置 GITHUB_TOKEN 或 GITEE_TOKEN 环境变量"
echo "- GitHub Token 在 Settings -> Developer settings -> Personal access tokens 中生成"
