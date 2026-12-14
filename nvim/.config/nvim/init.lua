vim.loader.enable()

-- NOTE: UI2 is experimental. Keeping it in setup for now
-- so that I can test it.
require('vim._core.ui2').enable {
  enable = true, -- Whether to enable or disable the UI.
  msg = { -- Options related to the message module.
    ---@type 'cmd'|'msg' Default message target, either in the
    ---cmdline or in a separate ephemeral message window.
    ---@type string|table<string, 'cmd'|'msg'|'pager'> Default message target
    ---or table mapping |ui-messages| kinds and triggers to a target.
    targets = 'cmd',
    dialog = { -- Options related to dialog window.
      height = 0.5, -- Maximum height.
    },
    msg = { -- Options related to msg window.
      height = 0.5, -- Maximum height.
    },
    pager = { -- Options related to message window.
      height = 1, -- Maximum height.
    },
  },
}

-- ui2's msg.cmd.height and msg.msg.timeout moved into 'messagesopt' (nvim 0.13).
vim.opt.messagesopt:append { 'maxheight:50', 'timeout:4000' }

require 'core'
require 'theme'
require 'lsp/diagnostics'
