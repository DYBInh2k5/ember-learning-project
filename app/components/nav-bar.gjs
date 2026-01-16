import Component from '@glimmer/component';

export default class NavBarComponent extends Component {
  <template>
    <nav class='nav-bar'>
      <div class='nav-container'>
        <h2 class='nav-logo'>🔥 EmberJS Learning</h2>
        <div class='nav-links'>
          <a href='/' class='nav-link'>📝 Todo</a>
          <a href='/about' class='nav-link'>ℹ️ About</a>
        </div>
      </div>
    </nav>
  </template>
}
