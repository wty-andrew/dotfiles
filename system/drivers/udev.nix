{ pkgs, ... }: {
  services.udev.packages = with pkgs; [
    openocd
    platformio-core.udev
    stlink
  ];

  services.udev.extraRules = ''
# copied from https://github.com/raspberrypi/picotool/blob/master/udev/60-picotool.rules, better
# to have picotool derivation to install the rules
SUBSYSTEM=="usb", ATTRS{idVendor}=="2e8a", ATTRS{idProduct}=="0003", TAG+="uaccess", MODE="660", GROUP="plugdev"
SUBSYSTEM=="usb", ATTRS{idVendor}=="2e8a", ATTRS{idProduct}=="0009", TAG+="uaccess", MODE="660", GROUP="plugdev"
SUBSYSTEM=="usb", ATTRS{idVendor}=="2e8a", ATTRS{idProduct}=="000a", TAG+="uaccess", MODE="660", GROUP="plugdev"
SUBSYSTEM=="usb", ATTRS{idVendor}=="2e8a", ATTRS{idProduct}=="000f", TAG+="uaccess", MODE="660", GROUP="plugdev"

# Keychron hidraw (Needed for WebUSB access on Chromium browsers)
KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3434", ATTRS{idProduct}=="0440", MODE="0660", GROUP="users", TAG+="uaccess", TAG+="udev-acl"
  '';
}
