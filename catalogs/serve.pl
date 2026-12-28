#!/usr/bin/env perl
# Gives the files of a folder to this computer only, to link a catalog by its address.
#   perl serve.pl <folder> [port]
# It is linked as http://127.0.0.1:8099, or with the port that was chosen. Ctrl+C ends it.
use strict;
use warnings;
use IO::Socket::INET;

my ($folder, $port) = @ARGV;
die "Usage: perl serve.pl <folder> [port]\n" unless defined $folder && -d $folder;
$port //= 8099;
local $SIG{PIPE} = 'IGNORE';
my $server = IO::Socket::INET->new(LocalAddr => '127.0.0.1', LocalPort => $port, Listen => 16, Proto => 'tcp')
  or die "Port $port: $!\n";
$| = 1;
print "http://127.0.0.1:$port gives $folder\n";

while (my $client = $server->accept) {
  my $request = <$client> // '';
  while (defined(my $header = <$client>)) { last if $header =~ /^\r?\n$/ }
  my ($method, $path) = $request =~ m{^(GET|HEAD) /([^ ?]*)} ? ($1, $2) : ('GET', '');
  $path =~ s/%([0-9A-Fa-f]{2})/chr hex $1/ge;
  my $content;
  if ($path !~ m{(^|[/\\])\.\.?([/\\]|$)|[:\0]} && -f "$folder/$path" && open my $file, '<:raw', "$folder/$path") {
    local $/;
    $content = <$file>;
  }
  my $status = defined $content ? '200 OK' : '404 Not Found';
  $content //= '';
  binmode $client;
  print $client "HTTP/1.1 $status\r\nContent-Length: ", length $content, "\r\nConnection: close\r\n\r\n";
  print $client $content if $method eq 'GET';
  close $client;
  print "$status /$path\n";
}
