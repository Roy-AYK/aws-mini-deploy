# Deploy ai-document-pipeline-demo to AWS EC2

**不強制開機才算完成計劃**——先讀完、本機 `docker compose` dry-run；有 free-tier 再跟做。

## 0. 本機 dry-run（建議先做）

在 `aws-mini-deploy` 目錄（需能讀取旁邊的 demo）：

```bash
# 從 interview/aws-mini-deploy
docker compose -f docker-compose.ec2.yml up --build -d
curl http://127.0.0.1:8000/api/health
docker compose -f docker-compose.ec2.yml down
```

## 1. 建立 EC2

1. AWS Console → EC2 → Launch instance  
2. AMI：**Amazon Linux 2023**  
3. Instance type：`t3.micro`（或 `t3.small` 若要跑 Ollama——Ollama 較重，MVP **可唔裝 Ollama**，只用 sample／mock 路徑）  
4. Key pair：下載 `.pem`  
5. Security group：  
   - SSH `22` 來源 = **你的 IP**  
   - Custom TCP `8000` 來源 = 你的 IP（或暫時 0.0.0.0/0 僅 demo）  
6. Storage：≥ 20 GiB gp3  

## 2. SSH 並安裝 Docker

```bash
ssh -i your-key.pem ec2-user@EC2_PUBLIC_IP
sudo dnf update -y
sudo dnf install -y docker git
sudo systemctl enable --now docker
sudo usermod -aG docker ec2-user
# 重新登入 SSH 後 docker 先唔使 sudo
```

或執行本 repo 的 [`scripts/ec2-setup.sh`](./scripts/ec2-setup.sh)。

## 3. 放上程式

```bash
git clone https://github.com/Roy-AYK/ai-document-pipeline-demo.git
# 將本 repo 的 docker-compose.ec2.yml / Dockerfile.api 拷到機器
# 或把整個 interview 工作區 scp 上去
```

較簡：把 `interview/ai-document-pipeline-demo` 與 `interview/aws-mini-deploy` 一齊 scp：

```bash
scp -i your-key.pem -r ../ai-document-pipeline-demo ../aws-mini-deploy ec2-user@EC2_PUBLIC_IP:~/
```

## 4. 啟動

```bash
cd ~/aws-mini-deploy
docker compose -f docker-compose.ec2.yml up --build -d
curl http://127.0.0.1:8000/api/health
```

瀏覽器：`http://EC2_PUBLIC_IP:8000/`

## 5. Healthcheck / 停止

```bash
docker compose -f docker-compose.ec2.yml ps
docker compose -f docker-compose.ec2.yml logs -f api
docker compose -f docker-compose.ec2.yml down
```

## 環境變數

見 `.env.example`。最少：

```
DATABASE_URL=postgresql://demo:demo@db:5432/docpipe
```

（compose 內主機名 `db`）

## 安全提醒

- 唔好開 22 給全世界  
- Demo 完停機／terminate，避免帳單  
- 唔放真實僱主 PDF／secrets 上 public SG  
