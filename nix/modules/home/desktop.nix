{
  dconf.settings = {
    "org/virt-manager/virt-manager/connections" = {
      autoconnect = [ "qemu:///system" ];
      uris = [ "qemu:///system" ];
    };
  };

  programs.zathura = {
    enable = true;
    options = {
      # yank to the system clipboard instead of the primary selection
      selection-clipboard = "clipboard";
      adjust-open = "width";
      # use Stylix colours for page content; toggle with ctrl+r
      recolor = true;
    };
  };
}
