{ config, pkgs, lib, user, pkgs-unstable, ... }:
let
  dotfiles = "${config.home.homeDirectory}/.dotfiles";
  # Edit-in-place: the real file stays in my repo, ~/.config just points at it.
  dotfileSymlinks = {
    ".config/wezterm" = ".config/wezterm";
    ".config/nvim" = ".config/nvim";
    ".config/herdr" = ".config/herdr";
    ".claude/settings.json" = ".claude/settings.json";

    ".claude/CLAUDE.md" = "AGENTS.md";
    ".codex/AGENTS.md" = "AGENTS.md";
    ".config/opencode/AGENTS.md" = "AGENTS.md";
  };
in
{
  imports = [ ./modules/aliases ];

  home.username = user;
  home.homeDirectory = "/Users/${user}";
  home.stateVersion = "24.11";
  home.packages = with pkgs; [
    # cli i use constantly
    ripgrep   # fast search
    fd        # fast find
    fzf       # fuzzy finder
    jq        # json on the command line
    lazygit
    pkgs-unstable.mactop  # process/resource monitor (unstable channel)
    neovim
    pkgs-unstable.nodejs_24  # 24.24+ (not in 26.05 yet)
    awscli2   # AWS CLI v2
    pkgs-unstable.jdk17  # Java 17.0.21.1+ (26.05 still ships 17.0.19 on darwin)
    maven
    gradle
    uv        # python package/project manager
    ffmpeg    # audio/video conversion
    # the font everything renders in
    nerd-fonts.hack
  ];
  fonts.fontconfig.enable = true;
  home.sessionVariables.EDITOR = "nvim";
  home.sessionPath = [ "$HOME/.local/bin" ];

  programs.git = {
    enable = true;
    settings.user = {
      name = "Trung Nguyen";
      email = "nguyenviettrung1995@gmail.com";
    };
  };

  programs.gh = {
    enable = true;
    settings = {
      git_protocol = "https";
      aliases.co = "pr checkout";
    };
  };

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;      # ghost text from history
    syntaxHighlighting.enable = true;  # commands turn green when valid
    initContent = ''
      bindkey '^f' autosuggest-accept

      herdr-lazy() {
        local root
        root=$(herdr plugin list --json | python3 -c \
          "import json,sys;print([p['plugin_root'] for p in json.load(sys.stdin)['result']['plugins'] if p['plugin_id']=='herdr-lazy'][0])")
        "$root/target/release/herdr-lazy" "$@"
      }
    '';
  };

  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      format = "$directory$git_branch$git_status$cmd_duration$line_break$character";
      character = {
        success_symbol = "[❯](purple)";
        error_symbol = "[❯](red)";
      };
      cmd_duration.format = "[$duration]($style) ";
    };
  };

  home.file = lib.mapAttrs
    (_: rel: { source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/${rel}"; })
    dotfileSymlinks;
}
