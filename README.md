# a nixos flake
this is my 'flake,' alongside comments on nixos &amp; open source

## what is nixos?
nixos is an operating system built on the linux kernel, and which follows two major philosophies:
1. declarative
   - everything is defined and produced using static files, text
   - errors occur while evaluating your configuration, before anything hits the live environment
   - breakage becomes rare, difficult
2. reproducibile
   - individual pieces of software are isolated from one another
      - packages (apps, etc) know exactly what they depend on (other bits of software)
   - as such, if it can run on one machine, it understand how to on another

## what is a flake?
flakes are an experimental though widely adopted way of defining your nixos system. with flakes, you can lock specific versions of software, allowing for even greater stability

## why all of this?
control over your computer is rare in this day &amp; age. alongside having the ability to do what you want with the device you own, the open source nature of nixos and linux means that it is free and communally driven. growth, improvement and morality are innate, as this space is in opposition to the pervasive and demonic nature of capital.
