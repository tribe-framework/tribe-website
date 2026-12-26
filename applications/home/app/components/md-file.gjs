import Component from '@glimmer/component';
import { tracked } from '@glimmer/tracking';
import { htmlSafe } from '@ember/template';
import { modifier } from 'ember-modifier';
import MarkdownIt from 'markdown-it';
import footnote from 'markdown-it-footnote';
import taskLists from 'markdown-it-task-lists';
import { full as emoji } from 'markdown-it-emoji';
import anchor from 'markdown-it-anchor';
import texmath from 'markdown-it-texmath';
import katex from 'katex';
import hljs from 'highlight.js';
import DOMPurify from 'dompurify';
import fileUrl from '../helpers/file-url';
import 'katex/dist/katex.min.css';
import 'highlight.js/styles/github.css';
import './md-file.css';

const md = new MarkdownIt({
  html: true,
  linkify: true,
  typographer: true,
  highlight(code, lang) {
    if (lang === 'mermaid') {
      return `<pre class="mermaid">${md.utils.escapeHtml(code)}</pre>`;
    }
    if (lang && hljs.getLanguage(lang)) {
      const value = hljs.highlight(code, {
        language: lang,
        ignoreIllegals: true,
      }).value;
      return `<pre><code class="hljs language-${lang}">${value}</code></pre>`;
    }
    return `<pre><code class="hljs">${md.utils.escapeHtml(code)}</code></pre>`;
  },
})
  .use(footnote)
  .use(taskLists, { label: true })
  .use(emoji)
  .use(anchor, {
    permalink: anchor.permalink.linkInsideHeader({
      symbol: '#',
      placement: 'after',
    }),
  })
  .use(texmath, { engine: katex, delimiters: 'dollars' });

md.renderer.rules.table_open = () =>
  '<div class="table-responsive"><table class="table table-bordered">';
md.renderer.rules.table_close = () => '</table></div>';

let mermaidReady = null;

function loadMermaid() {
  mermaidReady ??= import('mermaid').then(({ default: mermaid }) => {
    mermaid.initialize({ startOnLoad: false, securityLevel: 'strict' });
    return mermaid;
  });
  return mermaidReady;
}

export default class MdFileComponent extends Component {
  @tracked html = '';
  @tracked error = null;
  @tracked loadedUrl = null;

  get url() {
    return fileUrl(this.args.file);
  }

  get loading() {
    return this.url !== '' && this.loadedUrl !== this.url;
  }

  get content() {
    return htmlSafe(this.html);
  }

  load = modifier((element, [url]) => {
    if (url !== '' && url !== this.loadedUrl) this.fetchMarkdown(url);
  });

  renderDiagrams = modifier(async (element, [html]) => {
    const nodes = element.querySelectorAll('pre.mermaid');
    if (html === '' || nodes.length === 0) return;
    const mermaid = await loadMermaid();
    await mermaid.run({ nodes });
  });

  async fetchMarkdown(url) {
    let html = '';
    let error = null;

    try {
      const response = await fetch(url);
      if (!response.ok) throw new Error(response.statusText);
      html = DOMPurify.sanitize(md.render(await response.text()));
    } catch (e) {
      error = e.message || 'Unable to load Markdown file.';
    }

    if (url !== this.url) return;
    this.html = html;
    this.error = error;
    this.loadedUrl = url;
  }

  <template>
    <div class="md-file-wrapper" {{this.load this.url}} ...attributes>
      {{#if this.loading}}
        <div class="d-flex justify-content-center py-4">
          <div class="spinner-border text-secondary" role="status">
            <span class="visually-hidden">Loading</span>
          </div>
        </div>
      {{else if this.error}}
        <div class="alert alert-danger" role="alert">{{this.error}}</div>
      {{else}}
        <article class="md-file" {{this.renderDiagrams this.html}}>
          {{this.content}}
        </article>
      {{/if}}
    </div>
  </template>
}
