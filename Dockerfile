# 最新の Node.js LTS (bookworm = Debian 12)
FROM node:lts-bookworm-slim

# Git + 基本ツールのインストール
RUN apt-get update && apt-get install -y \
    git \
    curl \
    vim \
    && rm -rf /var/lib/apt/lists/*

# Wrangler（Cloudflare CLI）をグローバルインストール
RUN npm install -g wrangler

# 作業ディレクトリ
WORKDIR /workspace

# バージョン確認（ビルド時のログ用）
RUN echo "=== Versions ===" \
    && node --version \
    && npm --version \
    && git --version \
    && wrangler --version
