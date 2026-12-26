import { pageTitle } from 'ember-page-title';
import { LinkTo } from '@ember/routing';
import ManualHeader from '../components/manual-header';
import ManualFooter from '../components/manual-footer';
import ManualPageNav from '../components/manual-page-nav';
import ManualScripts from '../components/manual-scripts';

<template>
{{pageTitle "Vhost"}}

<div class="tribe-manual">
  <ManualHeader />

  <ManualPageNav @activePage="vhost" />

  <div class="container pb-5">

    <div class="alert alert-dark mb-4">
      <div class="row align-items-center">
        <div class="col-md-8">
          <h5 class="mb-1"><i class="fa-solid fa-server me-2"></i>Vhost: Nginx
            Domain Virtual Hosting</h5>
          <p class="mb-0 small text-muted">Installs host-level nginx reverse
            proxies for the Tribe stack and requests certificates with
            certbot. Reads every domain from
            <code>.env</code>. Does not touch Docker — assumes the stack is
            already running and publishing services to their host ports.</p>
        </div>
        <div class="col-md-4 text-md-end mt-2 mt-md-0">
          <span class="badge bg-dark me-1">nginx</span>
          <span class="badge bg-dark me-1">certbot</span>
          <span class="badge bg-dark">Node.js</span>
        </div>
      </div>
    </div>

    <div class="steps-container mb-5">

      <div
        class="step-card open"
        data-step-name="Vhost concept architecture nginx reverse proxy services ports domains env"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge"><i
              class="fa-solid fa-diagram-project"
            ></i></span>
          <span class="step-title">Architecture Overview</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p><code>vhost</code>
            is a single Node.js CLI file in the project root. It maps each
            service's domain in
            <code>.env</code>
            to the service's host port:</p>
          <div class="table-responsive mb-3">
            <table class="table table-sm small mb-0">
              <thead>
                <tr>
                  <th>Service</th>
                  <th>Domain from</th>
                  <th>Port from (default)</th>
                  <th>www alias</th>
                </tr>
              </thead>
              <tbody>
                <tr><td>tribe</td><td><code>BARE_URL</code></td><td><code
                    >TRIBE_PORT</code>
                    (12000)</td><td>—</td></tr>
                <tr><td>junction</td><td><code>JUNCTION_URL</code></td><td><code
                    >JUNCTION_PORT</code>
                    (12002)</td><td>—</td></tr>
                <tr><td>dist</td><td><code>DIST_URL</code></td><td><code
                    >DIST_PORT</code>
                    (12003)</td><td>Offered</td></tr>
                <tr><td>dist-php</td><td><code>DIST_PHP_URL</code></td><td
                  ><code>DIST_PHP_PORT</code>
                    (12004)</td><td>Offered</td></tr>
                <tr><td>serve</td><td><code>SERVE_URL</code></td><td><code
                    >SERVE_PORT</code>
                    (12005)</td><td>—</td></tr>
                <tr><td>plausible (Loom, Plausible on)</td><td><code
                    >PLAUSIBLE_BASE_URL</code></td><td><code
                    >PLAUSIBLE_PORT</code>
                    (12010)</td><td>—</td></tr>
                <tr><td>phpmyadmin</td><td><code
                    >PHPMYADMIN_URL</code></td><td><code
                    >PHPMYADMIN_PORT</code>
                    (12001)</td><td>—</td></tr>
                <tr><td>centrifugo (Centrifugo on)</td><td><code
                    >CENTRIFUGO_URL</code></td><td><code
                    >CENTRIFUGO_PORT</code>
                    (12008)</td><td>—</td></tr>
              </tbody>
            </table>
          </div>
          <div class="row g-3 mb-3">
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>Which domains are used</strong></h6>
                  <ul class="small mb-0">
                    <li>A value may include a scheme and port.
                      <code>vhost</code>
                      uses only the hostname.</li>
                    <li><code>BARE_URL</code>
                      must be a public domain. The other services are skipped
                      when their variable is empty.</li>
                    <li>IP addresses, hostnames without a dot, and the
                      Env File Maker's examples such as
                      <code>junction.domain.tld</code>
                      count as empty.</li>
                    <li>centrifugo is offered only while
                      <code>docker-compose.yml</code>
                      includes
                      <code>config/centrifugo/docker-compose.centrifugo.yml</code>, and
                      plausible only while it includes
                      <code>config/plausible/docker-compose.plausible.yml</code>.</li>
                  </ul>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item h-100">
                <div class="card-body">
                  <h6 class="mb-2"><strong>What vhost does</strong></h6>
                  <ul class="small mb-0">
                    <li>Writes
                      <code>/etc/nginx/sites-available/&lt;domain&gt;</code>
                      and symlinks it into
                      <code>sites-enabled</code></li>
                    <li>Checks the configuration with
                      <code>nginx -t</code>
                      and reloads nginx</li>
                    <li>Runs
                      <code>certbot --nginx --redirect</code>
                      for the domain and its alias</li>
                    <li>Never touches a domain that nginx already serves</li>
                  </ul>
                </div>
              </div>
            </div>
          </div>
          <div class="alert alert-light mb-0">
            <strong>nginx block:</strong>
            Each generated server block proxies to
            <code>BIND_ADDRESS</code>
            on the service's port, or to
            <code>127.0.0.1</code>
            when
            <code>BIND_ADDRESS</code>
            is empty or
            <code>0.0.0.0</code>. It sets WebSocket upgrade headers,
            <code>client_max_body_size 2048M</code>
            and 300 s timeouts. certbot rewrites the block to add SSL.
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Vhost prerequisites root nginx certbot docker stack running DNS"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">1</span>
          <span class="step-title">Prerequisites</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>Before running
            <code>vhost</code>, ensure the following are in place on the host.
            <LinkTo @route="ubuntu">Ubuntu: Server Setup</LinkTo>
            installs all of them.</p>
          <div class="row g-3">
            <div class="col-md-3">
              <div class="card method-item h-100">
                <div class="card-body">
                  <code>docker compose up -d</code>
                  <p class="small text-muted mb-0 mt-1">The stack must be
                    running and publishing services to their host ports</p>
                </div>
              </div>
            </div>
            <div class="col-md-3">
              <div class="card method-item h-100">
                <div class="card-body">
                  <code>nginx</code>
                  <p class="small text-muted mb-0 mt-1">Host nginx installed and
                    owning ports 80 and 443</p>
                </div>
              </div>
            </div>
            <div class="col-md-3">
              <div class="card method-item h-100">
                <div class="card-body">
                  <code>certbot</code>
                  <p class="small text-muted mb-0 mt-1">certbot +
                    python3-certbot-nginx installed, and every domain's DNS
                    pointing at this server</p>
                </div>
              </div>
            </div>
            <div class="col-md-3">
              <div class="card method-item h-100">
                <div class="card-body">
                  <code>root</code>
                  <p class="small text-muted mb-0 mt-1">Run with
                    <code>sudo</code>
                    — writing
                    <code>/etc/nginx</code>
                    and invoking certbot require elevated privileges</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Vhost configure env domains contact email ports portmap"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">2</span>
          <span class="step-title">Configure Environment</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>Set the domains in
            <code>.env</code>. The
            <LinkTo @route="env">Env File Maker</LinkTo>
            writes every variable that
            <code>vhost</code>
            reads. To edit an existing file:</p>
          <div class="command-block mb-2">
            <button
              class="btn btn-sm copy-btn-block"
              onclick="copyCmd('nano .env', this)"
              type="button"
            >Copy</button>
            <code>nano .env</code>
          </div>
          <p class="mt-3 mb-2">Confirm the ports Docker published —
            <code>vhost</code>
            reads the port variables from
            <code>.env</code>, so they must match:</p>
          <div class="command-block mb-3">
            <button
              class="btn btn-sm copy-btn-block"
              onclick="copyCmd('node portmap', this)"
              type="button"
            >Copy</button>
            <code><span class="comment"># Lists every container → host port
                mapping</span><br />node portmap</code>
          </div>
          <div class="row g-3">
            <div class="col-md-6">
              <div class="card method-item">
                <div class="card-body">
                  <code>CONTACT_EMAIL</code>
                  <p class="small text-muted mb-0 mt-1">Used by certbot for
                    Let's Encrypt registration and expiry notices</p>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card method-item">
                <div class="card-body">
                  <code>PROJECT_NAME</code>
                  <p class="small text-muted mb-0 mt-1">Optional — defaults to
                    <code>tribe</code>. Shown in the installer header.</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Vhost install domains nginx certbot SSL tribe junction dist alias"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">3</span>
          <span class="step-title">Install (Interactive)</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <div class="command-block">
            <button
              class="btn btn-sm copy-btn-block"
              onclick="copyCmd('sudo node vhost', this)"
              type="button"
            >Copy</button>
            <code>sudo node vhost</code>
          </div>
          <p class="mt-3 mb-2">The installer works in two steps:</p>
          <ol class="small">
            <li>It shows the Tribe domain, then asks
              <code>Install &lt;service&gt; (&lt;domain&gt;)? [Y/n]</code>
              for every other service that has a domain. For dist and
              dist-php, it also asks whether to add a
              <code>www.</code>
              alias.</li>
            <li>It shows the working directory and every domain with its
              upstream, and asks
              <code>Proceed?</code>. It then writes, enables and reloads each
              nginx site and runs certbot for it.</li>
          </ol>
          <div class="alert alert-warning mb-3">
            <strong>Never replaces existing sites.</strong>
            If a domain or its alias already has a file in
            <code>/etc/nginx/sites-available/</code>
            or
            <code>sites-enabled/</code>, or is already listed in a
            <code>server_name</code>
            in
            <code>sites-enabled/</code>,
            <code>conf.d/</code>
            or
            <code>nginx.conf</code>, that service is skipped with a
            warning.
          </div>
          <div class="alert alert-info mb-0">
            <strong>If certbot fails:</strong>
            nginx keeps serving the domain on port 80. Fix DNS and run
            <code>certbot --nginx -d &lt;domain&gt;</code>
            again.
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Vhost status check nginx sites"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">4</span>
          <span class="step-title">Check Status</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>Show which services have nginx sites in
            <code>sites-enabled</code>:</p>
          <div class="command-block">
            <button
              class="btn btn-sm copy-btn-block"
              onclick="copyCmd('node vhost status', this)"
              type="button"
            >Copy</button>
            <code>node vhost status</code>
          </div>
          <p class="mt-3 mb-0 small text-muted">Each service is listed with its
            port, followed by the site files that
            <code>vhost</code>
            wrote for it, or marked as having no nginx site.</p>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Vhost uninstall remove nginx site domain certbot delete"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge">5</span>
          <span class="step-title">Uninstall</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <p>Remove the nginx site for one domain. The script prompts for the
            exact
            <code>server_name</code>
            and reloads nginx afterwards:</p>
          <div class="command-block">
            <button
              class="btn btn-sm copy-btn-block"
              onclick="copyCmd('sudo node vhost uninstall', this)"
              type="button"
            >Copy</button>
            <code>sudo node vhost uninstall</code>
          </div>
          <div class="alert alert-warning mt-3 mb-0">
            <strong>Certificates are not removed.</strong>
            Only the nginx site file and its symlink are deleted. Use
            <code>certbot delete</code>
            separately to clean up issued certificates.
          </div>
          <div class="alert alert-light mt-3 mb-0">
            <strong>After switching Centrifugo off:</strong>
            the nginx site of
            <code>CENTRIFUGO_URL</code>, such as
            <code>ws.domain.tld</code>, stays. Run
            <code>sudo node vhost uninstall</code>
            in the project folder and enter that domain to remove it.
          </div>
        </div>
      </div>

      <div
        class="step-card"
        data-step-name="Vhost command reference all commands node vhost install status uninstall"
      >
        <div class="step-header" onclick="toggleStep(this)">
          <span class="step-badge"><i class="fa-solid fa-terminal"></i></span>
          <span class="step-title">Command Reference</span>
          <i class="fa-solid fa-chevron-down step-chevron"></i>
        </div>
        <div class="step-body">
          <div class="row g-3">
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <div class="command-block mb-2">
                    <button
                      class="btn btn-sm copy-btn-block"
                      onclick="copyCmd('sudo node vhost', this)"
                      type="button"
                    >Copy</button>
                    <code>sudo node vhost</code>
                  </div>
                  <p class="small text-muted mb-0">Interactive install (same as
                    <code>node vhost install</code>)</p>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <div class="command-block mb-2">
                    <button
                      class="btn btn-sm copy-btn-block"
                      onclick="copyCmd('node vhost status', this)"
                      type="button"
                    >Copy</button>
                    <code>node vhost status</code>
                  </div>
                  <p class="small text-muted mb-0">Show which services have
                    nginx sites</p>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card method-item h-100">
                <div class="card-body">
                  <div class="command-block mb-2">
                    <button
                      class="btn btn-sm copy-btn-block"
                      onclick="copyCmd('sudo node vhost uninstall', this)"
                      type="button"
                    >Copy</button>
                    <code>sudo node vhost uninstall</code>
                  </div>
                  <p class="small text-muted mb-0">Remove an nginx site by
                    domain name</p>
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
