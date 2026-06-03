---@type vim.lsp.Config
return {
  cmd = { "harper-ls", "--stdio" },
  filetypes = {
    "asciidoc",
    "gitcommit",
    "html",
    "markdown",
    "typst",
  },
  root_markers = { ".harper-dictionary.txt", ".git" },
  settings = {
    ["harper-ls"] = {
      linters = {
        NoFrenchSpaces = false,
        ToDoHyphen = false,
        UseTitleCase = false,
        OrthographicConsistency = false,
        UseEllipsisCharacter = false,
      },
      markdown = {
        IgnoreLinkTitle = true,
      },
    },
  },
}
