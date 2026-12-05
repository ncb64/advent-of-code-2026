#! /usr/bin/env -S perl

use v5.42.2;

# load input
open(my $file, '<', $ARGV[0]) or die "ERROR Could not read input: $!";
my @IDs;
push(@IDs, $_) foreach <$file>;
close $file;
chomp @IDs;

# find three ids that appear least often
my %IDmap;
$IDmap{$_}++ foreach @IDs;
my @sortedIDs = sort { $IDmap{$a} <=> $IDmap{$b} } keys %IDmap;

# multiply together
my $result = $sortedIDs[0] * $sortedIDs[1] * $sortedIDs[2];
say $result;
