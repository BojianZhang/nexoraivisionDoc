/**
 * PM2 配置 — Nexoraivision Docs
 *
 * 启动：  pm2 start ecosystem.config.cjs
 * 重载：  pm2 reload nexoraivision-docs
 * 日志：  pm2 logs nexoraivision-docs
 * 监控：  pm2 monit
 *
 * 部署前请先执行：pnpm install && pnpm build
 */

const path = require('node:path')

module.exports = {
  apps: [
    {
      name: 'nexoraivision-docs',
      script: '.output/server/index.mjs',
      cwd: __dirname,

      // 单实例足够；如果服务器多核可改为 'max' 跑 cluster 模式
      instances: 1,
      exec_mode: 'fork',

      // 自动重启策略
      autorestart: true,
      max_restarts: 10,
      min_uptime: '30s',
      restart_delay: 3000,

      // 内存超过 512M 自动重启（防泄漏）
      max_memory_restart: '512M',

      // 监听文件变化时自动重启（生产关掉，建议保持 false）
      watch: false,

      // 环境变量
      env: {
        NODE_ENV: 'production',
        HOST: '0.0.0.0',
        PORT: 3000,
        NITRO_PRESET: 'node-server'
      },

      // 日志
      error_file: path.join(__dirname, 'logs', 'error.log'),
      out_file: path.join(__dirname, 'logs', 'out.log'),
      merge_logs: true,
      log_date_format: 'YYYY-MM-DD HH:mm:ss Z',

      // 优雅退出
      kill_timeout: 5000,
      wait_ready: false,
      listen_timeout: 10000
    }
  ]
}
