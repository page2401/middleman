# Middleman v4.6.3 Benchmark Subsite Configuration
# Ruby SSG Trilogy: Jekyll (Liquid) <-> Middleman (ERB + Rack + Padrino Helpers) <-> Bridgetown (Serbea)

set :site_title, "Middleman 基准实测站"
set :site_version, "4.6.3"
set :site_portal, "https://page.2401.xyz/"
set :site_repo, "https://github.com/page2401/middleman"

# Markdown: Kramdown 2.6.1 (GFM input + MathJax AST protection for local KaTeX)
set :markdown_engine, :kramdown
set :markdown,
    input: "GFM",
    hard_wrap: false,
    math_engine: :mathjax,
    smart_quotes: ["apos", "apos", "quot", "quot"]

# Rouge syntax highlighting via middleman-syntax 3.6.2
activate :syntax, line_numbers: false

# Clean directory URLs (/01-annotations/ -> build/01-annotations/index.html)
activate :directory_indexes

# Relative links & assets so build/ mounts identically at / and /middleman/ without hardcoding baseurl
set :relative_links, true
activate :relative_assets

# Offline search index JSON endpoint (no HTML layout, no directory index)
page "/search_index.json", layout: false, directory_index: false

# Middleman's build cleaner removes untracked dotfiles in build/; emit .nojekyll in after_build
after_build do |_builder|
  require "fileutils"
  FileUtils.touch(File.join(config[:build_dir], ".nojekyll"))
end

# Preserve ```mermaid``` fenced blocks when middleman-syntax monkey-patches Kramdown#convert_codeblock
after_configuration do
  require "kramdown"
  require "erb"
  Kramdown::Converter::Html.class_eval do
    alias_method :middleman_syntax_convert_codeblock, :convert_codeblock unless method_defined?(:middleman_syntax_convert_codeblock)

    def convert_codeblock(el, indent)
      attr_copy = el.attr.dup
      lang = extract_code_language!(attr_copy)
      if lang == "mermaid"
        escaped = ERB::Util.html_escape(el.value)
        %(<pre class="mermaid"><code class="language-mermaid">#{escaped}</code></pre>\n)
      else
        middleman_syntax_convert_codeblock(el, indent)
      end
    end
  end
end

helpers do
  def nav_active?(target_url)
    cur = current_page.url.end_with?("/") ? current_page.url : "#{current_page.url}/"
    cur = "/" if current_page.url == "/" || current_page.url == "/index.html"
    cur == target_url
  end

  def relative_root_prefix
    clean = current_page.url.sub(%r{^/+}, "").sub(%r{index\.html$}, "").sub(%r{/+$}, "")
    return "./" if clean.empty?

    depth = clean.split("/").length
    "../" * depth
  end

  # Authentic Middleman ERB block helper (Padrino capture_html + concat_content)
  def callout(type = "info", title = nil, &block)
    raise ArgumentError, "callout helper requires a block" unless block_given?

    @_out_buf, buf_was = "", @_out_buf
    begin
      inner = capture_html(&block)
    ensure
      @_out_buf = buf_was
    end

    title_html = title ? %(<div class="callout-title">#{ERB::Util.html_escape(title)}</div>\n) : ""
    html = <<~HTML
      <div class="callout callout-#{ERB::Util.html_escape(type)}" markdown="1">
      #{title_html}
      #{inner.to_s.strip}

      </div>
    HTML
    concat_content(html.html_safe)
  end

  # Compose Rouge::Formatters::HTMLLineHighlighter + HTMLTable directly in Ruby helpers
  def code_highlight(language, highlight_lines: [], line_numbers: true, &block)
    raise ArgumentError, "code_highlight helper requires a block" unless block_given?

    @_out_buf, buf_was = "", @_out_buf
    begin
      raw_code = capture_html(&block)
    ensure
      @_out_buf = buf_was
    end

    cleaned = raw_code.to_s.sub(/\A\r?\n/, "").rstrip
    lexer = Rouge::Lexer.find_fancy(language.to_s, cleaned) || Rouge::Lexers::PlainText
    formatter = Rouge::Formatters::HTML.new
    unless highlight_lines.empty?
      formatter = Rouge::Formatters::HTMLLineHighlighter.new(formatter, highlight_lines: highlight_lines)
    end
    formatter = Rouge::Formatters::HTMLTable.new(formatter) if line_numbers
    formatter = Rouge::Formatters::HTMLPygments.new(formatter, "highlight #{lexer.tag}")
    concat_content(formatter.format(lexer.lex(cleaned)).html_safe)
  end
end
