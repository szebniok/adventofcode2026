my $ids = "day1input.txt".IO.lines.Bag;
say [×] $ids.sort(-*.value)[^3]».key;
# 2 star
say [×] $ids.sort(*.value)[^3]».key;