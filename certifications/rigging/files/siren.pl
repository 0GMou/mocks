#!/usr/bin/perl
# Waits in a UDP port, or sends something to it every second: sirena <escucha|llama> <port>.
use strict;
use warnings;
use Socket;

my ($way, $port) = @ARGV;
my $place = sockaddr_in($port, $way eq 'llama' ? INADDR_LOOPBACK : INADDR_ANY);
socket(my $door, PF_INET, SOCK_DGRAM, 0) or die "socket: $!\n";
if ($way eq 'llama') {
    connect($door, $place) or die "$port: $!\n";
    while (1) {
        # Nobody listens once the siren is off, and that does not matter.
        send($door, "graznido\n", 0);
        sleep(1);
    }
}
bind($door, $place) or die "$port: $!\n";
while (1) {
    recv($door, my $said, 2048, 0);
}
