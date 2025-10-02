# 📚 Bookstore Frontend

Frontend của ứng dụng bán sách online được phát triển bằng HTML, CSS và JavaScript thuần.

## 🚀 Demo

- **Live Demo:** [https://YOUR_USERNAME.github.io/bookstore-frontend](https://YOUR_USERNAME.github.io/bookstore-frontend)
- **Backend API:** [Repository Backend](https://github.com/YOUR_USERNAME/bookstore-backend)

## ✨ Tính năng chính

- 🏠 **Trang chủ**: Slideshow sản phẩm, sách nổi bật
- 📚 **Quản lý sách**: Danh sách sách theo danh mục, tìm kiếm
- 👤 **Quản lý tác giả**: Xem thông tin tác giả và sách của họ
- 🛒 **Giỏ hàng**: Thêm, xóa, cập nhật số lượng sản phẩm
- 👨‍💼 **Xác thực**: Đăng nhập, đăng ký người dùng
- 📋 **Đơn hàng**: Xem lịch sử đơn hàng, trạng thái
- 💰 **Khuyến mãi**: Các chương trình giảm giá, khuyến mãi
- 🔍 **Tìm kiếm**: Tìm kiếm sản phẩm theo tên, tác giả

## 🛠️ Công nghệ sử dụng

- **Frontend**: HTML5, CSS3, JavaScript (ES6+)
- **Styling**: Custom CSS + Font Awesome Icons
- **Deployment**: GitHub Pages
- **API**: RESTful API (Node.js + Express + MongoDB)

## 📁 Cấu trúc dự án

```
bookstore-frontend/
├── index.html              # Trang chủ
├── author.html             # Trang tác giả
├── book.html               # Trang danh sách sách
├── cart.html               # Giỏ hàng
├── login.html              # Đăng nhập
├── register.html           # Đăng ký
├── product_detail.html     # Chi tiết sản phẩm
├── profile.html            # Thông tin cá nhân
├── orders.html             # Lịch sử đơn hàng
├── config.js               # Cấu hình API endpoints
├── package.json            # Thông tin dự án
├── .gitignore              # Git ignore rules
├── README.md               # Tài liệu dự án
│
├── components/
│   └── header.html         # Header component
│
├── js/                     # JavaScript files
│   ├── index.js            # Logic trang chủ
│   ├── author.js           # Logic tác giả
│   ├── book.js             # Logic sách
│   ├── cart.js             # Logic giỏ hàng
│   ├── login.js            # Logic đăng nhập
│   ├── register.js         # Logic đăng ký
│   ├── product_detail.js   # Logic chi tiết sản phẩm
│   ├── profile.js          # Logic thông tin cá nhân
│   ├── orders.js           # Logic đơn hàng
│   ├── header.js           # Logic header
│   └── loadHeader.js       # Load header component
│
├── styles/                 # CSS files
│   ├── index.css           # Style trang chủ
│   ├── header.css          # Style header
│   ├── book.css            # Style sách
│   ├── cart.css            # Style giỏ hàng
│   ├── login.css           # Style đăng nhập
│   ├── register.css        # Style đăng ký
│   └── ...                 # Các file CSS khác
│
└── img/                    # Hình ảnh
    ├── product/            # Ảnh sản phẩm
    ├── author/             # Ảnh tác giả
    ├── logo.png            # Logo
    └── ...                 # Các ảnh khác
```

## 🔧 Cài đặt và phát triển

### 1. Clone repository
```bash
git clone https://github.com/YOUR_USERNAME/bookstore-frontend.git
cd bookstore-frontend
```

### 2. Cài đặt dependencies (tùy chọn)
```bash
npm install
```

### 3. Chạy development server
```bash
# Sử dụng live-server (sau khi npm install)
npm start

# Hoặc sử dụng VS Code Live Server extension
# Right-click index.html → Open with Live Server
```

### 4. Mở trình duyệt
Truy cập: `http://localhost:3000` hoặc `http://127.0.0.1:5500`

## 🌐 Deploy lên GitHub Pages

### Cách 1: Tự động qua GitHub Actions (Khuyến nghị)

1. **Push code lên GitHub**:
```bash
git add .
git commit -m "Initial commit"
git push origin main
```

2. **Kích hoạt GitHub Pages**:
   - Vào repository → **Settings**
   - Scroll xuống **Pages**
   - **Source**: Deploy from a branch
   - **Branch**: main / (root)
   - **Save**

3. **Đợi deploy** (2-5 phút)
   - URL sẽ là: `https://YOUR_USERNAME.github.io/bookstore-frontend`

### Cách 2: Sử dụng gh-pages (Thủ công)

```bash
# Cài đặt gh-pages
npm install -g gh-pages

# Deploy
npm run deploy
```

## ⚙️ Cấu hình API

### Environment Detection
File `config.js` tự động phát hiện môi trường:

```javascript
// Development (localhost)
API_BASE_URL: 'http://localhost:5000/api'

// Production (deployed)  
API_BASE_URL: 'https://your-backend.herokuapp.com/api'
```

### Thay đổi Backend URL

**Sau khi deploy backend**, cập nhật file `config.js`:

```javascript
production: {
  API_BASE_URL: 'https://your-new-backend-url.com/api',
  IS_PRODUCTION: true
}
```

### API Endpoints chính

- **Products**: `/api/product`
- **Authors**: `/api/author` 
- **Cart**: `/api/client/cart`
- **Auth**: `/api/auth/login`, `/api/auth/register`
- **Orders**: `/api/client/orders`
- **Promotions**: `/api/khuyenmai`

## 📝 Hướng dẫn sử dụng

### Cho Developer

1. **Thêm tính năng mới**:
   - Tạo file HTML trong root
   - Thêm CSS vào thư mục `styles/`
   - Thêm JS vào thư mục `js/`
   - Sử dụng `getApiUrl()` cho API calls

2. **Styling**:
   - Sử dụng CSS custom + Font Awesome
   - Responsive design cho mobile/tablet
   - Theme màu consistent

3. **API Integration**:
   ```javascript
   // Sử dụng helper function
   const response = await fetch(getApiUrl('/product'));
   
   // Thay vì hardcode
   const response = await fetch('http://localhost:5000/api/product');
   ```

### Cho End User

1. **Duyệt sách**: Trang chủ → Danh mục sách
2. **Tìm kiếm**: Sử dụng search bar
3. **Mua hàng**: Thêm vào giỏ → Checkout
4. **Tài khoản**: Đăng ký/Đăng nhập → Quản lý profile

## 🤝 Đóng góp

1. **Fork** repository
2. **Tạo branch** cho tính năng mới:
   ```bash
   git checkout -b feature/amazing-feature
   ```
3. **Commit** thay đổi:
   ```bash
   git commit -m 'Add some amazing feature'
   ```
4. **Push** lên branch:
   ```bash
   git push origin feature/amazing-feature
   ```
5. **Tạo Pull Request**

## 📞 Liên hệ & Hỗ trợ

- **Issues**: [GitHub Issues](https://github.com/YOUR_USERNAME/bookstore-frontend/issues)
- **Email**: your.email@example.com
- **Documentation**: [Wiki](https://github.com/YOUR_USERNAME/bookstore-frontend/wiki)

## 📄 License

Distributed under the **MIT License**. See `LICENSE` for more information.

---

### 🚀 Roadmap tương lai

- [ ] Progressive Web App (PWA) support
- [ ] Dark/Light theme toggle  
- [ ] Real-time notifications
- [ ] Advanced search filters
- [ ] Wishlist functionality
- [ ] Review & Rating system
- [ ] Multi-language support

---

⭐ **Nếu project hữu ích, hãy cho một star nhé!** ⭐