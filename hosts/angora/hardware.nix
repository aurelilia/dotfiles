{ config, ... }:
{
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "nvme"
    "usbhid"
    "iwlwifi"
  ];

  # We want the battery to be at 80% always, this is a server and should not sit at 100%
  boot.extraModulePackages = with config.boot.kernelPackages; [ acer-wmi-battery ];
  boot.kernelModules = [ "acer-wmi-battery" ];
  boot.extraModprobeConfig = ''
    options acer-wmi-battery enable_health_mode=1
  '';
}
