{ config, lib, pkgs, ... }:
{
  imports = [
    ./nvim
    ./emacs
  ];

  config.nvim.enable = lib.mkDefault false;
  config.emacs.enable = lib.mkDefault false;
}

