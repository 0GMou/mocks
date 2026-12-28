#!/usr/bin/perl
# Shows /srv/pizarra in the browser: pizarra <port>.
use strict;
use warnings;
use Socket;

my ($port) = @ARGV;
die "pizarra <puerto>\n" unless defined $port;
socket(my $door, PF_INET, SOCK_STREAM, 0) or die "socket: $!\n";
setsockopt($door, SOL_SOCKET, SO_REUSEADDR, 1);
bind($door, sockaddr_in($port, INADDR_ANY)) or die "$port: $!\n";
listen($door, SOMAXCONN) or die "$port: $!\n";
$SIG{CHLD} = 'IGNORE';
while (1) {
    accept(my $visitor, $door) or next;
    # A browser opens connections in which it asks for nothing, and they cannot keep the others waiting.
    if (fork()) {
        close($visitor);
        next;
    }
    alarm(20);
    my $asked = <$visitor> // '';
    while (defined(my $line = <$visitor>)) {
        last if $line =~ /^\r?\n$/;
    }
    my ($path) = $asked =~ m{^GET (/[^ ?]*)};
    my $file = '/srv/pizarra' . ($path // '/');
    $file .= '/index.html' if -d $file;
    my ($state, $content) = ('404 Not Found', "No hay nada en esta pizarra.\n");
    if ($file !~ /\.\./ && open(my $text, '<', $file)) {
        local $/;
        ($state, $content) = ('200 OK', <$text> // '');
    }
    print {$visitor} "HTTP/1.0 $state\r\nContent-Type: text/html; charset=utf-8\r\n",
        'Content-Length: ', length($content), "\r\nConnection: close\r\n\r\n", $content;
    close($visitor);
    exit;
}
