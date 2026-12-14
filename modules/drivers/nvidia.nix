{
    config,
    pkgs,
    ...
}:
{
    services.xserver.videoDrivers = [ "nvidia" ];

    hardware.graphics = {
        enable = true;
        enable32Bit = true;
    };

    boot = {
        kernelModules = [
            "nvidia"
            "nvidia_uvm"
        ];
        kernelParams = [
            "nvidia.NVreg_PreserveVideoMemoryAllocations=1"
        ];
    };

    hardware.nvidia = {
        modesetting.enable = true;
        powerManagement.enable = true;
        powerManagement.finegrained = false;
        open = true;
        nvidiaSettings = true;

        package = config.boot.kernelPackages.nvidiaPackages.stable;
    };

    environment.systemPackages = with pkgs; [
        vulkan-tools
        vulkan-loader
        mesa-demos
        nvtopPackages.full
        cudaPackages.cudatoolkit
    ];
}
