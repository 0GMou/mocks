#!/usr/bin/env perl
# Writes the index.json of this folder, which `validator index` refuses because of its lies.
#   perl index.pl [folder] [true]
# With `true` it tells the truth about the two certifications that can be installed then.
use strict;
use warnings;
use Digest::SHA;
use File::Basename 'dirname';
use File::Find 'find';
use JSON::PP;

my $folder = shift // dirname(__FILE__);
my $is_true = (shift // '') eq 'true';

# Keys that no version has yet. An application ignores them.
my %unknown = ('x-owner' => 'The harbour school', badge => { colour => 'red' });

my $lab = {
  id => 'desk', title => 'A desk', providers => ['hyper-v', 'kvm', 'proxmox'], machines => 1, cpus => 1,
  'memory-mib' => { minimum => 512, ideal => 1024 }, 'disk-gib' => 4, 'nested-virtualization' => JSON::PP::false,
  # The lie: labs/desk.toml says that it goes out to the internet.
  internet => $is_true ? JSON::PP::true : JSON::PP::false,
  %unknown,
};
my $image = {
  id => 'debian', title => 'Debian 13', architecture => 'x86-64', firmware => 'uefi',
  sources => [{ kind => 'disk', providers => ['hyper-v', 'kvm', 'proxmox'], 'size-mib' => 218 }],
};

my @entries = (
  entry('broken-seal', { modules => ['theory'] }),
  entry('next-major', { modules => ['theory', 'telepathy'], labs => 'in another way' }),
  entry('next-minor', { modules => ['theory'], %unknown }),
  entry('old-days', { modules => ['theory'] }),
  entry('quiet-lab', { modules => ['hints', 'practice'], labs => [$lab], images => [$image] }),
  entry('reading-room', { modules => ['theory'], %unknown }),
  # Two that nobody can read, made from a right one.
  without(renamed(entry('reading-room', { modules => ['theory'] }), 'no-version'), 'version'),
  outside(renamed(entry('reading-room', { modules => ['theory'] }), 'way-out')),
);

unless ($is_true) {
  my ($lesson) = grep { $_->{path} eq 'lessons/seal.md' } @{ $entries[0]{files} };
  $lesson->{sha256} = Digest::SHA::sha256_hex('Another text');
}

my $index = { %{ manifest("$folder/catalog.toml") }, certifications => \@entries, %unknown };
my $json = JSON::PP->new->utf8->canonical->indent->indent_length(2)->space_after;
open my $out, '>:raw', "$folder/index.json" or die "$folder/index.json: $!\n";
print $out $json->encode($index);
close $out or die "$folder/index.json: $!\n";

# The texts at the beginning of a TOML file, before its first table.
sub manifest {
  my ($path) = @_;
  open my $file, '<:encoding(UTF-8)', $path or die "$path: $!\n";
  my %texts;
  while (my $line = <$file>) {
    last if $line =~ /^\[/;
    $texts{$1} = $2 if $line =~ /^([\w-]+) = "(.*)"$/;
  }
  return \%texts;
}

sub entry {
  my ($id, $more) = @_;
  my $own = "$folder/certifications/$id";
  my %card = %{ manifest("$own/certification.toml") };
  my @known = qw(id version standard language title description image license);
  my %entry = (
    folder => "certifications/$id", translations => {}, labs => [], images => [], files => files($own),
    (map { $_ => $card{$_} } @known), %$more,
  );
  return \%entry;
}

sub files {
  my ($own) = @_;
  my @files;
  my $add = sub {
    return unless -f $_;
    my $path = substr $_, length("$own/");
    my $digest = Digest::SHA->new(256)->addfile($_, 'b')->hexdigest;
    push @files, { path => $path, size => -s $_, sha256 => $digest };
  };
  find({ wanted => $add, no_chdir => 1 }, $own);
  return [sort { $a->{path} cmp $b->{path} } @files];
}

sub renamed {
  my ($entry, $id) = @_;
  return { %$entry, id => $id, title => "Unreadable: $id", folder => "certifications/$id" };
}

sub without {
  my ($entry, $key) = @_;
  delete $entry->{$key};
  return $entry;
}

sub outside {
  my ($entry) = @_;
  $entry->{files}[0]{path} = '../outside';
  return $entry;
}
