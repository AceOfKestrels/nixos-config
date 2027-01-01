{ pkgs, ... }:

{
    # Enable support for NFS filesystems at boot
    boot.supportedFilesystems = [ "nfs" ];

    # RPC binder for NFS locking
    services.rpcbind.enable = true;

    # Ensure NFS utilities are installed
    environment.systemPackages = with pkgs; [ nfs-utils ];

    # Define NFS mounts
    systemd.mounts = [
        # Media NAS share (Synology, NFSv3)
        {
            what = "10.100.20.11:/volume1/media";
            where = "/home/annika/disks/media";
            type = "nfs";
            options = builtins.concatStringsSep "," [
                "vers=3"
                "rw"
                "hard"
                "intr"
                "proto=tcp"
                "_netdev"
                "exec"
                "nolock"
                "noatime"
                "rsize=1048576"
                "wsize=1048576"
            ];
        }

        # DATA NAS share (Synology, NFSv3)
        {
            what = "10.100.20.11:/volume1/CorpData";
            where = "/home/annika/disks/corpdata";
            type = "nfs";
            options = builtins.concatStringsSep "," [
                "vers=3"
                "rw"
                "hard"
                "intr"
                "proto=tcp"
                "_netdev"
                "exec"
                "nolock"
                "noatime"
                "rsize=1048576"
                "wsize=1048576"
            ];
        }

    ];

    # Automount units to unmount after idle
    systemd.automounts = [
        {
            where = "/home/annika/disks/media";
            wantedBy = [ "multi-user.target" ];
        }
        {
            where = "/home/annika/disks/corpdata";
            wantedBy = [ "multi-user.target" ];
        }
    ];
}
