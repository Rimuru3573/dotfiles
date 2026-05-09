{ pkgs, ... }: {
  # Define a user account. Don't forget to set a password with >
  users.users.rimu = {
      isNormalUser = true;
      description = "Rimuru";
      extraGroups = [ "networkmanager" "wheel" ];
      packages = with pkgs; [
          kdePackages.kate
                            ];
  };
}
