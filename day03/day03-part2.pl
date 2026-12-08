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

my $rows = scalar @map - 1;
my $cols = length($map[0]) - 1;

# check if point contains tree
sub is_tree($x, $y) { substr($map[$y], $x, 1) eq '#' }

# given top of square, find its bottom row
sub bottom($x1, $y1, $x2, $y2) {
    my $y_offset = $y2 - $y1;
    my $x_offset = $x2 - $x1;
    my $x3 = $x1 - $y_offset;
    my $y3 = $y1 + $x_offset;
    my $x4 = $x2 - $y_offset;
    my $y4 = $y2 + $x_offset;
    return ($x3, $y3, $x4, $y4);
}

# find indexes of all trees in map
sub get_trees {
    my @x_index;
    my @y_index;
    for my $y (0 .. $rows) {
	my @row = split //, $map[$y];
	for my $x (0 .. $cols) {
	    if ($row[$x] eq '#') {
		push @x_index, $x;
		push @y_index, $y;
	    }
	}
    }
    return (\@x_index, \@y_index);
}

@_ = get_trees;
my @x_index = @{shift @_};
my @y_index = @{shift @_};

# loop through each row
my $squares = 0;
foreach my $y (0 .. $rows) {
    # loop through each point
    my @row = split //, $map[$y];
    my @trees = get_trees @row;

    # find bottom for each tree pair
    # foreach my $i (0 .. scalar @trees - 2) {
    # 	foreach my $j ($i + 1 .. scalar @trees - 1) {
    # 	}
    # }
}

say $squares;
