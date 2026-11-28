{ ... }:
{
  home.shellAliases = {
    nhn = "claude --permission-mode auto --add-dir ~/home-repo";
    hn = "nhn --continue";
    cdx = "codex resume --dangerously-bypass-approvals-and-sandbox";
    hl = "herdr --remote homelab --remote-keybindings server";
  };
}
