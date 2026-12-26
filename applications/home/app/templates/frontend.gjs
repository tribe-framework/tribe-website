import ManualHeader from '../components/manual-header';
import ManualFooter from '../components/manual-footer';
import ManualPageNav from '../components/manual-page-nav';
import ManualScripts from '../components/manual-scripts';

<template>
<div class="tribe-manual">
  <ManualHeader />

  <ManualPageNav @activePage="frontend" />

  <div class="container pb-5">

    <div class="steps-container mb-5">

      <div
        class="step-card"
        data-step-name="Install from Template tribe git template frontend"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">1</span>
          <span class="step-title">Install from Template</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>Use the tribe-framework Git template for your frontend application.</p>
          <div class="text-center my-3">
            <a
              href="https://github.com/new?template_name=tribe&template_owner=tribe-framework"
              target="_blank"
              class="btn btn-info btn-lg me-2"
              rel="noopener noreferrer"
            >
              Use the Git Template
            </a>
            <a
              href="https://github.com/tribe-framework/tribe"
              target="_blank"
              class="btn btn-outline-dark btn-lg"
              rel="noopener noreferrer"
            >
              View on GitHub
            </a>
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Open Command Line navigate directory terminal cd"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">2</span>
          <span class="step-title">Open Command Line (Tribe folder)</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>Open your terminal and navigate to the directory that has been
            cloned from the template:</p>
          <div class="command-block">
            <button
              class="btn btn-sm copy-btn-block"
              onclick="copyCmd('cd /path/to/frontend/directory', this)"
              type="button"
            >Copy</button>
            <code><span class="comment"># Navigate to your Tribe directory</span><br
              />cd /path/to/tribe/directory</code>
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Install EmberJS in project ember-init script setup"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">3</span>
          <span class="step-title">Install EmberJS in Project</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>Run the initialization script to set up EmberJS within your
            project. You'll be prompted to enter the name of your application
            directory.</p>

          <div class="row g-3">
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6><strong>Linux &amp; macOS:</strong></h6>
                  <div class="command-block mb-0">
                    <button
                      class="btn btn-sm copy-btn-block"
                      onclick="copyCmd('chmod +x ./config/ember/ember-init.sh; bash ./config/ember/ember-init.sh;', this)"
                      type="button"
                    >Copy</button>
                    <code>chmod +x ./config/ember/ember-init.sh; bash
                      ./config/ember/ember-init.sh;</code>
                  </div>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6><strong>Windows:</strong></h6>
                  <div class="command-block mb-0">
                    <button
                      class="btn btn-sm copy-btn-block"
                      onclick="copyCmd('powershell -ExecutionPolicy Bypass -File .\\config\\ember\\ember-init.ps1', this)"
                      type="button"
                    >Copy</button>
                    <code>powershell -ExecutionPolicy Bypass -File
                      .\config\ember\ember-init.ps1</code>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <div class="alert alert-info mt-3 mb-0">
            <strong>Note:</strong>
            When prompted, enter the name of your EmberJS application directory.
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Open Command Line navigate directory terminal cd"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">4</span>
          <span class="step-title">Open Command Line (Ember application)</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>Open your terminal and navigate to the Ember directory that got
            created:</p>
          <div class="command-block">
            <button
              class="btn btn-sm copy-btn-block"
              onclick="copyCmd('cd applications/your-app-name', this)"
              type="button"
            >Copy</button>
            <code><span class="comment"># Navigate to your Ember application
                directory</span><br />cd applications/your-app-name</code>
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Connect to Tribe auth API key apikey_record Junction whitelisted domains devmode readonly bearer"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">5</span>
          <span class="step-title">Connect to Tribe (Auth)</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>Your frontend reads from Tribe with an API key. Without a key,
            Tribe returns only public objects and accepts submissions only to
            types whose public form is live.</p>

          <h6 class="mt-3"><strong>Create an API key in Junction</strong></h6>
          <ol class="small">
            <li>Log in to Junction, open the 3 dots menu on the top right
              corner, and choose
              <strong>Junction API</strong>.</li>
            <li>Create a new object and set
              <strong>Read-only</strong>
              to on.</li>
            <li>In
              <strong>Whitelisted domains</strong>, enter one domain per line,
              for example
              <code>example.com</code>
              or
              <code>*.example.com</code>.</li>
            <li>Turn on
              <strong>Dev mode</strong>
              if the key must also work from
              <code>localhost</code>.</li>
            <li>Set the privacy to
              <code>public</code>
              or
              <code>private</code>, save, and copy the generated key.</li>
          </ol>

          <h6 class="mt-3"><strong>Add the key to your Ember application</strong></h6>
          <p class="small mb-1">Add the Tribe URL and the key to the
            <code>.env</code>
            file of your Ember application. ember-tribe reads these into
            <code>ENV.TribeENV.API_URL</code>
            and
            <code>ENV.TribeENV.API_KEY</code>
            automatically:</p>
          <div class="command-block mb-2">
            <button
              class="btn btn-sm copy-btn-block"
              onclick="copyCmd('TRIBE_API_URL=https://tribe.domain.tld\nTRIBE_API_KEY=your-read-only-key', this)"
              type="button"
            >Copy</button>
            <code>TRIBE_API_URL=https://tribe.domain.tld<br
              />TRIBE_API_KEY=your-read-only-key</code>
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Start Development Server npm start vite localhost hot-reload"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">6</span>
          <span class="step-title">Start Development (Serve)</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>Serve the EmberJS application to start coding:</p>

          <div class="command-block">
            <button
              class="btn btn-sm copy-btn-block"
              onclick="copyCmd('npm start', this)"
              type="button"
            >Copy</button>
            <code>npm start</code>
          </div>

          <div class="alert alert-success mt-3">
            <h6 class="alert-heading mb-1">EmberJS Development Server:</h6>
            <p class="mb-0">Your frontend will be available at:
              <a
                href="http://localhost:4200"
                target="_blank"
                class="fw-bold"
                rel="noopener noreferrer"
              >localhost:4200</a>, or at the address Vite prints in the
              terminal.</p>
          </div>

          <div class="alert alert-info mb-0">
            <strong>Tip:</strong>
            The development server includes hot-reload functionality. Changes to
            your code will automatically refresh in the browser.
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Build for Production npm run build vite dist deploy"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">7</span>
          <span class="step-title">Build for Production</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>When you're ready to deploy, build your application for
            production with Vite:</p>
          <div class="command-block">
            <button
              class="btn btn-sm copy-btn-block"
              onclick="copyCmd('npm run build', this)"
              type="button"
            >Copy</button>
            <code>npm run build</code>
          </div>
          <div class="alert alert-success mt-3 mb-0">
            <h6 class="alert-heading mb-1">Build Output:</h6>
            <p class="mb-0">The production-ready build will be generated in the
              <code>dist/</code>
              directory.</p>
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Deploy to Production Netlify Cloudflare hosting"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">8</span>
          <span class="step-title">Deploy to Production</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>Deploy your built application to your preferred hosting platform:</p>
          <div class="row g-3">
            <div class="col-md-4">
              <div class="card h-100">
                <div class="card-body text-center">
                  <h5 class="card-title">Netlify</h5>
                  <p class="card-text small">Easy deployment with continuous
                    integration</p>
                  <a
                    href="https://www.netlify.com"
                    target="_blank"
                    class="btn btn-outline-dark"
                    rel="noopener noreferrer"
                  >Deploy to Netlify</a>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card h-100">
                <div class="card-body text-center">
                  <h5 class="card-title">Cloudflare Pages</h5>
                  <p class="card-text small">Fast, secure deployment with global
                    CDN</p>
                  <a
                    href="https://pages.cloudflare.com"
                    target="_blank"
                    class="btn btn-outline-dark"
                    rel="noopener noreferrer"
                  >Deploy to Cloudflare</a>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card h-100">
                <div class="card-body text-center">
                  <h5 class="card-title">Junction</h5>
                  <p class="card-text small">Junction has a built-in
                    <code>dist</code>
                    drop tool which you can access from the 3 dots menu on the
                    top right corner, via menu item
                    <strong>Dist Uploads.</strong>
                    It shows a tab for each site whose
                    <code>DIST_URL</code>
                    or
                    <code>DIST_PHP_URL</code>
                    is set in Tribe's
                    <code>.env</code>.</p>
                </div>
              </div>
            </div>
          </div>
          <div class="alert alert-info mt-3 mb-0">
            <strong>Deployment tip:</strong>
            All three platforms support drag-and-drop deployment of your
            <code>dist/</code>
            folder.
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="PHP Middleware dist dist-php ember-tribe server-side"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">9</span>
          <span class="step-title">PHP Middleware (php-dist)</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>ember-tribe includes
            <strong>php-dist</strong>, a script that converts your production
            build into a PHP-aware entry point. Run it after
            <code>npm run build</code>:</p>
          <div class="command-block mb-3">
            <button
              class="btn btn-sm copy-btn-block"
              onclick="copyCmd('node php-dist', this)"
              type="button"
            >Copy</button>
            <code>node php-dist</code>
          </div>
          <p>It reads
            <code>dist/index.html</code>
            and writes
            <code>dist/index.php</code>
            with the following transformations:</p>
          <div class="row g-3">
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6><strong>What it injects</strong></h6>
                  <ul class="mb-0 small">
                    <li>Prepends <code>_init.php</code> at the very top</li>
                    <li>Injects
                      <code>_head.php</code>
                      before
                      <code>&lt;title&gt;</code></li>
                    <li>Injects
                      <code>_head_footer.php</code>
                      before
                      <code>&lt;/head&gt;</code></li>
                    <li>Injects
                      <code>_body_footer.php</code>
                      before
                      <code>&lt;/body&gt;</code></li>
                  </ul>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6><strong>What it strips</strong></h6>
                  <ul class="mb-0 small">
                    <li>Removes
                      <code>&lt;title&gt;</code>
                      (let PHP control it per-page)</li>
                    <li>Removes
                      <code>&lt;meta name="description"&gt;</code>
                      (same reason)</li>
                  </ul>
                  <p class="small mt-2 mb-0">The resulting
                    <code>dist/index.php</code>
                    is deployed with the rest of
                    <code>dist/</code>
                    through Junction's
                    <strong>Dist Uploads</strong>, to either site.</p>
                </div>
              </div>
            </div>
          </div>
          <div class="alert alert-info mt-3 mb-0">
            <strong>Included automatically:</strong>
            php-dist is bundled with every ember-tribe installation — no
            separate install step needed. The PHP files come from
            <code>public/</code>, and
            <code>public/composer.json</code>
            declares their packages. The
            <code>php_dist</code>
            container runs
            <code>composer install</code>
            after a deploy that has both
            <code>index.php</code>
            and
            <code>composer.json</code>.
          </div>
          <div class="alert alert-light mt-3 mb-0">
            <strong>PHP is optional:</strong>
            <code>dist</code>
            and
            <code>dist-php</code>
            work the same way. A site with
            <code>index.php</code>
            runs on PHP. A site without it loads
            <code>index.html</code>.
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Storylang Editor.js arc diagram component visualiser editor"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge"><i
              class="fa-solid fa-diagram-project"
            ></i></span>
          <span class="step-title">Storylang &amp; Editor.js</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <div class="row g-3">
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6><strong><i class="fa-solid fa-circle-nodes me-1"></i>
                      Storylang</strong></h6>
                  <p class="small">Storylang analyses your Ember app and builds
                    an interactive arc diagram of every component, route,
                    service, helper, modifier, and type — plus the edges between
                    them.</p>
                  <p class="small mb-1">Generate the index from inside your
                    Ember application directory:</p>
                  <div class="command-block mb-2">
                    <button
                      class="btn btn-sm copy-btn-block"
                      onclick="copyCmd('node storylang', this)"
                      type="button"
                    >Copy</button>
                    <code>node storylang</code>
                  </div>
                  <p class="small mb-1">The preinstalled
                    <code>index</code>
                    route already renders the viewer from
                    <code>/storylang.json</code>. To show it in another
                    template, import it there:</p>
                  <div class="command-block mb-0">
                    <button
                      class="btn btn-sm copy-btn-block"
                      onclick="copyCmd('import StorylangIndex from \'../components/storylang/index\';', this)"
                      type="button"
                    >Copy</button>
                    <code>import StorylangIndex from
                      '../components/storylang/index';<br /><br
                      />&lt;StorylangIndex /&gt;</code>
                  </div>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6><strong><i class="fa-solid fa-pen-to-square me-1"></i>
                      Editor.js Viewer</strong></h6>
                  <p class="small">ember-tribe bundles an
                    <a
                      href="https://editorjs.io"
                      target="_blank"
                      rel="noopener noreferrer"
                    >Editor.js</a>
                    integration as a component. Use it wherever you need a
                    viewer for content edited using Editor.js in Junction:</p>
                  <div class="command-block mb-2">
                    <button
                      class="btn btn-sm copy-btn-block"
                      onclick="copyCmd('import Editorjs from \'../components/editorjs\';', this)"
                      type="button"
                    >Copy</button>
                    <code>import Editorjs from '../components/editorjs';<br
                      /><br />&lt;Editorjs @jsondata=\{{@model.modules.body}}
                      /&gt;</code>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="File viewers csv-file html-file md-file CsvFile HtmlFile MdFile markdown table iframe"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge"><i class="fa-solid fa-file-lines"></i></span>
          <span class="step-title">File Viewers</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>
            ember-tribe ships a viewer for each of Junction's
            <code>csv-file</code>,
            <code>html-file</code>
            and
            <code>md-file</code>
            fields. Each component takes the stored file object, or a URL
            string, as
            <code>@file</code>. Relative URLs resolve against
            <code>TRIBE_API_URL</code>.
          </p>
          <div class="row g-3">
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6><strong><i class="fa-solid fa-file-csv me-1"></i>
                      CSV Table</strong></h6>
                  <p class="small">A Bootstrap table with a search box that
                    filters rows as you type. Pass
                    <code>@noHeader=\{{true}}</code>
                    when the first row is data.</p>
                  <div class="command-block mb-2">
                    <button
                      class="btn btn-sm copy-btn-block"
                      onclick="copyCmd('import CsvFile from \'../components/csv-file\';', this)"
                      type="button"
                    >Copy</button>
                    <code>import CsvFile from '../components/csv-file';<br /><br />&lt;CsvFile @file=\{{@model.modules.data_csv}} /&gt;</code>
                  </div>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6><strong><i class="fa-solid fa-file-code me-1"></i>
                      HTML Frame</strong></h6>
                  <p class="small">A scrollable iframe where JavaScript runs,
                    with
                    <code>sandbox="allow-scripts allow-same-origin"</code>. Set
                    the height with
                    <code>@height</code>
                    (default
                    <code>75vh</code>).</p>
                  <div class="command-block mb-2">
                    <button
                      class="btn btn-sm copy-btn-block"
                      onclick="copyCmd('import HtmlFile from \'../components/html-file\';', this)"
                      type="button"
                    >Copy</button>
                    <code>import HtmlFile from '../components/html-file';<br /><br />&lt;HtmlFile @file=\{{@model.modules.embed_html}} /&gt;</code>
                  </div>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6><strong><i class="fa-brands fa-markdown me-1"></i>
                      Markdown Document</strong></h6>
                  <p class="small">GitHub-flavoured Markdown with highlighted
                    code, footnotes, KaTeX math, Mermaid diagrams, emoji
                    shortcodes and heading anchors, sanitised with
                    DOMPurify.</p>
                  <div class="command-block mb-2">
                    <button
                      class="btn btn-sm copy-btn-block"
                      onclick="copyCmd('import MdFile from \'../components/md-file\';', this)"
                      type="button"
                    >Copy</button>
                    <code>import MdFile from '../components/md-file';<br /><br />&lt;MdFile @file=\{{@model.modules.notes_md}} /&gt;</code>
                  </div>
                </div>
              </div>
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
