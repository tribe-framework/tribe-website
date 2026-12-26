import { LinkTo } from '@ember/routing';
import ManualHeader from '../components/manual-header';
import ManualFooter from '../components/manual-footer';
import ManualPageNav from '../components/manual-page-nav';
import ManualScripts from '../components/manual-scripts';

<template>
<div class="tribe-manual">
  <ManualHeader />

  <ManualPageNav @activePage="upgrade" />

  <div class="container pb-5">

    <div class="alert alert-dark mb-4">
      <div class="row align-items-center">
        <div class="col-md-8">
          <h5 class="mb-1"><i class="fa-solid fa-arrow-up-right-dots me-2"></i>Upgrade
            Tribe</h5>
          <p class="mb-0 small text-muted">Junction's Version upgrades window
            updates the Tribe framework, Junction and the Tribe packages, and
            builds a custom Junction from your own styles, favicon, logo and
            attribution. It keeps the previous version of each for one revert,
            and never touches your environment, uploads, logs or custom code.</p>
        </div>
        <div class="col-md-4 text-md-end mt-2 mt-md-0">
          <span class="badge bg-dark me-1">Junction</span>
          <span class="badge bg-dark me-1">composer</span>
          <span class="badge bg-dark">one-step revert</span>
        </div>
      </div>
    </div>

    <div class="steps-container mb-5">

      {{! ── Open the window ── }}
      <div
        class="step-card open"
        data-step-name="upgrade version upgrades junction menu sign in"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">1</span>
          <span class="step-title">Open Version Upgrades</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>Log in to Junction, open the 3 dots menu on the top right corner,
            and choose
            <strong>Version upgrades</strong>. Junction's footer also shows the
            installed versions of Junction, Tribe and Tribe core, and clicking
            them opens the same window. The window shows the installed and the
            latest version of the framework, Junction and the Tribe packages,
            and the previous version that is available for revert.</p>
          <div class="alert alert-info mb-0">
            <strong>Access:</strong>
            <code>upgrades.php</code>
            answers only a logged-in Junction session from Junction's own
            origin (<code>JUNCTION_URL</code>, or
            <code>localhost</code>
            on
            <code>JUNCTION_PORT</code>). Only one upgrade or revert runs at a
            time.
          </div>
        </div>
      </div>

      {{! ── What each upgrade does ── }}
      <div
        class="step-card"
        data-step-name="upgrade framework junction tribe packages composer update dist.zip"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">2</span>
          <span class="step-title">Choose What to Upgrade</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <div class="row g-3">
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong><i
                        class="fa-solid fa-cubes me-1"
                      ></i>Tribe (framework)</strong></h6>
                  <p class="small text-muted mb-2">Downloads the latest commit
                    of
                    <code>tribe-framework/tribe</code>
                    and replaces the framework files in the project folder,
                    including everything in
                    <code>config/</code>.</p>
                  <p class="small text-muted mb-0">Runs
                    <code>composer update</code>
                    when
                    <code>config/tribe/app/composer.json</code>
                    changed.</p>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong><i
                        class="fa-solid fa-table-columns me-1"
                      ></i>Junction</strong></h6>
                  <p class="small text-muted mb-2">Installs
                    <code>dist.zip</code>
                    from the source shown on the card, and syncs it into
                    <code>config/junction/dist/</code>. The source is a
                    <a href="#custom-junction">custom build</a>
                    when one applies, and otherwise
                    <code>tribe-framework/junction</code>
                    on GitHub.</p>
                  <p class="small text-muted mb-0">Keeps
                    <code>assets/css/custom.css</code>,
                    <code>assets/js/custom.js</code>,
                    <code>.env</code>
                    and
                    <code>uploads</code>. Junction reloads when it is done.</p>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong><i
                        class="fa-solid fa-box-open me-1"
                      ></i>Tribe packages</strong></h6>
                  <p class="small text-muted mb-2">Runs
                    <code>composer update</code>
                    in
                    <code>config/tribe/app/</code>
                    to bring
                    <code>tribe/core</code>
                    and the other packages to their newest allowed versions.</p>
                  <p class="small text-muted mb-0">Reports each package whose
                    version changed.</p>
                </div>
              </div>
            </div>
          </div>
          <div class="alert alert-light mt-3 mb-0">
            <strong>Automatic rollback:</strong>
            every upgrade backs up the current version first. If the download,
            the file sync or
            <code>composer update</code>
            fails, or the new packages do not load, the backup is restored and
            nothing changes.
          </div>
        </div>
      </div>

      {{! ── Custom Junction ── }}
      <div
        class="step-card"
        id="custom-junction"
        data-step-name="upgrade custom junction build applications junction app.scss favicon.png attribution.gjs logo dist.zip junction_builder loom threads"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge"><i class="fa-solid fa-paintbrush"></i></span>
          <span class="step-title">Custom Junction Build</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>Put any of these files directly in
            <code>applications/junction/</code>, without sub-folders. Each file
            replaces Junction's own file of the same role. Files you leave out
            keep Junction's defaults.</p>
          <table class="table table-sm small mb-3">
            <thead>
              <tr><th>File in <code>applications/junction/</code></th><th
                >Replaces</th></tr>
            </thead>
            <tbody>
              <tr><td><code>app.scss</code></td><td
                ><code>app/styles/app.scss</code></td></tr>
              <tr><td><code>favicon.png</code></td><td
                ><code>public/favicon.png</code></td></tr>
              <tr><td><code>attribution.gjs</code></td><td
                ><code>app/components/attribution.gjs</code>, the
                  attribution in the footer</td></tr>
              <tr><td><code>&lt;name&gt;.gjs</code>, such as
                  <code>full.gjs</code>,
                  <code>icon.gjs</code>,
                  <code>flame.gjs</code>,
                  <code>arrows.gjs</code>,
                  <code>wordmark.gjs</code>
                  or
                  <code>center.gjs</code></td><td
                ><code>app/components/logo/&lt;name&gt;.gjs</code></td></tr>
            </tbody>
          </table>

          <div class="steps-container mb-3">

            <div class="step-card">
              <div class="step-header" onclick="toggleStep(this)">
                <span class="step-badge">1</span>
                <span class="step-title">Build</span>
                <i class="fa-solid fa-chevron-down step-chevron"></i>
              </div>
              <div class="step-body">
                <p class="mb-2">Version upgrades shows a
                  <strong>Custom Junction build</strong>
                  card when
                  <code>applications/junction/</code>
                  holds at least one of these files. Choose
                  <strong>Build</strong>. The
                  <code>junction_builder</code>
                  container downloads the source of the latest Junction tag,
                  puts your files in place, and runs
                  <code>npm install</code>,
                  <code>npm run build</code>
                  and
                  <code>php-dist</code>. The build runs in the background and
                  takes several minutes. Its output streams into the card.</p>
                <p class="mb-0">The result is
                  <code>uploads/.versions/junction-custom/dist.zip</code>,
                  versioned as
                  <code>&lt;tag&gt;+custom.&lt;hash&gt;</code>, where the hash
                  identifies your files. The card shows
                  <strong>rebuild available</strong>
                  when your files change or Junction publishes a new tag.</p>
              </div>
            </div>

            <div class="step-card">
              <div class="step-header" onclick="toggleStep(this)">
                <span class="step-badge">2</span>
                <span class="step-title">Install</span>
                <i class="fa-solid fa-chevron-down step-chevron"></i>
              </div>
              <div class="step-body">
                <p class="mb-0">A build only prepares the dist. Choose
                  <strong>Update</strong>
                  on the
                  <strong>Junction dist</strong>
                  card to install it. Installing works like any Junction
                  upgrade: the current version is backed up, kept for one
                  revert, and restored automatically if the install fails.</p>
              </div>
            </div>

          </div>{{! end inner steps-container }}

          <p>The Junction dist card names its source. Junction is installed
            from the first source that applies:</p>
          <ol class="small">
            <li><strong>applications/junction</strong>: this installation has
              its own files, and installs its own build.</li>
            <li><strong>Loom</strong>: this is a Thread without its own files,
              and its Loom has prepared a custom build.</li>
            <li><strong>GitHub</strong>: neither applies, and the latest tag of
              <code>tribe-framework/junction</code>
              is installed.</li>
          </ol>

          <div class="row g-3">
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Attribution</strong></h6>
                  <p class="small text-muted mb-0">Junction's footer has two
                    parts: the attribution and the installed versions.
                    <code>attribution.gjs</code>
                    replaces only the attribution, so the versions and the link
                    to Version upgrades stay. The component receives
                    <code>@index</code>
                    and can import a logo with
                    <code>./logo/&lt;name&gt;.gjs</code>.</p>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Loom Threads</strong></h6>
                  <p class="small text-muted mb-0">A Loom with its own files
                    builds the dist for itself and for its Threads. Each Thread
                    installs it from its own Version upgrades window. The Loom
                    never updates a Thread's Junction.
                    The Custom Junction step of
                    <LinkTo @route="loom">Loom: Multi Tribe Hosting</LinkTo>
                    explains the setup.</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      {{! ── Protected paths ── }}
      <div
        class="step-card"
        data-step-name="upgrade protected paths env uploads logs applications custom docker-compose my.cnf"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge"><i class="fa-solid fa-lock"></i></span>
          <span class="step-title">Protected Paths — Never Overwritten</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>A framework upgrade never replaces these paths:</p>
          <div class="row g-3">
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong><code>.env</code></strong></h6>
                  <p class="small text-muted mb-0">Your environment variables —
                    secrets, database credentials, domain names.</p>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong><code
                      >docker-compose.yml</code></strong></h6>
                  <p class="small text-muted mb-0">Your choice of included
                    compose files, such as the Loom or Thread setup.</p>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong><code>applications/</code></strong></h6>
                  <p class="small text-muted mb-0">Your custom PHP in
                    <code>applications/custom/</code>, your Junction files in
                    <code>applications/junction/</code>
                    and your Ember applications.</p>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong><code>uploads/</code>
                      and
                      <code>logs/</code></strong></h6>
                  <p class="small text-muted mb-0">Uploaded files, service
                    data, deployed sites, version backups and logs.</p>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong><code
                      >config/mysql/my.cnf</code></strong></h6>
                  <p class="small text-muted mb-0">Your MySQL tuning. The rest
                    of
                    <code>config/</code>
                    is replaced.</p>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Generated files</strong></h6>
                  <p class="small text-muted mb-0"><code
                    >config/tribe/app/vendor</code>,
                    <code>config/tribe/app/composer.lock</code>
                    and
                    <code>config/junction/dist</code>
                    are left to their own upgrades.</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      {{! ── After a framework upgrade ── }}
      <div
        class="step-card"
        data-step-name="upgrade after restart docker compose up services review diff"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">3</span>
          <span class="step-title">After a Framework Upgrade</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>The result lists every added (<code>+</code>), changed
            (<code>~</code>) and removed (<code>-</code>) file. Changes inside
            <code>config/tribe/app/</code>
            take effect immediately. When any other file changed, Junction asks
            you to apply the new configuration on the host:</p>

          <div class="steps-container mb-0">

            <div class="step-card">
              <div class="step-header" onclick="toggleStep(this)">
                <span class="step-badge">1</span>
                <span class="step-title">Review Changes</span>
                <i class="fa-solid fa-chevron-down step-chevron"></i>
              </div>
              <div class="step-body">
                <div class="command-block mb-0">
                  <button
                    class="btn btn-sm copy-btn-block"
                    onclick="copyCmd('git diff', this)"
                    type="button"
                  >Copy</button>
                  <code>git diff</code>
                </div>
              </div>
            </div>

            <div class="step-card">
              <div class="step-header" onclick="toggleStep(this)">
                <span class="step-badge">2</span>
                <span class="step-title">Pull Updated Docker Images</span>
                <i class="fa-solid fa-chevron-down step-chevron"></i>
              </div>
              <div class="step-body">
                <div class="command-block mb-0">
                  <button
                    class="btn btn-sm copy-btn-block"
                    onclick="copyCmd('docker compose pull', this)"
                    type="button"
                  >Copy</button>
                  <code>docker compose pull</code>
                </div>
              </div>
            </div>

            <div class="step-card">
              <div class="step-header" onclick="toggleStep(this)">
                <span class="step-badge">3</span>
                <span class="step-title">Apply the Configuration</span>
                <i class="fa-solid fa-chevron-down step-chevron"></i>
              </div>
              <div class="step-body">
                <div class="command-block mb-0">
                  <button
                    class="btn btn-sm copy-btn-block"
                    onclick="copyCmd('docker compose up -d', this)"
                    type="button"
                  >Copy</button>
                  <code>docker compose up -d</code>
                </div>
              </div>
            </div>

          </div>{{! end inner steps-container }}

          <div class="alert alert-warning mt-3 mb-0">
            <strong>docker-compose.yml is kept:</strong>
            compare it with the upstream
            <a
              href="https://github.com/tribe-framework/tribe/blob/master/docker-compose.yml"
              target="_blank"
              rel="noopener noreferrer"
            >docker-compose.yml</a>
            after an upgrade, in case the list of included compose files
            changed.
          </div>
          <div class="alert alert-light mt-3 mb-0">
            <strong>Updating to the release where Centrifugo, Cronicle and
              Plausible became optional:</strong>
            they moved to
            <code>config/centrifugo/docker-compose.centrifugo.yml</code>,
            <code>config/cronicle/docker-compose.cronicle.yml</code>
            and
            <code>config/plausible/docker-compose.plausible.yml</code>, which
            <code>docker-compose.yml</code>
            includes only when each one is switched on. After the update, run
            these in the project folder, and in each Thread folder:
            <div class="command-block mt-2 mb-2">
              <button
                class="btn btn-sm copy-btn-block"
                onclick="copyCmd('docker compose up -d --force-recreate setup && docker compose up -d', this)"
                type="button"
              >Copy</button>
              <code>docker compose up -d --force-recreate setup &amp;&amp; docker
                compose up -d</code>
            </div>
            The
            <code>setup</code>
            container checks once. When
            <code>CENTRIFUGO_URL</code>
            is set to a public domain, it adds
            <code>config/centrifugo/docker-compose.centrifugo.yml</code>
            to
            <code>docker-compose.yml</code>
            and Centrifugo stays on. Otherwise it removes the
            <code>&lt;PROJECT_NAME&gt;_centrifugo</code>
            container and Centrifugo is off. It records the check in
            <code>uploads/.versions/centrifugo-migrated</code>.
          </div>
          <div class="alert alert-light mt-3 mb-0">
            <strong>Cronicle:</strong>
            Cronicle is off after the update in every installation. The
            <code>setup</code>
            container removes the
            <code>&lt;PROJECT_NAME&gt;_cronicle</code>
            container. Jobs and logs stay in
            <code>uploads/cronicle/</code>. To keep using Cronicle, switch it
            back on with
            <code>sudo node loomd cronicle on [thread]</code>
            in a Loom, or uncomment
            <code>config/cronicle/docker-compose.cronicle.yml</code>
            in
            <code>docker-compose.yml</code>
            and run
            <code>docker compose up -d</code>.
          </div>
          <div class="alert alert-light mt-3 mb-0">
            <strong>Plausible in a Loom:</strong>
            the same release moved Plausible to
            <code>config/plausible/docker-compose.plausible.yml</code>, which is off by
            default. The same two commands in the Loom folder keep an existing
            Loom unchanged. When
            <code>uploads/plausible/db</code>
            exists, the
            <code>setup</code>
            container adds
            <code>config/plausible/docker-compose.plausible.yml</code>
            to
            <code>docker-compose.yml</code>
            after
            <code>config/docker-compose.loom.yml</code>, and Plausible stays
            on. It records the check in
            <code>uploads/.versions/plausible-migrated</code>.
          </div>
          <div class="alert alert-light mt-3 mb-0">
            <strong>Updating to the release where
              <code>dist</code>
              runs PHP:</strong>
            <code>dist</code>
            and
            <code>dist-php</code>
            now both run PHP when the site has
            <code>index.php</code>, and load
            <code>index.html</code>
            when it does not. Check these before updating:
            <ul class="small mt-2 mb-0">
              <li>A site on
                <code>dist</code>
                that already has
                <code>index.php</code>
                switches from
                <code>index.html</code>
                to PHP. If it also has a
                <code>composer.json</code>, it can show errors until Composer
                finishes.</li>
              <li><code>.php</code>
                files on
                <code>dist</code>
                are executed. Before, they were served as text.</li>
              <li>Composer runs on
                <code>dist-php</code>
                only when the site has
                <code>index.php</code>.</li>
              <li><code>dist-php</code>
                no longer serves
                <code>/uploads/</code>. Link uploaded files with the
                <code>TRIBE_API_URL</code>
                domain.</li>
              <li>Junction's
                <strong>Dist Uploads</strong>
                shows only the sites whose
                <code>DIST_URL</code>
                or
                <code>DIST_PHP_URL</code>
                is set in
                <code>.env</code>.</li>
            </ul>
          </div>
        </div>
      </div>

      {{! ── Revert ── }}
      <div
        class="step-card"
        data-step-name="upgrade revert previous version rollback versions folder"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">4</span>
          <span class="step-title">Revert</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>Each of the three has a
            <strong>Revert</strong>
            button while a previous version exists. Revert restores that
            version, and the version you revert from is not kept. A reverted
            framework also needs
            <code>docker compose up -d</code>
            on the host. Before reverting the framework to a release without
            <code>config/centrifugo/docker-compose.centrifugo.yml</code>,
            <code>config/cronicle/docker-compose.cronicle.yml</code>
            and
            <code>config/plausible/docker-compose.plausible.yml</code>, comment those
            lines out in
            <code>docker-compose.yml</code>, because Docker Compose refuses to
            start with a missing include.</p>
          <div class="alert alert-light mb-0">
            <strong>Where backups live:</strong>
            <code>uploads/.versions/</code>, mounted into
            <code>php_tribe</code>
            at
            <code>/var/www/versions</code>. It holds one folder each for
            <code>framework</code>,
            <code>junction</code>
            and
            <code>tribe</code>, with the installed version in
            <code>installed.json</code>
            and the backup in
            <code>previous/</code>. The custom Junction build keeps its
            working files and cache in
            <code>junction-build/</code>
            and its result in
            <code>junction-custom/</code>.
          </div>
        </div>
      </div>

      {{! ── Custom code ── }}
      <div
        class="step-card"
        data-step-name="upgrade custom code applications custom junction custom.css custom.js threads"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge"><i class="fa-solid fa-code-branch"></i></span>
          <span class="step-title">Keeping Customisations</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <div class="row g-3">
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Custom PHP</strong></h6>
                  <p class="small text-muted mb-0">Keep endpoints in
                    <code>applications/custom/</code>
                    and their packages in
                    <code>applications/custom/composer.json</code>. Edits to
                    files in
                    <code>config/</code>
                    are lost on the next framework upgrade.</p>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Junction styling</strong></h6>
                  <p class="small text-muted mb-0">Put your styles, favicon,
                    logo and attribution in
                    <code>applications/junction/</code>
                    and build a
                    <a href="#custom-junction">custom Junction</a>. Small
                    overrides also work in
                    <code>config/junction/dist/assets/css/custom.css</code>
                    and
                    <code>config/junction/dist/assets/js/custom.js</code>.
                    Every other file in
                    <code>config/junction/dist/</code>
                    is replaced.</p>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Loom Threads</strong></h6>
                  <p class="small text-muted mb-0">Each Thread is its own Tribe
                    folder with its own Junction. Upgrade every Thread from its
                    own Version upgrades window.</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

    </div>

    {{! ── Quick Reference ── }}
    <div class="section-divider mb-4">
      <span class="section-label">QUICK REFERENCE</span>
    </div>

    <div class="row g-3 mb-4">
      <div class="col-md-6">
        <div class="alert alert-dark mb-0">
          <h5 class="mb-2">Where</h5>
          <p class="mb-0">
            <strong>Junction:</strong>
            3 dots menu → Version upgrades, or the versions in the footer<br />
            <strong>Custom Junction:</strong>
            <code>applications/junction/</code>
            → Build → Update<br />
            <strong>After framework changes:</strong>
            <code>docker compose up -d</code>
          </p>
        </div>
      </div>
      <div class="col-md-6">
        <div class="alert alert-dark mb-0">
          <h5 class="mb-2">Never Replaced</h5>
          <p class="mb-0">
            <code>.env</code>
            &nbsp;·&nbsp;
            <code>docker-compose.yml</code>
            &nbsp;·&nbsp;
            <code>applications/</code>
            &nbsp;·&nbsp;
            <code>uploads/</code>
            &nbsp;·&nbsp;
            <code>logs/</code>
            &nbsp;·&nbsp;
            <code>config/mysql/my.cnf</code>
          </p>
        </div>
      </div>
    </div>

    <ManualFooter />

  </div>
</div>

<ManualScripts />
</template>
