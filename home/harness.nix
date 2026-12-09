{ config, inputs, pkgs, ... }:

let
  dotfiles = "${config.home.homeDirectory}/config/dotfiles";
  symlink = path: config.lib.file.mkOutOfStoreSymlink path;
in

{
  imports = [
    inputs.dsh-nix.homeManagerModules.dsh
  ];

  home.packages = with pkgs; [
    rtk # LLM token proxy
    commandcode # Coding agent that learns your coding taste
    pi-coding-agent
    codex
    t3code
  ];

  xdg.configFile.pi.source = symlink "${dotfiles}/pi";

  home.file = {
    ".codex/AGENTS.md".source = symlink "${dotfiles}/ai/AGENTS.md";
    ".gemini/antigravity-cli/AGENTS.md".source = symlink "${dotfiles}/ai/AGENTS.md";
    ".gemini/config/AGENTS.md".source = symlink "${dotfiles}/ai/AGENTS.md";
    ".gemini/AGENTS.md".source = symlink "${dotfiles}/ai/AGENTS.md";
    ".dsh/AGENTS.md".source = symlink "${dotfiles}/ai/AGENTS.md";
    ".commandcode/AGENTS.md".source = symlink "${dotfiles}/ai/AGENTS.md";
  };

  programs.dsh = {
    enable = true;

    package = inputs.dsh-nix.packages.${pkgs.stdenv.hostPlatform.system}.dsh;

    homePatchesFile = ./apps/cordis.patch.yml;

    profiles.web = {
      plugins = [
        "@deepseek-ai/dsh-base"
        "@deepseek-ai/dsh-web-app"
      ];
    };

    profiles.headless = {
      plugins = [
        "@deepseek-ai/dsh-base"
        "@deepseek-ai/dsh-headless"
      ];
    };
  };

  systemd.user.services.dsh = {
    Unit = {
      Description = "DeepSeek Harness Web Server";
      After = [ "network.target" ];
    };
    Service = {
      ExecStart = "${config.programs.dsh.package}/bin/dsh web --port 3080";
      Restart = "on-failure";
    };
  };
}
