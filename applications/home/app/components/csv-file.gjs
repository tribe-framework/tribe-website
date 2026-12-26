import Component from '@glimmer/component';
import { tracked } from '@glimmer/tracking';
import { action } from '@ember/object';
import { on } from '@ember/modifier';
import { modifier } from 'ember-modifier';
import Papa from 'papaparse';
import fileUrl from '../helpers/file-url';

export default class CsvFileComponent extends Component {
  @tracked headers = [];
  @tracked rows = [];
  @tracked query = '';
  @tracked error = null;
  @tracked loadedUrl = null;

  get url() {
    return fileUrl(this.args.file);
  }

  get loading() {
    return this.url !== '' && this.loadedUrl !== this.url;
  }

  get filteredRows() {
    const q = this.query.trim().toLowerCase();
    if (q === '') return this.rows;
    return this.rows.filter((row) =>
      row.some((cell) => String(cell).toLowerCase().includes(q)),
    );
  }

  load = modifier((element, [url]) => {
    if (url !== '' && url !== this.loadedUrl) this.fetchCsv(url);
  });

  async fetchCsv(url) {
    let headers = [];
    let rows = [];
    let error = null;

    try {
      const response = await fetch(url);
      if (!response.ok) throw new Error(response.statusText);
      const { data } = Papa.parse(await response.text(), {
        skipEmptyLines: true,
      });
      if (this.args.noHeader) {
        headers = (data[0] ?? []).map((cell, index) => `#${index + 1}`);
        rows = data;
      } else {
        headers = data[0] ?? [];
        rows = data.slice(1);
      }
    } catch (e) {
      error = e.message || 'Unable to load CSV file.';
    }

    if (url !== this.url) return;
    this.headers = headers;
    this.rows = rows;
    this.error = error;
    this.query = '';
    this.loadedUrl = url;
  }

  @action
  search(event) {
    this.query = event.target.value;
  }

  <template>
    <div class="csv-file" {{this.load this.url}} ...attributes>
      {{#if this.loading}}
        <div class="d-flex justify-content-center py-4">
          <div class="spinner-border text-secondary" role="status">
            <span class="visually-hidden">Loading</span>
          </div>
        </div>
      {{else if this.error}}
        <div class="alert alert-danger" role="alert">{{this.error}}</div>
      {{else if this.url}}
        <div class="d-flex align-items-center gap-3 mb-3">
          <input
            type="search"
            class="form-control"
            placeholder="Search"
            aria-label="Search table"
            value={{this.query}}
            {{on "input" this.search}}
          />
          <span
            class="text-nowrap text-muted small"
          >{{this.filteredRows.length}}
            of
            {{this.rows.length}}
            rows</span>
        </div>
        <div class="table-responsive">
          <table class="table table-striped table-hover align-middle">
            <thead>
              <tr>
                {{#each this.headers as |header|}}
                  <th scope="col">{{header}}</th>
                {{/each}}
              </tr>
            </thead>
            <tbody>
              {{#each this.filteredRows as |row|}}
                <tr>
                  {{#each row as |cell|}}
                    <td>{{cell}}</td>
                  {{/each}}
                </tr>
              {{else}}
                <tr>
                  <td
                    colspan={{this.headers.length}}
                    class="text-center text-muted"
                  >No matching rows</td>
                </tr>
              {{/each}}
            </tbody>
          </table>
        </div>
      {{/if}}
    </div>
  </template>
}
