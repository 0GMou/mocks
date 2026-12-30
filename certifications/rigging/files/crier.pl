#!/usr/bin/perl
# Says what a file has to whoever connects, and hangs up: pregon <port> <file>.
use strict;
use warnings;
use Socket;

my ($port, $file) = @ARGV;
die "pregon <puerto> <archivo>\n" unless defined $file;
socket(my $door, PF_INET, SOCK_STREAM, 0) or die "socket: $!\n";
setsockopt($door, SOL_SOCKET, SO_REUSEADDR, 1);
bind($door, sockaddr_in($port, INADDR_ANY)) or die "$port: $!\n";
listen($door, SOMAXCONN) or die "$port: $!\n";
$SIG{PIPE} = 'IGNORE';
while (accept(my $visitor, $door)) {
    if (open(my $text, '<', $file)) {
        print {$visitor} $_ while <$text>;
        close($text);
    }
    close($visitor);
}
