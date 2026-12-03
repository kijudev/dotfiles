{
  programs.helix = {
    enable = true;

    settings = {
      editor = {
        line-number = "relative";
        lsp.display-messages = true;
        auto-completion = true;
        preview-completion-insert = true;

        statusline = {
          left = [
            "mode"
            "spinner"
            "file-name"
          ];
          center = [ ];
          right = [
            "diagnostics"
            "selections"
            "position"
            "file-encoding"
            "file-type"
          ];
          separator = "│";
        };

        indent-guides = {
          render = true;
          character = "┊";
          skip-levels = 0;
        };

        gutters = [
          "diff"
          "diagnostics"
          "line-numbers"
          "spacer"
        ];

        file-picker.hidden = true;
      };

      keys.normal = {
        "{" = [
          "goto_prev_paragraph"
          "collapse_selection"
        ];
        "}" = [
          "goto_next_paragraph"
          "collapse_selection"
        ];
      };
      keys.select = {
        "{" = "goto_prev_paragraph";
        "}" = "goto_next_paragraph";
      };
    };

    languages.language = [
      # --- C / C++ ---
      {
        name = "c";
        auto-format = true;
        formatter = {
          command = "clang-format";
          args = [ "--style=file" ];
        };
        language-servers = [ "clangd" ];
        indent = {
          tab-width = 4;
          unit = "    ";
        };
      }
      {
        name = "cpp";
        auto-format = true;
        formatter = {
          command = "clang-format";
          args = [ "--style=file" ];
        };
        language-servers = [ "clangd" ];
        indent = {
          tab-width = 4;
          unit = "    ";
        };
      }

      # --- Go ---
      {
        name = "go";
        auto-format = true;
        language-servers = [ "gopls" ];
        indent = {
          tab-width = 4;
          unit = "\t";
        };
      }

      # --- Rust ---
      {
        name = "rust";
        auto-format = true;
        language-servers = [ "rust-analyzer" ];
      }

      # --- Python ---
      {
        name = "python";
        auto-format = true;
        # ruff formats + lints via LSP; basedpyright handles types/navigation
        language-servers = [
          "ruff"
          "basedpyright"
        ];
        roots = [
          "pyproject.toml"
          "setup.py"
          "setup.cfg"
          "requirements.txt"
          "uv.lock"
          "ruff.toml"
          "pyrightconfig.json"
          ".venv"
        ];
        indent = {
          tab-width = 4;
          unit = "    ";
        };
      }

      # --- Java ---
      {
        name = "java";
        auto-format = true;
        formatter = {
          command = "google-java-format";
          args = [
            "--aosp"
            "-"
          ];
        };
        language-servers = [ "jdtls" ];
        indent = {
          tab-width = 4;
          unit = "    ";
        };
      }

      # --- Scala ---
      {
        name = "scala";
        auto-format = true;
        # metals formats via scalafmt (needs a .scalafmt.conf in the project root)
        language-servers = [ "metals" ];
        roots = [
          "build.sbt"
          "build.sc"
          "build.mill"
          "build.gradle"
          "build.gradle.kts"
          "pom.xml"
          "project.scala"
          ".scala-build"
          ".bsp"
        ];
        indent = {
          tab-width = 2;
          unit = "  ";
        };
      }

      # --- Clojure ---
      {
        name = "clojure";
        auto-format = true;
        # clojure-lsp handles formatting via LSP
        language-servers = [ "clojure-lsp" ];
      }

      # --- JavaScript / TypeScript ---
      {
        name = "javascript";
        auto-format = true;
        formatter = {
          command = "prettier";
          args = [
            "--parser"
            "babel"
          ];
        };
        language-servers = [
          "typescript-language-server"
          "tailwindcss-language-server"
        ];
      }
      {
        name = "typescript";
        auto-format = true;
        formatter = {
          command = "prettier";
          args = [
            "--parser"
            "typescript"
          ];
        };
        language-servers = [
          "typescript-language-server"
          "tailwindcss-language-server"
        ];
      }
      {
        name = "jsx";
        auto-format = true;
        formatter = {
          command = "prettier";
          args = [
            "--parser"
            "babel"
          ];
        };
        language-servers = [
          "typescript-language-server"
          "tailwindcss-language-server"
        ];
      }
      {
        name = "tsx";
        auto-format = true;
        formatter = {
          command = "prettier";
          args = [
            "--parser"
            "babel-ts"
          ];
        };
        language-servers = [
          "typescript-language-server"
          "tailwindcss-language-server"
        ];
      }

      # --- HTML / CSS ---
      {
        name = "html";
        auto-format = true;
        formatter = {
          command = "prettier";
          args = [
            "--parser"
            "html"
          ];
        };
        language-servers = [
          "vscode-html-language-server"
          "tailwindcss-language-server"
        ];
      }
      {
        name = "css";
        auto-format = true;
        formatter = {
          command = "prettier";
          args = [
            "--parser"
            "css"
          ];
        };
        language-servers = [
          "vscode-css-language-server"
          "tailwindcss-language-server"
        ];
      }

      # --- Haskell ---
      {
        name = "haskell";
        auto-format = true;
        formatter = {
          command = "ormolu";
          args = [
            "--stdin-input-file"
            "."
          ];
        };
        language-servers = [ "haskell-language-server" ];
      }

      # --- OCaml ---
      {
        name = "ocaml";
        auto-format = true;
        # ocamllsp handles formatting via LSP
        language-servers = [ "ocamllsp" ];
      }

      # --- Typst ---
      {
        name = "typst";
        auto-format = true;
        language-servers = [ "tinymist" ];
      }

      # --- Zig ---
      {
        name = "zig";
        auto-format = true;
        formatter = {
          command = "zig";
          args = [
            "fmt"
            "--stdin"
          ];
        };
        language-servers = [ "zls" ];
      }

      # --- Nix ---
      {
        name = "nix";
        auto-format = true;
        formatter = {
          command = "nixfmt";
        };
        language-servers = [ "nil" ];
      }

      # --- JSON ---
      {
        name = "json";
        auto-format = true;
        formatter = {
          command = "prettier";
          args = [
            "--parser"
            "json"
          ];
        };
      }

      # --- Markdown ---
      {
        name = "markdown";
        auto-format = true;
        formatter = {
          command = "prettier";
          args = [
            "--parser"
            "markdown"
          ];
        };
        language-servers = [ "marksman" ];
      }
    ];

    languages.language-server = {
      # --- clangd (C / C++) ---
      clangd = {
        command = "clangd";
        args = [
          "--background-index"
          "--clang-tidy"
          "--completion-style=detailed"
          "--function-arg-placeholders"
          "--fallback-style=llvm"
          "--header-insertion=iwyu"
          "--pch-storage=memory"
          "--log=error"
        ];
        config = {
          clangd.fallbackFlags = [ "-std=c++23" ];
        };
      };

      # --- gopls (Go) ---
      gopls = {
        command = "gopls";
        config = {
          hints = {
            assignVariableTypes = true;
            compositeLiteralFields = true;
            compositeLiteralTypes = true;
            constantValues = true;
            functionTypeParameters = true;
            parameterNames = true;
            rangeVariableTypes = true;
          };
          analyses = {
            unusedparams = true;
            shadow = true;
          };
          staticcheck = true;
        };
      };

      # --- jdtls (Java) ---
      jdtls = {
        command = "jdtls";
        config = {
          java = {
            inlayHints.parameterNames.enabled = "all";
            signatureHelp.enabled = true;
            contentProvider.preferred = "fernflower";
            completion.importOrder = [
              "java"
              "javax"
              "org"
              "com"
            ];
          };
        };
      };

      # --- metals (Scala) ---
      metals = {
        command = "metals";
        config = {
          # initializationOptions: Helix has no custom metals UI, so route
          # status/commands through standard LSP messages and the HTTP doctor
          isHttpEnabled = true;
          statusBarProvider = "log-message";
          metals = {
            inlayHints = {
              inferredTypes.enable = true;
              typeParameters.enable = true;
              implicitArguments.enable = true;
              implicitConversions.enable = true;
              hintsInPatternMatch.enable = true;
            };
            serverProperties = [ "-Xmx2G" ];
          };
        };
      };

      # --- clojure-lsp (Clojure) ---
      clojure-lsp = {
        command = "clojure-lsp";
      };

      # --- rust-analyzer (Rust) ---
      rust-analyzer = {
        command = "rust-analyzer";
        config = {
          checkOnSave = true;
          inlayHints = {
            bindingModeHints.enable = true;
            chainingHints.enable = true;
            closureCaptureHints.enable = true;
            parameterHints.enable = true;
            typeHints.enable = true;
            closureReturnTypeHints.enable = "always";
          };
        };
      };

      # --- ruff (Python lint + format) ---
      ruff = {
        command = "ruff";
        args = [ "server" ];
        config.settings = {
          lineLength = 88;
          organizeImports = true;
          fixAll = true;
        };
      };

      # --- basedpyright (Python types) ---
      basedpyright = {
        command = "basedpyright-langserver";
        args = [ "--stdio" ];
        config.basedpyright = {
          # leave import sorting to ruff
          disableOrganizeImports = true;
          analysis = {
            typeCheckingMode = "standard";
            autoImportCompletions = true;
            diagnosticMode = "openFilesOnly";
            inlayHints = {
              variableTypes = true;
              callArgumentNames = true;
              functionReturnTypes = true;
              genericTypes = true;
            };
          };
        };
      };

      # --- typescript-language-server (JS / TS / JSX / TSX) ---
      typescript-language-server = {
        command = "typescript-language-server";
        args = [ "--stdio" ];
        config = {
          preferences = {
            includeInlayParameterNameHints = "all";
            includeInlayParameterNameHintsWhenArgumentMatchesName = true;
            includeInlayFunctionParameterTypeHints = true;
            includeInlayVariableTypeHints = true;
            includeInlayVariableTypeHintsWhenTypeMatchesName = true;
            includeInlayPropertyDeclarationTypeHints = true;
            includeInlayFunctionLikeReturnTypeHints = true;
            includeInlayEnumMemberValueHints = true;
          };
        };
      };

      # --- vscode-html-language-server (HTML) ---
      vscode-html-language-server = {
        command = "vscode-html-language-server";
        args = [ "--stdio" ];
      };

      # --- vscode-css-language-server (CSS) ---
      vscode-css-language-server = {
        command = "vscode-css-language-server";
        args = [ "--stdio" ];
      };

      # --- tailwindcss-language-server (Tailwind CSS, layered onto HTML/CSS/JS/TS) ---
      tailwindcss-language-server = {
        command = "tailwindcss-language-server";
        args = [ "--stdio" ];
      };

      # --- haskell-language-server (Haskell) ---
      haskell-language-server = {
        command = "haskell-language-server-wrapper";
        args = [ "--lsp" ];
      };

      # --- ocamllsp (OCaml) ---
      ocamllsp = {
        command = "ocamllsp";
      };

      # --- tinymist (Typst) ---
      tinymist = {
        command = "tinymist";
        config = {
          exportPdf = "onType";
          formatterMode = "typstyle";
        };
      };

      # --- zls (Zig) ---
      zls = {
        command = "zls";
        config = {
          enable_inlay_hints = true;
          inlay_hints_show_variable_type_hints = true;
          inlay_hints_show_parameter_name = true;
          inlay_hints_show_builtin = true;
          inlay_hints_exclude_single_argument = false;
        };
      };

      # --- nil (Nix) ---
      nil = {
        command = "nil";
        config = {
          nil = {
            formatting = {
              command = [ "nixfmt" ];
            };
          };
        };
      };

      # --- marksman (Markdown) ---
      marksman = {
        command = "marksman";
        args = [ "server" ];
      };
    };
  };
}
