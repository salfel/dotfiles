{...}: {
  catppuccin.fuzzel.enable = true;

  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "MonaspiceKr Nerd Font:size=13";
        terminal = "ghostty";
        width = 50;
        line-height = 24;
        horizontal-pad = 20;
      };
      border = {
        width = 2;
        radius = 12;
      };
    };
  };
}
