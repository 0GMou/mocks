#!/usr/bin/env perl
# Makes a copy of some certifications, first as they were and later as they are after an update, to see in the
# application what a new version does. The second time it writes over the first, so the address does not change.
#   perl later.pl <new folder> before
#   perl later.pl <new folder> after
# <new folder>/catalog is linked as a folder, and <new folder>/odd with serve.pl.
use strict;
use warnings;
use File::Basename 'dirname';
use File::Copy 'copy';
use File::Find 'find';
use File::Path qw(make_path remove_tree);

my $here = dirname(__FILE__);
my ($target, $moment) = @ARGV;
die "Usage: perl later.pl <new folder> before|after\n" unless ($moment // '') =~ /^(before|after)$/;
my $mark = "$target/made-by-later.txt";
die "$target already has other things\n" if -e $target && !-e $mark;

# What each certification has before and after. The files of extra/ are in both.
my %changes = (
  'reading-room' => {
    before => sub { version(shift, '1.9.0') },
    after  => sub {
      my ($own) = @_;
      # By numbers, 10 goes after 9. As texts, it would go before.
      version($own, '1.10.0');
      edit("$own/lessons/island.md", sub { s/^(# .*\n)/$1\nEste párrafo es de la versión 1.10.0.\n/ });
      # The lesson of the routes has another id, so for the application it is another one.
      for my $lesson (glob "$own/lessons/routes.* $own/translations/*/lessons/routes.*") {
        (my $new = $lesson) =~ s/routes(\.\w+)$/roads$1/;
        rename $lesson, $new or die "$lesson: $!\n";
      }
      edit($_, sub { s{lessons/routes\.md}{lessons/roads.md}g }, 1) for texts($own);
    },
  },
  'loose-questions' => {
    before => sub { },
    after  => sub {
      my ($own) = @_;
      next_version($own);
      edit("$own/questions/numbers.toml", sub { s/^id = "zero"\n/id = "zero"\nrevision = 2\n/m && s/quedan en el puerto/siguen en el puerto/ });
      edit("$own/questions/data.toml", sub { s/a las tres de la mañana/a las cuatro de la mañana/ });
      edit("$own/variables/watch.toml", sub { s/"Berta", "Gorka"/"Elsa", "Unai"/g });
    },
  },
  'single-server' => {
    before => sub { },
    after  => sub {
      my ($own) = @_;
      next_version($own);
      edit("$own/exercises/create-group.toml", sub { s/^revision = (\d+)$/'revision = ' . ($1 + 1)/me || s/^(title = .*\n)/$1revision = 2\n/m });
    },
  },
);

remove_tree($target) if -e $target;
make_path($target);
write_text($mark, "Made by catalogs/later.pl of the mocks. It can be deleted.\n");

make_path("$target/catalog");
copy("$here/../catalog.toml", "$target/catalog/catalog.toml") or die "catalog.toml: $!\n";
for my $id (sort keys %changes) {
  my $own = "$target/catalog/certifications/$id";
  copy_folder("$here/../certifications/$id", $own);
  copy_folder("$here/extra/$id", $own) if -d "$here/extra/$id";
  $changes{$id}{$moment}->($own);
}

# Before, the odd catalog tells the truth, and its broken seal is a good 1.0.0.
copy_folder("$here/odd", "$target/odd");
if ($moment eq 'before') {
  my $seal = "$target/odd/certifications/broken-seal";
  version($seal, '1.0.0');
  edit("$seal/lessons/seal.md", sub { s/^This is .*/This is the text of version 1.0.0, and it is right./m });
}
system($^X, "$target/odd/index.pl", "$target/odd", $moment eq 'before' ? 'true' : ()) == 0 or die "index.pl\n";
print "$target is as $moment the update\n";

sub copy_folder {
  my ($from, $to) = @_;
  find({ no_chdir => 1, wanted => sub {
    my $new = $to . substr $_, length $from;
    if (-d $_) { make_path($new) } else { copy($_, $new) or die "$new: $!\n" }
  } }, $from);
}

sub texts {
  my ($own) = @_;
  my @texts;
  find({ no_chdir => 1, wanted => sub { push @texts, $_ if /\.(md|toml)$/ } }, $own);
  return @texts;
}

sub version {
  my ($own, $version) = @_;
  edit("$own/certification.toml", sub { s/^version = ".*"$/version = "$version"/m });
}

sub next_version {
  my ($own) = @_;
  edit("$own/certification.toml", sub { s/^(version = "\d+\.\d+\.)(\d+)"$/$1 . ($2 + 1) . '"'/me });
}

# Changes a text, and stops if it does not have what was looked for, unless that is all right.
sub edit {
  my ($path, $change, $is_optional) = @_;
  open my $in, '<:raw', $path or die "$path: $!\n";
  local $_ = do { local $/; <$in> };
  close $in;
  my $changed = $change->();
  die "$path does not have what later.pl changes\n" unless $changed || $is_optional;
  write_text($path, $_) if $changed;
}

sub write_text {
  my ($path, $text) = @_;
  open my $out, '>:raw', $path or die "$path: $!\n";
  print $out $text;
  close $out or die "$path: $!\n";
}
