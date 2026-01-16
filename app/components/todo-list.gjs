import Component from '@glimmer/component';
import { tracked } from '@glimmer/tracking';
import { action } from '@ember/object';
import { service } from '@ember/service';

export default class TodoListComponent extends Component {
  @service todoStorage;

  @tracked todos = [];
  @tracked newTodoText = '';
  @tracked filter = 'all'; // 'all', 'active', 'completed'
  @tracked editingId = null;
  @tracked editText = '';
  @tracked selectedPriority = 'medium';

  constructor() {
    super(...arguments);
    this.loadTodos();
  }

  loadTodos() {
    const stored = this.todoStorage.loadTodos();
    if (stored && stored.length > 0) {
      this.todos = stored;
    } else {
      // Default todos nếu chưa có dữ liệu
      this.todos = [
        {
          id: 1,
          text: 'Học EmberJS cơ bản',
          completed: false,
          priority: 'high',
        },
        {
          id: 2,
          text: 'Tạo component đầu tiên',
          completed: false,
          priority: 'medium',
        },
        {
          id: 3,
          text: 'Hiểu về routing',
          completed: false,
          priority: 'low',
        },
      ];
      this.saveTodos();
    }
  }

  saveTodos() {
    this.todoStorage.saveTodos(this.todos);
  }

  @action
  addTodo(event) {
    event.preventDefault();
    if (this.newTodoText.trim()) {
      const newTodo = {
        id: Date.now(),
        text: this.newTodoText,
        completed: false,
        priority: this.selectedPriority,
      };
      this.todos = [...this.todos, newTodo];
      this.newTodoText = '';
      this.saveTodos();
    }
  }

  @action
  toggleTodo(todo) {
    todo.completed = !todo.completed;
    this.todos = [...this.todos];
    this.saveTodos();
  }

  @action
  deleteTodo(todoToDelete) {
    this.todos = this.todos.filter((todo) => todo.id !== todoToDelete.id);
    this.saveTodos();
  }

  @action
  updateNewTodoText(event) {
    this.newTodoText = event.target.value;
  }

  @action
  updatePriority(event) {
    this.selectedPriority = event.target.value;
  }

  @action
  setFilter(filter) {
    this.filter = filter;
  }

  @action
  startEdit(todo) {
    this.editingId = todo.id;
    this.editText = todo.text;
  }

  @action
  cancelEdit() {
    this.editingId = null;
    this.editText = '';
  }

  @action
  saveEdit(todo) {
    if (this.editText.trim()) {
      todo.text = this.editText;
      this.todos = [...this.todos];
      this.saveTodos();
    }
    this.editingId = null;
    this.editText = '';
  }

  @action
  updateEditText(event) {
    this.editText = event.target.value;
  }

  @action
  clearCompleted() {
    this.todos = this.todos.filter((todo) => !todo.completed);
    this.saveTodos();
  }

  @action
  clearAll() {
    if (confirm('Bạn có chắc muốn xóa tất cả công việc?')) {
      this.todos = [];
      this.saveTodos();
    }
  }

  get filteredTodos() {
    switch (this.filter) {
      case 'active':
        return this.todos.filter((todo) => !todo.completed);
      case 'completed':
        return this.todos.filter((todo) => todo.completed);
      default:
        return this.todos;
    }
  }

  get completedCount() {
    return this.todos.filter((todo) => todo.completed).length;
  }

  get activeCount() {
    return this.todos.filter((todo) => !todo.completed).length;
  }

  get totalCount() {
    return this.todos.length;
  }

  get hasCompleted() {
    return this.completedCount > 0;
  }

  <template>
    <div class='todo-app'>
      <h1>📝 Danh Sách Công Việc</h1>

