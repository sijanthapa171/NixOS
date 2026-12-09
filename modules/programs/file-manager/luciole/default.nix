{ inputs, pkgs, ... }:
{
  imports = [ inputs.luciole.nixosModules.default ];

  programs.luciole = {
    enable = true;
    package = inputs.luciole.packages.x86_64-linux.default;
  };

  # Network locations (SFTP, SMB, WebDAV) and Trash support
  services.gvfs.enable = true;
  environment.systemPackages = with pkgs; [ trash-cli ];
}
