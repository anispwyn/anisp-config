{
  inputs,
  lib,
  pkgs,
  ...
}: {
  programs.nixvim = {
    extraConfigLua = ''
      vim.cmd("colorscheme rose-pine")

      local change_scale_factor = function(delta)
        vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
      end
      vim.keymap.set("n", "<C-=>", function()
        change_scale_factor(1.25)
      end)
      vim.keymap.set("n", "<C-->", function()
        change_scale_factor(1/1.25)
      end)

      pcall(function()
        require('vim._core.ui2').enable({
          msg = { targets = "msg" }
        })
      end)

      pcall(function()
        require('gopher').setup({})
      end)

      pcall(function()
        require('neojj').setup({})
      end)

      vim.lsp.config('oxfmt', {
        cmd = function(dispatchers, config)
          local cmd = 'oxfmt'
          local local_cmd = (config or {}).root_dir and config.root_dir .. '/node_modules/.bin/oxfmt'
          if local_cmd and vim.fn.executable(local_cmd) == 1 then
            cmd = local_cmd
          end
          return vim.lsp.rpc.start({ cmd, '--lsp' }, dispatchers)
        end,
        filetypes = {
          "javascript", "javascriptreact", "typescript", "typescriptreact",
          "toml", "json", "jsonc", "json5", "yaml", "html", "vue",
          "handlebars", "css", "scss", "less", "graphql", "markdown"
        },
        workspace_required = true,
        root_dir = function(bufnr, on_dir)
          local filename = vim.api.nvim_buf_get_name(bufnr)
          local root_markers = { '.oxfmtrc.json', '.oxfmtrc.jsonc' }

          local pkg_path = vim.fs.find('package.json', { path = filename, upward = true })[1]
          if pkg_path then
            local f = io.open(pkg_path, 'r')
            if f then
              local content = f:read('*a')
              f:close()
              local ok, pkg = pcall(vim.json.decode, content)
              if ok and pkg and pkg.oxfmt then
                table.insert(root_markers, 'package.json')
              end
            end
          end

          local found = vim.fs.find(root_markers, { path = filename, upward = true })[1]
          if found then
            on_dir(vim.fs.dirname(found))
          end
        end
      })
      vim.lsp.enable('oxfmt')

      vim.lsp.config('oxlint', {
        cmd = function(dispatchers, config)
          local cmd = 'oxlint'
          local local_cmd = (config or {}).root_dir and config.root_dir .. '/node_modules/.bin/oxlint'
          if local_cmd and vim.fn.executable(local_cmd) == 1 then
            cmd = local_cmd
          end
          return vim.lsp.rpc.start({ cmd, '--lsp' }, dispatchers)
        end,
        filetypes = {
          "javascript", "javascriptreact", "typescript", "typescriptreact",
          "vue", "svelte", "astro"
        },
        root_markers = { ".oxlintrc.json", "oxlint.config.ts" },
        workspace_required = true,
        on_attach = function(client, bufnr)
          vim.api.nvim_buf_create_user_command(bufnr, 'LspOxlintFixAll', function()
            client:exec_cmd({
              title = 'Apply Oxlint automatic fixes',
              command = 'oxc.fixAll',
              arguments = { { uri = vim.uri_from_bufnr(bufnr) } },
            })
          end, {
            desc = 'Apply Oxlint automatic fixes',
          })
        end,
        before_attach = function(init_params, config)
          local settings = config.settings or {}

          if settings.typeAware == nil and vim.fn.executable('tsgolint') == 1 then
            local ok, res = pcall(function()
              local fn = vim.fs.joinpath(config.root_dir, '.oxlintrc.json')
              for line in io.lines(fn) do
                if line:find('typescript') then
                  return true
                end
              end
              return false
            end)

            if ok and res then
              settings = vim.tbl_extend('force', settings, { typeAware = true })
            end
          end

          local init_options = config.init_options or {}
          init_options.settings = vim.tbl_extend('force', init_options.settings or {}, settings)

          init_params.initializationOptions = init_options
        end
      })
      vim.lsp.enable('oxlint')

      vim.lsp.config('eslint', {
        cmd = function(dispatchers, config)
          local cmd = 'vscode-eslint-language-server'
          if (config or {}).root_dir then
            local local_cmd = vim.fs.joinpath(config.root_dir, 'node_modules/.bin', cmd)
            if vim.fn.executable(local_cmd) == 1 then
              cmd = local_cmd
            end
          end
          return vim.lsp.rpc.start({ cmd, '--stdio' }, dispatchers)
        end,
        filetypes = {
          "javascript", "javascriptreact", "typescript", "typescriptreact",
          "vue", "svelte", "astro", "htmlangular"
        },
        workspace_required = true,
        on_attach = function(client, bufnr)
          vim.api.nvim_buf_create_user_command(bufnr, 'LspEslintFixAll', function()
            client:request_sync('workspace/executeCommand', {
              command = 'eslint.applyAllFixes',
              arguments = {
                {
                  uri = vim.uri_from_bufnr(bufnr),
                  version = vim.api.nvim_buf_get_var(bufnr, 'changedtick'),
                }
              }
            }, 1000, bufnr)
          end, {
            desc = 'Fix all ESLint auto-fixable problems',
          })
        end,
        root_dir = function(bufnr, on_dir)
          local filename = vim.api.nvim_buf_get_name(bufnr)
          if filename == "" then return end

          local root_markers = { 'package-lock.json', 'yarn.lock', 'pnpm-lock.yaml', 'bun.lockb', 'bun.lock', '.git' }

          if vim.fs.root(bufnr, { 'deno.json', 'deno.jsonc', 'deno.lock' }) then
            return
          end

          local project_root = vim.fs.root(bufnr, root_markers) or vim.fn.getcwd()

          local eslint_config_files = {
            '.eslintrc', '.eslintrc.js', '.eslintrc.cjs', '.eslintrc.yaml', '.eslintrc.yml', '.eslintrc.json',
            'eslint.config.js', 'eslint.config.mjs', 'eslint.config.cjs', 'eslint.config.ts', 'eslint.config.mts', 'eslint.config.cts'
          }

          local is_buffer_using_eslint = vim.fs.find(eslint_config_files, {
            path = filename,
            type = 'file',
            limit = 1,
            upward = true,
            stop = vim.fs.dirname(project_root),
          })[1]

          if not is_buffer_using_eslint then
            local pkg_path = vim.fs.find('package.json', {
              path = filename,
              type = 'file',
              limit = 1,
              upward = true,
              stop = vim.fs.dirname(project_root),
            })[1]

            if pkg_path then
              local f = io.open(pkg_path, 'r')
              if f then
                local content = f:read('*a')
                f:close()
                local ok, pkg = pcall(vim.json.decode, content)
                if ok and pkg and pkg.eslintConfig then
                  is_buffer_using_eslint = pkg_path
                end
              end
            end
          end

          if not is_buffer_using_eslint then
            return
          end

          on_dir(project_root)
        end,
        settings = {
          validate = "on",
          packageManager = nil,
          useESLintClass = false,
          experimental = {},
          codeActionOnSave = {
            enable = false,
            mode = "all",
          },
          format = false,
          quiet = false,
          onIgnoredFiles = "off",
          rulesCustomizations = {},
          run = "onType",
          problems = {
            shortenToSingleLine = false,
          },
          nodePath = "",
          workingDirectory = { mode = "auto" },
          codeAction = {
            disableRuleComment = {
              enable = true,
              location = "separateLine",
            },
            showDocumentation = {
              enable = true,
            },
          },
        },
        before_init = function(_, config)
          local root_dir = config.root_dir
          if root_dir then
            config.settings = config.settings or {}
            config.settings.workspaceFolder = {
              uri = root_dir,
              name = vim.fn.fnamemodify(root_dir, ':t'),
            }

            local pnp_cjs = root_dir .. '/.pnp.cjs'
            local pnp_js = root_dir .. '/.pnp.js'
            if type(config.cmd) == 'table' and (vim.uv.fs_stat(pnp_cjs) or vim.uv.fs_stat(pnp_js)) then
              config.cmd = vim.list_extend({ 'yarn', 'exec' }, config.cmd)
            end
          end
        end,
        handlers = {
          ["eslint/openDoc"] = function(_, result)
            if result then
              vim.ui.open(result.url)
            end
            return {}
          end,
          ["eslint/confirmESLintExecution"] = function(_, result)
            if not result then
              return
            end
            return 4
          end,
          ["eslint/probeFailed"] = function()
            vim.notify('[vim.lsp.config] ESLint probe failed.', vim.log.levels.WARN)
            return {}
          end,
          ["eslint/noLibrary"] = function()
            vim.notify('[vim.lsp.config] Unable to find ESLint library.', vim.log.levels.WARN)
            return {}
          end,
        }
      })
      vim.lsp.enable('eslint')

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("lsp_disable_non_file_uris", { clear = true }),
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if client and (client.name == "nixd" or client.name == "clangd") then
            local bufname = vim.api.nvim_buf_get_name(args.buf)
            if bufname:match("^%a+://") and not bufname:match("^file://") then
              vim.schedule(function()
                if vim.api.nvim_buf_is_valid(args.buf) then
                  vim.lsp.buf_detach_client(args.buf, args.data.client_id)
                end
              end)
            end
          end
        end,
      })

      vim.g.neotree_title_restore_enabled = true
      vim.g.neotree_prev_title = nil

      local function update_neotree_title()
        local ft = vim.bo.filetype
        if ft == "neo-tree" then
          if vim.g.neotree_title_restore_enabled and vim.g.neotree_prev_title then
            vim.opt.titlestring = vim.g.neotree_prev_title
          else
            vim.opt.titlestring = ""
          end
        else
          if vim.bo.buftype == "" then
            local filename = vim.fn.expand("%:t")
            if filename == "" then
              filename = "[No Name]"
            end
            local modified = vim.bo.modified and " [+]" or ""
            local dir = vim.fn.expand("%:~:h")
            vim.g.neotree_prev_title = filename .. modified .. " (" .. dir .. ") - Nvim"
          end
          vim.opt.titlestring = ""
        end
      end

      local title_group = vim.api.nvim_create_augroup("NeotreeTitleRestore", { clear = true })
      vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter", "FileType" }, {
        group = title_group,
        callback = update_neotree_title,
      })

      vim.api.nvim_create_user_command("ToggleNeotreeTitleRestore", function()
        if vim.g.neotree_title_restore_enabled then
          vim.g.neotree_title_restore_enabled = false
          vim.notify("Neo-tree title restore disabled", vim.log.levels.INFO)
          if vim.bo.filetype == "neo-tree" then
            vim.opt.titlestring = ""
          end
        else
          vim.g.neotree_title_restore_enabled = true
          vim.notify("Neo-tree title restore enabled", vim.log.levels.INFO)
          if vim.bo.filetype == "neo-tree" and vim.g.neotree_prev_title then
            vim.opt.titlestring = vim.g.neotree_prev_title
          end
        end
      end, {})
    '';
  };
}
