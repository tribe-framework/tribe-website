import { LinkTo } from '@ember/routing';
import ManualHeader from '../components/manual-header';
import ManualFooter from '../components/manual-footer';
import ManualPageNav from '../components/manual-page-nav';
import ManualScripts from '../components/manual-scripts';

<template>
<div class="tribe-manual">
	<ManualHeader />

	<ManualPageNav @activePage="ai" />

	<div class="container pb-5">

		<div class="alert alert-dark mb-4">
			<h5 class="alert-heading mb-1">
				<i class="fa-solid fa-wand-sparkles me-2"></i>All README files in this
				ecosystem are optimised for AI
			</h5>
			<p class="mb-0 small">
				Every repository in the Tribe framework ships a README that has been
				written with AI consumption in mind — comprehensive API documentation,
				clear data models, code patterns and architectural explanations.
				Attaching the right README as context before asking an AI assistant to
				generate code dramatically improves the quality of the output.
			</p>
			<p class="mb-0 small mt-2">
				The READMEs of types.json, ember-tribe, tribe-core and tribe are also
				listed in Junction's
				<strong>Docs</strong>
				window. Open it from the footer or from the header menu, and use
				<strong>Copy URL</strong>
				next to each README.
			</p>
		</div>

		<div class="steps-container mb-5">

			<div
				class="step-card"
				data-step-name="Backend tribe-core README AI context PHP API"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge">1</span>
					<span class="step-title">Backend Projects — attach tribe-core's README</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p>
						When working on anything backend — custom PHP endpoints,
						<code>pushObject</code>
						calls, API integrations, upload handling, or content type queries —
						start every AI session by attaching
						<strong>tribe-core's README</strong>
						as context.
					</p>
					<div class="row g-3">
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>What tribe-core's README covers</strong></h6>
									<ul class="small text-muted mb-0 ps-3">
										<li>All
											<code>\Tribe\Core</code>
											methods:
											<code>pushObject</code>,
											<code>getObject</code>,
											<code>getIDs</code>,
											<code>deleteObject</code>,
											<code>pushObjects</code>
											(batch)</li>
										<li>Full JSON:API endpoint structure and request/response
											formats</li>
										<li>Authentication levels (public, API key, domain
											whitelisting)</li>
										<li>File upload response shapes including image size
											variants and HLS video</li>
										<li>Search parameters, range queries, pagination patterns</li>
										<li>Environment variable requirements</li>
										<li>Centrifugo channels, connection tokens from
											<code>socket.php</code>
											and publishing from PHP</li>
									</ul>
								</div>
							</div>
						</div>
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>How to use it</strong></h6>
									<ol class="small text-muted mb-0 ps-3">
										<li>Open the README at the link below</li>
										<li>Copy its full contents (or download the raw file)</li>
										<li>Paste it as the first message or attachment in your AI
											chat</li>
										<li>Then describe your task — the AI now has the full API
											contract</li>
									</ol>
									<div class="mt-3">
										<a
											href="https://raw.githubusercontent.com/tribe-framework/tribe-core/refs/heads/master/README.md"
											target="_blank"
											class="btn btn-sm btn-outline-dark"
											rel="noopener noreferrer"
										>
											<i class="fa-solid fa-file-lines me-1"></i>tribe-core
											README (raw)
										</a>
										<div class="command-block mt-2 mb-0">
											<button class="btn btn-sm copy-btn-block" onclick="copyCmd('https://raw.githubusercontent.com/tribe-framework/tribe-core/refs/heads/master/README.md', this)" type="button">Copy</button>
											<code class="small text-break">https://raw.githubusercontent.com/tribe-framework/tribe-core/refs/heads/master/README.md</code>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div
				class="step-card"
				data-step-name="Frontend ember-tribe tribe README AI context EmberJS Docker services search uploads realtime Typesense Tika Centrifugo Cronicle deploy"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge">2</span>
					<span class="step-title">Frontend Projects: attach ember-tribe's and
						tribe's READMEs</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p>
						When building or extending a Tribe frontend, attach
						<strong>ember-tribe's README</strong>
						and
						<strong>tribe's README</strong>. ember-tribe's README covers how
						to write the frontend: routes, components, services, forms, file
						upload UI and data querying. tribe's README covers what the Docker
						stack offers that frontend: which services run, which endpoints and
						ports they use, and how to deploy. With both attached, the AI uses
						the stack's search, uploads, real-time messaging and scheduled jobs
						instead of building them again.
					</p>
					<div class="row g-3">
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>What ember-tribe's README covers</strong></h6>
									<ul class="small text-muted mb-3 ps-3">
										<li>The 20+ mandatory code rules (EmberJS 7.x with Vite,
											<code>.gjs</code>
											templates, Bootstrap 5, field access via
											<code>modules</code>, etc.)</li>
										<li>EmberData query patterns:
											<code>modules</code>
											(AND) vs
											<code>filter</code>
											(OR), pagination, sorting</li>
										<li>Route, controller, helper, modifier, service and
											component patterns with real examples</li>
										<li>Input field conventions:
											<code>&lt;Input&gt;</code>,
											<code>&lt;Textarea&gt;</code>,
											<code>ember-power-select</code></li>
										<li>File upload JavaScript pattern and the response shape</li>
										<li><code>storylang.json</code>
											spec format and how to use the CLI</li>
										<li>Real-time messaging with Centrifugo: the realtime service,
											the subscribe modifier and token requests</li>
									</ul>
									<h6 class="mb-2"><strong>What tribe's README covers</strong></h6>
									<ul class="small text-muted mb-0 ps-3">
										<li>How tribe, tribe-core, Junction, types.json and
											ember-tribe fit together</li>
										<li>Every service with its default port and binding</li>
										<li>Frontend features the stack provides: Typesense search,
											upload processing, file fields, Tika text extraction,
											Centrifugo, custom PHP endpoints, Cronicle and Plausible</li>
										<li>How deploys to
											<code>dist</code>
											and
											<code>dist-php</code>
											are served</li>
									</ul>
								</div>
							</div>
						</div>
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Ideal prompt structure</strong></h6>
									<p class="small text-muted mb-2">After attaching both READMEs,
										structure your prompt like this:</p>
									<div class="bg-light p-2 rounded small font-monospace">
										[Paste ember-tribe README]<br />
										[Paste tribe README]<br /><br />
										Here is my types.json: [paste]<br />
										Here is my storylang.json: [paste]<br /><br />
										Build me a route that lists all [type] records, with
										pagination and a search box that uses the stack's search
										endpoint.
									</div>
									<div class="mt-3">
										<a
											href="https://raw.githubusercontent.com/tribe-framework/ember-tribe/refs/heads/master/README.md"
											target="_blank"
											class="btn btn-sm btn-outline-dark"
											rel="noopener noreferrer"
										>
											<i class="fa-solid fa-file-lines me-1"></i>ember-tribe
											README (raw)
										</a>
										<div class="command-block mt-2 mb-3">
											<button class="btn btn-sm copy-btn-block" onclick="copyCmd('https://raw.githubusercontent.com/tribe-framework/ember-tribe/refs/heads/master/README.md', this)" type="button">Copy</button>
											<code class="small text-break">https://raw.githubusercontent.com/tribe-framework/ember-tribe/refs/heads/master/README.md</code>
										</div>
										<a
											href="https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/README.md"
											target="_blank"
											class="btn btn-sm btn-outline-dark"
											rel="noopener noreferrer"
										>
											<i class="fa-solid fa-file-lines me-1"></i>tribe README
											(raw)
										</a>
										<div class="command-block mt-2 mb-0">
											<button class="btn btn-sm copy-btn-block" onclick="copyCmd('https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/README.md', this)" type="button">Copy</button>
											<code class="small text-break">https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/README.md</code>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div
				class="step-card"
				data-step-name="HTML-only websites Flame README AI context HTML Editor Bootstrap"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge">3</span>
					<span class="step-title">HTML-only Websites — attach Flame's README</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p>
						When building a single-file website with no Ember app and no
						backend, attach
						<strong>Flame's README</strong>. It teaches the AI the exact
						document structure the
						<LinkTo @route="html-editor">HTML Editor</LinkTo>
						expects, so the generated file opens cleanly and round-trips
						without losing anything.
					</p>
					<div class="row g-3">
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>What Flame's README covers</strong></h6>
									<ul class="small text-muted mb-0 ps-3">
										<li>Document anatomy:
											<code>head</code>,
											<code>body</code>
											and
											<code>tail</code>
											panes and their assembly order</li>
										<li>Default stack: Bootstrap 5.3.3, FontAwesome 6.5.2,
											animate.css 4.1.1 via jsDelivr</li>
										<li>Theme tokens: fonts, palette, rounded edges, CSS grid,
											negative margins and extended spacers</li>
										<li>Code rules: one top-level
											<code>&lt;nav&gt;</code>, numbered
											<code>&lt;section&gt;</code>
											blocks, one
											<code>&lt;footer&gt;</code>, scripts last</li>
										<li>How an opened
											<code>.html</code>
											file is mapped back into panes</li>
										<li>Starter document and toolbar snippet patterns</li>
									</ul>
								</div>
							</div>
						</div>
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Ideal prompt structure</strong></h6>
									<p class="small text-muted mb-2">After attaching the README,
										structure your prompt like this:</p>
									<div class="bg-light p-2 rounded small font-monospace">
										[Paste Flame README]<br /><br />
										Here is my index.html: [paste]<br /><br />
										Add a pricing section with three cards after
										section-2. Return the complete updated index.html.
									</div>
									<p class="small text-muted mt-2 mb-0">
										Load the result with
										<strong>Open .html</strong>
										in the HTML Editor.
									</p>
									<div class="mt-3">
										<a
											href="https://raw.githubusercontent.com/tribe-framework/flame/refs/heads/master/README.md"
											target="_blank"
											class="btn btn-sm btn-outline-dark"
											rel="noopener noreferrer"
										>
											<i class="fa-solid fa-file-lines me-1"></i>Flame README
											(raw)
										</a>
										<div class="command-block mt-2 mb-0">
											<button class="btn btn-sm copy-btn-block" onclick="copyCmd('https://raw.githubusercontent.com/tribe-framework/flame/refs/heads/master/README.md', this)" type="button">Copy</button>
											<code class="small text-break">https://raw.githubusercontent.com/tribe-framework/flame/refs/heads/master/README.md</code>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div
				class="step-card"
				data-step-name="types.json blueprint AI context data architecture Junction"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge">4</span>
					<span class="step-title">Data Architecture — attach the types.json
						README</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p>
						When designing a new data model, asking an AI to generate a
						<code>types.json</code>
						blueprint, or adding new tracks and modules to an existing project,
						attach the
						<strong>types.json repository README</strong>. It teaches the AI
						every valid field type, relationship pattern and Junction rule.
					</p>
					<div class="row g-3">
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>What types.json's README covers</strong></h6>
									<ul class="small text-muted mb-0 ps-3">
										<li>Full field type reference: all HTML5 input types +
											Junction-specific (<code>editorjs</code>,
											<code>file_uploader</code>,
											<code>single-file</code>,
											<code>csv-file</code>,
											<code>html-file</code>,
											<code>md-file</code>,
											<code>select</code>)</li>
										<li>Five
											<code>var_type</code>
											values and when to use each</li>
										<li>Relationship patterns using
											<code>linked_type</code></li>
										<li>Critical Junction rules:
											<code>sendable: false</code>, file uploader placement,
											reserved names</li>
										<li>SEO and Open Graph module conventions</li>
										<li>A complete worked example (news media blueprint)</li>
									</ul>
								</div>
							</div>
						</div>
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Paste-ready output</strong></h6>
									<p class="small text-muted mb-2">
										The README instructs the AI to return only the raw
										<code>types.json</code>
										object, with no code fences and no surrounding text.
									</p>
									<p class="small text-muted mb-2">
										Copy the response as it is and paste it into
										<strong>Paste a blueprint</strong>
										in Junction. The blueprint is saved as inactive until you
										use it from the blueprints menu.
									</p>
									<a
										href="https://raw.githubusercontent.com/tribe-framework/types.json/refs/heads/master/README.md"
										target="_blank"
										class="btn btn-sm btn-outline-dark"
										rel="noopener noreferrer"
									>
										<i class="fa-solid fa-file-lines me-1"></i>types.json README
										(raw)
									</a>
									<div class="command-block mt-2 mb-0">
										<button class="btn btn-sm copy-btn-block" onclick="copyCmd('https://raw.githubusercontent.com/tribe-framework/types.json/refs/heads/master/README.md', this)" type="button">Copy</button>
										<code class="small text-break">https://raw.githubusercontent.com/tribe-framework/types.json/refs/heads/master/README.md</code>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div
				class="step-card"
				data-step-name="storylang.json AI spec full-stack frontend specification"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge">5</span>
					<span class="step-title">Use storylang.json as your AI Frontend Spec</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p>
						<code>public/storylang.json</code>
						in your Ember app is not just a housekeeping file — it is the most
						precise description of what your frontend does that exists in the
						whole project. Attach it alongside
						<code>types.json</code>
						and the ember-tribe README for the most powerful AI frontend
						workflow.
					</p>
					<div class="row g-3">
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Why it's powerful for AI</strong></h6>
									<ul class="small text-muted mb-0 ps-3">
										<li>Lists every route with its tracked vars, query params,
											actions and backend calls</li>
										<li>Maps exactly which types each route and component
											consumes</li>
										<li>Documents every service's internal methods, actions and
											dependencies</li>
										<li>Gives an AI the complete dependency graph of your
											frontend in a single JSON file</li>
										<li>Eliminates guesswork about naming conventions, file
											locations and patterns already in use</li>
									</ul>
								</div>
							</div>
						</div>
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Optimal full-stack prompt</strong></h6>
									<p class="small text-muted mb-2">For full-stack feature work,
										combine all three:</p>
									<ol class="small text-muted mb-0 ps-3">
										<li>Attach
											<strong>ember-tribe README</strong>
											(code rules + patterns)</li>
										<li>Attach your
											<strong>types.json</strong>
											(data model)</li>
										<li>Attach your
											<strong>storylang.json</strong>
											(existing frontend structure)</li>
										<li>Describe the feature you want to add</li>
									</ol>
									<p class="small text-muted mt-2 mb-0">
										The AI will generate code that fits seamlessly into your
										existing architecture — correct field names, correct service
										names, correct patterns from day one.
									</p>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div
				class="step-card"
				data-step-name="Junction Docs own markdown project docs specs AI context upload"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge">6</span>
					<span class="step-title">Project Docs: keep your own markdown files in
						Junction</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p>
						Junction's
						<strong>Docs</strong>
						window holds the framework READMEs and your own markdown files.
						Upload project notes, feature specs, style guides or prompts there,
						and every AI session on the project can start from the same context.
					</p>
					<div class="row g-3">
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Add a document</strong></h6>
									<ol class="small text-muted mb-0 ps-3">
										<li>Open
											<strong>Docs</strong>
											from Junction's footer or from the header menu</li>
										<li>Click
											<strong>Add document</strong>
											and enter a title</li>
										<li>Upload a
											<code>.md</code>
											file</li>
										<li>Click
											<strong>Save changes</strong></li>
									</ol>
									<p class="small text-muted mt-2 mb-0">
										You can rename, replace or remove your own documents. The
										four framework READMEs are locked and cannot be edited.
									</p>
								</div>
							</div>
						</div>
						<div class="col-md-6">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Use it as AI context</strong></h6>
									<p class="small text-muted mb-2">
										Use
										<strong>Copy URL</strong>
										next to each document, then attach the README and your
										project docs that fit the task:
									</p>
									<div class="bg-light p-2 rounded small font-monospace">
										[Paste ember-tribe README]<br />
										[Paste project-spec.md]<br /><br />
										Build the checkout flow described in the spec.
									</div>
									<p class="small text-muted mt-2 mb-0">
										Anyone who has a document's URL can read it. Do not upload
										passwords, keys or other secrets.
									</p>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div
				class="step-card"
				data-step-name="Tribe compose files infrastructure Docker multi-tenant Loom AI context"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge">7</span>
					<span class="step-title">Infrastructure Work — attach the Tribe
						compose files</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p>
						For Docker configuration, environment setup or multi-tenant Loom
						provisioning, attach the compose files in <code>config/</code> that match
						the stack you are working on. They give the AI exact service names, port
						conventions and environment variable names.
					</p>
					<div class="row g-3">
						<div class="col-md-4">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Tribe (standard)</strong></h6>
									<p class="small text-muted mb-2">Every service, default port, volume and environment variable of the standard stack.</p>
									<a
										href="https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/config/docker-compose.tribe.yml"
										target="_blank"
										class="btn btn-sm btn-outline-dark"
										rel="noopener noreferrer"
									>docker-compose.tribe.yml</a>
									<div class="command-block mt-2 mb-3">
										<button class="btn btn-sm copy-btn-block" onclick="copyCmd('https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/config/docker-compose.tribe.yml', this)" type="button">Copy</button>
										<code class="small text-break">https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/config/docker-compose.tribe.yml</code>
									</div>
								</div>
							</div>
						</div>
						<div class="col-md-4">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Loom (shared services)</strong></h6>
									<p class="small text-muted mb-2">The standard stack plus the Loom overlay, which declares the external network, publishes MySQL and Tika on <code>ADMIN_BIND_ADDRESS</code> and adds Plausible.</p>
									<a
										href="https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/config/docker-compose.tribe.yml"
										target="_blank"
										class="btn btn-sm btn-outline-dark"
										rel="noopener noreferrer"
									>docker-compose.tribe.yml</a>
									<div class="command-block mt-2 mb-3">
										<button class="btn btn-sm copy-btn-block" onclick="copyCmd('https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/config/docker-compose.tribe.yml', this)" type="button">Copy</button>
										<code class="small text-break">https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/config/docker-compose.tribe.yml</code>
									</div>
									<a
										href="https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/config/docker-compose.loom.yml"
										target="_blank"
										class="btn btn-sm btn-outline-dark"
										rel="noopener noreferrer"
									>docker-compose.loom.yml</a>
									<div class="command-block mt-2 mb-3">
										<button class="btn btn-sm copy-btn-block" onclick="copyCmd('https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/config/docker-compose.loom.yml', this)" type="button">Copy</button>
										<code class="small text-break">https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/config/docker-compose.loom.yml</code>
									</div>
								</div>
							</div>
						</div>
						<div class="col-md-4">
							<div class="card method-item h-100">
								<div class="card-body">
									<h6 class="mb-2"><strong>Thread (per tenant)</strong></h6>
									<p class="small text-muted mb-2">The Thread stack, its port defaults from <code>13000</code> and its connection to the shared Loom network.</p>
									<a
										href="https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/config/docker-compose.thread.yml"
										target="_blank"
										class="btn btn-sm btn-outline-dark"
										rel="noopener noreferrer"
									>docker-compose.thread.yml</a>
									<div class="command-block mt-2 mb-3">
										<button class="btn btn-sm copy-btn-block" onclick="copyCmd('https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/config/docker-compose.thread.yml', this)" type="button">Copy</button>
										<code class="small text-break">https://raw.githubusercontent.com/tribe-framework/tribe/refs/heads/master/config/docker-compose.thread.yml</code>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div
				class="step-card"
				data-step-name="AI prompting quick reference cheat sheet tribe"
			>
				<div class="step-header" onclick="toggleStep(this)">
					<span class="step-badge">8</span>
					<span class="step-title">Quick Reference — What to attach for each
						task</span>
					<i class="fa-solid fa-chevron-down step-chevron"></i>
				</div>
				<div class="step-body">
					<p>Use this table as a quick reference when starting any AI-assisted
						task on a Tribe project:</p>
					<table class="table table-bordered table-sm small">
						<thead class="table-dark">
							<tr>
								<th>Task</th>
								<th>Primary context to attach</th>
								<th>Also attach</th>
							</tr>
						</thead>
						<tbody>
							<tr>
								<td>Write a custom PHP endpoint or
									<code>pushObject</code>
									call</td>
								<td><code>tribe-core</code> README</td>
								<td>Your <code>types.json</code></td>
							</tr>
							<tr>
								<td>Build or extend an Ember route / component</td>
								<td><code>ember-tribe</code> README</td>
								<td>Your
									<code>types.json</code>
									+
									<code>storylang.json</code></td>
							</tr>
							<tr>
								<td>Use search, uploads, file fields, real-time or scheduled
									jobs from a frontend</td>
								<td><code>tribe</code>
									README +
									<code>ember-tribe</code>
									README</td>
								<td>Your <code>types.json</code></td>
							</tr>
							<tr>
								<td>Build or edit an HTML-only website</td>
								<td><code>flame</code> README</td>
								<td>Your <code>index.html</code> from the HTML Editor</td>
							</tr>
							<tr>
								<td>Design a new data model / generate
									<code>types.json</code></td>
								<td><code>types.json</code> README</td>
								<td>Your project description</td>
							</tr>
							<tr>
								<td>Add a new feature (full-stack)</td>
								<td><code>ember-tribe</code>
									README +
									<code>tribe-core</code>
									README</td>
								<td>Your
									<code>types.json</code>
									+
									<code>storylang.json</code></td>
							</tr>
							<tr>
								<td>Configure multi-tenant Loom setup</td>
								<td><code>docker-compose.tribe.yml</code>
									+
									<code>docker-compose.loom.yml</code></td>
								<td><code>docker-compose.thread.yml</code></td>
							</tr>
							<tr>
								<td>Implement video upload &amp; playback</td>
								<td><code>tribe-core</code> README (Uploads class)</td>
								<td><code>ember-tribe</code>
									README (file upload pattern)</td>
							</tr>
						</tbody>
					</table>
					<div class="alert alert-success mt-2 mb-0 small">
						<strong>Pro tip:</strong>
						Run
						<code>node storylang</code>
						before starting any AI session on a frontend task. An up-to-date
						<code>storylang.json</code>
						gives the AI a live map of your entire frontend — no hallucinated
						file names or conflicting patterns.
					</div>
				</div>
			</div>

		</div>

		<ManualFooter />

	</div>
</div>

<ManualScripts />
</template>
