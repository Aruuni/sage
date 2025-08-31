# Sage Kernel Module for TCP

> **Note:** Before you start, ensure that you have installed the DEEP CC kernel component.

This directory provides the Sage CC module for the Linux Kernel TCP stack. 

```shell
lsmod | grep tcp_sage

# If a module is loaded, unload it:
sudo rmmod tcp_sage
```

## Installing the Normal Module

To install the normal module, run:

```shell
make 
make install
```

## Installing the Bypass Module

> Make sure to include Sage in `tcp_allowed_congestion_control` in the kernel configuration.
```bash
# check current allowed congestion control
sysctl net.ipv4.tcp_allowed_congestion_control
# load bbr module if you want to use it
sudo modprobe tcp_bbr
# include sage as allowed congestion control
sudo sysctl -w net.ipv4.tcp_allowed_congestion_control="reno bbr1 cubic sage bbr pcc astraea"
```
