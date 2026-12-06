#! /usr/bin/env perl

use v5.42.2;

# load input
my $programInput = <STDIN>;
chomp $programInput;
my @program = split //, $programInput;
unshift @program, "r"; # robot starts on red

# calculate distance between two waypoints
my %colours = (
	       "r" => 0,
	       "o" => 1,
	       "y" => 2,
	       "g" => 3,
	       "b" => 4,
	       "v" => 5,
	      );

sub calculateDistance($start, $end) {
    my $distance = $colours{$end} - $colours{$start};
    return $distance > 0 ? $distance : $distance + 6;
}

my $distance = 0;
foreach my $i (1 .. $#program) {
    $distance += calculateDistance $program[$i-1], $program[$i];
}

say $distance;
