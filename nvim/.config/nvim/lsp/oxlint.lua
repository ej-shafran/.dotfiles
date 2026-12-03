---@type vim.lsp.Config
return {
  init_options = {
    settings = {
      typeAware = true,
    },
  },
  cmd = function(dispatchers, config)
    local cmd = "oxlint"
    if (config or {}).root_dir then
      local local_cmd = vim.fs.find("node_modules/.bin/oxlint", {
        path = config.root_dir,
        upward = true,
        limit = 1,
      })[1]
      if local_cmd and vim.fn.executable(local_cmd) == 1 then
        cmd = local_cmd
      end
    end
    return vim.lsp.rpc.start({ cmd, "--lsp" }, dispatchers)
  end,
  filetypes = {
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
  },
  workspace_required = true,
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    on_dir(vim.fs.dirname(vim.fs.find({
      ".oxlintrc.json",
      "oxlint.config.mts",
      "oxlint.config.mjs",
      "oxlint.config.js",
      "oxlint.config.ts",
    }, { path = fname, upward = true })[1]))
  end,
}
