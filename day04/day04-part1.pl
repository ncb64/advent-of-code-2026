#! /usr/bin/env perl

use v5.42.2;

# load input
open(my $file, '<', $ARGV[0])
  or die "ERROR Cannot open file: $!";
my @barcodes;
foreach (<$file>) {
    chomp;
    push @barcodes, $_;
}
close $file;

sub kgroup_index($bc, $k, $i) { return substr $bc, $i * $k, $k }

# tries to find an instruction set with length k
sub get_kstring($bc, $k) {
    my @k_instr = ('?') x $k;
    for (my $i=0; $i < (length $bc) / $k; $i++) {
        my @kgroup = split //, kgroup_index $bc, $k, $i;
	for (my $j = 0; $j <= $#kgroup; $j++) {
	    my $curr = $kgroup[$j];
	    next if $curr eq '?';
	    if ($k_instr[$j] eq '?') {
		$k_instr[$j] = $curr;
	    } elsif ($k_instr[$j] ne $curr) {
		return;
	    }
	}
    }
    return (join '', @k_instr) =~ s/\?/r/gr;
}

# find shortest repeating substring
sub shortest_repeating($bc) {
    for (my $k=1; $k <= length $bc; $k++) {
	my $kstring = get_kstring $bc, $k;
	return $kstring if $kstring;
    }
}

# find shortest instruction set for a barcode
sub shortest_instruction($bc) {
    my $instr = shortest_repeating $bc;
    return length $instr;
}

# loop through each barcode in file
my $instruction_count = 0;
$instruction_count +=  shortest_instruction $_ foreach @barcodes;

say $instruction_count;

