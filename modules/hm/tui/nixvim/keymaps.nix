{
  inputs,
  lib,
  pkgs,
  ...
}: {
  programs.nixvim = {
    keymaps = [
      {
        mode = "n";
        key = "<leader>ue";
        action = "<cmd>ToggleNeotreeTitleRestore<CR>";
        options = {
          silent = true;
          desc = "Toggle Neo-tree title restore";
        };
      }
      {
        mode = "n";
        key = "<C-Up>";
        action = "<cmd>resize +2<CR>";
        options = {
          silent = true;
          desc = "Resize up";
        };
      }
      {
        mode = "n";
        key = "<C-Down>";
        action = "<cmd>resize -2<CR>";
        options = {
          silent = true;
          desc = "Resize Down";
        };
      }
      {
        mode = "n";
        key = "<C-Left>";
        action = "<cmd>vertical resize -2<CR>";
        options = {
          silent = true;
          desc = "Resize Left";
        };
      }
      {
        mode = "n";
        key = "<C-Right>";
        action = "<cmd>vertical resize +2<CR>";
        options = {
          silent = true;
          desc = "Resize Right";
        };
      }
      {
        mode = "n";
        key = "<C-k>";
        action = "<C-w>k";
        options = {
          silent = true;
          desc = "Up Window";
        };
      }
      {
        mode = "n";
        key = "<C-j>";
        action = "<C-w>j";
        options = {
          silent = true;
          desc = "Down Window";
        };
      }
      {
        mode = "n";
        key = "<C-h>";
        action = "<C-w>h";
        options = {
          silent = true;
          desc = "Left Window";
        };
      }
      {
        mode = "n";
        key = "<C-l>";
        action = "<C-w>l";
        options = {
          silent = true;
          desc = "Right Window";
        };
      }
      {
        mode = ["n" "i" "v"];
        key = "<C-s>";
        action = "<cmd>w!<CR>";
        options = {
          silent = true;
          desc = "Force Write";
        };
      }
      {
        mode = "n";
        key = "<C-q>";
        action = "<cmd>qa!<CR>";
        options = {
          silent = true;
          desc = "Force Quit";
        };
      }
      {
        mode = "n";
        key = "<leader>n";
        action = "<cmd>enew<CR>";
        options = {
          silent = true;
          desc = "New File";
        };
      }
      {
        mode = "n";
        key = "<leader>R";
        action.__raw = "function() Snacks.rename.rename_file() end";
        options = {
          silent = true;
          desc = "Rename Current File";
        };
      }
      {
        mode = "n";
        key = "<leader>c";
        action = "<cmd>bdelete<CR>";
        options = {
          silent = true;
          desc = "Close Buffer";
        };
      }
      {
        mode = "n";
        key = "\\";
        action = "<cmd>split<CR>";
        options = {
          silent = true;
          desc = "Horizontal Split";
        };
      }
      {
        mode = "n";
        key = "|";
        action = "<cmd>vsplit<CR>";
        options = {
          silent = true;
          desc = "Vertical Split";
        };
      }
      {
        mode = "n";
        key = "]b";
        action = "<cmd>bnext<CR>";
        options = {
          silent = true;
          desc = "Next Buffer";
        };
      }
      {
        mode = "n";
        key = "[b";
        action = "<cmd>bprevious<CR>";
        options = {
          silent = true;
          desc = "Previous Buffer";
        };
      }
      {
        mode = "n";
        key = ">b";
        action.__raw = "function() vim.cmd('BufferLineMoveNext') end";
        options = {
          silent = true;
          desc = "Move Buffer Right";
        };
      }
      {
        mode = "n";
        key = "<b";
        action.__raw = "function() vim.cmd('BufferLineMovePrev') end";
        options = {
          silent = true;
          desc = "Move Buffer Left";
        };
      }
      {
        mode = "n";
        key = "<leader>bb";
        action = "<cmd>FzfLua buffers<CR>";
        options = {
          silent = true;
          desc = "Navigate to buffer tab with interactive picker";
        };
      }
      {
        mode = "n";
        key = "<leader>bc";
        action.__raw = "function() Snacks.bufdelete.other() end";
        options = {
          silent = true;
          desc = "Close all buffers except the current";
        };
      }
      {
        mode = "n";
        key = "<leader>bC";
        action.__raw = "function() Snacks.bufdelete.all() end";
        options = {
          silent = true;
          desc = "Close all buffers";
        };
      }
      {
        mode = "n";
        key = "<leader>bd";
        action.__raw = "function() Snacks.bufdelete() end";
        options = {
          silent = true;
          desc = "Close current buffer";
        };
      }
      {
        mode = "n";
        key = "<leader>bl";
        action.__raw = "function() vim.cmd('BufferLineCloseLeft') end";
        options = {
          silent = true;
          desc = "Close all buffers to the left of the current";
        };
      }
      {
        mode = "n";
        key = "<leader>bp";
        action = "<cmd>bprevious<CR>";
        options = {
          silent = true;
          desc = "Go to the previous buffer";
        };
      }
      {
        mode = "n";
        key = "<leader>br";
        action.__raw = "function() vim.cmd('BufferLineCloseRight') end";
        options = {
          silent = true;
          desc = "Close all buffers to the right of the current";
        };
      }
      {
        mode = "n";
        key = "<leader>bse";
        action.__raw = "function() vim.cmd('BufferLineSortByExtension') end";
        options = {
          silent = true;
          desc = "Sort buffers by extension";
        };
      }
      {
        mode = "n";
        key = "<leader>bsi";
        action.__raw = "function() vim.cmd('BufferLineSortById') end";
        options = {
          silent = true;
          desc = "Sort buffers by buffer number";
        };
      }
      {
        mode = "n";
        key = "<leader>bsm";
        action.__raw = "function() vim.cmd('BufferLineSortByTabs') end";
        options = {
          silent = true;
          desc = "Sort buffers by last modification";
        };
      }
      {
        mode = "n";
        key = "<leader>bsp";
        action.__raw = "function() vim.cmd('BufferLineSortByDirectory') end";
        options = {
          silent = true;
          desc = "Sort buffers by full path";
        };
      }
      {
        mode = "n";
        key = "<leader>bsr";
        action.__raw = "function() vim.cmd('BufferLineSortByRelativeDirectory') end";
        options = {
          silent = true;
          desc = "Sort buffers by relative path";
        };
      }
      {
        mode = "n";
        key = "<leader>b\\";
        action.__raw = "function() vim.cmd('split'); require('fzf-lua').buffers() end";
        options = {
          silent = true;
          desc = "Open a buffer tab in a new horizontal split with interactive picker";
        };
      }
      {
        mode = "n";
        key = "<leader>b|";
        action.__raw = "function() vim.cmd('vsplit'); require('fzf-lua').buffers() end";
        options = {
          silent = true;
          desc = "Open a buffer tab in a new vertical split with interactive picker";
        };
      }
      {
        mode = "n";
        key = "]t";
        action = "<cmd>tabnext<CR>";
        options = {
          silent = true;
          desc = "Next Tab (real vim tab)";
        };
      }
      {
        mode = "n";
        key = "[t";
        action = "<cmd>tabprevious<CR>";
        options = {
          silent = true;
          desc = "Previous Tab (real vim tab)";
        };
      }
      {
        mode = "n";
        key = "<leader>/";
        action = "<cmd>lua require('Comment.api').toggle.linewise.current()<CR>";
        options = {
          silent = true;
          desc = "Toggle comment of current line";
        };
      }
      {
        mode = "v";
        key = "<leader>/";
        action = "<esc><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>";
        options = {
          silent = true;
          desc = "Toggle comment of current line";
        };
      }

      {
        mode = "n";
        key = "<leader>xx";
        action = "<cmd>FzfLua diagnostics_workspace<CR>";
        options = {
          silent = true;
          desc = "Workspace Diagnostics [FzfLua]";
        };
      }
      {
        mode = "n";
        key = "<leader>xX";
        action = "<cmd>FzfLua diagnostics_document<CR>";
        options = {
          silent = true;
          desc = "Buffer Diagnostics [FzfLua]";
        };
      }
      {
        mode = "n";
        key = "<leader>xq";
        action = "<cmd>FzfLua quickfix<CR>";
        options = {
          silent = true;
          desc = "Quickfix List [FzfLua]";
        };
      }
      {
        mode = "n";
        key = "]q";
        action = "<cmd>cnext<CR>";
        options = {
          silent = true;
          desc = "Next Quickfix Entry";
        };
      }
      {
        mode = "n";
        key = "[q";
        action = "<cmd>cprevious<CR>";
        options = {
          silent = true;
          desc = "Previous Quickfix Entry";
        };
      }
      {
        mode = "n";
        key = "]Q";
        action = "<cmd>clast<CR>";
        options = {
          silent = true;
          desc = "Last Quickfix Entry";
        };
      }
      {
        mode = "n";
        key = "[Q";
        action = "<cmd>cfirst<CR>";
        options = {
          silent = true;
          desc = "First Quickfix Entry";
        };
      }
      {
        mode = "n";
        key = "<leader>xl";
        action = "<cmd>FzfLua loclist<CR>";
        options = {
          silent = true;
          desc = "Location List [FzfLua]";
        };
      }
      {
        mode = "n";
        key = "]l";
        action = "<cmd>lnext<CR>";
        options = {
          silent = true;
          desc = "Next Local List Entry";
        };
      }
      {
        mode = "n";
        key = "[l";
        action = "<cmd>lprevious<CR>";
        options = {
          silent = true;
          desc = "Previous Local List Entry";
        };
      }
      {
        mode = "n";
        key = "]L";
        action = "<cmd>llast<CR>";
        options = {
          silent = true;
          desc = "Last Local List Entry";
        };
      }
      {
        mode = "n";
        key = "[L";
        action = "<cmd>lfirst<CR>";
        options = {
          silent = true;
          desc = "First Local List Entry";
        };
      }
      {
        mode = "i";
        key = "jj";
        action = "<Esc>";
        options = {
          silent = true;
          desc = "Escape key";
        };
      }
      {
        mode = "i";
        key = "jk";
        action = "<Esc>";
        options = {
          silent = true;
          desc = "Escape key";
        };
      }
      {
        mode = "n";
        key = "<leader>e";
        action = "<cmd>silent!Neotree toggle<CR>";
        options = {
          silent = true;
          desc = "Neotree toggle";
        };
      }
      {
        mode = "n";
        key = "<leader>o";
        action = "<cmd>silent!Neotree focus<CR>";
        options = {
          silent = true;
          desc = "Neotree focus";
        };
      }
      {
        mode = "n";
        key = "K";
        action = "<cmd>lua vim.lsp.buf.hover({ border = 'single' })<CR>";
        options = {
          silent = true;
          desc = "Hover Document";
        };
      }
      {
        mode = "n";
        key = "<leader>lf";
        action.__raw = ''
          function()
            require("conform").format({ async = true, lsp_fallback = true })
          end
        '';
        options = {
          silent = true;
          desc = "Format Document (Conform/LSP)";
        };
      }

      {
        mode = "n";
        key = "<leader>ld";
        action = "<cmd>lua vim.diagnostic.open_float()<CR>";
        options = {
          silent = true;
          desc = "Line Diagnostics";
        };
      }
      {
        mode = "n";
        key = "<leader>lD";
        action = "<cmd>FzfLua diagnostics_document<CR>";
        options = {
          silent = true;
          desc = "All Diagnostics";
        };
      }
      {
        mode = "n";
        key = "<leader>la";
        action = "<cmd>lua vim.lsp.buf.code_action()<CR>";
        options = {
          silent = true;
          desc = "Code Actions";
        };
      }
      {
        mode = "n";
        key = "<leader>lA";
        action = "<cmd>lua vim.lsp.buf.code_action({ context = { only = {'source'} } })<CR>";
        options = {
          silent = true;
          desc = "Source Code Actions";
        };
      }
      {
        mode = "n";
        key = "<leader>lh";
        action = "<cmd>lua vim.lsp.buf.signature_help({ border = 'single' })<CR>";
        options = {
          silent = true;
          desc = "Signature Help";
        };
      }
      {
        mode = "n";
        key = "<leader>lr";
        action = "<cmd>lua vim.lsp.buf.rename()<CR>";
        options = {
          silent = true;
          desc = "Rename";
        };
      }
      {
        mode = "n";
        key = "<leader>ls";
        action = "<cmd>FzfLua lsp_document_symbols<CR>";
        options = {
          silent = true;
          desc = "Document Symbols";
        };
      }
      {
        mode = "n";
        key = "<leader>lG";
        action = "<cmd>FzfLua lsp_workspace_symbols<CR>";
        options = {
          silent = true;
          desc = "Workspace Symbols";
        };
      }
      {
        mode = "n";
        key = "]d";
        action = "<cmd>lua vim.diagnostic.goto_next()<CR>";
        options = {
          silent = true;
          desc = "Diagnostic Next";
        };
      }
      {
        mode = "n";
        key = "[d";
        action = "<cmd>lua vim.diagnostic.goto_prev()<CR>";
        options = {
          silent = true;
          desc = "Diagnostics Previous";
        };
      }
      {
        mode = "n";
        key = "]e";
        action = "<cmd>lua vim.diagnostic.goto_next({severity = vim.diagnostic.severity.ERROR})<CR>";
        options = {
          silent = true;
          desc = "Diagnostic Error Next";
        };
      }
      {
        mode = "n";
        key = "[e";
        action = "<cmd>lua vim.diagnostic.goto_prev({severity = vim.diagnostic.severity.ERROR})<CR>";
        options = {
          silent = true;
          desc = "Diagnostic Error Previous";
        };
      }
      {
        mode = "n";
        key = "]w";
        action = "<cmd>lua vim.diagnostic.goto_next({severity = vim.diagnostic.severity.WARN})<CR>";
        options = {
          silent = true;
          desc = "Diagnostic Warning Next";
        };
      }
      {
        mode = "n";
        key = "[w";
        action = "<cmd>lua vim.diagnostic.goto_prev({severity = vim.diagnostic.severity.WARN})<CR>";
        options = {
          silent = true;
          desc = "Diagnostic Warning Previous";
        };
      }
      {
        mode = "n";
        key = "]y";
        action.__raw = "function() require('nvim-treesitter.textobjects.repeatable_move').goto_next_start('@function.outer') end";
        options = {
          silent = true;
          desc = "Document Symbol Next";
        };
      }
      {
        mode = "n";
        key = "[y";
        action.__raw = "function() require('nvim-treesitter.textobjects.repeatable_move').goto_previous_start('@function.outer') end";
        options = {
          silent = true;
          desc = "Document Symbol Previous";
        };
      }
      {
        mode = "n";
        key = "gD";
        action = "<cmd>lua vim.lsp.buf.declaration()<CR>";
        options = {
          silent = true;
          desc = "Declaration";
        };
      }
      {
        mode = "n";
        key = "gy";
        action = "<cmd>lua vim.lsp.buf.type_definition()<CR>";
        options = {
          silent = true;
          desc = "Type Definition";
        };
      }
      {
        mode = "n";
        key = "gd";
        action = "<cmd>lua vim.lsp.buf.definition()<CR>";
        options = {
          silent = true;
          desc = "Definition";
        };
      }
      {
        mode = "n";
        key = "gri";
        action = "<cmd>lua vim.lsp.buf.implementation()<CR>";
        options = {
          silent = true;
          desc = "Implementation";
        };
      }
      {
        mode = "n";
        key = "<leader>lR";
        action = "<cmd>lua vim.lsp.buf.references()<CR>";
        options = {
          silent = true;
          desc = "References";
        };
      }
      {
        mode = "n";
        key = "<leader>dc";
        action = "<cmd>lua require('dap').continue()<CR>";
        options = {
          silent = true;
          desc = "Start/Continue Debugger";
        };
      }
      {
        mode = "n";
        key = "<F5>";
        action = "<cmd>lua require('dap').continue()<CR>";
        options = {
          silent = true;
          desc = "Start/Continue Debugger";
        };
      }
      {
        mode = "n";
        key = "<leader>dp";
        action = "<cmd>lua require('dap').pause()<CR>";
        options = {
          silent = true;
          desc = "Pause Debugger";
        };
      }
      {
        mode = "n";
        key = "<F6>";
        action = "<cmd>lua require('dap').pause()<CR>";
        options = {
          silent = true;
          desc = "Pause Debugger";
        };
      }
      {
        mode = "n";
        key = "<leader>dr";
        action = "<cmd>lua require('dap').restart()<CR>";
        options = {
          silent = true;
          desc = "Restart Debugger";
        };
      }
      {
        mode = "n";
        key = "<C-F5>";
        action = "<cmd>lua require('dap').restart()<CR>";
        options = {
          silent = true;
          desc = "Restart Debugger";
        };
      }
      {
        mode = "n";
        key = "<leader>ds";
        action = "<cmd>lua require('dap').run_to_cursor()<CR>";
        options = {
          silent = true;
          desc = "Run Debugger to Cursor";
        };
      }
      {
        mode = "n";
        key = "<leader>dq";
        action = "<cmd>lua require('dap').close()<CR>";
        options = {
          silent = true;
          desc = "Close Debugger Session";
        };
      }
      {
        mode = "n";
        key = "<leader>dQ";
        action = "<cmd>lua require('dap').terminate()<CR>";
        options = {
          silent = true;
          desc = "Terminate Debugger";
        };
      }
      {
        mode = "n";
        key = "<S-F5>";
        action = "<cmd>lua require('dap').terminate()<CR>";
        options = {
          silent = true;
          desc = "Terminate Debugger";
        };
      }
      {
        mode = "n";
        key = "<leader>db";
        action = "<cmd>lua require('dap').toggle_breakpoint()<CR>";
        options = {
          silent = true;
          desc = "Toggle Breakpoint";
        };
      }
      {
        mode = "n";
        key = "<F9>";
        action = "<cmd>lua require('dap').toggle_breakpoint()<CR>";
        options = {
          silent = true;
          desc = "Toggle Breakpoint";
        };
      }
      {
        mode = "n";
        key = "<leader>dC";
        action = "<cmd>lua require('dap').set_breakpoint(vim.fn.input('Breakpoint condition: '))<CR>";
        options = {
          silent = true;
          desc = "Conditional Breakpoint";
        };
      }
      {
        mode = "n";
        key = "<S-F9>";
        action = "<cmd>lua require('dap').set_breakpoint(vim.fn.input('Breakpoint condition: '))<CR>";
        options = {
          silent = true;
          desc = "Conditional Breakpoint";
        };
      }
      {
        mode = "n";
        key = "<leader>dB";
        action = "<cmd>lua require('dap').clear_breakpoints()<CR>";
        options = {
          silent = true;
          desc = "Clear Breakpoints";
        };
      }
      {
        mode = "n";
        key = "<leader>do";
        action = "<cmd>lua require('dap').step_over()<CR>";
        options = {
          silent = true;
          desc = "Step Over";
        };
      }
      {
        mode = "n";
        key = "<F10>";
        action = "<cmd>lua require('dap').step_over()<CR>";
        options = {
          silent = true;
          desc = "Step Over";
        };
      }
      {
        mode = "n";
        key = "<leader>di";
        action = "<cmd>lua require('dap').step_into()<CR>";
        options = {
          silent = true;
          desc = "Step Into";
        };
      }
      {
        mode = "n";
        key = "<F11>";
        action = "<cmd>lua require('dap').step_into()<CR>";
        options = {
          silent = true;
          desc = "Step Into";
        };
      }
      {
        mode = "n";
        key = "<leader>dO";
        action = "<cmd>lua require('dap').step_out()<CR>";
        options = {
          silent = true;
          desc = "Step Out";
        };
      }
      {
        mode = "n";
        key = "<S-F11>";
        action = "<cmd>lua require('dap').step_out()<CR>";
        options = {
          silent = true;
          desc = "Step Out";
        };
      }
      {
        mode = "n";
        key = "<leader>dE";
        action = "<cmd>lua require('dapui').eval()<CR>";
        options = {
          silent = true;
          desc = "Evaluate Expression";
        };
      }
      {
        mode = "n";
        key = "<leader>dR";
        action = "<cmd>lua require('dap').repl.toggle()<CR>";
        options = {
          silent = true;
          desc = "Toggle REPL";
        };
      }
      {
        mode = "n";
        key = "<leader>du";
        action = "<cmd>lua require('dapui').toggle()<CR>";
        options = {
          silent = true;
          desc = "Toggle Debugger UI";
        };
      }
      {
        mode = "n";
        key = "<leader>f<CR>";
        action = "<cmd>FzfLua resume<CR>";
        options = {
          silent = true;
          desc = "Resume previous search";
        };
      }
      {
        mode = "n";
        key = "<leader>f'";
        action = "<cmd>FzfLua marks<CR>";
        options = {
          silent = true;
          desc = "Marks";
        };
      }
      {
        mode = "n";
        key = "<leader>fb";
        action = "<cmd>FzfLua buffers<CR>";
        options = {
          silent = true;
          desc = "Buffers";
        };
      }
      {
        mode = "n";
        key = "<leader>fc";
        action = "<cmd>FzfLua grep_cword<CR>";
        options = {
          silent = true;
          desc = "Word at cursor";
        };
      }
      {
        mode = "n";
        key = "<leader>fC";
        action = "<cmd>FzfLua commands<CR>";
        options = {
          silent = true;
          desc = "Commands";
        };
      }
      {
        mode = "n";
        key = "<leader>ff";
        action = "<cmd>FzfLua files<CR>";
        options = {
          silent = true;
          desc = "Find files";
        };
      }
      {
        mode = "n";
        key = "<leader>fF";
        action = "<cmd>FzfLua files hidden=true<CR>";
        options = {
          silent = true;
          desc = "Find files (include hidden files)";
        };
      }
      {
        mode = "n";
        key = "<leader>fg";
        action = "<cmd>FzfLua git_files<CR>";
        options = {
          silent = true;
          desc = "Git tracked files";
        };
      }
      {
        mode = "n";
        key = "<leader>fh";
        action = "<cmd>FzfLua help_tags<CR>";
        options = {
          silent = true;
          desc = "Help Tags";
        };
      }
      {
        mode = "n";
        key = "<leader>fk";
        action = "<cmd>FzfLua keymaps<CR>";
        options = {
          silent = true;
          desc = "Keymaps";
        };
      }
      {
        mode = "n";
        key = "<leader>fl";
        action = "<cmd>FzfLua lines<CR>";
        options = {
          silent = true;
          desc = "Lines";
        };
      }
      {
        mode = "n";
        key = "<leader>fm";
        action = "<cmd>FzfLua man_pages<CR>";
        options = {
          silent = true;
          desc = "Man Pages";
        };
      }
      {
        mode = "n";
        key = "<leader>fn";
        action.__raw = "function() Snacks.notifier.show_history() end";
        options = {
          silent = true;
          desc = "Notifications";
        };
      }
      {
        mode = "n";
        key = "<leader>fo";
        action = "<cmd>FzfLua oldfiles<CR>";
        options = {
          silent = true;
          desc = "Old Files";
        };
      }
      {
        mode = "n";
        key = "<leader>fO";
        action = "<cmd>FzfLua oldfiles cwd_only=true<CR>";
        options = {
          silent = true;
          desc = "Old Files (current directory)";
        };
      }
      {
        mode = "n";
        key = "<leader>fr";
        action = "<cmd>FzfLua registers<CR>";
        options = {
          silent = true;
          desc = "Registers";
        };
      }
      {
        mode = "n";
        key = "<leader>ft";
        action = "<cmd>FzfLua colorschemes<CR>";
        options = {
          silent = true;
          desc = "Colorschemes";
        };
      }
      {
        mode = "n";
        key = "<leader>fu";
        action = "<cmd>FzfLua changes<CR>";
        options = {
          silent = true;
          desc = "Undo History";
        };
      }
      {
        mode = "n";
        key = "<leader>fw";
        action = "<cmd>FzfLua live_grep<CR>";
        options = {
          silent = true;
          desc = "Live Grep";
        };
      }
      {
        mode = "n";
        key = "<leader>fW";
        action = "<cmd>FzfLua live_grep hidden=true<CR>";
        options = {
          silent = true;
          desc = "Live Grep (include hidden files)";
        };
      }
      {
        mode = "n";
        key = "<leader>jj";
        action = "<cmd>Neojj<CR>";
        options = {
          silent = true;
          desc = "Open Neojj";
        };
      }
      {
        mode = "n";
        key = "<leader>gg";
        action = "<cmd>Neogit<CR>";
        options = {
          silent = true;
          desc = "Open Neogit";
        };
      }
      {
        mode = "n";
        key = "<leader>gs";
        action = "<cmd>Neogit<CR>";
        options = {
          silent = true;
          desc = "Git Status [Neogit]";
        };
      }
      {
        mode = "n";
        key = "<leader>gb";
        action = "<cmd>FzfLua git_branches<CR>";
        options = {
          silent = true;
          desc = "Git Branches";
        };
      }
      {
        mode = "n";
        key = "<leader>gc";
        action = "<cmd>FzfLua git_commits<CR>";
        options = {
          silent = true;
          desc = "Git Commits (repository)";
        };
      }
      {
        mode = "n";
        key = "<leader>gC";
        action = "<cmd>FzfLua git_bcommits<CR>";
        options = {
          silent = true;
          desc = "Git Commits (current file)";
        };
      }
      {
        mode = "n";
        key = "<leader>gt";
        action = "<cmd>FzfLua git_status<CR>";
        options = {
          silent = true;
          desc = "Git Status";
        };
      }
      {
        mode = "n";
        key = "<leader>gT";
        action = "<cmd>FzfLua git_stash<CR>";
        options = {
          silent = true;
          desc = "Git Stash";
        };
      }
      {
        mode = "n";
        key = "<leader>gd";
        action = "<cmd>DiffviewOpen -- %<CR>";
        options = {
          silent = true;
          desc = "Diff Current File [Diffview]";
        };
      }
      {
        mode = "n";
        key = "<leader>gD";
        action = "<cmd>DiffviewOpen<CR>";
        options = {
          silent = true;
          desc = "Diff Project [Diffview]";
        };
      }
      {
        mode = "n";
        key = "<leader>gq";
        action = "<cmd>DiffviewClose<CR>";
        options = {
          silent = true;
          desc = "Close Diffview";
        };
      }
      {
        mode = "n";
        key = "<leader>tf";
        action.__raw = "function() Snacks.terminal.toggle(nil, {win={position='float'}}) end";
        options = {
          silent = true;
          desc = "Open Floating Terminal";
        };
      }
      {
        mode = "n";
        key = "<leader>th";
        action.__raw = "function() Snacks.terminal.toggle(nil, { win = {position = 'bottom' }}) end";
        options = {
          silent = true;
          desc = "Open Horizontal Terminal";
        };
      }
      {
        mode = "n";
        key = "<leader>tv";
        action.__raw = "function() Snacks.terminal.toggle(nil, { win = { position = 'right'} }) end";
        options = {
          silent = true;
          desc = "Open Vertical Terminal";
        };
      }
      {
        mode = ["n" "t"];
        key = "<F7>";
        action.__raw = "function() Snacks.terminal.toggle() end";
        options = {
          silent = true;
          desc = "Toggle Current Terminal";
        };
      }
      {
        mode = "n";
        key = "<leader>ua";
        action.__raw = "function() if require('nvim-autopairs').state.disabled then require('nvim-autopairs').enable() else require('nvim-autopairs').disable() end end";
        options = {
          silent = true;
          desc = "Toggle autopairs";
        };
      }
      {
        mode = "n";
        key = "<leader>ub";
        action = "<cmd>Gitsigns toggle_current_line_blame<CR>";
        options = {
          silent = true;
          desc = "Toggle Git Blame (Line)";
        };
      }
      {
        mode = "n";
        key = "<leader>ud";
        action.__raw = "function() Snacks.toggle.diagnostics():toggle() end";
        options = {
          silent = true;
          desc = "Toggle diagnostics";
        };
      }
      {
        mode = "n";
        key = "<leader>uf";
        action.__raw = "function() Snacks.toggle.new({ name = 'Auto Format (Buffer)', get = function() return not vim.b.disable_autoformat end, set = function(state) vim.b.disable_autoformat = not state end }):toggle() end";
        options = {
          silent = true;
          desc = "Toggle autoformat (buffer)";
        };
      }
      {
        mode = "n";
        key = "<leader>uF";
        action.__raw = "function() Snacks.toggle.new({ name = 'Auto Format (Global)', get = function() return not vim.g.disable_autoformat end, set = function(state) vim.g.disable_autoformat = not state end }):toggle() end";
        options = {
          silent = true;
          desc = "Toggle autoformat (global)";
        };
      }
      {
        mode = "n";
        key = "<leader>ug";
        action.__raw = "function() Snacks.toggle.option('signcolumn', { off = 'no', on = 'yes' }):toggle() end";
        options = {
          silent = true;
          desc = "Toggle signcolumn";
        };
      }
      {
        mode = "n";
        key = "<leader>u>";
        action.__raw = "function() Snacks.toggle.option('foldcolumn', { off = '0', on = '1' }):toggle() end";
        options = {
          silent = true;
          desc = "Toggle foldcolumn";
        };
      }
      {
        mode = "n";
        key = "<leader>u|";
        action.__raw = "function() Snacks.toggle.indent():toggle() end";
        options = {
          silent = true;
          desc = "Toggle indent guides";
        };
      }
      {
        mode = "n";
        key = "<leader>uH";
        action.__raw = "function() Snacks.toggle.inlay_hints():toggle() end";
        options = {
          silent = true;
          desc = "Toggle LSP inlay hints (global)";
        };
      }
      {
        mode = "n";
        key = "<leader>ul";
        action.__raw = "function() Snacks.toggle.option('laststatus', { off = 0, on = 3 }):toggle() end";
        options = {
          silent = true;
          desc = "Toggle statusline";
        };
      }
      {
        mode = "n";
        key = "<leader>ut";
        action.__raw = "function() Snacks.toggle.option('showtabline', { off = 0, on = 2 }):toggle() end";
        options = {
          silent = true;
          desc = "Toggle tabline";
        };
      }
      {
        mode = "n";
        key = "<leader>un";
        action.__raw = "function() Snacks.toggle.line_number():toggle() end";
        options = {
          silent = true;
          desc = "Toggle line numbers";
        };
      }
      {
        mode = "n";
        key = "<leader>us";
        action.__raw = "function() Snacks.toggle.option('spell'):toggle() end";
        options = {
          silent = true;
          desc = "Toggle spellcheck";
        };
      }
      {
        mode = "n";
        key = "<leader>uS";
        action.__raw = "function() Snacks.toggle.option('conceallevel', { off = 0, on = 2 }):toggle() end";
        options = {
          silent = true;
          desc = "Toggle conceal";
        };
      }
      {
        mode = "n";
        key = "<leader>uw";
        action.__raw = "function() Snacks.toggle.option('wrap'):toggle() end";
        options = {
          silent = true;
          desc = "Toggle line wrapping";
        };
      }
      {
        mode = "n";
        key = "<leader>uy";
        action.__raw = "function() Snacks.toggle.treesitter():toggle() end";
        options = {
          silent = true;
          desc = "Toggle Treesitter highlighting";
        };
      }
      {
        mode = "n";
        key = "<leader>uv";
        action.__raw = "function() vim.diagnostic.config({ virtual_text = not vim.diagnostic.config().virtual_text }) end";
        options = {
          silent = true;
          desc = "Toggle diagnostics virtual text";
        };
      }
      {
        mode = "n";
        key = "<leader>uV";
        action.__raw = "function() vim.diagnostic.config({ virtual_lines = not vim.diagnostic.config().virtual_lines }) end";
        options = {
          silent = true;
          desc = "Toggle diagnostics virtual lines";
        };
      }
      {
        mode = "n";
        key = "<leader>uz";
        action.__raw = "function() require('colorizer').toggle_buffer() end";
        options = {
          silent = true;
          desc = "Toggle color highlighting";
        };
      }
      # {
      #   mode = "n";
      #   key = "<leader>uZ";
      #   action.__raw = "function() Snacks.toggle.zen():toggle() end";
      #   options = {
      #     silent = true;
      #     desc = "Toggle Zen mode";
      #   };
      # }
      {
        mode = ["n" "o" "x"];
        key = "s";
        action.__raw = "function() require('flash').jump() end";
        options = {
          silent = true;
          desc = "Flash";
        };
      }
      {
        mode = ["n" "o" "x"];
        key = "S";
        action.__raw = "function() require('flash').treesitter() end";
        options = {
          silent = true;
          desc = "Flash Treesitter";
        };
      }
      {
        mode = "o";
        key = "r";
        action.__raw = "function() require('flash').remote() end";
        options = {
          silent = true;
          desc = "Remote Flash";
        };
      }
      {
        mode = ["o" "x"];
        key = "R";
        action.__raw = "function() require('flash').treesitter_search() end";
        options = {
          silent = true;
          desc = "Treesitter Search";
        };
      }
      {
        mode = "c";
        key = "<c-s>";
        action.__raw = "function() require('flash').toggle() end";
        options = {
          silent = true;
          desc = "Toggle Flash Search";
        };
      }
    ];
  };
}
