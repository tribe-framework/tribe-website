import { eq, or } from 'ember-truth-helpers';
import { LinkTo } from '@ember/routing';

<template>
{{! Page Navigation Tabs }}
<div class="container">
  <nav class="manual-page-nav mb-4">
    <ul class="nav nav-tabs nav-fill">
      <li class="nav-item">
        <LinkTo @route="index" class="nav-link">Quickstart</LinkTo>
      </li>
      <li class="nav-item">
        <LinkTo @route="prerequisites" class="nav-link">Prerequisites</LinkTo>
      </li>
      <li class="nav-item">
        <LinkTo @route="frontend" class="nav-link">Frontend</LinkTo>
      </li>
      <li class="nav-item">
        <LinkTo @route="backend" class="nav-link">Backend</LinkTo>
      </li>
      <li class="nav-item dropdown">
        <a
          class="nav-link dropdown-toggle justify-content-center
            {{if
              (or
                (eq @activePage 'loom')
                (eq @activePage 'tor')
                (eq @activePage 'ai')
                (eq @activePage 'structure')
              )
              'active'
            }}"
          href="#"
          role="button"
          data-bs-toggle="dropdown"
          aria-expanded="false"
        >
          Advanced
        </a>
        <ul class="dropdown-menu">
          <li>
            <LinkTo
              @route="structure"
              class="dropdown-item {{if (eq @activePage 'structure') 'active'}}"
            >
              Project Structure
            </LinkTo>
          </li>
          <li>
            <LinkTo
              @route="ai"
              class="dropdown-item {{if (eq @activePage 'ai') 'active'}}"
            >
              Structured Approach to AI
            </LinkTo>
          </li>
          <li>
            <LinkTo
              @route="env"
              class="dropdown-item {{if (eq @activePage 'env') 'active'}}"
            >
              Env File Maker
            </LinkTo>
          </li>
          <li><hr class="dropdown-divider" /></li>
          <li>
            <LinkTo
              @route="auth"
              class="dropdown-item {{if (eq @activePage 'auth') 'active'}}"
            >
              Tribe Auth
            </LinkTo>
          </li>
          <li>
            <LinkTo
              @route="loom"
              class="dropdown-item {{if (eq @activePage 'loom') 'active'}}"
            >
              Loom: Multi Tribe
            </LinkTo>
          </li>
          <li>
            <LinkTo
              @route="upgrade"
              class="dropdown-item {{if (eq @activePage 'upgrade') 'active'}}"
            >
              Upgrade Tribe
            </LinkTo>
          </li>
          <li>
            <LinkTo
              @route="ubuntu"
              class="dropdown-item {{if (eq @activePage 'ubuntu') 'active'}}"
            >
              Ubuntu: Server Setup
            </LinkTo>
          </li>
          <li>
            <LinkTo
              @route="vhost"
              class="dropdown-item {{if (eq @activePage 'vhost') 'active'}}"
            >
              Nginx: Domain Virtual Hosting
            </LinkTo>
          </li>
          <li>
            <LinkTo
              @route="mysql"
              class="dropdown-item {{if (eq @activePage 'mysql') 'active'}}"
            >
              MySQL: Performance Tuning
            </LinkTo>
          </li>
          <li>
            <LinkTo
              @route="backup"
              class="dropdown-item {{if (eq @activePage 'backup') 'active'}}"
            >
              Restic Volume Backup
            </LinkTo>
          </li>
          <li>
            <LinkTo
              @route="tor"
              class="dropdown-item {{if (eq @activePage 'tor') 'active'}}"
            >
              Tor: Onion Network
            </LinkTo>
          </li>
          <li>
            <LinkTo
              @route="cleanup"
              class="dropdown-item {{if (eq @activePage 'cleanup') 'active'}}"
            >
              Tribe Uninstall / Cleanup
            </LinkTo>
          </li>
          <li><hr class="dropdown-divider" /></li>
          <li>
            <LinkTo
              @route="metadata"
              class="dropdown-item {{if (eq @activePage 'metadata') 'active'}}"
            >
              Metadata Generator
            </LinkTo>
          </li>
          <li>
            <LinkTo
              @route="markdown-editor"
              class="dropdown-item
                {{if (eq @activePage 'markdown-editor') 'active'}}"
            >
              Markdown Editor
            </LinkTo>
          </li>
          <li>
            <LinkTo
              @route="html-editor"
              class="dropdown-item
                {{if (eq @activePage 'html-editor') 'active'}}"
            >
              HTML Editor
            </LinkTo>
          </li>
        </ul>
      </li>
    </ul>
  </nav>
</div>
</template>
