{
  config,
  pkgs,
  username,
  ...
}:
let
  repo = "${config.home.homeDirectory}/nix-config";
  link = path: config.lib.file.mkOutOfStoreSymlink "${repo}/config/${path}";
in
{
  home.username = username;
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    # 検索・ファイル操作
    ripgrep
    fd
    fzf
    zoxide
    eza
    bat
    jq
    yazi
    ffmpegthumbnailer
    unar
    poppler
    imagemagick

    # git / dev
    lazygit
    lazydocker
    gh
    delta
    neovim
    tree-sitter
    uv
    nodejs_22

    # ツール
    navi
    nb
    sheldon
    marp-cli
    pay-respects
    herdr
    claude-code
    qwen-code
    pi-coding-agent

    # クラウド
    awscli2
    google-cloud-sdk
    terraform

    # LSP サーバ
    gopls
    lua-language-server
    typescript-language-server
    tailwindcss-language-server
    pyright
    yaml-language-server
    vscode-langservers-extracted
    nil
    clang-tools # clangd / clang-format

    # フォーマッタ
    stylua
    prettier
    gotools

    # その他
    fastfetch
    figlet
    lolcat
    cmatrix
    cava
    typst
    drawio
  ];

  # ~/ に置く設定
  home.file = {
    # 頻繁に編集する / ツールが書き込む
    ".zshrc".source = link "shell/.zshrc";
    ".zsh_prompt".source = link "shell/.zsh_prompt";
    ".zsh_plugins".source = link "shell/.zsh_plugins";
    ".zsh_functions".source = link "shell/.zsh_functions";
    ".nbrc".source = link "nb/.nbrc";

    # out-of-store: Claude Code 自身が /model や plugin 有効化で書き換える
    ".claude/settings.json".source = link "claude/settings.json";

    # pi
    ".pi/agent/settings.json".source = link "pi/agent/settings.json";
    ".pi/agent/models.json".source = link "pi/agent/models.json";
    ".pi/agent/mcp.json".source = link "pi/agent/mcp.json";
    ".pi/agent/AGENTS.md".source = link "pi/agent/AGENTS.md";
    ".pi/agent/APPEND_SYSTEM.md".source = link "pi/agent/APPEND_SYSTEM.md";
    ".pi/agent/themes".source = link "pi/agent/themes";
    ".pi/agent/extensions".source = link "pi/agent/extensions";
    ".pi/agent/open-tui.json".source = link "pi/agent/open-tui.json";

    ".hushlogin".source = ../config/.hushlogin;
  };

  # ~/.config に置く設定
  xdg.configFile = {
    # out-of-store: lazy/nvim が lazy-lock.json を書く
    "nvim".source = link "nvim";

    "ghostty/config".source = link "ghostty/config";
    "ghostty/keybindings".source = link "ghostty/keybindings";

    # store 管理
    "sheldon/plugins.toml".source = ../config/sheldon/plugins.toml;
    "fastfetch/config.jsonc".source = ../config/fastfetch/config.jsonc;
    "fastfetch/pepe1.png".source = ../config/fastfetch/pepe1.png;

    "herdr/config.toml".source = link "herdr/config.toml";
  };

  # ~/.local/share に置く設定
  xdg.dataFile = {
    "navi/cheats/custom_cheats".source = link "cheats"; # cheat を随時追加
  };
}
