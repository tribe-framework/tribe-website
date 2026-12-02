export const sections = [
  {
    title: 'Getting Started',
    links: [
      { route: 'index', label: 'Quickstart' },
      { route: 'prerequisites', label: 'Prerequisites' },
      { route: 'frontend', label: 'Frontend' },
      { route: 'backend', label: 'Backend' },
    ],
  },
  {
    title: 'Guides',
    links: [
      { route: 'structure', label: 'Project Structure' },
      { route: 'ai', label: 'Structured Approach to AI' },
      { route: 'auth', label: 'Tribe Auth' },
      { route: 'loom', label: 'Loom: Multi Tribe' },
      { route: 'upgrade', label: 'Upgrade Tribe' },
      { route: 'cleanup', label: 'Uninstall / Cleanup' },
    ],
  },
  {
    title: 'Server',
    links: [
      { route: 'ubuntu', label: 'Ubuntu: Server Setup' },
      { route: 'vhost', label: 'Nginx: Virtual Hosting' },
      { route: 'mysql', label: 'MySQL: Performance Tuning' },
      { route: 'backup', label: 'Restic Volume Backup' },
    ],
  },
  {
    title: 'Tools',
    links: [
      { route: 'env', label: 'Env File Maker' },
      { route: 'metadata', label: 'Metadata Generator' },
      { route: 'markdown-editor', label: 'Markdown Editor' },
      { route: 'html-editor', label: 'HTML Editor' },
    ],
  },
];

export function labelFor(routeName) {
  for (const section of sections) {
    const link = section.links.find((l) => l.route === routeName);
    if (link) return link.label;
  }
  return '';
}
