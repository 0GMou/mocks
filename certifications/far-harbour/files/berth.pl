#!/usr/bin/perl
# The only program that the exercises need, because a container has almost none.
use strict;
use warnings;
use IO::Socket::INET;
use POSIX qw(setsid);

my $USAGE = <<'END';
berth listen ADDRESS:PORT          answer whoever connects
berth listen-udp ADDRESS:PORT      the same, with UDP
berth serve ADDRESS:PORT FOLDER    publish a folder as a web page
berth get ADDRESS:PORT/FILE        read what another one publishes
berth stop PORT                    stop what berth has in a port

0.0.0.0 is every address of the machine. It goes on until the machine is turned off.
END

my ($order, $place, $folder) = @ARGV;
die $USAGE unless defined $order && defined $place;

# What is in memory is lost when the machine is turned off, as the programs are.
sub record { "/dev/shm/berth-$_[0]" }

if ($order eq 'stop') {
    open my $file, '<', record($place) or die "berth: nothing of mine is in the port $place\n";
    # Several can share a port, with other addresses or with UDP.
    chomp(my @processes = <$file>);
    kill 'TERM', @processes or die "berth: it cannot be stopped: $!\n";
    unlink record($place);
    exit;
}

my ($address, $port, $path) = $place =~ m{^([\d.]+):(\d+)(/.*)?$} or die $USAGE;

if ($order eq 'get') {
    my $door = IO::Socket::INET->new(PeerAddr => $address, PeerPort => $port, Timeout => 5)
        or die "berth: nobody answers in $address:$port\n";
    print $door "GET ", $path // '/', " HTTP/1.0\r\n\r\n";
    my $state = <$door> // '';
    while (defined(my $line = <$door>)) { last if $line =~ /^\r?\n$/ }
    die "berth: $state" unless $state =~ / 200 /;
    print while <$door>;
    exit;
}

my $is_udp = $order eq 'listen-udp';
die $USAGE unless $is_udp || $order eq 'listen' || $order eq 'serve' && defined $folder;
die "berth: $folder is not a folder\n" if defined $folder && !-d $folder;
my %options = (LocalAddr => $address, LocalPort => $port, Proto => $is_udp ? 'udp' : 'tcp');
%options = (%options, Listen => 16, ReuseAddr => 1) unless $is_udp;
my $door = IO::Socket::INET->new(%options) or die "berth: cannot use $address:$port: $!\n";

open my $file, '>>', record($port) or die "berth: $!\n";
defined(my $child = fork) or die "berth: $!\n";
if ($child) {
    print $file "$child\n";
    print "Listening in $address:$port\n";
    exit;
}
setsid();
chdir '/' if !defined $folder || $folder =~ m{^/};
open STDIN, '<', '/dev/null';
open STDOUT, '>', '/dev/null';
open STDERR, '>', '/dev/null';
$SIG{CHLD} = 'IGNORE';

while ($is_udp) {
    next unless defined $door->recv(my $said, 1024);
    $door->send("berth\n");
}

# Each visit has its own process, so one that says nothing does not make the others wait.
while (1) {
    my $visit = $door->accept or next;
    if (fork) { close $visit; next }
    close $door;
    if ($order eq 'listen') { print $visit "berth\n"; exit }
    alarm 10;
    my ($file) = (<$visit> // '') =~ m{^GET (/[^ ?]*)};
    while (defined(my $line = <$visit>)) { last if $line =~ /^\r?\n$/ }
    $file = '/' unless defined $file;
    $file .= 'index.html' if $file =~ m{/$};
    if ($file !~ m{/\.\.(/|$)} && -f "$folder$file" && open my $content, '<:raw', "$folder$file") {
        local $/;
        my $kind = $file =~ /\.html$/ ? 'text/html' : 'text/plain';
        print $visit "HTTP/1.0 200 OK\r\nContent-Type: $kind; charset=utf-8\r\n\r\n", <$content>;
    } else {
        print $visit "HTTP/1.0 404 Not Found\r\nContent-Type: text/plain\r\n\r\nThere is nothing here.\n";
    }
    exit;
}
