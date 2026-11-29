---
title: "00. 概览与版本档案 (Middleman v4.6)"
description: "Ruby Rails/Sinatra 风格经典静态网站生成器 Middleman (v4.6.3 · ERB + Rack + Kramdown + Rouge) 基准实测子站。"
---

# Middleman (`4.6.3` · Ruby + ERB + Rack) 基准实测子站

本子模块由主仓 `page2401.github.io/docs/` 标准 GFM 母版**最小化派生适配**而来，实测诞生于 2009 年的 Ruby 前端工程化先驱 **Middleman (`middleman@4.6.3`)** 在 **Ruby 3.2 + Bundler**、**Tilt 多重后缀编译管线（`.html.md.erb` vs `.html.md`）**、**Padrino / ERB 原生辅助方法（`config.rb` `helpers`）** 以及 `activate :relative_assets` 免 `baseurl` 相对路径架构下的真实表现，与 **Jekyll（Liquid 沙盒）** 及 **Bridgetown（Serbea 组件）** 共同构成完整的 Ruby 静态生成器演进三部曲。

<div class="hero-grid">
  <div class="hero-card">
    <h3><a href="./01-annotations/">01. 专属标注与元数据 →</a></h3>
    <p>双轨实测 <code>.html.md.erb</code> 多重后缀管线下 <code>config.rb</code> 自定义 ERB <code>callout</code> 块辅助方法与 Kramdown <code>{: .callout}</code> 属性列表。</p>
  </div>
  <div class="hero-card">
    <h3><a href="./02-diagrams/">02. 流程图与时序图 →</a></h3>
    <p>剖析 <code>middleman-syntax</code> 覆写 Kramdown 代码块导致未知语言退化为 <code>plaintext</code> 的陷阱，通过 <code>after_configuration</code> 无损直通三段 Mermaid 图表。</p>
  </div>
  <div class="hero-card">
    <h3><a href="./03-math/">03. 数学公式排版 →</a></h3>
    <p>启用 Kramdown 内置 <code>math_engine: :mathjax</code> AST 保护多行 <code>$$...$$</code> 公式，配合同源离线 <code>katex@0.19.1</code> 渲染并验证 <code>\$</code> 转义边界。</p>
  </div>
  <div class="hero-card">
    <h3><a href="./04-directory/">04. 目录结构与路由取舍 →</a></h3>
    <p>对比 Middleman <code>source/</code> + <code>data/nav.yml</code> + <code>relative_assets</code> 自适应任意子路径与 Jekyll 根级扫描 + 硬编码 <code>baseurl</code> 的工程代差。</p>
  </div>
  <div class="hero-card">
    <h3><a href="./05-code-blocks/">05. 高阶代码块与语法高亮 →</a></h3>
    <p>实测 <code>middleman-syntax@3.6.2</code> 的 <code>code("ts")</code> 辅助方法、<code>config.rb</code> 组合 Rouge <code>HTMLLineHighlighter</code> 行高亮与交互式代码组。</p>
  </div>
</div>

## 精确锁定版本档案（`Gemfile` + 本地静态资源）

实测发现：**`middleman@4.6.3` 完整继承了 Rails / Padrino 黄金时代的全栈基因**——底层引入 `activesupport@8.1.4.1`、`rack@3.2.9`、`padrino-helpers@0.16.2` 与 `tilt@2.9.0`；同时仍硬依赖 `sassc@2.4.0`（在 Linux Ruby 3.2 下首次安装需从源码编译 C++ `libsass` 原生扩展），且 `middleman-syntax@3.6.2` 与 Jekyll 4 一样将 `rouge` 上限锁在 `< 5.0`（解析为 `4.7.0`）。针对 Ruby 3.2–3.4 标准库外迁（Stdlib Gemification），`Gemfile` 显式锁定 `ostruct`、`csv`、`bigdecimal`、`mutex_m`、`base64` 与 `logger`。全站零外部 CDN 请求：

