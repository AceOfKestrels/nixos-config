{ pkgs, ... }:

{
    home.packages = with pkgs; [
        webstorm

        # yaak

        nodejs
        typescript
        nodemon
        npm-check-updates
    ];
}
