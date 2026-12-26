# aws-mini-deploy

> **已合併：** 呢個 repo 已併入 [Roy-AYK/document-ai-platform](https://github.com/Roy-AYK/document-ai-platform)。EC2／Compose 步驟而家喺新 repo 的 `deploy/`。

把 [`ai-document-pipeline-demo`](../ai-document-pipeline-demo) 部署到 **AWS EC2**（Docker Compose：API + Postgres）的文件與腳本。

- 架構：[`ARCHITECTURE.md`](./ARCHITECTURE.md)  
- 步驟：[`DEPLOY.md`](./DEPLOY.md)  
- 實例初始化：[`scripts/ec2-setup.sh`](./scripts/ec2-setup.sh)

## 本機 dry-run

在 `interview/aws-mini-deploy`：

```bash
docker compose -f docker-compose.ec2.yml up --build -d
curl http://127.0.0.1:8000/api/health
docker compose -f docker-compose.ec2.yml down
```

Build context 係上一層 `interview/`（見 `Dockerfile.api`）。

## GitHub

推成獨立 repo 時，可把 `Dockerfile.api` 改成以 `ai-document-pipeline-demo` 子模組／同 repo 路徑為 context；本工作區假設兩個資料夾相鄰。

## 面試一句

> I containerized the document pipeline and documented an EC2 + security group + Docker Compose deploy so I can draw the infra: client to SG to API to Postgres on the instance.
