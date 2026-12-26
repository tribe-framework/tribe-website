import fileUrl from '../helpers/file-url';
import setStyle from '../modifiers/set-style';

const height = (value) => value ?? '75vh';

<template>
  {{#let (fileUrl @file) as |url|}}
    {{#if url}}
      <iframe
        src={{url}}
        title={{if @title @title "HTML document"}}
        class="html-file w-100 border-0 d-block"
        sandbox="allow-scripts allow-same-origin"
        scrolling="yes"
        loading="lazy"
        {{setStyle height=(height @height) overflow="auto"}}
        ...attributes
      ></iframe>
    {{/if}}
  {{/let}}
</template>
