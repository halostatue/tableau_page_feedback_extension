# TableauPageFeedbackExtension Usage Rules

TableauPageFeedbackExtension is a Tableau extension that generates feedback
links (issues, discussions) for pages and posts.

## Core Behavior

The extension (key `:page_feedback`, priority `500`) works in two phases:

1. **`pre_build`** - Adds a `feedback_urls` map to every post and page that
   has a `:title`. Pages without a `:title`, or that already have
   `feedback_urls` in their frontmatter, are left alone.
2. **`pre_write`** - Replaces `<a href>` values containing `$feedback:<type>`
   in the rendered HTML with the full URL for that page.

The generated URL pre-fills the title (page title, optionally prefixed) and
the body (the page's full permalink, optionally followed by a suffix).

## Configuration

```elixir
# config/config.exs
config :tableau, TableauPageFeedbackExtension,
  enabled: true,
  forge: :github,
  repo: "owner/repo",
  github: [
    discussion: [category: "General"]
  ]
```

### Required Configuration

- `:forge` - Forge type. Only `:github` is supported.
- `:repo` - Repository slug as a string (`"owner/repo"`).

An invalid or missing `:forge` or `:repo` makes `config/1` return an error.

### Optional Configuration

- `:enabled` (default `false`) - Must be set to `true`; the extension is off
  by default.
- `:host` (default `"github.com"`) - Forge host. Set for GitHub Enterprise.
- `:title_prefix` - Prepended verbatim to the page title (include any
  separator yourself, e.g. `"Feedback: "`).
- `:body_suffix` - Appended verbatim after the page URL in the body (include
  any leading newline or space yourself).

### GitHub (`forge: :github`)

Settings are nested under the `:github` key and keyed by feedback type.

- `:issue` - Enabled by default. Needs no configuration.
- `:discussion` - Disabled until `category: "<name>"` is set. The category
  must be a string and must match the GitHub Discussions category name.

A type missing its required configuration is disabled with a `Logger.warning`.
It is not a configuration error.

## Using the Output

### Templates

```eex
<%= if assigns[:feedback_urls] do %>
  <a href="<%= @feedback_urls.issue %>">Report an issue</a>
  <%= if @feedback_urls[:discussion] do %>
    <a href="<%= @feedback_urls.discussion %>">Start a discussion</a>
  <% end %>
<% end %>
```

### Content

```markdown
[Report an issue]($feedback:issue) [Start a discussion]($feedback:discussion)
```

Marker types are the same as `feedback_urls` keys: `issue` and `discussion`.

## Decision Guide

**Use template `@feedback_urls` when:**

- Feedback links belong in the layout (footer, sidebar) on every page
- You want to style or conditionally render the links

**Use `$feedback:<type>` markers when:**

- Authors place the link inside content
- The link text or position varies per page

**Set `feedback_urls` in frontmatter when:**

- A page needs different URLs than the generated ones. The extension skips
  pages that already have `feedback_urls`.

## Common Gotchas

1. **Disabled by default** - Without `enabled: true`, nothing is generated.

2. **Disabled types are absent from the map** - If `:discussion` has no
   `:category`, `@feedback_urls.discussion` raises `KeyError`. Use
   `@feedback_urls[:discussion]` when the type may be disabled.

3. **Markers only work as `href` on `<a>`** - `$feedback:issue` in text, in
   other attributes, or in other elements is not replaced. Markers are
   case-sensitive and must be the whole `href` value; `$feedback:Issue`,
   `x$feedback:issue`, and unknown types are left in place, producing a
   literal `$feedback:...` link.

4. **Pages need a `:title`** - Pages without a title get no `feedback_urls`
   and their markers are not replaced.

5. **Only posts and pages are rewritten** - `pre_write` replaces markers only
   in `site.pages` entries whose `:permalink` matches a post or page that got
   `feedback_urls`. Every `site.pages` entry must have a `:permalink`.

6. **Markers are replaced after rendering** - Replacement parses the rendered
   body with Floki and re-serializes it, so the HTML is normalized (for
   example, `<br>` becomes `<br/>`). A leading `<!DOCTYPE>` is preserved.
   Pages whose rendered body has no `$feedback:` are returned unchanged.

7. **Site URL required** - The permalink in the feedback body is the Tableau
   site `:url` (trailing slash trimmed) plus the page permalink. A missing
   `:url` raises.

8. **Disabling a type** - Set the type to `nil` (`github: [issue: nil]`,
   `github: [discussion: nil]`) to disable it silently. A type that is
   missing required configuration is disabled with a warning instead.

9. **Keyword or map config** - Both are accepted for the extension config and
   for the nested forge config.

## Resources

- **[Hex Package](https://hex.pm/packages/tableau_page_feedback_extension)** -
  Package on Hex.pm
- **[HexDocs](https://hexdocs.pm/tableau_page_feedback_extension)** - Complete
  API documentation
- **[GitHub Repository](https://github.com/halostatue/tableau_page_feedback_extension)** -
  Source code
- **[Tableau](https://hex.pm/packages/tableau)** - Static site generator
