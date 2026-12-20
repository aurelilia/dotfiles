{ ... }:
{
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "nvme"
    "usbhid"
    "iwlwifi"
  ];
  boot.kernelModules = [ "kvm-intel" ];

  # boot.zfs.extraPools = [
  #   "zmedia"
  #   "ziggurat"
  # ];
}
