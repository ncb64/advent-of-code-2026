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

sub valid_index($x, $y) { (0 <= $x <= $cols) && (0 <= $y <= $rows) }

my %squares;
sub seen_before {
    my @coords;
    push(@coords, shift . shift) foreach 0 .. 3;
    my $hash = join '', sort @coords;
    return $squares{$hash}++ - 1;
}

@_ = get_trees;
my @tree_x = @{shift @_};
my @tree_y = @{shift @_};

# loop through each tree
my $squares = 0;
foreach my $i (0 .. scalar @tree_x - 2) {
    my $x1 = $tree_x[$i];
    my $y1 = $tree_y[$i];
    foreach my $j ($i + 1 .. scalar @tree_x - 1) {
	my $x2 = $tree_x[$j];
	my $y2 = $tree_y[$j];
	my ($x3, $y3, $x4, $y4)	= bottom $x1, $y1, $x2, $y2;
	next unless valid_index $x3, $y3 and valid_index $x4, $y4;
	$squares++ if (is_tree $x3, $y3 and is_tree $x4, $y4)
	  and not seen_before $x1, $y1, $x2, $y2, $x3, $y3, $x4, $y4;
    }
}

say $squares;
