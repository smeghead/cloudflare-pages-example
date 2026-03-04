# Cloudflare Pages Functions 開発環境

https://www.youtube.com/watch?v=3zTJL3M57rE

## 構成

```
.
├── docker-compose.yml      # Docker Compose 設定
├── Dockerfile              # Node.js LTS + Git + Wrangler
├── README.md               # この手順書
└── workspace/              # ← ここで開発する（ホストと同期）
    ├── index.html          # フロントエンド
    └── functions/
        └── api/
            ├── posts.js        # GET /api/posts
            └── posts/
                └── [id].js     # GET /api/posts/:id
```

---

## セットアップ & 起動手順

### 1. コンテナをビルド・起動

```bash
docker compose up -d --build
```

### 2. コンテナに入る

```bash
docker compose exec dev bash
```

### 3. Wrangler で開発サーバーを起動

```bash
# /workspace ディレクトリで実行
npm run dev
```

ブラウザで http://localhost:5173 を開くと動作確認できます。

---

## API エンドポイント

| エンドポイント       | 説明             |
|---------------------|-----------------|
| `GET /api/posts`    | 記事一覧を返す   |
| `GET /api/posts/1`  | ID=1 の記事を返す |

---

## Cloudflare へのデプロイ（任意）

```bash
### # コンテナ内で Cloudflare にログイン
### wrangler login
### 
### # デプロイ
### wrangler pages deploy .
```

---

## コンテナの停止

```bash
docker compose down
```
