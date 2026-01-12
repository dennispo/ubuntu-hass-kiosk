# ubuntu-hass-kiosk

This is a tutorial (and a memo for myself) of how to set up a home server, running home automation containers and a UI in kiosk mode rendered on a touch screen.

## Decisions that where made:
1. Everything should be containerized for better isolation and repeatability. No need for K8s, since our goal is a single server executing all required processes. We'll use docker-compose for orchestration.
2. Home NAS is used for storage.
3. No need for ubuntu-desktop environment. We'll use ubuntu server distribution and a simplest UI environment possible.

## Step 1: Install ubuntu server OS
Follow [this guide](https://ubuntu.com/tutorials/install-ubuntu-server) to install Ubuntu server distribution.

All the following steps was tested on `Ubuntu 24.04.3 LTS`.

## Step 2 [optional]: mount NAS storage
Assuming `Containers` folder is exposed via nfs:

1. Add the line:
   ```
   Cronus.local:/volume1/Containers /media/NAS/Containers nfs rsize=8192,wsize=8192,timeo=14,intr
   ```
   to `/etc/fstab` file
2. Execute `sudo mount /media/NAS/Containers`
3. mount to `/opt/container` folder:
   
Step 3 [optional]: splash screen and quiet boot / shutdown

edit the `/etc/default/grub` file, to include line:
```
GRUB_CMDLINE_LINUX="quiet splash"
```
we can also disable the OS prober, since our server will have only one OS, by making sure the file contains the line:
```
GRUB_DISABLE_OS_PROBER=true
```

and run the command `sudo update-grub`