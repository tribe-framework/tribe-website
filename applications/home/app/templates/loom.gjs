import { LinkTo } from '@ember/routing';
import ManualHeader from '../components/manual-header';
import ManualFooter from '../components/manual-footer';
import ManualPageNav from '../components/manual-page-nav';
import ManualScripts from '../components/manual-scripts';

<template>
<div class="tribe-manual">
	<ManualHeader />

	<ManualPageNav @activePage="loom" />

	<div class="container pb-5">

		<div class="alert alert-dark mb-4">
			<h5 class="alert-heading mb-1">
				<i class="fa-solid fa-layer-group me-2"></i>Loom: Multi Tribe Hosting
			</h5>
			<p class="mb-0 small">
				One shared services stack. Many isolated Threads. Each Thread is a
				plain Docker Compose stack running a full Tribe and Junction instance
				with its own database, uploads, ports, and static and PHP
				distribution sites.
			</p>
			<div class="mt-2">
				<span class="badge bg-dark me-1">MySQL</span>
				<span class="badge bg-dark me-1">Tika</span>
				<span class="badge bg-dark me-1">Plausible</span>
				<span class="badge bg-dark me-1">Caddy</span>
				<span class="badge bg-dark">Docker</span>
			</div>
		</div>

		<div class="steps-container mb-5">

			<div
				class="step-card open"
				data-step-name="Loom concept architecture threads shared services compose stack"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge"><i
							class="fa-solid fa-diagram-project"
						></i></span>
					<span class="step-title">Architecture Overview</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p>Loom separates
						<strong>shared services</strong>
						(run once) from
						<strong>Threads</strong>
						(one Compose stack per tenant). A Thread is a directory next to
						the shared stack with its own
						<code>docker-compose.yml</code>
						and
						<code>.env</code>. Create Threads from Junction's Threads page,
						or copy and configure one by hand.</p>
					<div class="row g-3 mb-3">
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Shared services</strong></h6>
									<p class="small text-muted mb-1">Your existing Tribe
										<code>docker-compose.yml</code>, started once:</p>
									<ul class="small mb-0">
										<li>MySQL — one instance holding every Thread database</li>
										<li>Tika — document text extraction</li>
										<li>phpMyAdmin, Typesense — shared, Threads don't run their
											own</li>
										<li>Plausible — shared analytics, optional and off by default</li>
									</ul>
								</div>
							</div>
						</div>
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Per Thread</strong></h6>
									<p class="small text-muted mb-1">Started with
										<code>docker compose up -d</code>
										inside the Thread directory:</p>
									<ul class="small mb-0">
										<li>Its own MySQL database and least-privilege user</li>
										<li>Tribe, Junction, Dist (static) and Dist-PHP sites, each
											behind its own Caddy</li>
										<li>Centrifugo and Cronicle, each when switched on</li>
										<li><code>docker-compose.yml</code>,
											<code>.env</code>, uploads, and logs</li>
									</ul>
								</div>
							</div>
						</div>
					</div>
					<div class="alert alert-light mb-3">
						<strong>How a Thread reaches the shared services:</strong>
						a Thread's containers join the same Docker network as the shared
						stack — the network is declared
						<code>external: true</code>
						and named after the shared stack's
						<code>PROJECT_NAME</code>. MySQL and Tika are then reached by
						container name (<code>DB_HOST</code>,
						<code>TIKA_HOST</code>), no published host ports required.
					</div>
					<div class="row g-3 mb-3">
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Shared stack setup</strong></h6>
									<p class="small text-muted mb-2">In the shared stack's
										<code>docker-compose.yml</code>, uncomment the Loom
										overlay:</p>
									<pre class="small bg-light p-2 mb-2"><code>include:
  - path:
      - config/docker-compose.tribe.yml
      # - config/centrifugo/docker-compose.centrifugo.yml
      # - config/cronicle/docker-compose.cronicle.yml
      - config/docker-compose.loom.yml
      # - config/plausible/docker-compose.plausible.yml
    project_directory: .</code></pre>
									<p class="small text-muted mb-0">The overlay declares the
										network
										<code>external: true</code>
										and publishes MySQL (<code>3306</code>) and Tika
										(<code>9998</code>) on
										<code>ADMIN_BIND_ADDRESS</code>
										for admin access. Plausible
										(<code>PLAUSIBLE_PORT</code>, default
										<code>12005</code>) is off by default. It runs only while
										<code>config/plausible/docker-compose.plausible.yml</code>
										is included. Switch it with
										<code>sudo node loomd plausible on|off</code>.</p>
								</div>
							</div>
						</div>
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Thread setup</strong></h6>
									<p class="small text-muted mb-2">Each Thread is a separate
										copy of the Tribe template. In its
										<code>docker-compose.yml</code>, replace the standard stack
										with the Thread stack:</p>
									<pre class="small bg-light p-2 mb-2"><code>include:
  - path:
      - config/docker-compose.thread.yml
      # - config/centrifugo/docker-compose.centrifugo.yml
      # - config/cronicle/docker-compose.cronicle.yml
    project_directory: .</code></pre>
									<p class="small text-muted mb-0">Each Thread takes its own
										block of 10 ports inside the shared stack's
										<code>THREAD_PORT_RANGE</code>
										(default
										<code>13000-13999</code>).</p>
								</div>
							</div>
						</div>
					</div>
					<div class="alert alert-light mb-3">
						<strong>Environment:</strong>
						generate the shared stack's
						<code>.env</code>
						with the
						<strong>loom</strong>
						target and each Thread's with the
						<strong>thread</strong>
						target of the
						<LinkTo @route="env">Env File Maker</LinkTo>. The loom target
						writes
						<code>THREAD_PORT_RANGE</code>, the ports from which Threads get
						their blocks of 10. In a Thread's
						<code>.env</code>, set
						<code>LOOM_PROJECT_NAME</code>
						to the shared stack's
						<code>PROJECT_NAME</code>,
						<code>LOOM_DIR</code>
						to the absolute path of the shared stack's folder, and
						<code>DB_ROOT_PASSWORD</code>
						to the shared stack's root password. The Thread's
						<code>setup</code>
						container uses it to create the Thread's database and user in
						the shared MySQL.
					</div>
					<div class="card method-item">
						<div class="card-body">
							<h6 class="mb-2"><strong>Create the shared network first</strong></h6>
							<p class="small text-muted mb-2">
								Because the network is declared
								<code>external: true</code>, Docker Compose expects it to
								already exist and will refuse to start any stack — shared
								services or Threads — until it does. Before running
								<code>docker compose up -d</code>
								for the first time, create it manually with the shared
								stack's
								<code>PROJECT_NAME</code>:
							</p>
							<div class="command-block mb-2">
								<button
									class="btn btn-sm copy-btn-block"
									onclick="copyCmd('docker network create <PROJECT_NAME>_network', this)"
									type="button"
								>Copy</button>
								<code>docker network create
									&lt;PROJECT_NAME&gt;_network</code>
							</div>
							<p class="small text-muted mb-0">This only needs to be done
								once per server. Every Thread and the shared stack then join
								this same network by name.</p>
						</div>
					</div>
				</div>
			</div>

			<div
				class="step-card"
				data-step-name="Loom loomd install host agent systemd socket junction threads"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge">1</span>
					<span class="step-title">Install loomd</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p><code>loomd</code>
						is a small Node.js service in the shared stack's folder. It
						creates and starts Threads and installs their domains for
						Junction. It runs on the host as root, so the web containers stay
						unprivileged and never get the Docker socket. Install it once:</p>
					<div class="command-block mb-3">
						<button
							class="btn btn-sm copy-btn-block"
							onclick="copyCmd('sudo node loomd install', this)"
							type="button"
						>Copy</button>
						<code>sudo node loomd install</code>
					</div>
					<div class="row g-3">
						<div class="col-md-4">
							<div class="card method-item h-100">
								<div class="card-body">
									<code>systemd</code>
									<p class="small text-muted mb-0 mt-1">Installs and starts
										<code>loomd-&lt;PROJECT_NAME&gt;.service</code></p>
								</div>
							</div>
						</div>
						<div class="col-md-4">
							<div class="card method-item h-100">
								<div class="card-body">
									<code>.loomd/loomd.sock</code>
									<p class="small text-muted mb-0 mt-1">Junction reaches loomd
										through this socket, via
										<code>loom.php</code>, only after you sign in</p>
								</div>
							</div>
						</div>
						<div class="col-md-4">
							<div class="card method-item h-100">
								<div class="card-body">
									<code>docker git unzip nginx certbot</code>
									<p class="small text-muted mb-0 mt-1">Required on the host.
										<LinkTo @route="ubuntu">Ubuntu: Server Setup</LinkTo>
										installs all of them.</p>
								</div>
							</div>
						</div>
					</div>
					<div class="alert alert-light mt-3 mb-0">
						<strong>Loom only:</strong>
						loomd refuses to install unless the shared stack's
						<code>docker-compose.yml</code>
						includes
						<code>config/docker-compose.loom.yml</code>. Junction shows the
						Threads menu item only in that case.
					</div>
				</div>
			</div>

			<div
				class="step-card"
				data-step-name="Loom create thread junction env ports range release compose up"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge">2</span>
					<span class="step-title">Create a Thread from Junction</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p>Open Junction of the shared stack and choose
						<strong>Threads</strong>
						from the menu. The New Thread form is a Thread
						<code>.env</code>
						generator. Enter a name and the URLs; passwords are generated.
						The name can use hyphens, underscores, spaces or camel case:
						<code>my-project</code>,
						<code>my_project</code>,
						<code>my project</code>
						and
						<code>myProject</code>
						all give the folder
						<code>my-project</code>
						and
						<code>PROJECT_NAME=my_project</code>. Hyphens in
						<code>DB_PASS</code>
						become underscores.
						<strong>Create and start</strong>
						then:</p>
					<ol class="small">
						<li>Checks that the port block is still free</li>
						<li>Refuses the name if Docker has any container of a Compose
							project named after the folder, or any container named
							<code>&lt;project_name&gt;_…</code></li>
						<li>Refuses the name if the shared MySQL has
							<code>&lt;project_name&gt;_db</code>
							or
							<code>&lt;project_name&gt;_user</code></li>
						<li>Downloads the latest tagged Tribe release from GitHub into
							<code>&lt;parent folder&gt;/&lt;folder-name&gt;</code></li>
						<li>Writes the Thread stack
							<code>docker-compose.yml</code>
							and the
							<code>.env</code></li>
						<li>Gives the folder to the owner of the shared stack's folder</li>
						<li>Runs
							<code>docker compose up -d</code></li>
					</ol>
					<div class="alert alert-light mb-3">
						<strong>Port detection:</strong>
						loomd proposes the first block of 10 inside
						<code>THREAD_PORT_RANGE</code>
						where no port appears in the
						<code>.env</code>
						of any folder next to the shared stack and no port is in use on
						the host. You can pick another free block.
					</div>
					<div class="alert alert-light mb-0">
						<strong>Copied from the shared stack:</strong>
						<code>LOOM_PROJECT_NAME</code>,
						<code>LOOM_DIR</code>,
						<code>DB_HOST</code>,
						<code>TIKA_HOST</code>,
						<code>PHPMYADMIN_PORT</code>,
						<code>BIND_ADDRESS</code>,
						<code>ADMIN_BIND_ADDRESS</code>,
						<code>DEFAULT_TIMEZONE</code>
						and
						<code>DB_ROOT_PASSWORD</code>. The root password is written
						into the Thread's
						<code>.env</code>
						on the server and is never sent to the browser.
					</div>
				</div>
			</div>

			<div
				class="step-card"
				data-step-name="Loom thread domains vhost nginx certbot dns start stop restart log"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge">3</span>
					<span class="step-title">Domains and Thread Controls</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p>Each Thread row lists its containers and the domains in its
						<code>.env</code>, with nginx and certificate state. Once DNS
						points at the server, tick the services and
						<code>www.</code>
						aliases and choose
						<strong>Install domains</strong>. loomd runs the shared stack's
						<code>vhost</code>
						for the Thread:</p>
					<div class="command-block mb-3">
						<code>node vhost install --dir=&lt;thread&gt; --yes
							--services=tribe,junction --www=dist</code>
					</div>
					<p class="mb-3"><strong>Start</strong>,
						<strong>Restart</strong>
						and
						<strong>Stop</strong>
						run
						<code>docker compose up -d</code>,
						<code>restart</code>
						and
						<code>stop</code>
						in the Thread folder. Every job streams its output into the page.
						loomd runs one job at a time.</p>
					<div class="alert alert-light mb-0">
						<strong>Never touches served domains.</strong>
						A domain is refused when any file in
						<code>sites-enabled</code>,
						<code>conf.d</code>
						or
						<code>nginx.conf</code>
						already lists it in
						<code>server_name</code>.
						<LinkTo @route="vhost">sudo node vhost</LinkTo>
						skips such a domain too.
					</div>
				</div>
			</div>

			<div
				class="step-card"
				data-step-name="Loom centrifugo cronicle optional switch on off thread loomd junction ws domain scheduler"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge">4</span>
					<span class="step-title">Centrifugo and Cronicle</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p>Centrifugo and Cronicle are optional and switched off in a new
						Thread. Each one is on while the Thread's
						<code>docker-compose.yml</code>
						includes its compose file:</p>
					<ul class="small">
						<li>Centrifugo:
							<code>config/centrifugo/docker-compose.centrifugo.yml</code></li>
						<li>Cronicle:
							<code>config/cronicle/docker-compose.cronicle.yml</code></li>
					</ul>
					<p>Switch each one from the Thread row in Junction with
						<strong>Switch on</strong>
						or
						<strong>Switch off</strong>, or with loomd on the host:</p>
					<div class="command-block mb-2">
						<button
							class="btn btn-sm copy-btn-block"
							onclick="copyCmd('sudo node loomd centrifugo on my-thread', this)"
							type="button"
						>Copy</button>
						<code>sudo node loomd centrifugo on &lt;thread&gt;</code>
					</div>
					<div class="command-block mb-3">
						<button
							class="btn btn-sm copy-btn-block"
							onclick="copyCmd('sudo node loomd cronicle off my-thread', this)"
							type="button"
						>Copy</button>
						<code>sudo node loomd cronicle off &lt;thread&gt;</code>
					</div>
					<p>Without a Thread name, the command switches the shared stack's
						own Centrifugo or Cronicle.</p>
					<div class="row g-3 mb-3">
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Switch on</strong></h6>
									<ol class="small mb-0">
										<li>Adds the compose file to the include paths, or
											uncomments it</li>
										<li>Runs
											<code>docker compose up -d centrifugo</code>
											or
											<code>docker compose up -d cronicle</code></li>
										<li>Restores
											<code>docker-compose.yml</code>
											when the container does not start</li>
									</ol>
								</div>
							</div>
						</div>
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Switch off</strong></h6>
									<ol class="small mb-0">
										<li>Runs
											<code>docker compose rm --stop --force</code>
											for the container</li>
										<li>Comments the compose file out in the include
											paths</li>
										<li>Keeps its data in
											<code>uploads/centrifugo/</code>
											or
											<code>uploads/cronicle/</code></li>
									</ol>
								</div>
							</div>
						</div>
					</div>
					<p>While Centrifugo is off, the centrifugo domain is not offered
						under
						<strong>Install domains</strong>, and
						<code>socket.php</code>
						answers
						<code>503</code>. The Centrifugo and Cronicle variables stay in
						the
						<code>.env</code>, so switching on again needs no new values.
						Set
						<code>CENTRIFUGO_URL</code>
						before installing its domain.</p>
					<div class="alert alert-light mb-0">
						<strong>The ws. domain stays.</strong>
						Switching Centrifugo off does not remove the nginx site of
						<code>CENTRIFUGO_URL</code>. Remove it with
						<LinkTo @route="vhost">sudo node vhost uninstall</LinkTo>.
						A Thread on a framework version without these compose files
						shows no switch until its framework is updated.
					</div>
				</div>
			</div>

			<div
				class="step-card"
				data-step-name="Loom existing threads detection manual threads loom project name"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge">5</span>
					<span class="step-title">Existing Threads</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p>Threads installed by hand appear on the Threads page without any
						import. loomd lists every folder next to the shared stack that
						meets both conditions:</p>
					<ul class="small">
						<li>Its
							<code>docker-compose.yml</code>
							includes
							<code>config/docker-compose.thread.yml</code></li>
						<li>Its
							<code>.env</code>
							sets
							<code>LOOM_PROJECT_NAME</code>
							to the shared stack's
							<code>PROJECT_NAME</code></li>
					</ul>
					<p class="mb-0">The ports in every folder's
						<code>.env</code>
						count as taken, whether or not that folder is a Thread.</p>
				</div>
			</div>

			<div
				class="step-card"
				data-step-name="Loom custom junction build dist.zip applications junction threads LOOM_DIR loom-junction"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge">6</span>
					<span class="step-title">Custom Junction</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p>Put your
						<code>app.scss</code>,
						<code>favicon.png</code>,
						<code>attribution.gjs</code>
						and logo components in the shared stack's
						<code>applications/junction/</code>, and build them from the
						shared stack's Version upgrades window, as described in
						<LinkTo @route="upgrade">Upgrade Tribe</LinkTo>. The build
						writes
						<code>uploads/.versions/junction-custom/dist.zip</code>
						in the shared stack's folder.</p>
					<ul class="small">
						<li>Each Thread mounts that folder read-only at
							<code>/var/www/loom-junction</code>
							in its
							<code>php_tribe</code>, through
							<code>LOOM_DIR</code>
							in its
							<code>.env</code>.</li>
						<li>A new Thread starts with the shared stack's custom build when
							one exists, and with Junction from GitHub otherwise.</li>
						<li>An existing Thread shows the shared stack's build as its
							<strong>Loom</strong>
							source in its own Version upgrades window, and installs it
							from there with
							<strong>Update</strong>.</li>
						<li>The shared stack only prepares the dist. It never updates a
							Thread's Junction.</li>
						<li>A Thread with its own files in its own
							<code>applications/junction/</code>
							builds and installs its own dist, and ignores the shared
							stack's build.</li>
					</ul>
					<div class="alert alert-light mb-0">
						<strong>Threads created before this change:</strong>
						add
						<code>LOOM_DIR=&lt;absolute path of the shared stack's folder&gt;</code>
						to the Thread's
						<code>.env</code>, then run
						<code>docker compose up -d</code>
						in the Thread's folder. Without
						<code>LOOM_DIR</code>, the Thread keeps installing Junction
						from GitHub.
					</div>
				</div>
			</div>

			<div
				class="step-card"
				data-step-name="Loom loomd command reference install uninstall status centrifugo cronicle plausible analytics"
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
											onclick="copyCmd('sudo node loomd install', this)"
											type="button"
										>Copy</button>
										<code>sudo node loomd install</code>
									</div>
									<p class="small text-muted mb-0">Install and start the
										systemd service</p>
								</div>
							</div>
						</div>
						<div class="col-md-4">
							<div class="card method-item h-100">
								<div class="card-body">
									<div class="command-block mb-2">
										<button
											class="btn btn-sm copy-btn-block"
											onclick="copyCmd('node loomd status', this)"
											type="button"
										>Copy</button>
										<code>node loomd status</code>
									</div>
									<p class="small text-muted mb-0">Show the service state,
										socket, Threads folder, port range, and which of Centrifugo,
										Cronicle and Plausible are on in the shared stack and each
										Thread</p>
								</div>
							</div>
						</div>
						<div class="col-md-4">
							<div class="card method-item h-100">
								<div class="card-body">
									<div class="command-block mb-2">
										<button
											class="btn btn-sm copy-btn-block"
											onclick="copyCmd('sudo node loomd uninstall', this)"
											type="button"
										>Copy</button>
										<code>sudo node loomd uninstall</code>
									</div>
									<p class="small text-muted mb-0">Remove the service.
										Threads keep running.</p>
								</div>
							</div>
						</div>
						<div class="col-md-4">
							<div class="card method-item h-100">
								<div class="card-body">
									<div class="command-block mb-2">
										<button
											class="btn btn-sm copy-btn-block"
											onclick="copyCmd('sudo node loomd centrifugo on', this)"
											type="button"
										>Copy</button>
										<code>sudo node loomd centrifugo on|off [thread]</code>
									</div>
									<p class="small text-muted mb-0">Switch Centrifugo for a
										Thread, or for the shared stack without a name</p>
								</div>
							</div>
						</div>
						<div class="col-md-4">
							<div class="card method-item h-100">
								<div class="card-body">
									<div class="command-block mb-2">
										<button
											class="btn btn-sm copy-btn-block"
											onclick="copyCmd('sudo node loomd cronicle on', this)"
											type="button"
										>Copy</button>
										<code>sudo node loomd cronicle on|off [thread]</code>
									</div>
									<p class="small text-muted mb-0">Switch Cronicle for a
										Thread, or for the shared stack without a name</p>
								</div>
							</div>
						</div>
						<div class="col-md-4">
							<div class="card method-item h-100">
								<div class="card-body">
									<div class="command-block mb-2">
										<button
											class="btn btn-sm copy-btn-block"
											onclick="copyCmd('sudo node loomd plausible on', this)"
											type="button"
										>Copy</button>
										<code>sudo node loomd plausible on|off</code>
									</div>
									<p class="small text-muted mb-0">Switch the shared stack's
										Plausible. Switching on adds
										<code>config/plausible/docker-compose.plausible.yml</code>
										and starts its four containers. Switching off removes
										the containers and comments the line out. Data in
										<code>uploads/plausible/</code>
										stays.</p>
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