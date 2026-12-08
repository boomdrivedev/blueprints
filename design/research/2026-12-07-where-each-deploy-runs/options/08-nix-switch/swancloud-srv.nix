# Example of option 8, a Nix machine on its own timer: the lines a machine's
# NixOS configuration adds, in the fleet's flake, madswan-dev/swancloud, at
# machines/swancloud-srv/configuration.nix.
#
# An illustration of timber's own NixOS module, services.timber, which
# writes the host's timber settings today. The schedule options below are
# proposed: the module has none yet. Enabled, they give the machine a
# systemd timer that runs `timber apply srv` on the machine itself, every
# five minutes, in the calendar form systemd.time(7) gives. This timer is
# the environment's { schedule = "systemd" } binding.

{
  services.timber.schedule = {
    enable = true;
    repository = "madswan-dev/swancloud";
    environment = "srv";
    every = "*:0/5";
  };
}
