
vim.lsp.config['clangd'] =  {
  cmd = { 'clangd'},
  filetypes = { 'c', 'h', 'cpp' },
  root_markers = { 'compile_commands.json', '.clangd', '.git'}
}

vim.lsp.config['lua_ls'] =  {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { '.luarc.json', '.luarc.jsonc', '.git' },
  settings = {
    Lua = {
     diagnostics = { globals = { "vim" }}
   }
  }
}

vim.lsp.config['bash_ls'] = {
  cmd = { 'bash-language-server', 'start' },
  filetypes = { 'bash', 'sh' },
  root_markers = { '.git' },
}

vim.lsp.config['pyright'] = {
    cmd = { 'pyright-langserver', '--stdio' },
    filetypes = { 'python', 'py' },
    root_markers = { 'pyproject.toml', 'setup.py', 'requirements.txt', '.git' },
}

vim.lsp.config['ts_ls'] = {
    cmd = { 'typescript-language-server' },
    filetypes = { 'typescript', 'typescriptreact', 'javascript', 'javascriptreact' },
    root_markers = { 'tsconfig.json', 'jsconfig.json', 'package.json', '.git' },
}

vim.lsp.config['rust_analyzer'] = {
  cmd = { 'rust_analyzer' },
  filetypes = { 'rust' },
  root_markers = { 'Cargo.toml', 'rust-project.json', '.git' },
}

vim.lsp.config['intelephense'] = {
  cmd = { 'intelephense', '--stdio' },
  filetypes = { 'php' },
  root_markers = { 'composer.json', '.git' },
}

vim.lsp.config['perlnavigator'] = {
  cmd = { 'perlnavigator' },
  filetypes = { 'perl' },
  root_markers = { 'Makefile.PL', 'Build.PL', 'cpanfile', '.git' }
}

vim.lsp.config['awk_ls'] = {
  cmd = { 'awk-language-server' },
  filetypes = { 'awk' },
  root_markers = { '.git' },
}

vim.lsp.config['cssls'] = {
  cmd = { 'vscode-css-language-server', '--stdio' },
  filetypes = { 'css', 'scss', 'less' },
  root_markers = { 'package.json', '.git' },
  init_options = {
    provideFormatter = true,
  },
  settings = {
    css = { validate = true },
    scss = { validate = true },
    less = { validate = true },
  },
}

vim.lsp.config['html'] = {
  cmd = { 'vscode-html-language-server', '--stdio' },
  filetypes = { 'html', 'templ' },
  root_markers = { 'package.json', '.git' },
  init_options = {
    configurationSelect = { 'html', 'css', 'javascript' },
    embeddedLanguages = {
      css = true,
      javascript = true,
    },
    provideFormatter = true,
  }
}

vim.lsp.config['v_analyzer'] = {
  cmd = { 'v-analyzer' },
  filetypes = { 'v', 'vsh', 'vv' },
  root_markers = { 'v.mod', '.git' },
}

vim.lsp.config['gopls'] = {
  cmd = { 'gopls' },
  filetypes = { 'go', 'gomod', 'gowork', 'gotmpl' },
  root_markers = { 'go.work', 'go.mod', '.git' },
  settings = {
    gopls = {
      gofumpt = true,
      staticcheck = true,
      analyses = {
        unusedparams = true,
        shadow = true,
      },
      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        constantValues = true,
        functionTypeParameters = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },
    },
  },
}

vim.lsp.config['nim_langserver'] = {
  cmd = { 'nimlangserver' },
  filetypes = { 'nim' },
  root_markers = { '*.nimble', '.git' },
  settings = {
    nim = {
      inlayHints = {
        typeHints = true,
        parameterHints = true, 
        exceptionHints = false
      },
    },
  },
}

vim.lsp.config['zls'] = {
  cmd = { 'zls' },
  filetypes = { 'zig', 'zir' },
  root_markers = { 'zls.json', 'build.zig', '.git' }
}

vim.lsp.config['ruby_lsp'] = {
  cmd = { 'ruby-lsp' },
  filetypes = { 'ruby', 'eruby' },
  root_markers = { 'Gemfile', '.git' },
  init_optsions = {
    formatter = 'auto',
  },
}
vim.lsp.config['vimls'] = {
  cmd = { 'vim-language-server', '--stdio' },
  filetypes = { 'vim' },
  root_markers = { '.git' },
  init_options = {
    isNeovim = true,
    iskeyword = '@,48-57,_,192-255,-#',
    vimruntime = vim.env.VIMRUNTIME,
    runtimepath = vim.o.runtimepath,
    diagnostic = { enable = true },
    indexes = {
      runtimepath = true,
      gap = 100,
      count = 3,
      projectRootPatterns = { 'runtime', 'nvim', '.git', 'autoload', 'plugin' },
    },
    suggest = {
      fromVimruntime = true,
      fromRuntimepath = true,
    },
  },
}

vim.lsp.config['sqls'] = {
  cmd = { 'sqls' },
  filetypes = { 'sql', 'mysql' },
  root_markers = { 'config.yaml', '.git' },
}

vim.lsp.enable({'clangd'})
vim.lsp.enable({'pyright'})
vim.lsp.enable({'bash_ls'})
vim.lsp.enable({'lua_ls'})
vim.lsp.enable({'ts_ls'})
vim.lsp.enable({'rust_analyzer'})
vim.lsp.enable({'intelephense'})
vim.lsp.enable({'awk_ls'})
vim.lsp.enable({'cssls'})
vim.lsp.enable({'html'})
vim.lsp.enable({'v_analyzer'})
vim.lsp.enable({'gopls'})
vim.lsp.enable({'zls'})
vim.lsp.enable({'nim_langserver'})
vim.lsp.enable({'ruby_lsp'})
vim.lsp.enable({'vimls'})
vim.lsp.enable({'sqls'})

vim.o.autocomplete = true
vim.opt.completeopt = {'menuone', 'noselect'}

