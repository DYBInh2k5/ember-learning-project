# 🚀 Tính Năng Mới Đã Thêm

## Tổng quan

Dự án đã được nâng cấp với nhiều tính năng mới để giúp bạn học EmberJS sâu hơn!

## ✨ Các tính năng đã thêm

### 1. 💾 LocalStorage Service

**File:** `app/services/todo-storage.js`

Service để lưu trữ todos vào localStorage của trình duyệt.

**Chức năng:**
- `loadTodos()` - Load todos từ localStorage
- `saveTodos(todos)` - Lưu todos vào localStorage
- `clearTodos()` - Xóa tất cả todos trong localStorage

**Cách sử dụng:**
```javascript
import { service } from '@ember/service';

export default class MyComponent extends Component {
  @service todoStorage;
  
  loadData() {
    const todos = this.todoStorage.loadTodos();
  }
}
```

**Lợi ích:**
- Dữ liệu không bị mất khi refresh trang
- Học cách sử dụng Services trong Ember
- Hiểu về dependency injection

---

### 2. 🎯 Priority Levels (Mức độ ưu tiên)

Mỗi todo có thể có 3 mức độ ưu tiên:
- 🔴 **Cao (High)** - Công việc quan trọng, cần làm ngay
- 🟡 **Trung bình (Medium)** - Công việc bình thường
- 🟢 **Thấp (Low)** - Công việc có thể làm sau

**Cách sử dụng:**
1. Chọn mức độ ưu tiên từ dropdown khi thêm todo
2. Mỗi todo sẽ có màu viền tương ứng với priority
3. Badge emoji hiển thị priority của todo

**Code:**
```javascript
@tracked selectedPriority = 'medium';

const newTodo = {
  id: Date.now(),
  text: this.newTodoText,
  completed: false,
  priority: this.selectedPriority, // 'low', 'medium', 'high'
};
```

---

### 3. 🔍 Filter Todos (Lọc công việc)

Ba chế độ lọc:
- **Tất cả** - Hiển thị tất cả todos
- **Đang làm** - Chỉ hiển thị todos chưa hoàn thành
- **Hoàn thành** - Chỉ hiển thị todos đã hoàn thành

**Computed Property:**
```javascript
get filteredTodos() {
  switch (this.filter) {
    case 'active':
      return this.todos.filter(todo => !todo.completed);
    case 'completed':
      return this.todos.filter(todo => todo.completed);
    default:
      return this.todos;
  }
}
```

**Template:**
```handlebars
{{#each this.filteredTodos as |todo|}}
  <!-- Render todo -->
{{/each}}
```

---

### 4. ✏️ Edit Todo (Chỉnh sửa công việc)

Hai cách để edit:
1. **Double-click** vào text của todo
2. Click vào nút **✏️ Edit**

**Chức năng:**
- Inline editing (chỉnh sửa ngay tại chỗ)
- Nút Save (✓) để lưu
- Nút Cancel (✕) để hủy

**Code:**
```javascript
@tracked editingId = null;
@tracked editText = '';

@action
startEdit(todo) {
  this.editingId = todo.id;
  this.editText = todo.text;
}

@action
saveEdit(todo) {
  if (this.editText.trim()) {
    todo.text = this.editText;
    this.todos = [...this.todos];
    this.saveTodos();
  }
  this.editingId = null;
}
```

---

### 5. 📊 Enhanced Statistics (Thống kê nâng cao)

Hiển thị 3 số liệu:
- **Tổng** - Tổng số công việc
- **Đang làm** - Số công việc chưa hoàn thành (màu cam)
- **Hoàn thành** - Số công việc đã hoàn thành (màu xanh)

**Computed Properties:**
```javascript
get totalCount() {
  return this.todos.length;
}

get activeCount() {
  return this.todos.filter(todo => !todo.completed).length;
}

get completedCount() {
  return this.todos.filter(todo => todo.completed).length;
}
```

---

### 6. 🗑️ Bulk Actions (Hành động hàng loạt)

Hai nút action:
- **Xóa đã hoàn thành** - Xóa tất cả todos đã hoàn thành
- **Xóa tất cả** - Xóa tất cả todos (có confirm)

