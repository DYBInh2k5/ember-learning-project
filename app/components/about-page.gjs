import Component from '@glimmer/component';
import Counter from './counter';

export default class AboutPageComponent extends Component {
  <template>
    <div class='about-page'>
      <h1>🎓 Về EmberJS</h1>

      <Counter />

      <div class='about-content'>
        <section>
          <h2>EmberJS là gì?</h2>
          <p>
            EmberJS là một framework JavaScript mạnh mẽ để xây dựng các ứng dụng
            web hiện đại. Nó cung cấp một cấu trúc rõ ràng và các công cụ mạnh mẽ
            để phát triển ứng dụng nhanh chóng.
          </p>
        </section>

        <section>
          <h2>✨ Tính năng chính</h2>
          <ul>
            <li>🔄 Two-way data binding</li>
            <li>🧩 Component-based architecture</li>
            <li>🛣️ Powerful routing system</li>
            <li>📦 Ember Data cho quản lý dữ liệu</li>
            <li>🧪 Testing được tích hợp sẵn</li>
            <li>⚡ CLI mạnh mẽ</li>
          </ul>
        </section>

        <section>
          <h2>📚 Các khái niệm cơ bản</h2>
          <div class='concepts'>
            <div class='concept-card'>
              <h3>Components</h3>
              <p>Các khối UI có thể tái sử dụng</p>
            </div>
            <div class='concept-card'>
              <h3>Routes</h3>
              <p>Quản lý URL và điều hướng</p>
            </div>
            <div class='concept-card'>
              <h3>Templates</h3>
              <p>Hiển thị giao diện với Handlebars</p>
            </div>
            <div class='concept-card'>
              <h3>Services</h3>
              <p>Chia sẻ logic giữa các component</p>
            </div>
          </div>
        </section>

        <section>
          <h2>🚀 Dự án này</h2>
          <p>
            Dự án này là một ứng dụng Todo List đơn giản để giúp bạn học EmberJS.
            Bạn có thể:
          </p>
          <ul>
            <li>Thêm, xóa, đánh dấu hoàn thành công việc</li>
            <li>Xem số lượng công việc đã hoàn thành</li>
            <li>Học cách sử dụng components, actions, và tracked properties</li>
          </ul>
        </section>

        <a href='/' class='back-link'>← Quay lại Todo List</a>
      </div>
    </div>
  </template>
}
