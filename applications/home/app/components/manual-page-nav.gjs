import { LinkTo } from '@ember/routing';
import { sections } from '../utils/manual-nav';


<template>
<label for="docs-nav-toggle" class="docs-backdrop" aria-hidden="true"></label>
<aside class="docs-sidebar">
  <nav aria-label="Manual">
    {{#each sections as |section|}}
      <div class="docs-nav-section">
        <h6 class="docs-nav-heading">{{section.title}}</h6>
        <ul class="docs-nav-list">
          {{#each section.links as |link|}}
            <li>
              <LinkTo @route={{link.route}} class="docs-nav-link" onclick="document.getElementById('docs-nav-toggle').checked=false">{{link.label}}</LinkTo>
            </li>
          {{/each}}
        </ul>
      </div>
    {{/each}}
  </nav>
</aside>
</template>
