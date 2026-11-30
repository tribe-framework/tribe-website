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
            updates the Tribe framework, Junction and the Tribe packages. It
            keeps the previous version of each for one revert, and never
            touches your environment, uploads, logs or custom code.</p>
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
            <strong>Version upgrades</strong>. The window shows the installed
            and the latest version of the framework, Junction and the Tribe
            packages, and the previous version that is available for revert.</p>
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
                  <p class="small text-muted mb-2">Downloads
                    <code>dist.zip</code>
                    from
                    <code>tribe-framework/junction</code>
                    and syncs it into
                    <code>config/junction/dist/</code>.</p>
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
                    <code>applications/custom/</code>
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
            on the host.</p>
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
            <code>previous/</code>.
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
                  <p class="small text-muted mb-0">Put Junction overrides in
                    <code>config/junction/dist/assets/css/custom.css</code>
                    and
                    <code>config/junction/dist/assets/js/custom.js</code>.
                    Every other Junction file is replaced.</p>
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
            3 dots menu → Version upgrades<br />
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
