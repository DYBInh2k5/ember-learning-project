# Changelog

Tất cả các thay đổi quan trọng của dự án sẽ được ghi lại ở đây.

## [1.0.0] - 2026-01-16

### 🎉 Phiên bản đầu tiên

#### ✨ Tính năng

**Core Todo Features:**
- ✅ Thêm todo mới với priority levels
- ✅ Đánh dấu hoàn thành/chưa hoàn thành
- ✅ Chỉnh sửa todo (double-click hoặc edit button)
- ✅ Xóa todo
- ✅ Lưu trữ tự động vào LocalStorage

**Filter & Organization:**
- ✅ Filter: All / Active / Completed
- ✅ Priority levels: High (🔴) / Medium (🟡) / Low (🟢)
- ✅ Color-coded priority borders

**Statistics:**
- ✅ Tổng số todos
- ✅ Số todos đang làm
- ✅ Số todos đã hoàn thành

**Bulk Actions:**
- ✅ Xóa tất cả todos đã hoàn thành
- ✅ Xóa tất cả todos (với confirmation)

**Demo Components:**
- ✅ Counter component (demo @tracked và @action)
- ✅ About page với thông tin EmberJS
- ✅ Navigation bar

#### 🎨 UI/UX

- ✅ Beautiful gradient background
- ✅ Smooth animations và transitions
- ✅ Responsive design
- ✅ Color-coded priorities
- ✅ Hover effects
- ✅ Empty states với helpful messages
- ✅ Tips và hints cho người dùng

#### 🏗️ Architecture

**Components:**
- `todo-list.gjs` - Main todo list component
- `counter.gjs` - Counter demo component
- `about-page.gjs` - About page component
- `nav-bar.gjs` - Navigation component

**Services:**
- `todo-storage.js` - LocalStorage service

**Styles:**
- `app.css` - Complete styling với animations

#### 📚 Documentation

- `README.md` - Tổng quan dự án
- `HUONG-DAN.md` - Hướng dẫn cơ bản EmberJS
- `BAI-HOC-EMBERJS.md` - Giải thích chi tiết code
- `TINH-NANG-MOI.md` - Tài liệu tính năng nâng cao
- `FIX-LOI-SYMLINK.md` - Hướng dẫn fix lỗi Windows
- `CONTRIBUTING.md` - Hướng dẫn đóng góp
- `LICENSE` - MIT License

#### 🛠️ Tech Stack

- EmberJS 6.9.1
- Vite (build tool)
- Ember Data
- QUnit (testing)
- ESLint + Prettier

#### 🎓 Learning Concepts

Dự án demo các khái niệm EmberJS:
- ✅ Components và .gjs format
- ✅ Tracked properties (@tracked)
- ✅ Actions (@action)
- ✅ Services (@service)
- ✅ Computed properties (get)
- ✅ Template syntax (Handlebars)
- ✅ Event handling
- ✅ Component composition
- ✅ LocalStorage integration

#### 📝 Notes

- Yêu cầu bật Developer Mode trên Windows để tránh lỗi symlink
- Dữ liệu todos được lưu tự động vào localStorage
- Double-click vào todo để edit nhanh

---

## Định dạng

- `Added` - Tính năng mới
- `Changed` - Thay đổi tính năng hiện có
- `Deprecated` - Tính năng sẽ bị loại bỏ
- `Removed` - Tính năng đã bị loại bỏ
- `Fixed` - Bug fixes
- `Security` - Vá lỗi bảo mật

---

**Ghi chú:** Dự án này tuân theo [Semantic Versioning](https://semver.org/).
