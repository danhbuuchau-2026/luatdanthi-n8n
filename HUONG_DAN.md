# Tự host n8n MIỄN PHÍ — thay thế n8n.cloud $32/tháng

## 3 lựa chọn (đều miễn phí)

| Option | Ưu điểm | Nhược điểm |
|--------|---------|-----------|
| **Fly.io** ⭐ | Cloud 24/7, webhook luôn hoạt động | Cần cài flyctl CLI |
| **Máy tính cá nhân** | Đơn giản nhất | Phải mở máy 24/7 |
| **Railway.app** | Click chuột, không cần CLI | Hết $5 credit sau ~3 tháng |

---

## OPTION 1 — Fly.io (Khuyến nghị ⭐)

### Bước 1: Tạo tài khoản Fly.io
→ https://fly.io (đăng ký bằng GitHub, không cần credit card)

### Bước 2: Cài flyctl trên Windows
```powershell
# Mở PowerShell (Admin) → chạy:
iwr https://fly.io/install.ps1 -useb | iex
```

### Bước 3: Đăng nhập
```powershell
fly auth login
```

### Bước 4: Tạo app (chạy 1 lần duy nhất)
```powershell
cd đường-dẫn-tới-n8n-luatdanthi

# Tạo app
fly apps create luatdanthi-n8n

# Tạo volume lưu dữ liệu
fly volumes create n8n_data --size 1 --region sin

# Set password (thay YOUR_PASSWORD)
fly secrets set N8N_BASIC_AUTH_PASSWORD=YOUR_PASSWORD
```

### Bước 5: Deploy
```powershell
fly deploy
```

### Bước 6: Truy cập n8n
→ https://luatdanthi-n8n.fly.dev
→ Login: admin / YOUR_PASSWORD

### Bước 7: Import workflows
1. Vào n8n → Settings → Import workflow
2. Import file `workflows/MASTER-v3.json`
3. Import file `workflows/IMAGE-FACTORY.json`
4. Cập nhật credentials (Telegram, Google Sheets, Facebook...)
5. Publish cả 2 workflows

### Bước 8: Cập nhật Webhook URL trong n8n
Settings → n8n URL → Điền: `https://luatdanthi-n8n.fly.dev`

---

## OPTION 2 — Máy tính cá nhân (Windows + Docker)

### Bước 1: Cài Docker Desktop
→ https://www.docker.com/products/docker-desktop/ (miễn phí)

### Bước 2: Chạy n8n
```powershell
# Mở PowerShell tại thư mục n8n-luatdanthi
docker-compose up -d
```
→ Truy cập: http://localhost:5678
→ Login: admin / luatdanthi2024

### Bước 3: Tạo URL công khai (để Telegram webhook hoạt động)
Dùng **Cloudflare Tunnel** (miễn phí):

1. Tải cloudflared: https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/downloads/
2. Chạy:
```powershell
cloudflared tunnel --url http://localhost:5678
```
3. Sẽ được URL dạng: `https://abc-xyz.trycloudflare.com`
4. Copy URL đó → vào n8n Settings → n8n URL → điền URL cloudflare

### Lưu ý
- Máy tính phải **luôn bật** để n8n chạy
- Mỗi lần khởi động lại cloudflared, URL sẽ thay đổi → cần cập nhật lại trong n8n

---

## OPTION 3 — Railway.app (Click chuột, không cần CLI)

1. Vào https://railway.app → Login bằng GitHub
2. New Project → Deploy from GitHub repo → chọn repo `luatdanthi-n8n`
3. Add service → Docker image: `n8nio/n8n`
4. Variables → thêm:
   ```
   N8N_BASIC_AUTH_ACTIVE=true
   N8N_BASIC_AUTH_USER=admin
   N8N_BASIC_AUTH_PASSWORD=luatdanthi2024
   GENERIC_TIMEZONE=Asia/Ho_Chi_Minh
   ```
5. Deploy → Lấy URL công khai
6. Import workflows

**Chi phí ước tính**: ~$0.50-1.50/tháng (Railway cho $5 credit miễn phí)

---

## Sau khi n8n chạy: Import và cấu hình

### Cập nhật Credentials trong n8n mới:
- **Telegram account** → điền token bot MASTER
- **Telegram account 2** → điền token bot IMAGE-FACTORY
- **Google Sheets OAuth2** → re-authorize
- **Header Auth** (Anthropic) → điền API key

### Cập nhật Variables (Settings → Variables):
```
FB_PAGE_ID          = your_page_id
FB_ACCESS_TOKEN     = your_token
SERPAPI_KEY         = your_key
SPREADSHEET_ID      = your_sheet_id
CF_ACCOUNT_ID       = your_cf_id
CF_API_TOKEN        = your_cf_token
```

---

## Push lên GitHub

```powershell
# Mở PowerShell tại thư mục n8n-luatdanthi
git init
git branch -M main
git add .
git commit -m "Luật Danh Thị n8n workflows"

# Tạo repo tại github.com/new → tên: luatdanthi-n8n (private)
git remote add origin https://github.com/YOUR_USERNAME/luatdanthi-n8n.git
git push -u origin main
```
