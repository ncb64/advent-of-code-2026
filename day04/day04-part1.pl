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

sub valid_instr($bc, $instr) {
    return 0 unless $instr;
    while ($_ = substr $bc, 0, length $instr, "") {
	$instr = substr $instr, 0, length $_
	  if length $instr > length $_;
	s/\?/./;
	return 0 unless $instr =~ /^$_$/;
    }
    return 1;
}

# find shortest repeating substring
sub shortest_repeating($bc) {
    my $instr;
    my @letters = split //, $bc;
    my $i = 0;
    foreach my $i (0 .. $#letters) {
	my $next = $letters[$i];
	if ($next eq "?") {
	    foreach (qw/r o y g b v/) { 
		if (valid_instr $bc, $instr . $_) {
		    return $instr .= $_;
		}
	    }
	}
    }
    until (valid_instr $bc, $instr) {
	my $next = $letters[$i++];
	$instr .= $letters[$i++];
    }
    say $instr;
    return $instr;
}

# find shortest instruction set for a barcode
sub shortest_instruction($bc) {
    return length shortest_repeating $bc;
}

# loop through each barcode in file
my $instruction_count = 0;
#$instruction_count +=
say "Shortest instr: " . shortest_instruction $barcodes[1]; #foreach @barcodes;

#say $instruction_count;

