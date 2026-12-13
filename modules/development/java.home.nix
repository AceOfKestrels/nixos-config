{ pkgs, ... }:

{
    home.packages = with pkgs; [
        intellij-idea
    ];

    imports = [ ../libraries/java.home.nix ];
}
