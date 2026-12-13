{ pkgs, ... }:

{
    home.packages = with pkgs; [
        rider

        # yaak
    ];

    imports = [ ../libraries/dotnet.home.nix ];
}
