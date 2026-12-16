# Architecture — aws-mini-deploy

部署目標：本機旁的 [`ai-document-pipeline-demo`](../ai-document-pipeline-demo)（HITL 文件管線）。

## 目標 infra（面試可畫）

```mermaid
flowchart LR
  User[Browser] --> SG[SecurityGroup_8000]
  SG --> EC2[EC2_AmazonLinux]
  EC2 --> Docker[Docker_Compose]
  Docker --> API[FastAPI_8000]
  Docker --> PG[(Postgres_container)]
  API --> PG
  API --> Disk[EBS_volume_uploads]
```

| 元件 | 用途 |
|------|------|
| **EC2** | 跑 Docker；t3.micro／t3.small 作 demo |
| **Security Group** | 入站：22（你 IP）、8000（HTTP API／UI） |
| **Docker Compose** | `api` + `db`（Postgres） |
| **EBS** | 持久化 Postgres volume + uploads |
| **IAM（最小）** | 實例角色可後加 S3 讀 sample；MVP 不用 |

## 與本機差異

- 本機：Postgres 在 `docker compose`，API 在宿主 `uvicorn`  
- EC2：兩者都在 compose 網絡內；對外只暴露 8000  

## 面試口述

> Client hits the security group on port 8000, lands on EC2 running Docker Compose: FastAPI plus Postgres. Uploads and DB live on the instance volume. I can tighten SG to my IP, add an ALB later, and optionally put samples on S3.
