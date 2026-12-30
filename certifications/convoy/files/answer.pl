#!/usr/bin/perl
# Says a text to whoever calls: answer <port> <text>.
use strict;
use warnings;
use Socket;

die "answer <port> <text>\n" if @ARGV != 2;
my ($port, $text) = @ARGV;
$SIG{PIPE} = "IGNORE";
socket(my $door, PF_INET, SOCK_STREAM, 0) or die "socket: $!\n";
setsockopt($door, SOL_SOCKET, SO_REUSEADDR, 1) or die "setsockopt: $!\n";
bind($door, sockaddr_in($port, INADDR_ANY)) or die "port $port: $!\n";
listen($door, 5) or die "listen: $!\n";
while (accept(my $caller, $door)) {
    syswrite($caller, "$text\n");
    close($caller);
}
