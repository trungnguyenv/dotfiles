{ user, ... }:

{
  nix.enable = false;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "aarch64-darwin";

  system.primaryUser = user;
  users.users.${user} = {
    home = "/Users/${user}";
  };

  system.stateVersion = 6;
  system.defaults = {
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      KeyRepeat = 2;          # fast key repeat
      InitialKeyRepeat = 15;  # short delay before repeat
      ApplePressAndHoldEnabled = false;  # holding a key repeats it instead of showing accent popup
      _HIHideMenuBar = false;  # auto-hide the menu bar
      AppleShowAllExtensions = true;
    };
    dock.autohide = false;
    finder.FXPreferredViewStyle = "Nlsv";  # list view by default
    finder.CreateDesktop = false;          # clean desktop
    trackpad.Clicking = true;              # tap to click
  };
  nix-homebrew = {
    enable = true;
    inherit user;
    trust.taps = [ "docker/tap" "blackwell-systems/tap" ];
  };
  homebrew = {
    enable = true;
    onActivation.cleanup = "zap";  # remove anything not listed here
    onActivation.autoUpdate = true;
    onActivation.extraFlags = [ "--force" ];
    taps = [ "docker/tap" "blackwell-systems/tap" ];
    brews = [
      "herdr"
      "mole"
      "glow"
      "git-delta"
      "bat"
      "xcodegen"
      "blackwell-systems/tap/agent-lsp"
    ];
    casks = [
      "wezterm"
      "claude"
      "claude-code@latest"
      "openwhispr"
      "monitorcontrol"
      "antigravity-cli"
      "codex"
      "obsidian"
      "docker/tap/sbx"
      "transmission"
      "visual-studio-code"
      "font-sf-mono-nerd-font-ligaturized"
      "font-fira-code-nerd-font"
      "keka"
    ];
  };
}
