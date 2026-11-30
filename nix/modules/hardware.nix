{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    platformio
    kicad
    easyeda2kicad
    gcc-arm-embedded
    stlink
    openocd
    ninja
  ];

  services.udev.packages = with pkgs; [
    platformio-core
    platformio-core.udev
    openocd
    stlink
  ];
}
