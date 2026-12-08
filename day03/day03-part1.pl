#! /usr/bin/env perl

use v5.42.2;

# load input
open(my $file, '<', $ARGV[0])
  or die "ERROR Cannot open file: $!";
my @map;
foreach (<$file>) {
    chomp;
    push @map, $_;
}
close $file;

# check if point contains tree
sub check($x, $y) { substr($map[$y], $x, 1) eq '#' }

# check if row contains trees at specific points
sub check_row($row, $x1, $x2) { check $x1, $row and check $x2, $row }

# given top of square, find its bottom row
sub bottom($top, $x1, $x2) { $x2 - $x1 + $top }

# find indexes of all trees in row
sub get_trees(@row) {
    my @indexes;
    for my $index (0 .. scalar @row - 1) {
	push @indexes, $index if $row[$index] eq '#';
    }
    return @indexes;
}

my $rows = scalar @map - 1;
my $cols = length($map[0]) - 1;

# loop through each row
my $squares = 0;
foreach my $y (0 .. $rows) {
    # loop through each point
    my @row = split //, $map[$y];
    my @trees = get_trees @row;

    # find bottom for each tree pair
    foreach my $i (0 .. scalar @trees - 2) {
	foreach my $j ($i + 1 .. scalar @trees - 1) {
	    my $bot = bottom $y, $trees[$i], $trees[$j];
	    next if $bot > $rows;
	    $squares++ if check_row $bot, $trees[$i], $trees[$j];
	}
    }
}

say $squares;
