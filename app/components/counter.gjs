import Component from '@glimmer/component';
import { tracked } from '@glimmer/tracking';
import { action } from '@ember/object';

export default class CounterComponent extends Component {
  @tracked count = 0;

  @action
  increment() {
    this.count++;
  }

  @action
  decrement() {
    this.count--;
  }

  @action
  reset() {
    this.count = 0;
  }

  <template>
    <div class='counter-widget'>
      <h3>🔢 Counter Demo</h3>
      <div class='counter-display'>
        <button {{on 'click' this.decrement}} class='counter-btn'>-</button>
        <span class='counter-value'>{{this.count}}</span>
        <button {{on 'click' this.increment}} class='counter-btn'>+</button>
      </div>
      <button {{on 'click' this.reset}} class='counter-reset'>Reset</button>
      <p class='counter-info'>
        Đây là ví dụ đơn giản về
        <code>@tracked</code>
        và
        <code>@action</code>
      </p>
    </div>
  </template>
}
