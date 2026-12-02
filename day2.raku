my @prog = "day2input.txt".IO.comb;
my @way = |<r o y g b v> xx ∞;
say sum gather for @prog {
    state $idx = 0;
    my $off = @way.skip($idx+1).first($_):k;
    $idx += take 1 + $off;
}
# 2 star
my %prog = @prog.Bag;
say sum gather while %prog {
    state $idx = 0;
    given @way[$idx ^.. $idx + 6].first(%prog):p:end {
        $idx += take (1 + .key) + 6 * (%prog{.value}:delete - 1);
    }
}