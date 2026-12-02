import Component from '@glimmer/component';
import { service } from '@ember/service';
import { labelFor } from '../utils/manual-nav';

export default class ManualHeader extends Component {
  @service router;

  get title() {
    return labelFor(this.router.currentRouteName);
  }

  <template>
<input type="checkbox" id="docs-nav-toggle" class="docs-nav-toggle" aria-hidden="true" />
<header class="docs-topbar">
  <a href="/" class="docs-logo" aria-label="Tribe">
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 442.22 150" fill="currentColor"><path d="M0,0H171.63A14.1,14.1,0,0,1,185.73,14.1H0Z"/><path d="M0,135.9H428.12A14.1,14.1,0,0,1,442.22,150H0Z"/><path d="M17.6,58.2H0V46.1H49.2V58.2H31.7V103.9H17.6Z"/><path d="M107.2,46.1H130.2A19,19,0,0,1,130.2,84.1H121.3V103.9H107.2ZM121.3,58.2V72H130.2A6.9,6.9,0,0,0,130.2,58.2ZM124.2,74.1L139.2,74.1L150.7,103.9L135.7,103.9Z"/><path d="M216.7,46.1H230.8V103.9H216.7Z"/><path d="M296.8,46.1H319.8A14.47,14.47,0,0,1,319.8,75.05H321.8A14.42,14.42,0,0,1,321.8,103.9H296.8ZM310.9,58.2V69H316.77A5.4,5.4,0,0,0,316.77,58.2ZM310.9,81.1V91.8H318.77A5.35,5.35,0,0,0,318.77,81.1Z"/><path d="M402.22,46.1H442.22V58.2H416.32V69H437.22V81.1H416.32V91.8H442.22V103.9H402.22Z"/></svg>
  </a>
  <span class="docs-logo-tag">Manual</span>
  <a
    href="https://github.com/tribe-framework/tribe"
    target="_blank"
    rel="noopener noreferrer"
    class="docs-topbar-link"
    aria-label="GitHub"
  ><i class="fa-brands fa-github"></i></a>
  <label for="docs-nav-toggle" class="docs-menu-btn" aria-label="Toggle navigation">
    <i class="fa-solid fa-bars"></i>
  </label>
</header>
<div class="manual-header container">
  <h2 class="manual-title">{{this.title}}</h2>
</div>
  </template>
}