      <div class='stats'>
        <div class='stat-item'>
          <span class='stat-label'>Tổng:</span>
          <strong class='stat-value'>{{this.totalCount}}</strong>
        </div>
        <div class='stat-item'>
          <span class='stat-label'>Đang làm:</span>
          <strong class='stat-value active'>{{this.activeCount}}</strong>
        </div>
        <div class='stat-item'>
          <span class='stat-label'>Hoàn thành:</span>
          <strong class='stat-value completed'>{{this.completedCount}}</strong>
        </div>
      </div>

      <form {{on 'submit' this.addTodo}} class='add-todo-form'>
        <input
          type='text'
          placeholder='Thêm công việc mới...'
          value={{this.newTodoText}}
          {{on 'input' this.updateNewTodoText}}
          class='todo-input'
        />
        <select
          {{on 'change' this.updatePriority}}
          class='priority-select'
          value={{this.selectedPriority}}
        >
          <option value='low'>🟢 Thấp</option>
          <option value='medium' selected>🟡 Trung bình</option>
          <option value='high'>🔴 Cao</option>
        </select>
        <button type='submit' class='add-button'>Thêm</button>
      </form>

      <div class='filter-bar'>
        <button
          {{on 'click' (fn this.setFilter 'all')}}
          class='filter-button {{if (eq this.filter "all") "active"}}'
        >
          Tất cả
        </button>
        <button
          {{on 'click' (fn this.setFilter 'active')}}
          class='filter-button {{if (eq this.filter "active") "active"}}'
        >
          Đang làm
        </button>
        <button
          {{on 'click' (fn this.setFilter 'completed')}}
          class='filter-button {{if (eq this.filter "completed") "active"}}'
        >
          Hoàn thành
        </button>
      </div>

      <ul class='todo-list'>
        {{#each this.filteredTodos as |todo|}}
          <li
            class='todo-item {{if
                todo.completed
                "completed"
              }} priority-{{todo.priority}}'
          >
            <input
              type='checkbox'
              checked={{todo.completed}}
              {{on 'change' (fn this.toggleTodo todo)}}
              class='todo-checkbox'
            />

            {{#if (eq this.editingId todo.id)}}
              <input
                type='text'
                value={{this.editText}}
                {{on 'input' this.updateEditText}}
                class='edit-input'
              />
              <button
                {{on 'click' (fn this.saveEdit todo)}}
                class='save-button'
              >
                ✓
              </button>
              <button {{on 'click' this.cancelEdit}} class='cancel-button'>
                ✕
              </button>
            {{else}}
              <span class='todo-text' {{on 'dblclick' (fn this.startEdit todo)}}>
                {{todo.text}}
              </span>
              <span class='priority-badge priority-{{todo.priority}}'>
                {{#if (eq todo.priority 'high')}}
                  🔴
                {{else if (eq todo.priority 'medium')}}
                  🟡
                {{else}}
                  🟢
                {{/if}}
              </span>
              <button
                {{on 'click' (fn this.startEdit todo)}}
                class='edit-button'
              >
                ✏️
              </button>
              <button
                {{on 'click' (fn this.deleteTodo todo)}}
                class='delete-button'
              >
                ❌
              </button>
            {{/if}}
          </li>
        {{else}}
          <li class='empty-state'>
            {{#if (eq this.filter 'active')}}
              🎉 Không có công việc đang làm!
            {{else if (eq this.filter 'completed')}}
              📋 Chưa có công việc hoàn thành.
            {{else}}
              ✨ Chưa có công việc nào. Hãy thêm mới!
            {{/if}}
          </li>
        {{/each}}
      </ul>

      {{#if this.totalCount}}
        <div class='action-bar'>
          {{#if this.hasCompleted}}
            <button {{on 'click' this.clearCompleted}} class='clear-button'>
              🗑️ Xóa đã hoàn thành
            </button>
          {{/if}}
          <button {{on 'click' this.clearAll}} class='clear-all-button'>
            🗑️ Xóa tất cả
          </button>
        </div>
      {{/if}}

      <div class='tips'>
        <p>💡 <strong>Mẹo:</strong> Double-click vào công việc để chỉnh sửa</p>
      </div>
    </div>
  </template>
}
