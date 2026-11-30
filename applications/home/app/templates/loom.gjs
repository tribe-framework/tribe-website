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
						(one Compose stack per tenant). There is no CLI. A Thread is a
						directory you copy, configure, and bring up with
						<code>docker compose</code>.</p>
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
										<li>Plausible — shared analytics, added by the Loom overlay</li>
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
										<li>Cronicle and Centrifugo</li>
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
      - config/docker-compose.loom.yml
    project_directory: .</code></pre>
									<p class="small text-muted mb-0">The overlay declares the
										network
										<code>external: true</code>
										and publishes MySQL (<code>3306</code>) and Tika
										(<code>9998</code>) on
										<code>ADMIN_BIND_ADDRESS</code>
										for admin access. It also adds Plausible
										(<code>PLAUSIBLE_PORT</code>, default
										<code>12005</code>), which the standard stack does not
										include.</p>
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
    project_directory: .</code></pre>
									<p class="small text-muted mb-0">Ports default to
										<code>13000</code>–<code>13009</code>. Give each Thread
										its own block of 10.</p>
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
						<LinkTo @route="env">Env File Maker</LinkTo>. In a Thread's
						<code>.env</code>, set
						<code>LOOM_PROJECT_NAME</code>
						to the shared stack's
						<code>PROJECT_NAME</code>, and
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

		</div>

		<ManualFooter />

	</div>
</div>

<ManualScripts />
</template>