| 依赖包 / 资源名称 | 精确锁定版本 | 在本子站中的职责与实测边界 |
| :--- | :--- | :--- |
| `middleman` (`middleman-core` / `cli`) | `4.6.3` | Ruby 可编程静态站点框架（开启 `directory_indexes`、`relative_links` 与 `relative_assets`） |
| `middleman-syntax` | `3.6.2` | 官方代码高亮扩展，提供 ERB `code("lang")` 辅助块并接管 Kramdown 围栏代码块 |
| `kramdown` / `kramdown-parser-gfm` | `2.6.1` / `1.1.0` | 纯 Ruby Markdown 解析器，提供 `{: .class}` 属性列表、`markdown="1"` 与 `math_engine` |
| `rouge` | `4.7.0` | 纯 Ruby 语法高亮引擎（受 `middleman-syntax < 5` 约束锁定在 v4 最新版 `4.7.0`） |
| `erubi` / `tilt` | `1.13.1` / `2.9.0` | 驱动 `.html.md.erb` 自右向左链式模板管线（先跑 Ruby ERB，再交由 Kramdown 转 HTML） |
| `padrino-helpers` / `rack` | `0.16.2` / `3.2.9` | 提供 Rails 风格 `link_to`、`stylesheet_link_tag`、`capture_html` 与 Rack 开发中间件 |
| `sassc` / `activesupport` | `2.4.0` / `8.1.4.1` | Middleman 核心传递依赖（`sassc` 绑定 C++ LibSass 原生扩展） |
| `ostruct` / `csv` / `bigdecimal` / `mutex_m` / `base64` / `logger` | `0.6.3` / `3.3.7` / `4.1.3` / `0.3.0` / `0.3.0` / `1.7.0` | 适配 Ruby 3.2+ 标准库拆分的显式锁定依赖 |
| `katex` / `mermaid` (`source/vendor/`) | `0.19.1` / `12.3.0` | 同源离线托管公式脚本、`woff2` 字体、图表引擎及 `sitemap.resources` 生成的 `search_index.json` |

## Ruby 三代静态生成器架构对照（Jekyll ↔ Middleman ↔ Bridgetown）

| 维度 | Jekyll (`4.4.1`) | Middleman (`4.6.3` · 本站) | Bridgetown (`2.x`) |
| :--- | :--- | :--- | :--- |
| **创立年份与设计哲学** | 2008 · 博客与 GitHub Pages 零代码约定 | 2009 · Rails Asset Pipeline / Sinatra 可编程前端工坊 | 2020 · 脱离遗留包袱的现代全栈 Ruby 组件框架 |
| **核心配置与扩展方式** | 静态声明式 `_config.yml` | 图灵完备 Ruby DSL `config.rb`（直接定义 `helpers` 与生命周期钩子） | `config/initializers.rb` Ruby 初始化器 |
| **默认模板语言与边界** | Shopify **Liquid**（禁任意 Ruby 调用，遇花括号须 `raw`） | 标准 **ERB (`Erubi`)** + Tilt 多重后缀（仅 `.erb` 文件解析 `<% %>`，`.html.md` 零模板冲突！） | **Serbea**（Liquid 超集 `{%= %}`）+ ERB + Ruby 组件 |
| **子路径部署方案** | 必须硬编码 `baseurl: "/jekyll"` + `relative_url` 过滤器 | `activate :relative_assets` + `set :relative_links, true` 自动按页面深度计算 `../`，同一产物通吃 `/` 与 `/middleman/` | `base_path` 配置 + Roda 路由 |
| **离线搜索索引生成** | 需手写带空 Frontmatter 的 Liquid JSON 模板 | `source/search_index.json.erb` 直接遍历 `sitemap.resources` 用原生 `JSON.pretty_generate` 序列化 | 自定义 Builder 插件或资源端点 |

## 六大标准基准章节对照

| 章节源码路径 | 测试维度 | 相对母版 `docs/*.md` 的核心派生改造点 |
| :--- | :--- | :--- |
| [`source/01-annotations.html.md.erb`](./01-annotations/) | 专属标注与元数据 | 采用 `.html.md.erb` 双阶段后缀，第 2 节并列展示 `config.rb` `callout` ERB 块与 Kramdown `{: .callout}`；第 4 节原样保留验证 `> [!NOTE]` 退化 |
| [`source/02-diagrams.html.md`](./02-diagrams/) | 流程图与时序图 | 纯 `.html.md` 跳过 ERB 阶段，配合 `config.rb` 拦截修复 `middleman-syntax` 吞没 `mermaid` 类名问题，正文三段图表零改动 |
| [`source/03-math.html.md`](./03-math/) | 数学公式排版 | 4 组 `$$...$$` 多行公式零反斜杠改动直出 `\[...\]`；第 5 节字面量价格转义为 `\\$29/月` 与 `\\$99/月` |
| [`source/04-directory/`](./04-directory/) | 目录结构与路由取舍 | `source/` 物理隔离仓库根文件、`data/nav.yml` 数据驱动导航树与 `activate :directory_indexes` 干净路由 |
| [`source/05-code-blocks.html.md.erb`](./05-code-blocks/) | 高阶代码块与语法高亮 | 实测 `middleman-syntax` ERB `code("ts")`、`config.rb` 封装 Rouge `HTMLLineHighlighter` 行高亮与多语言交互切换组 |
