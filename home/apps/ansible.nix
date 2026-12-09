{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    ansible
  ];

  home.file = {
    # User-level fallback so project-local ./ansible.cfg still takes precedence.
    ".ansible.cfg".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/config/ansible/ansible.cfg";
    "ansible".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/config/ansible";
  };
}
