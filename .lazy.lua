-- Project-local lazy.nvim spec: use Expert instead of ElixirLS in this repo.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        elixirls = { enabled = false },
        expert = {},
      },
    },
  },
}
