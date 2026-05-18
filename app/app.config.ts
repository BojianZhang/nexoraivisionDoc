type HeaderLink = {
  label: string
  to: string
  target?: string
  activeMatch?: string
}

const headerLinks: HeaderLink[] = [
  { label: '文档首页', to: '/', activeMatch: '^/$' },
  { label: '公益站', to: '/gongyi', activeMatch: '^/gongyi' },
  { label: 'API 中转', to: '/api', activeMatch: '^/api' },
  { label: 'Codex 中转', to: '/codex', activeMatch: '^/codex' },
  { label: 'Claude Code 中转', to: '/claude-code', activeMatch: '^/claude-code' },
  { label: 'Gemini 中转', to: '/gemini', activeMatch: '^/gemini' }
]

export default defineAppConfig({
  ui: {
    colors: {
      primary: 'green',
      neutral: 'slate'
    },
    pageHero: {
      slots: {
        container: 'flex flex-col lg:grid py-10 sm:py-14 lg:py-16 gap-6 sm:gap-y-10',
        title: 'text-4xl sm:text-5xl text-pretty tracking-tight font-bold text-highlighted',
        description: 'text-base sm:text-lg text-muted',
        body: 'mt-4',
        footer: 'mt-4'
      },
      compoundVariants: [
        { orientation: 'vertical', title: true, class: { body: 'mt-6' } },
        { orientation: 'vertical', description: true, class: { body: 'mt-6' } },
        { orientation: 'vertical', body: true, class: { footer: 'mt-6' } }
      ]
    },
    pageSection: {
      slots: {
        container: 'flex flex-col lg:grid py-8 sm:py-12 lg:py-14 gap-6 sm:gap-10',
        title: 'text-2xl sm:text-3xl lg:text-4xl text-pretty tracking-tight font-bold text-highlighted',
        description: 'text-base text-muted',
        body: 'mt-6',
        footer: 'mt-6'
      },
      compoundVariants: [
        { orientation: 'vertical', title: true, class: { body: 'mt-8' } },
        { orientation: 'vertical', description: true, class: { body: 'mt-8' } },
        { orientation: 'vertical', body: true, class: { footer: 'mt-8' } }
      ]
    },
    card: {
      slots: {
        root: 'overflow-hidden',
        body: 'p-4 sm:p-5'
      }
    },
    footer: {
      slots: {
        root: 'border-t border-default',
        left: 'text-sm text-muted'
      }
    }
  },
  seo: {
    siteName: 'Nexoraivision Docs'
  },
  header: {
    title: '',
    to: '/',
    logo: {
      alt: '',
      light: '',
      dark: ''
    },
    search: true,
    colorMode: true,
    links: headerLinks
  },
  footer: {
    credits: `© ${new Date().getFullYear()} Nexoraivision · 让 AI 触手可及`,
    colorMode: false,
    links: [] as Array<{ label: string, to: string, target?: string }>
  },
  toc: {
    title: '本页内容',
    bottom: {
      title: '相关链接',
      edit: '',
      links: [{
        icon: 'i-lucide-life-buoy',
        label: '联系客服',
        to: '/contact',
        target: '_self'
      }, {
        icon: 'i-lucide-activity',
        label: '运行状态',
        to: '/api/channel-status',
        target: '_self'
      }]
    }
  }
})
