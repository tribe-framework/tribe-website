import { pageTitle } from 'ember-page-title';
import { fn, get } from '@ember/helper';
import { on } from '@ember/modifier';
import { eq } from 'ember-truth-helpers';
import ManualHeader from '../components/manual-header';
import ManualPageNav from '../components/manual-page-nav';

<template>
{{pageTitle "Env File Maker"}}
<div class="tribe-manual">
  <ManualHeader />

  <ManualPageNav @activePage="backend" />

  <div class="container py-5">

    <div class="mb-4">
      <h4 class="mb-1"><i class="fa-solid fa-file-code me-2"></i>Env File Maker</h4>
      <p class="text-muted mb-0 small">Fill in the fields to generate a
        <code>.env</code>
        file for a standalone Tribe, the Loom shared stack, a Thread, Junction development or an
        ember-tribe app.</p>
    </div>

    {{! ── Target selector ── }}
    <div class="mb-4">
      <div class="btn-group" role="group">
        {{#each @controller.targets as |target|}}
          <button
            type="button"
            class="btn
              {{if
                (eq @controller.activeTarget target)
                'btn-dark'
                'btn-outline-dark'
              }}"
            {{on "click" (fn @controller.selectTarget target)}}
          >
            {{target}}
          </button>
        {{/each}}
      </div>
    </div>

    {{! ── Fields ── }}
    <div class="card mb-4">
      <div class="card-body">
        <div class="row g-3">
          {{#if @controller.hasPorts}}
            <div class="col-md-6">
              <label
                class="form-label small fw-semibold mb-1"
                for="field-port-base"
              >
                Base Port
                <span class="text-muted fw-normal">— Ports</span>
              </label>
              <input
                id="field-port-base"
                type="text"
                class="form-control form-control-sm"
                placeholder="12000"
                value={{@controller.portBase}}
                {{on "input" @controller.updatePortBase}}
              />
              <div class="form-text text-muted">{{@controller.portBaseHint}}</div>
            </div>
          {{/if}}

          {{#each @controller.visibleFields as |field|}}
            <div class="col-md-6">
              <label
                class="form-label small fw-semibold mb-1"
                for="field-{{field.key}}"
              >
                {{field.label}}
                {{#if field.comment}}
                  <span class="text-muted fw-normal">— {{field.comment}}</span>
                {{/if}}
              </label>
              <input
                id="field-{{field.key}}"
                type="text"
                class="form-control form-control-sm"
                placeholder={{field.placeholder}}
                value={{get @controller.values field.key}}
                {{on "input" (fn @controller.updateValue field.key)}}
              />
              <div class="form-text"><code>{{field.key}}</code></div>
              {{#if field.hint}}
                <div class="form-text text-muted">{{field.hint}}</div>
              {{/if}}
            </div>
          {{/each}}
        </div>

        <div class="mt-4">
          <button
            type="button"
            class="btn btn-dark"
            {{on "click" @controller.generate}}
          >
            <i class="fa-solid fa-wand-magic-sparkles me-2"></i>Generate .env
          </button>
        </div>
      </div>
    </div>

    {{! ── Output ── }}
    {{#if @controller.generated}}
      <div class="card">
        <div class="card-body">
          <div class="d-flex align-items-center justify-content-between mb-2">
            <h6 class="mb-0"><i class="fa-solid fa-file-lines me-2"></i>.env
              output</h6>
            <button
              type="button"
              class="btn btn-sm btn-outline-dark"
              {{on "click" @controller.copyOutput}}
            >
              <i class="fa-regular fa-copy me-1"></i>Copy
            </button>
          </div>
          <pre class="mb-0 p-3 bg-light rounded small">{{@controller.generated}}</pre>
        </div>
      </div>
    {{/if}}

  </div>
</div>
</template>
