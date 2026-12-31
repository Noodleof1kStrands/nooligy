/* @menu
   displayname = "Users";
   icon = "avatar-default-symbolic";
   order = 10;
   description = "User Accounts";
   category = "01-Users";
*/

{ self, inputs, ... }: {

  flake.modules.nixos.users = { pkgs, ... }: {

    imports = [ inputs.home-manager.nixosModules.home-manager ];

    config = {
      /* @option widget = "users"; label = "Accounts"; homeManager = true; */
      users.users = {
        puppy = {
          isNormalUser = true;
          uid = 1000;
          description = "Angelique Antoinette";
          extraGroups = [ "networkmanager" "wheel" "video" "input" "uinput" ];
          hashedPassword = "$y$j9T$4XQvk/Kbv7Q4dQRXsL0.d1$owbocduMkAy.Af5VOSh4RCZJblYoOrTQJTJ2pRcW2hD";
          openssh.authorizedKeys.keys = [ ];
          shell = pkgs.zsh;
        };
      };
      ojuny.primaryUser = "puppy";

      home-manager.users = {
        puppy = {
          home.stateVersion = "27.05";
        };
      };
    };

  };

}
