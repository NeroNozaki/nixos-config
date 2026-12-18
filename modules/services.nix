{ ... }:

{
  services.blueman.enable = true;
  services.gvfs.enable = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.libinput.enable = true;
  services.gnome.gnome-keyring.enable = true;

  # Power profile
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
}
