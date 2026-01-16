import Service from '@ember/service';

export default class TodoStorageService extends Service {
  STORAGE_KEY = 'ember-todos';

  loadTodos() {
    try {
      const stored = localStorage.getItem(this.STORAGE_KEY);
      return stored ? JSON.parse(stored) : null;
    } catch (error) {
      console.error('Error loading todos:', error);
      return null;
    }
  }

  saveTodos(todos) {
    try {
      localStorage.setItem(this.STORAGE_KEY, JSON.stringify(todos));
      return true;
    } catch (error) {
      console.error('Error saving todos:', error);
      return false;
    }
  }

  clearTodos() {
    try {
      localStorage.removeItem(this.STORAGE_KEY);
      return true;
    } catch (error) {
      console.error('Error clearing todos:', error);
      return false;
    }
  }
}
