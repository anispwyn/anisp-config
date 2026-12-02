{
  # common services goes here
  services = {
    gpg-agent = {
      enable = true;
      extraConfig = ''
        allow-loopback-pinentry
      '';
    };
  };
}
