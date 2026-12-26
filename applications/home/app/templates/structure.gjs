import { LinkTo } from '@ember/routing';
import ManualHeader from '../components/manual-header';
import ManualFooter from '../components/manual-footer';
import ManualPageNav from '../components/manual-page-nav';
import ManualScripts from '../components/manual-scripts';

<template>
<div class="tribe-manual">
  <ManualHeader />

  <ManualPageNav @activePage="structure" />

  <div class="container pb-5">

    {{! ---- CORE TECHNOLOGIES ---- }}
    <div class="section-divider mb-4">
      <span class="section-label">CORE TECHNOLOGIES</span>
    </div>

    <div class="steps-container mb-5">

      <div
        class="step-card"
        data-step-name="Junction open-source CMS AI database blueprint"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">1</span>
          <span class="step-title">Junction</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>
            Junction is an open-source, AI-powered tool that transforms your
            idea into a structured database. It enables you to host all your
            files, data and APIs in one secure location, ensuring complete
            control, ownership and privacy for your project.
          </p>
          <div class="row g-3">
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>What it does</strong></h6>
                  <ul class="small text-muted mb-0 ps-3">
                    <li>Generates database tables, admin interfaces and API
                      endpoints from a single
                      <code>types.json</code>
                      blueprint</li>
                    <li>Provides a browser-based no-code UI for managing
                      content, schemas and users</li>
                    <li>Hosts files, data and API — all in one place</li>
                    <li>Connects to any frontend via the Tribe JSON:API</li>
                  </ul>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>How it fits in</strong></h6>
                  <p class="small text-muted mb-2">
                    Junction is the
                    <em>no-code control layer</em>
                    that sits on top of
                    <code>tribe-core</code>. Developers define the data model in
                    <code>types.json</code>; Junction reads that blueprint and
                    generates everything else — database schema, admin UI, REST
                    API.
                  </p>
                  <p class="small text-muted mb-0">
                    Access it locally at
                    <a
                      href="http://junction.localhost:12002"
                      target="_blank"
                      rel="noopener noreferrer"
                    >junction.localhost:12002</a>
                    or via the cloud at
                    <a
                      href="https://junction.express"
                      target="_blank"
                      rel="noopener noreferrer"
                    >junction.express</a>.
                  </p>
                </div>
              </div>
            </div>
          </div>
          <div class="alert alert-light mt-3 mb-0 small">
            <i class="fa-brands fa-github me-1"></i>
            <strong>Further reading:</strong>
            <a
              href="https://github.com/tribe-framework/tribe"
              target="_blank"
              rel="noopener noreferrer"
            >github.com/tribe-framework/tribe</a>
            &mdash; the main Tribe repository with all Docker services. Its
            <code>setup</code>
            container installs the latest Junction build from
            <a
              href="https://github.com/tribe-framework/junction"
              target="_blank"
              rel="noopener noreferrer"
            >github.com/tribe-framework/junction</a>.
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="tribe-core PHP headless CMS JSON API Composer"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">2</span>
          <span class="step-title">tribe-core</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>
            <code>tribe-core</code>
            is the PHP package that powers the backend. It is a headless CMS
            framework providing a JSON:API for dynamic content management with
            flexible content types, authentication, and file handling. It is
            installed and managed via
            <strong>Composer</strong>.
          </p>
          <div class="row g-3">
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Core classes</strong></h6>
                  <dl class="small mb-0">
                    <dt><code>\Tribe\Core</code></dt>
                    <dd class="text-muted mb-1">Object CRUD and search</dd>
                    <dt><code>\Tribe\API</code></dt>
                    <dd class="text-muted mb-1">RESTful JSON:API handler</dd>
                    <dt><code>\Tribe\Config</code></dt>
                    <dd class="text-muted mb-1">Content type definitions</dd>
                    <dt><code>\Tribe\Uploads</code></dt>
                    <dd class="text-muted mb-1">File upload &amp; image
                      processing</dd>
                    <dt><code>\Tribe\MySQL</code></dt>
                    <dd class="text-muted mb-0">Database abstraction</dd>
                  </dl>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Single-table design</strong></h6>
                  <p class="small text-muted mb-2">
                    All content lives in one
                    <code>data</code>
                    table. Every object has an
                    <code>id</code>, a JSON
                    <code>content</code>
                    field, a
                    <code>type</code>, a
                    <code>slug</code>, and a
                    <code>content_privacy</code>
                    level (<code>public</code>,
                    <code>private</code>,
                    <code>draft</code>,
                    <code>pending</code>,
                    <code>sent</code>).
                  </p>
                  <p class="small text-muted mb-0">
                    This flat structure makes it trivial to add new content
                    types without database migrations.
                  </p>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Composer</strong></h6>
                  <p class="small text-muted mb-2">
                    Composer is PHP's dependency manager.
                    <code>tribe-core</code>
                    is installed into any PHP project with:
                  </p>
                  <div class="command-block mb-2">
                    <button
                      class="btn btn-sm copy-btn-block"
                      onclick="copyCmd('composer require tribe/core', this)"
                      type="button"
                    >Copy</button>
                    <code>composer require tribe/core</code>
                  </div>
                  <p class="small text-muted mb-0">
                    <code>php_tribe</code>
                    runs
                    <code>config/tribe/composer.sh</code>
                    on startup. It installs the packages in
                    <code>config/tribe/app/composer.json</code>
                    and merges in the packages from
                    <code>applications/custom/composer.json</code>.
                  </p>
                </div>
              </div>
            </div>
          </div>
          <div class="alert alert-light mt-3 mb-0 small">
            <i class="fa-brands fa-github me-1"></i>
            <strong>Further reading:</strong>
            <a
              href="https://github.com/tribe-framework/tribe-core"
              target="_blank"
              rel="noopener noreferrer"
            >github.com/tribe-framework/tribe-core</a>
            &mdash; full PHP class documentation, API reference and
            authentication levels.
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="types.json blueprint content types modules fields Junction"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">3</span>
          <span class="step-title">types.json</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>
            <code>types.json</code>
            is the core blueprint file for Junction. It defines every data type
            (called
            <em>Tracks</em>
            in Junction's UI) and every field within each type (called
            <em>Modules</em>). Junction reads this file to automatically
            generate the database schema, admin interface and API endpoints.
          </p>
          <div class="row g-3">
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Key concepts</strong></h6>
                  <dl class="small mb-0">
                    <dt>Type / Track</dt>
                    <dd class="text-muted mb-1">A content entity (e.g.
                      <code>post</code>,
                      <code>user</code>,
                      <code>product</code>). Defined by a
                      <code>slug</code>,
                      <code>name</code>,
                      <code>plural</code>, and a
                      <code>modules</code>
                      array.</dd>
                    <dt>Module / Field</dt>
                    <dd class="text-muted mb-1">An individual field on a type.
                      Defined by
                      <code>input_slug</code>,
                      <code>input_type</code>,
                      <code>var_type</code>, and optional properties like
                      <code>input_primary</code>,
                      <code>input_unique</code>,
                      <code>linked_type</code>.</dd>
                    <dt>linked_type</dt>
                    <dd class="text-muted mb-0">Creates a relationship between
                      two types. The API automatically resolves and inlines the
                      linked object with a
                      <code>__linked</code>
                      suffix on the field.</dd>
                  </dl>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Where it lives</strong></h6>
                  <table class="table table-sm table-borderless mb-0 small">
                    <tbody>
                      <tr>
                        <td
                          class="font-monospace text-nowrap pe-3"
                        >blueprint_record</td>
                        <td class="text-muted">Stored in the database. Tribe
                          uses the newest one marked active. Create, edit and
                          activate blueprints from Junction's blueprints
                          menu.</td>
                      </tr>
                      <tr>
                        <td
                          class="font-monospace text-nowrap pe-3"
                        >junction-init.json</td>
                        <td class="text-muted">Default blueprint from the
                          types.json repository, used until a blueprint is
                          active</td>
                      </tr>
                      <tr>
                        <td
                          class="font-monospace text-nowrap pe-3"
                        >junction.json</td>
                        <td class="text-muted">Junction's own types, merged
                          into every blueprint</td>
                      </tr>
                    </tbody>
                  </table>
                  <p class="small text-muted mt-2 mb-0">
                    The
                    <code>webapp/0</code>
                    API endpoint always returns the currently active types
                    configuration.
                  </p>
                </div>
              </div>
            </div>
          </div>
          <div class="alert alert-light mt-3 mb-0 small">
            <i class="fa-brands fa-github me-1"></i>
            <strong>Further reading:</strong>
            <a
              href="https://github.com/tribe-framework/types.json"
              target="_blank"
              rel="noopener noreferrer"
            >github.com/tribe-framework/types.json</a>
            &mdash; full field reference, valid
            <code>input_type</code>
            values, relationship patterns, and SEO module conventions.
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="ember-tribe EmberJS addon npm node frontend"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">4</span>
          <span class="step-title">ember-tribe &amp; the Frontend Stack</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>
            <code>ember-tribe</code>
            is an EmberJS addon that connects your frontend application to the
            Tribe API. It bridges backend data structures and frontend
            development, and helps you build an Ember app directly from your
            <code>types.json</code>
            blueprint. It is installed and managed via
            <strong>npm</strong>, which in turn requires
            <strong>Node.js</strong>.
          </p>
          <div class="row g-3">
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Node.js &amp; npm</strong></h6>
                  <p class="small text-muted mb-2">
                    <strong>Node.js</strong>
                    is the JavaScript runtime that powers all Ember tooling.
                    <strong>npm</strong>
                    is the Node Package Manager used to install frontend
                    dependencies including
                    <code>ember-tribe</code>
                    itself.
                  </p>
                  <p class="small text-muted mb-0">
                    Tribe requires Node.js (latest LTS). Use NVM to manage Node
                    versions. See the Prerequisites page for installation steps.
                  </p>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>ember-tribe features</strong></h6>
                  <ul class="small text-muted mb-0 ps-3">
                    <li>Auto-generates EmberData models from backend type
                      definitions via the
                      <code>types</code>
                      service</li>
                    <li>Pre-installs Bootstrap 5, animate.css, video.js,
                      swiper, howler, sortablejs, papaparse. FontAwesome 7
                      loads from CDN.</li>
                    <li>Builds with Vite and Embroider. Routes and components
                      are single-file
                      <code>.gjs</code>
                      modules.</li>
                    <li>Includes 30+ built-in layout and interactive components</li>
                    <li>Ships with
                      <code>storylang</code>
                      CLI for spec management</li>
                  </ul>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Data access pattern</strong></h6>
                  <p class="small text-muted mb-2">
                    All backend fields are accessed via a
                    <code>modules</code>
                    object. Only
                    <code>.id</code>
                    and
                    <code>.slug</code>
                    are direct properties.
                  </p>
                  <code class="small d-block bg-light p-2 rounded">
                    post.modules.title<br />
                    post.modules.content_privacy<br />
                    post.id &nbsp;&nbsp;// direct<br />
                    post.slug // direct
                  </code>
                </div>
              </div>
            </div>
          </div>
          <div class="alert alert-light mt-3 mb-0 small">
            <i class="fa-brands fa-github me-1"></i>
            <strong>Further reading:</strong>
            <a
              href="https://github.com/tribe-framework/ember-tribe"
              target="_blank"
              rel="noopener noreferrer"
            >github.com/tribe-framework/ember-tribe</a>
            &mdash; full development guide, EmberData integration, component
            architecture and deployment instructions.
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="storylang CLI JSON spec frontend blueprint routes components services"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">5</span>
          <span class="step-title">storylang</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>
            <code>storylang</code>
            is two things in one: a
            <strong>CLI tool</strong>
            that ships inside
            <code>ember-tribe</code>, and a
            <strong>JSON specification file</strong>
            (<code>public/storylang.json</code>) that defines the complete
            structure of a frontend application. Think of it as
            <code>types.json</code>'s counterpart — where
            <code>types.json</code>
            describes the backend data model,
            <code>storylang.json</code>
            describes the frontend implementation.
          </p>
          <div class="row g-3">
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>storylang.json sections</strong></h6>
                  <dl class="small mb-0">
                    <dt><code>types</code></dt>
                    <dd class="text-muted mb-1">Maps backend types to the
                      routes, components and services that consume them</dd>
                    <dt><code>routes</code></dt>
                    <dd class="text-muted mb-1">Route definitions including
                      tracked vars, query params, actions and component usage</dd>
                    <dt><code>helpers</code></dt>
                    <dd class="text-muted mb-1">Pure template functions —
                      input/output defined, no side effects</dd>
                    <dt><code>modifiers</code></dt>
                    <dd class="text-muted mb-1">DOM manipulation and third-party
                      library initialisations</dd>
                    <dt><code>services</code></dt>
                    <dd class="text-muted mb-1">App-wide business logic and
                      shared state</dd>
                    <dt><code>components</code></dt>
                    <dd class="text-muted mb-0">Reusable UI components with
                      tracked vars, args and actions</dd>
                  </dl>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>storylang CLI</strong></h6>
                  <p class="small text-muted mb-2">
                    Run from inside your Ember app directory to scan the
                    <code>app/</code>
                    folder and sync
                    <code>storylang.json</code>
                    from the actual project files:
                  </p>
                  <div class="command-block mb-2">
                    <button
                      class="btn btn-sm copy-btn-block"
                      onclick="copyCmd('node storylang', this)"
                      type="button"
                    >Copy</button>
                    <code>node storylang</code>
                  </div>
                  <p class="small text-muted mb-0">
                    Run periodically to keep the spec in sync as the project
                    evolves.
                    <code>storylang.json</code>
                    is the single source of truth for what a frontend does —
                    ideal as AI context (see the AI tab).
                  </p>
                </div>
              </div>
            </div>
          </div>
          <div class="alert alert-info mt-3 mb-0 small">
            <strong>Design principle:</strong>
            Understand
            <em>Types → Routes → Controllers → Helpers → Modifiers → Services →
              Components</em>
            — always begin with data, then define routes, then work outward to
            components.
            <code>storylang.json</code>
            enforces this order explicitly.
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Flame barebones folder structure HTML-only websites HTML Editor Bootstrap"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">6</span>
          <span class="step-title">Flame</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>
            Flame is the barebones folder structure that Tribe is built on. It
            is the starting point for a Tribe-compatible frontend built from
            scratch. Flame also defines the contract for
            <strong>HTML-only websites</strong>: single
            <code>index.html</code>
            files built on Bootstrap 5.3, with no build step, no Ember and no
            backend.
          </p>
          <div class="row g-3">
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>HTML-only document anatomy</strong></h6>
                  <dl class="small mb-0">
                    <dt><code>head</code></dt>
                    <dd class="text-muted mb-1">Doctype, metadata, one
                      <code>&lt;style&gt;</code>
                      element, CDN link and script tags</dd>
                    <dt><code>body</code></dt>
                    <dd class="text-muted mb-1">One top-level
                      <code>&lt;nav&gt;</code>, then numbered
                      <code>&lt;section id="section-N"&gt;</code>
                      blocks in order</dd>
                    <dt><code>tail</code></dt>
                    <dd class="text-muted mb-0">One top-level
                      <code>&lt;footer&gt;</code>, then the Bootstrap bundle and
                      inline JS</dd>
                  </dl>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>How it fits in</strong></h6>
                  <p class="small text-muted mb-2">
                    HTML-only websites are written and maintained in the
                    <LinkTo @route="html-editor">HTML Editor</LinkTo>. The editor
                    splits the document into panes, applies the Tribe theme
                    (IBM Plex Mono, the default palette, square edges, CSS grid,
                    negative margins) as generated CSS, and reassembles one file
                    on download.
                  </p>
                  <p class="small text-muted mb-0">
                    Attach Flame's README as AI context so generated files open
                    in the editor without losing anything (see the AI tab).
                  </p>
                </div>
              </div>
            </div>
          </div>
          <div class="alert alert-light mt-3 mb-0 small">
            <i class="fa-brands fa-github me-1"></i>
            <strong>Further reading:</strong>
            <a
              href="https://github.com/tribe-framework/flame"
              target="_blank"
              rel="noopener noreferrer"
            >github.com/tribe-framework/flame</a>
            &mdash; document anatomy, default stack, theme tokens, code rules
            and prompting for HTML-only websites.
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="EditorJS WYSIWYG rich text editor Junction input type"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">7</span>
          <span class="step-title">EditorJS</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>
            EditorJS is the WYSIWYG block-based rich text editor used as one of
            Junction's HTML5 Input Types. When a field in
            <code>types.json</code>
            is defined with
            <code>"input_type": "editorjs"</code>, Junction renders a full block
            editor for that field in its admin UI.
          </p>
          <div class="row g-3">
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>How to declare it</strong></h6>
                  <code class="small d-block bg-light p-2 rounded">
                    {<br />
                    &nbsp;&nbsp;"input_slug": "body",<br />
                    &nbsp;&nbsp;"input_type": "editorjs",<br />
                    &nbsp;&nbsp;"var_type": "array",<br />
                    &nbsp;&nbsp;"input_placeholder": "Type content here"<br />
                    }
                  </code>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>How it stores data</strong></h6>
                  <p class="small text-muted mb-2">
                    EditorJS saves content as a JSON array of blocks — each
                    block has a
                    <code>type</code>
                    (paragraph, header, image, list, etc.) and associated data.
                    The
                    <code>var_type</code>
                    must be
                    <code>array</code>
                    to store this structure correctly.
                  </p>
                  <p class="small text-muted mb-0">
                    Every
                    <code>types.json</code>
                    blueprint must include at least one type with an
                    <code>editorjs</code>
                    module per Junction's blueprint rules.
                  </p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="file fields single-file csv-file html-file md-file uploader Junction input type"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">8</span>
          <span class="step-title">File Fields</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>
            Junction has two kinds of file input. The
            <code>file_uploader</code>
            module attaches any number of files to an object. The single file
            fields each hold one file, and a type can have several of them.
          </p>
          <div class="row g-3">
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Single file input types</strong></h6>
                  <table class="table table-sm table-borderless mb-0 small">
                    <tbody>
                      <tr><td class="font-monospace text-nowrap pe-3">single-file</td><td
                          class="text-muted"
                        >Any file type that tribe-core allows, including
                          <code>.docx</code></td></tr>
                      <tr><td class="font-monospace text-nowrap pe-3">csv-file</td><td
                          class="text-muted"
                        ><code>.csv</code>
                          only. ember-tribe renders it as a searchable
                          table.</td></tr>
                      <tr><td class="font-monospace text-nowrap pe-3">html-file</td><td
                          class="text-muted"
                        ><code>.html</code>
                          and
                          <code>.htm</code>
                          only. ember-tribe renders it in a script-enabled
                          iframe.</td></tr>
                      <tr><td class="font-monospace text-nowrap pe-3">md-file</td><td
                          class="text-muted"
                        ><code>.md</code>
                          and
                          <code>.markdown</code>
                          only. ember-tribe renders it as a Markdown
                          document.</td></tr>
                    </tbody>
                  </table>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>How to declare it</strong></h6>
                  <code class="small d-block bg-light p-2 rounded mb-2">
                    {<br />
                    &nbsp;&nbsp;"input_slug": "report_csv",<br />
                    &nbsp;&nbsp;"input_type": "csv-file",<br />
                    &nbsp;&nbsp;"var_type": "json",<br />
                    &nbsp;&nbsp;"input_placeholder": "Report data"<br />
                    }
                  </code>
                  <p class="small text-muted mb-0">
                    The field stores the upload response as one object with
                    <code>url</code>,
                    <code>name</code>
                    and
                    <code>mime</code>. Each upload is also saved as a
                    <code>file_record</code>. The placement rules for
                    <code>file_uploader</code>
                    do not apply to these fields, and they are left out of bulk
                    edit.
                  </p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="image sizes variants xs sm md lg xl tribe-core uploads"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">9</span>
          <span class="step-title">Image Size Variants</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>
            When an image is uploaded via
            <code>uploads.php</code>,
            <code>tribe-core</code>
            automatically generates five resized variants using the same size
            labels used for HLS video quality levels. These variants are stored
            in size folders next to the original in the date-organised upload
            folder (<code>uploads/YYYY/MM-Month/DD-Day/</code>) and are
            immediately available via the API.
          </p>
          <div class="row g-3">
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Variants generated</strong></h6>
                  <table class="table table-sm table-borderless mb-0 small">
                    <tbody>
                      <tr><td class="font-monospace text-nowrap pe-2">xs</td><td
                          class="text-muted"
                        >100px max — thumbnail / icon use</td></tr>
                      <tr><td class="font-monospace text-nowrap pe-2">sm</td><td
                          class="text-muted"
                        >350px max — card previews and list views</td></tr>
                      <tr><td class="font-monospace text-nowrap pe-2">md</td><td
                          class="text-muted"
                        >700px max — standard content images</td></tr>
                      <tr><td class="font-monospace text-nowrap pe-2">lg</td><td
                          class="text-muted"
                        >1400px max — detail views and full-width layouts</td></tr>
                      <tr><td class="font-monospace text-nowrap pe-2">xl</td><td
                          class="text-muted"
                        >2100px max — full-screen and high-DPI displays</td></tr>
                    </tbody>
                  </table>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Accessing variants in the frontend</strong></h6>
                  <p class="small text-muted mb-2">
                    After a successful image upload, the response includes one
                    object per variant on the file. Each object has the
                    variant's
                    <code>url</code>. Use the appropriate size to avoid serving
                    oversized images to smaller screens.
                  </p>
                  <code class="small d-block bg-light p-2 rounded">
                    data.file.xs.url &nbsp;// thumbnail<br />
                    data.file.sm.url &nbsp;// small<br />
                    data.file.md.url &nbsp;// medium<br />
                    data.file.lg.url &nbsp;// large<br />
                    data.file.xl.url &nbsp;// extra large
                  </code>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="HLS HTTP Live Streaming video adaptive upload tribe-core"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">10</span>
          <span class="step-title">HLS (M3U8 Video Streaming)</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>
            When a video file is uploaded via
            <code>uploads.php</code>,
            <code>tribe-core</code>
            automatically converts it to HLS (HTTP Live Streaming) format using
            FFmpeg. HLS splits the video into small segments and generates
            playlists at multiple quality levels, enabling adaptive bitrate
            streaming — the player switches quality in real time based on the
            viewer's connection speed.
          </p>
          <div class="row g-3">
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Quality levels generated</strong></h6>
                  <table class="table table-sm table-borderless mb-0 small">
                    <tbody>
                      <tr><td class="font-monospace text-nowrap pe-2">xl</td><td
                          class="text-muted"
                        >3840×2160 — 4K (15 Mbps)</td></tr>
                      <tr><td class="font-monospace text-nowrap pe-2">lg</td><td
                          class="text-muted"
                        >1920×1080 — Full HD (8 Mbps)</td></tr>
                      <tr><td class="font-monospace text-nowrap pe-2">md</td><td
                          class="text-muted"
                        >1280×720 — HD (4 Mbps)</td></tr>
                      <tr><td class="font-monospace text-nowrap pe-2">sm</td><td
                          class="text-muted"
                        >960×540 — (2 Mbps)</td></tr>
                      <tr><td class="font-monospace text-nowrap pe-2">xs</td><td
                          class="text-muted"
                        >640×360 — (1 Mbps)</td></tr>
                    </tbody>
                  </table>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Accessing HLS in the frontend</strong></h6>
                  <p class="small text-muted mb-2">
                    After a successful video upload, the response includes an
                    <code>hls</code>
                    object with a
                    <code>.m3u8</code>
                    master playlist URL. Use the pre-installed
                    <code>video.js</code>
                    player in
                    <code>ember-tribe</code>
                    to play it.
                  </p>
                  <code class="small d-block bg-light p-2 rounded">
                    data.file.hls.url &nbsp;// master playlist<br />
                    data.file.hls.qualities // ['xl','lg','md','sm','xs']
                  </code>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

    </div>

    {{! ---- GLOSSARY ---- }}
    <div class="section-divider mb-4">
      <span class="section-label">GLOSSARY</span>
    </div>

    <div class="row g-3 mb-5">
      <div class="col-md-6">
        <div class="card method-item h-100">
          <div class="card-body">
            <h6 class="mb-3"><strong>Tribe Ecosystem</strong></h6>
            <dl class="mb-0">
              <dt>Tribe</dt>
              <dd class="text-muted small mb-2">PHP content/app framework — the
                core backend and UI engine. Serves content, handles APIs, and
                runs the application layer.</dd>
              <dt>Junction</dt>
              <dd class="text-muted small mb-2">No-code CMS layer that connects
                to Tribe via API. Manages content, schemas and users through a
                browser UI.</dd>
              <dt>tribe-core</dt>
              <dd class="text-muted small mb-2">The Composer PHP package at the
                heart of Tribe. Provides
                <code>\Tribe\Core</code>,
                <code>\Tribe\API</code>,
                <code>\Tribe\Config</code>,
                <code>\Tribe\Uploads</code>
                and
                <code>\Tribe\MySQL</code>
                classes.</dd>
              <dt>ember-tribe</dt>
              <dd class="text-muted small mb-2">The npm EmberJS addon that
                connects a frontend app to the Tribe API. Auto-generates
                EmberData models from
                <code>types.json</code>.</dd>
              <dt>Flame</dt>
              <dd class="text-muted small mb-2">The barebones folder structure
                Tribe is built on. Also the contract for HTML-only websites
                built in the HTML Editor.</dd>
              <dt>Docker</dt>
              <dd class="text-muted small mb-2">Containerisation platform.
                <code>docker-compose.yml</code>
                includes
                <code>config/docker-compose.tribe.yml</code>, which defines all
                services, networks and volumes.</dd>
              <dt>.env</dt>
              <dd class="text-muted small mb-0">Environment file holding secrets
                and config — DB passwords, ports, project name. Generated with
                the Env File Maker. Never committed to Git.</dd>
            </dl>
          </div>
        </div>
      </div>
      <div class="col-md-6">
        <div class="card method-item h-100">
          <div class="card-body">
            <h6 class="mb-3"><strong>Data &amp; Content</strong></h6>
            <dl class="mb-0">
              <dt>types.json</dt>
              <dd class="text-muted small mb-2">The blueprint file. Defines
                every content type (Track) and its fields (Modules). Junction
                reads this to generate the database, admin UI and API.</dd>
              <dt>storylang.json</dt>
              <dd class="text-muted small mb-2">Frontend specification file at
                <code>public/storylang.json</code>. Defines routes, components,
                services, helpers and modifiers. Synced via the
                <code>node storylang</code>
                CLI.</dd>
              <dt>Track</dt>
              <dd class="text-muted small mb-2">Junction's UI name for a content
                type (e.g. Post, User, Product). Defined as a key in
                <code>types.json</code>.</dd>
              <dt>Module</dt>
              <dd class="text-muted small mb-2">Junction's UI name for an
                individual field on a Track. Corresponds to an entry in the
                <code>modules</code>
                array within
                <code>types.json</code>.</dd>
              <dt>EditorJS</dt>
              <dd class="text-muted small mb-2">WYSIWYG block editor used as
                Junction's
                <code>editorjs</code>
                input type for rich text fields.</dd>
              <dt>HLS</dt>
              <dd class="text-muted small mb-0">HTTP Live Streaming. Video
                uploads are auto-converted to HLS by
                <code>tribe-core</code>, producing adaptive multi-quality
                streams.</dd>
            </dl>
          </div>
        </div>
      </div>
      <div class="col-md-6">
        <div class="card method-item h-100">
          <div class="card-body">
            <h6 class="mb-3"><strong>Services</strong></h6>
            <dl class="mb-0">
              <dt>Caddy</dt>
              <dd class="text-muted small mb-2">Web server and reverse proxy.
                Handles HTTP/HTTPS routing, SSL certificates, and forwards
                requests to PHP-FPM.</dd>
              <dt>MySQL</dt>
              <dd class="text-muted small mb-2">Relational database storing all
                Tribe content and application data.</dd>
              <dt>Typesense</dt>
              <dd class="text-muted small mb-2">Fast search engine by
                <a
                  href="https://typesense.org"
                  target="_blank" rel="noopener noreferrer"
                >typesense.org</a>. Indexes Tribe content for full-text search.</dd>
              <dt>Tika</dt>
              <dd class="text-muted small mb-2">Extracts text from uploaded
                documents, with OCR in English and Hindi, for transcription
                and search.</dd>
              <dt>Centrifugo</dt>
              <dd class="text-muted small mb-2">Real-time messaging server.
                Browsers connect over WebSocket with tokens issued by
                <code>socket.php</code>. Optional and switched off by default.
                It runs only while
                <code>docker-compose.yml</code>
                includes
                <code>config/centrifugo/docker-compose.centrifugo.yml</code>.</dd>
              <dt>Cronicle</dt>
              <dd class="text-muted small mb-2">Scheduler for recurring jobs,
                with a web UI. Optional and switched off by default. It runs
                only while
                <code>docker-compose.yml</code>
                includes
                <code>config/cronicle/docker-compose.cronicle.yml</code>.</dd>
              <dt>Plausible</dt>
              <dd class="text-muted small mb-2">Self-hosted web analytics. Runs only in the
                Loom setup, while
                <code>docker-compose.yml</code>
                includes
                <code>config/plausible/docker-compose.plausible.yml</code>. Off by
                default.</dd>
              <dt>phpMyAdmin</dt>
              <dd class="text-muted small mb-2">Web UI for browsing and managing
                MySQL databases.</dd>
              <dt>setup</dt>
              <dd class="text-muted small mb-0">One-shot container that runs
                <code>config/setup.sh</code>
                before the other services start.</dd>
            </dl>
          </div>
        </div>
      </div>
      <div class="col-md-6">
        <div class="card method-item h-100">
          <div class="card-body">
            <h6 class="mb-3"><strong>Developer Tools</strong></h6>
            <dl class="mb-0">
              <dt>Composer</dt>
              <dd class="text-muted small mb-2">PHP dependency manager. Used to
                install
                <code>tribe-core</code>
                and any other PHP packages. Runs inside
                <code>php_tribe</code>
                on every start.</dd>
              <dt>npm</dt>
              <dd class="text-muted small mb-2">Node Package Manager. Used to
                install
                <code>ember-tribe</code>
                and all frontend JavaScript dependencies.</dd>
              <dt>Node.js</dt>
              <dd class="text-muted small mb-2">JavaScript runtime required for
                Ember CLI tooling. Install via NVM; Tribe requires the latest
                LTS version.</dd>
              <dt>Ember CLI</dt>
              <dd class="text-muted small mb-0">Command-line tool for creating,
                building and serving EmberJS applications. Install globally with
                <code>npm install -g ember-cli</code>.</dd>
            </dl>
          </div>
        </div>
      </div>
      <div class="col-md-6">
        <div class="card method-item h-100">
          <div class="card-body">
            <h6 class="mb-3"><strong>Loom (Multi Tribe)</strong></h6>
            <dl class="mb-0">
              <dt>Loom</dt>
              <dd class="text-muted small mb-2">Multi Tribe hosting mode. One
                shared stack runs MySQL and Tika for many isolated
                Threads.</dd>
              <dt>Thread</dt>
              <dd class="text-muted small mb-0">A separate Tribe folder whose
                <code>docker-compose.yml</code>
                includes
                <code>config/docker-compose.thread.yml</code>. Has its own
                database, uploads, ports, Tribe, Junction and dist sites.</dd>
            </dl>
          </div>
        </div>
      </div>
    </div>

    {{! ---- FOLDER STRUCTURE ---- }}
    <div class="section-divider mb-4">
      <span class="section-label">FOLDER STRUCTURE</span>
    </div>

    <div class="row g-3 mb-5">

      <div class="col-md-6">
        <div class="card method-item h-100">
          <div class="card-body">
            <h6 class="mb-3"><strong>Root</strong></h6>
            <table class="table table-sm table-borderless mb-0 small">
              <tbody>
                <tr><td
                    class="font-monospace text-nowrap pe-3"
                  >docker-compose.yml</td><td class="text-muted">Includes
                    <code>config/docker-compose.tribe.yml</code>. The Centrifugo,
                    Cronicle, Loom, Plausible and Thread compose files are listed
                    here, commented out.</td></tr>
                <tr><td class="font-monospace text-nowrap pe-3">.env</td><td
                    class="text-muted"
                  >Active environment, generated with the
                    <LinkTo @route="env">Env File Maker</LinkTo></td></tr>
                <tr><td class="font-monospace text-nowrap pe-3">vhost</td><td
                    class="text-muted"
                  >Node.js CLI that writes host nginx sites and runs certbot</td></tr>
                <tr><td class="font-monospace text-nowrap pe-3">portmap</td><td
                    class="text-muted"
                  >Node.js CLI that lists container to host port mappings</td></tr>
                <tr><td class="font-monospace text-nowrap pe-3">.flame</td><td
                    class="text-muted"
                  >Marks the folder as a Flame folder for
                    <code>ember-init</code></td></tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <div class="col-md-6">
        <div class="card method-item h-100">
          <div class="card-body">
            <h6 class="mb-3"><strong>applications/</strong>
              <span class="text-muted fw-normal small">(your code, never
                touched by upgrades)</span></h6>
            <table class="table table-sm table-borderless mb-0 small">
              <tbody>
                <tr><td
                    class="font-monospace text-nowrap pe-3"
                  >custom/</td><td class="text-muted">Custom PHP endpoints,
                    served at
                    <code>/custom/</code>
                    on the Tribe domain. Mounted into
                    <code>php_tribe</code>
                    and
                    <code>caddy_tribe</code>.</td></tr>
                <tr><td
                    class="font-monospace text-nowrap pe-3"
                  >custom/composer.json</td><td class="text-muted">Composer
                    packages for custom code. Merged into Tribe's packages on
                    the next start of
                    <code>php_tribe</code>.</td></tr>
                <tr><td
                    class="font-monospace text-nowrap pe-3"
                  >junction/</td><td class="text-muted">Your Junction
                    <code>app.scss</code>,
                    <code>favicon.png</code>,
                    <code>attribution.gjs</code>
                    and logo components, all in this folder without
                    sub-folders. Mounted into
                    <code>junction_builder</code>
                    for a custom Junction build.</td></tr>
                <tr><td
                    class="font-monospace text-nowrap pe-3"
                  >&lt;your-ember-app&gt;/</td><td class="text-muted">Your
                    EmberJS application, created by
                    <code>ember-init</code></td></tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <div class="col-12">
        <div class="card method-item">
          <div class="card-body">
            <h6 class="mb-3"><strong>config/</strong>
              <span class="text-muted fw-normal small">(framework files,
                replaced by framework upgrades)</span></h6>
            <div class="row">
              <div class="col-md-6">
                <p class="small fw-semibold mb-1">Stack</p>
                <table class="table table-sm table-borderless mb-3 small">
                  <tbody>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >docker-compose.tribe.yml</td><td class="text-muted">The
                        standard stack: every service, network and volume</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >docker-compose.loom.yml</td><td class="text-muted">Loom
                        overlay for the shared stack</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >docker-compose.thread.yml</td><td class="text-muted">Thread
                        stack that joins a Loom</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >setup.sh</td><td class="text-muted">Run by the
                        <code>setup</code>
                        container on every start: permissions, database, user,
                        schema, Junction install, default sites</td></tr>
                  </tbody>
                </table>
                <p class="small fw-semibold mb-1">Tribe and Junction</p>
                <table class="table table-sm table-borderless mb-3 small">
                  <tbody>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >tribe/app/</td><td class="text-muted">The Tribe PHP
                        application:
                        <code>api.php</code>,
                        <code>auth.php</code>,
                        <code>uploads.php</code>,
                        <code>search.php</code>,
                        <code>socket.php</code>,
                        <code>upgrades.php</code>,
                        <code>composer.json</code>
                        and the health page</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >tribe/Caddyfile</td><td class="text-muted">Caddy
                        config for the Tribe domain</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >tribe/composer.sh</td><td class="text-muted">Installs
                        Tribe and custom Composer packages when
                        <code>php_tribe</code>
                        starts</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >junction/dist/</td><td class="text-muted">Junction
                        build, installed by
                        <code>setup.sh</code>
                        and updated from Junction (gitignored)</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >junction/Caddyfile</td><td class="text-muted">Caddy
                        config for the Junction domain</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >junction/builder.mjs</td><td class="text-muted">Run by
                        the
                        <code>junction_builder</code>
                        container to build a custom Junction from
                        <code>applications/junction/</code></td></tr>
                  </tbody>
                </table>
              </div>
              <div class="col-md-6">
                <p class="small fw-semibold mb-1">Services</p>
                <table class="table table-sm table-borderless mb-3 small">
                  <tbody>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >mysql/</td><td class="text-muted"><code>my.cnf</code>
                        (kept on upgrade),
                        <code>install.sql</code></td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >dist/</td><td class="text-muted">Caddyfile (PHP or static site)</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >dist-php/</td><td class="text-muted">Caddyfile (PHP or static site)</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >phpmyadmin/</td><td class="text-muted">Caddyfile</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >plausible/</td><td class="text-muted"><code
                        >docker-compose.plausible.yml</code>
                        (included when Plausible is switched on), Caddyfile and
                        ClickHouse settings (Loom only)</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >cronicle/</td><td class="text-muted"><code
                        >docker-compose.cronicle.yml</code>
                        (included when Cronicle is switched on)</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >centrifugo/</td><td class="text-muted"><code
                        >docker-compose.centrifugo.yml</code>
                        (included when Centrifugo is switched on),
                        <code>config.json</code>
                        (channel namespaces),
                        <code>entrypoint.sh</code>
                        (allowed origins)</td></tr>
                  </tbody>
                </table>
                <p class="small fw-semibold mb-1">Tools</p>
                <table class="table table-sm table-borderless mb-0 small">
                  <tbody>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >ember/</td><td class="text-muted"><code
                        >ember-init.sh</code>,
                        <code>ember-init.ps1</code></td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >metadata/</td><td class="text-muted">Metadata generator
                        scripts</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >restic/</td><td class="text-muted">Restic backup scripts
                        and systemd units</td></tr>
                    <tr><td
                        class="font-monospace text-nowrap pe-3"
                      >ubuntu/</td><td class="text-muted"><code
                        >setup.sh</code>
                        server provisioning</td></tr>
                  </tbody>
                </table>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div class="col-md-6">
        <div class="card method-item h-100">
          <div class="card-body">
            <h6 class="mb-3"><strong>uploads/</strong>
              <span class="text-muted fw-normal small">(gitignored, runtime
                data)</span></h6>
            <table class="table table-sm table-borderless mb-0 small">
              <tbody>
                <tr><td
                    class="font-monospace text-nowrap pe-3"
                  >YYYY/MM-Month/DD-Day/</td><td class="text-muted">Uploaded
                    files, organised by date. Images generate xs/sm/md/lg/xl
                    variants; videos generate HLS streams.</td></tr>
                <tr><td
                    class="font-monospace text-nowrap pe-3"
                  >sites/dist/</td><td class="text-muted">Files of the site on <code>DIST_URL</code></td></tr>
                <tr><td
                    class="font-monospace text-nowrap pe-3"
                  >sites/dist-php/</td><td class="text-muted">Files of the site on <code>DIST_PHP_URL</code></td></tr>
                <tr><td
                    class="font-monospace text-nowrap pe-3"
                  >.versions/</td><td class="text-muted">Installed versions
                    and the previous version of Junction, Tribe packages and
                    the framework, kept for one revert. Also holds the custom
                    Junction build: its cache in
                    <code>junction-build/</code>
                    and its
                    <code>dist.zip</code>
                    in
                    <code>junction-custom/</code>.</td></tr>
                <tr><td class="font-monospace text-nowrap pe-3">mysql/</td><td
                    class="text-muted"
                  >MySQL data directory</td></tr>
                <tr><td
                    class="font-monospace text-nowrap pe-3"
                  >typesense/</td><td class="text-muted">Typesense data
                    directory</td></tr>
                <tr><td
                    class="font-monospace text-nowrap pe-3"
                  >cronicle/</td><td class="text-muted">Cronicle data, logs
                    and plugins</td></tr>
                <tr><td
                    class="font-monospace text-nowrap pe-3"
                  >centrifugo/</td><td class="text-muted">Centrifugo data,
                    created once Centrifugo is switched on</td></tr>
                <tr><td
                    class="font-monospace text-nowrap pe-3"
                  >plausible/</td><td class="text-muted">Plausible PostgreSQL
                    and ClickHouse data (Loom only)</td></tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <div class="col-md-6">
        <div class="card method-item h-100">
          <div class="card-body">
            <h6 class="mb-3"><strong>logs/</strong>
              <span class="text-muted fw-normal small">(gitignored)</span></h6>
            <p class="small text-muted mb-0">Caddy access logs and PHP logs of
              every service.</p>
            <div class="mt-4">
              <h6 class="mb-3"><strong>Inside the containers</strong></h6>
              <table class="table table-sm table-borderless mb-0 small">
                <tbody>
                  <tr><td
                      class="font-monospace text-nowrap pe-3"
                    >/var/www/html</td><td class="text-muted"><code
                      >config/tribe/app</code>
                      in
                      <code>php_tribe</code>,
                      <code>config/junction/dist</code>
                      in
                      <code>php_junction</code></td></tr>
                  <tr><td
                      class="font-monospace text-nowrap pe-3"
                    >/var/www/html/custom</td><td class="text-muted"><code
                      >applications/custom</code></td></tr>
                  <tr><td
                      class="font-monospace text-nowrap pe-3"
                    >/var/www/html/uploads</td><td class="text-muted"><code
                      >uploads/</code></td></tr>
                  <tr><td
                      class="font-monospace text-nowrap pe-3"
                    >/var/www/project</td><td class="text-muted">The project
                      root, used by framework upgrades</td></tr>
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </div>

    </div>

    <ManualFooter />

  </div>
</div>

<ManualScripts />
</template>