**Code:**
```javascript
@action
clearCompleted() {
  this.todos = this.todos.filter(todo => !todo.completed);
  this.saveTodos();
}

@action
clearAll() {
  if (confirm('Bạn có chắc muốn xóa tất cả công việc?')) {
    this.todos = [];
    this.saveTodos();
  }
}
```

---

### 7. 🔢 Counter Component (Demo Component)

Component đơn giản để demo các khái niệm cơ bản:
- `@tracked` property
- `@action` methods
- Event handling
- Component composition

**File:** `app/components/counter.gjs`

**Chức năng:**
- Tăng/giảm số đếm
- Reset về 0
- Hiển thị trong About page

---

## 🎨 UI/UX Improvements

### Visual Enhancements:
- ✅ Gradient backgrounds
- ✅ Smooth animations
- ✅ Priority color coding
- ✅ Hover effects
- ✅ Responsive design
- ✅ Better spacing và typography

### User Experience:
- ✅ Double-click to edit
- ✅ Keyboard shortcuts ready
- ✅ Confirmation dialogs
- ✅ Empty state messages
- ✅ Loading states
- ✅ Tips và hints

---

## 📚 Khái niệm EmberJS được demo

### 1. Services
```javascript
@service todoStorage;
```
- Singleton objects
- Shared state
- Dependency injection

### 2. Tracked Properties
```javascript
@tracked todos = [];
@tracked filter = 'all';
```
- Auto-tracking
- Reactive updates
- No manual setState

### 3. Actions
```javascript
@action
addTodo(event) {
  // Handle user interaction
}
```
- Event handlers
- User interactions
- State mutations

### 4. Computed Properties
```javascript
get filteredTodos() {
  return this.todos.filter(...);
}
```
- Derived state
- Auto-recompute
- Performance optimization

### 5. Template Helpers
```handlebars
{{#if condition}}...{{/if}}
{{#each array as |item|}}...{{/each}}
{{on 'click' this.action}}
{{fn this.action param}}
```

### 6. Component Composition
```javascript
import Counter from './counter';

<template>
  <Counter />
</template>
```

---

## 🧪 Bài tập thực hành

### Bài 1: Thêm Due Date
Thêm ngày hết hạn cho mỗi todo

**Gợi ý:**
```javascript
const newTodo = {
  id: Date.now(),
  text: this.newTodoText,
  completed: false,
  priority: this.selectedPriority,
  dueDate: this.selectedDate, // Thêm field này
};
```

### Bài 2: Sort Todos
Sắp xếp todos theo priority hoặc date

**Gợi ý:**
```javascript
get sortedTodos() {
  return [...this.filteredTodos].sort((a, b) => {
    // Sort logic
  });
}
```

### Bài 3: Categories/Tags
Thêm categories hoặc tags cho todos

**Gợi ý:**
```javascript
@tracked categories = ['Work', 'Personal', 'Shopping'];
```

### Bài 4: Search Function
Thêm tìm kiếm todos

**Gợi ý:**
```javascript
@tracked searchQuery = '';

get searchedTodos() {
  return this.filteredTodos.filter(todo =>
    todo.text.toLowerCase().includes(this.searchQuery.toLowerCase())
  );
}
```

### Bài 5: Dark Mode
Thêm chế độ dark mode

**Gợi ý:**
- Tạo service `theme-manager`
- Toggle dark/light mode
- Lưu preference vào localStorage

---

## 🔧 Cách chạy dự án

1. **Fix lỗi symlink** (xem `FIX-LOI-SYMLINK.md`)
2. **Chạy server:**
   ```bash
   cd ember-learning-project
   npm start
   ```
3. **Mở trình duyệt:** http://localhost:4200

---

## 📖 Tài liệu tham khảo

- [EmberJS Guides](https://guides.emberjs.com/)
- [Ember Services](https://guides.emberjs.com/release/services/)
- [Tracked Properties](https://guides.emberjs.com/release/in-depth-topics/autotracking-in-depth/)
- [Component Patterns](https://guides.emberjs.com/release/components/)

---

## 🎯 Kết luận

Dự án này giờ đây có đầy đủ tính năng để bạn học:
- ✅ Component architecture
- ✅ State management
- ✅ Services và DI
- ✅ Computed properties
- ✅ Event handling
- ✅ LocalStorage integration
- ✅ UI/UX best practices

Hãy thử nghiệm, phá vỡ code, và học từ những lỗi! 🚀
