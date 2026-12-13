-- mod-version:3

local lsp = require "plugins.lsp"
local common = require "core.common"
local config = require "core.config"

-- Requires: luarocks install teal-language-server
local exe = "teal-language-server" .. (PLATFORM == "Windows" and ".bat" or "")
local luarocks_bin = HOME and (HOME .. PATHSEP .. ".luarocks" .. PATHSEP .. "bin" .. PATHSEP .. exe)
local command = exe
if luarocks_bin and system.get_file_info(luarocks_bin) then
  command = luarocks_bin
end

lsp.add_server(common.merge({
  name = "teal_ls",
  language = "teal",
  file_patterns = { "%.tl$", "%.d%.tl$" },
  command = { command },
  verbose = false
}, config.plugins.lsp_teal or {}))
