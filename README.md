# Go Template (Zed Extension)

Syntax highlighting for Go templates (`text/template`, `html/template`) in the
[Zed](https://zed.dev) editor. Template actions are highlighted, and the file's
underlying language (YAML, HTML, JSON, and more) is injected so the body keeps
its native colors alongside the template syntax.

## Features

- Highlights `{{ ... }}` actions: `if`, `range`, `with`, `define`, `block`,
  `template`, pipelines, variables, function calls, and comments.
- Injects the outer language as highlight-only so the file body is rendered with
  its own grammar.
- Outline entries for `define`, `block`, and `template` declarations.
- Bracket auto-closing for `{{ }}`, `( )`, and quotes.
- Block-comment toggle using `{{/* */}}`.

## File naming and supported languages

A file is recognized by a double extension of the form
`*.<lang>.{tmpl,gotmpl,tpl}`. The middle token selects which outer language is
injected. The longest matching suffix wins, so `config.yaml.tmpl` matches the
YAML variant.

A bare `*.{tmpl,gotmpl,tpl}` file (no middle token), as well as the explicit
`txt`/`text` tokens, is treated as plain text: template actions are highlighted
but no outer language is injected.

| Outer language | Tokens                | Injected as  |
| -------------- | --------------------- | ------------ |
| Shell          | `sh`, `bash`          | `bash`       |
| Go             | `go`                  | `go`         |
| JavaScript     | `js`, `mjs`, `cjs`    | `javascript` |
| TypeScript     | `ts`                  | `typescript` |
| JSON           | `json`                | `json`       |
| YAML           | `yaml`, `yml`         | `yaml`       |
| TOML           | `toml`                | `toml`       |
| HTML           | `html`, `htm`         | `html`       |
| CSS            | `css`                 | `css`        |
| Plain text     | bare / `txt` / `text` | (none)       |

For example, `script.sh.tmpl` injects Bash, `app.ts.gotmpl` injects TypeScript,
and `notes.tmpl` stays plain text.

## Installation

This extension is installed as a Zed dev extension:

1. Clone this repository to a local directory.
2. Open Zed and bring up the command palette
   (`Cmd`/`Ctrl` + `Shift` + `P`).
3. Run **`zed: install dev extension`**.
4. Select this repository's directory.

Zed builds the bundled grammar and registers the languages. Open any file
matching the naming scheme above to see the highlighting.

The `examples/` directory contains sample files you can open to verify the
behavior.

## Limitations

- **No language server.** Zed injections are highlight-only. The injected outer
  language gets no diagnostics, completion, or formatting from this extension.
  This is by design.
- **Outer-language extension required for injection.** The outer language is
  highlighted only when its grammar is available in Zed (built in or installed
  as an extension). Without it, only the template syntax is highlighted and the
  body renders as plain text.
- **Custom delimiters are not supported.** Delimiters are fixed to `{{ }}`.
  Templates that change them via `Delims()` are not handled.

## Credits

Template grammar:
[ngalaiko/tree-sitter-go-template](https://github.com/ngalaiko/tree-sitter-go-template)
(rev `aa71f63de226c5592dfbfc1f29949522d7c95fac`).

## License

[MIT](LICENSE)
