{ pkgs, ... }:

{
    home.packages = with pkgs; [
        phpstorm

        php
    ];
}
