{ pkgs, ... }:

{
    home.packages = with pkgs; [
        (dotnetCorePackages.combinePackages [
            dotnetCorePackages.sdk_10_0
            dotnetCorePackages.sdk_11_0
        ])
    ];
}
