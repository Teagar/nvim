return {
  cmd = { "vscode-html-language-server", "--stdio" },
  -- JSX/TSX ficam com o typescript-ls
  filetypes = {
    "html",
    "blade",
    "razor"
  },
  root_markers = { "index.html", ".git" },
  init_options = { provideFormatter = true },
}
