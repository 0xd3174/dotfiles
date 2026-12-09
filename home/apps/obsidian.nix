{ pkgs, ... }:

{
  home.packages = [ pkgs.obsidian ];

  xdg.desktopEntries."md.obsidian.Obsidian" = {
    name = "Obsidian";
    comment = "Knowledge base";
    exec = "${pkgs.obsidian}/bin/obsidian %u";
    icon = "obsidian";
    categories = [ "Office" ];
    mimeType = [ "x-scheme-handler/obsidian" "text/markdown" ];
    settings.StartupWMClass = "md.obsidian.Obsidian";
  };

  # Preserve associations managed by applications in mimeapps.list.
  xdg.configFile."niri-mimeapps.list".text = ''
    [Default Applications]
    text/markdown=md.obsidian.Obsidian.desktop;
  '';
}
