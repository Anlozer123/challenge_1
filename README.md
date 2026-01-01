# 🚩 Challenge 1: Decentralized Staking App

Đây là dự án **Decentralized Staking** (Góp vốn phi tập trung), thuộc thử thách số 1 của SpeedRunEthereum, được xây dựng dựa trên nền tảng **Scaffold-ETH 2**.

Mục tiêu của dự án là xây dựng một dApp cho phép người dùng góp ETH vào một quỹ chung:
- Nếu quỹ đạt đủ mục tiêu (Threshold) và thời gian chưa hết -> Tiền được chuyển sang hợp đồng ngoài (Execute).
- Nếu không đạt mục tiêu hoặc hết giờ -> Người dùng có thể rút lại tiền (Withdraw).

---

## 🛠 Yêu cầu cài đặt

Trước khi bắt đầu, hãy đảm bảo máy tính của bạn đã cài đặt:
- [Node.js](https://nodejs.org/en/download/) (Phiên bản >= 18.17.0)
- [Yarn](https://classic.yarnpkg.com/en/docs/install) (Khuyến nghị dùng Yarn thay vì Npm)
- [Git](https://git-scm.com/downloads)

---

## Bước 1: Cài đặt dự án

1. Clone dự án về máy tính của bạn:
   ```bash
   git clone [https://github.com/USERNAME_CUA_BAN/challenge-1-decentralized-staking.git](https://github.com/USERNAME_CUA_BAN/challenge-1-decentralized-staking.git)
   cd challenge-1-decentralized-staking
Cài đặt các thư viện cần thiết:
  ```bash
  yarn install
```
## Bước 2: Cấu hình Biến môi trường (Quan trọng)
Dự án cần kết nối với mạng Blockchain thông qua Alchemy (hoặc Infura). Bạn cần cấu hình key tại 2 nơi:

1. Cấu hình cho Hardhat (Backend):

Di chuyển vào thư mục hardhat:
  ```bash
cd packages/hardhat
```
Copy file mẫu để tạo file cấu hình:
  ```bash
cp .env.example .env
```
Mở file .env vừa tạo và điền Alchemy API Key của bạn vào dòng ALCHEMY_API_KEY.

2. Cấu hình cho NextJS (Frontend):

Di chuyển sang thư mục nextjs:
  ```bash
cd ../nextjs
```
Copy file mẫu:
```bash
cp .env.example .env.local
```
Mở file .env.local, điền Alchemy API Key vào dòng NEXT_PUBLIC_ALCHEMY_API_KEY.

### Bước 3: Chạy trên mạng Local (Máy cá nhân)
Sử dụng môi trường này để phát triển và kiểm thử nhanh mà không tốn phí gas thật. Bạn cần mở 3 cửa sổ Terminal riêng biệt:

Terminal 1: Khởi chạy mạng blockchain ảo
```bash
yarn chain
```
Terminal 2: Deploy Smart Contract lên mạng ảo
```bash
yarn deploy
```
Terminal 3: Chạy giao diện Web (Frontend)
```bash
yarn start
```
Sau đó truy cập trình duyệt tại: http://localhost:3000

### Bước 4: Deploy lên mạng Sepolia (Public Testnet)
Để ứng dụng chạy được trên mạng internet công cộng (Sepolia).

1. Tạo ví Deployer & Nạp tiền
```bash
# Tạo ví mới
yarn generate
```
Sau đó, dùng lệnh yarn account để lấy địa chỉ ví. Bạn cần nạp một ít Sepolia ETH vào địa chỉ này (dùng các vòi Faucet như Alchemy hoặc Infura).

2. Deploy Contract Khi ví đã có tiền, chạy lệnh:
```bash
yarn deploy --network sepolia
(Nếu bị lỗi hoặc muốn deploy lại từ đầu, thêm cờ --reset vào cuối lệnh)
```
3. Xác thực Code (Verify) Giúp code hiển thị công khai trên Etherscan (có dấu tích xanh ✅):
```bash
yarn verify --network sepolia
```
### Bước 5: Deploy Frontend lên Vercel
Để đưa trang web của bạn online cho mọi người cùng truy cập.

1. Upload code lên Vercel Tại thư mục gốc, chạy lệnh:
```bash
yarn vercel --prod
```
2. Cấu hình trên Vercel Dashboard (Rất quan trọng) Vì lý do bảo mật, file .env.local không được upload lên. Bạn phải cấu hình thủ công trên web Vercel nếu không trang web sẽ bị lỗi loading.

Vào Dashboard dự án trên Vercel -> Tab Settings.

Chọn mục Environment Variables (cột bên trái).

Thêm biến mới:

Key: NEXT_PUBLIC_ALCHEMY_API_KEY

Value: [Dán API Key Alchemy của bạn vào đây]

Nhấn Save.

3. Cập nhật lại trang web Sau khi thêm key, chạy lệnh sau tại terminal để Vercel nhận cấu hình mới:
```bash
yarn vercel --prod --force
```

