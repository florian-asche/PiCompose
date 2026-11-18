# Information

This document contains information about breaking changes if a new version is released and the configuration changed.
If you use the homeassistant image please also follow the snapcast and satellite breaking changes.

# Versions
## Unreleased
The compose manager, the hostname service and the PipeWire and WirePlumber configuration files are installed by the package `picompose-core` instead of the image build. `apt upgrade` updates `/usr/bin/compose-manager.sh` and `/usr/bin/configure_hostname.sh`. The two configuration files below `/etc/pipewire` and `/etc/wireplumber` are conffiles, so changes you made to them are kept and dpkg asks if both sides changed. `/compose/example` is replaced with the example of the package on every upgrade, so changes you made to the files of the example are lost. Your own projects in `/compose` are never touched.

The `lva` and `snapcast` projects are installed by the package `picompose-software-ha-satellite` instead of the image build. `apt upgrade` replaces `/compose/lva/docker-compose.yml` and `/compose/snapcast/docker-compose.yml`, so changes you made to these two files are lost. `picompose.conf` and `.env` are never overwritten, but new options of a newer `.env` have to be added by hand.

## From unstable to v1.0.0
I released the first stable version from piCompose. There is still some things todo but i think this release can be marked as a first stable and working version.

## From v1.0.4 to v1.0.5
Switched from wyoming-satellite to linux-voice-assistant. This is a breaking change because the configuration and software changed.
