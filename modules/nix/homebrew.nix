{ inputs, config, ... }:
{
  # homebrew installation
  nix-homebrew = {
    enable = true;
    user = "zayaanazam";
    
    # taps = {
    #   # "homebrew/homebrew-core" = inputs.homebrew-core;
    #   # "homebrew/homebrew-cask" = inputs.homebrew-cask;
    #   #"d12frosted/homebrew-emacs-plus" = inputs.emacs-plus;
    # };

    #trust = {
    #  taps = ["d12frosted/emacs-plus" ];
    #};
    mutableTaps = true;
  };

  # homebrew
  homebrew = {
    enable = true;
    taps = builtins.attrNames config.nix-homebrew.taps;
    brews = [
    #  "emacs-plus@31"
    #  "libtool"
    #  "libvterm"
    "mupdf"
    ];
    casks = [
      "kicad"
      "discord"
      "flux-app"
      "protonvpn"
      "caffeine"
    ];
    onActivation = {
      autoUpdate = false;
      cleanup = "zap";
      upgrade = false;
    };
  };
}
