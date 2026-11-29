---
title: 复刻成功：Aemeath 在本机跑起来了
published: 2026-11-28
description: 从克隆到构建的完整验证记录，附构建耗时与常见告警说明。
image: /assets/images/wallpaper/爱弥斯 飞行雪绒应援企划活动壁纸-10k.webp
imageColor: "#4a67d6"
tags: [Astro, 建站]
category: 日常
draft: false
lang: ''
pinned: true
---

这是 `pnpm new-post` 生成的示例文章，用来验证内容链路是否通。**可以随时删除。**

## 验证到什么程度

| 环节 | 结果 |
| --- | --- |
| `pnpm dev` | 6.6 秒就绪，页面正常渲染 |
| `pnpm build` | 22 个页面 + sitemap + RSS + Pagefind 索引 |
| 图片优化 | 34 张图转 WebP，990 ms |
| 搜索索引 | 4 个页面、227 个词 |

## 代码块

```ts
export const siteConfig: SiteConfig = {
	title: "Aemeath",
	site_url: "https://example.com",
};
```

## 提示块

> [!NOTE]
> 主题支持 GitHub 风格的 callouts，直接写 `> [!NOTE]` 即可。

## 下一步

把 `src/config/siteConfig.ts` 里的 `site_url` 换成自己的域名，然后替换 `public/assets/` 里的壁纸和头像。
