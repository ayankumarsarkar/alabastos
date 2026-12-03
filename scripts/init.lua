-- !!WARNING!! PURELY EXPERIMENTAL !!WARNING!!

-- put user settings here
-- this module will be loaded after everything else when the application starts
-- it will be automatically reloaded when saved

local core = require "core"
local keymap = require "core.keymap"
local config = require "core.config"
local style = require "core.style"

-- Load LSP plugin
local lsp = require "plugins.lsp"

-- 1. Zig (zls)
lsp.add_server {
  name = "zls",
  language = "zig",
  file_patterns = { "%.zig$", "%.zon$" },
  command = { "zls" },
  verbose = false
}

-- 2. Go (gopls)
lsp.add_server {
  name = "gopls",
  language = "go",
  file_patterns = { "%.go$" },
  command = { "gopls" },
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
      },
      staticcheck = true,
    },
  },
  verbose = false
}

-- 3. Lua (lua-language-server)
lsp.add_server {
  name = "lua-language-server",
  language = "lua",
  file_patterns = { "%.lua$" },
  command = { "lua-language-server" },
  settings = {
    Lua = {
      runtime = {
        version = "Lua 5.4",
      },
      diagnostics = {
        globals = { "vim", "core", "config", "style", "keymap" },
      },
    },
  },
  verbose = false
}

-- 4. TOML (taplo)
lsp.add_server {
  name = "taplo",
  language = "toml",
  file_patterns = { "%.toml$" },
  command = { "taplo", "lsp", "stdio" },
  verbose = false
}

-- Optional: Format Go files automatically on save via gofmt plugin
config.plugins.gofmt = {
  format_on_save = true
}