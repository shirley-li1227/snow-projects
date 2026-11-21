// 技能分组：与作品集项目方向对齐，标题文案在 i18n 的 about.skills 中
export type SkillGroupId = 'frontend' | 'ai' | 'platform'

export const skillGroups: { id: SkillGroupId; items: string[] }[] = [
  {
    id: 'frontend',
    items: [
      'React',
      'Vue 3',
      'TypeScript',
      'Vite',
      'Tailwind CSS',
      'Less',
      '微信小程序',
    ],
  },
  {
    id: 'ai',
    items: [
      '智谱 GLM / OpenAI 兼容 API',
      'RAG 检索（BM25 · TF-IDF）',
      'LangGraph · PydanticAI',
      'SSE · 流式输出',
      'ASR · 文生图',
      'react-markdown',
    ],
  },
  {
    id: 'platform',
    items: [
      '阿里云轻量 · Docker Compose',
      'nginx 静态托管与反代',
      'Node.js',
      'Hono',
      'Express',
      'SQLite（node:sqlite）',
      'Cloudflare Workers · D1 · KV',
      'JWT · Cookie 会话',
    ],
  },
]
