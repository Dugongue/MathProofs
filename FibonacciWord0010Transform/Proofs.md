# The {0010->2}-transform of the Fibonacci word: two OEIS conjectures proved

## Statements (OEIS, as of 2026-12-07)

- **A285677** ({0010->2}-transform of the infinite Fibonacci word A003849, C. Kimberling). Its Mathematica program marks
  the positions of 1 as "A182761 - conjectured", where A182761(n) = floor(n(7 − √5)/2), n ≥ 1. The transform replaces
  occurrences of 0010 by 2 from left to right (comment by M. Dekking, 2018).
- **A285678** (positions of 0 in A285677), COMMENT: "Conjecture: a(n) - a(n-1) is in {2,3,4,5} for n>=2."

Both are statements about the Fibonacci word, so they lie in the decidable theory of Fibonacci-automatic sequences.
The word 0010 overlaps itself inside the Fibonacci word (0010010 is a factor), so the general results of Allouche and
Dekking (arXiv:1809.03424, Theorems 29 and 33, which assume no overlap) do not cover this transform.

## Notation

x = x(0)x(1)... = 0100101001001... is the Fibonacci word A003849, the fixed point of φ: 0 → 01, 1 → 0. Put
ψ: 0 → 10, 1 → 0 and α = (3 − √5)/2. Standard fact (x is the characteristic Sturmian word of slope α; Lothaire,
*Algebraic Combinatorics on Words*, Ch. 2): x(i) = ⌊(i+2)α⌋ − ⌊(i+1)α⌋, hence x(0) + ... + x(k−1) = ⌊(k+1)α⌋.

## Step 1: a block decomposition of x

For every letter a, 0·ψ(a) = φ(a)·0 (0·10 = 01·0 and 0·0 = 0·0). So 0ψ(u) = φ(u)0 for every finite word u. Applying this
to the prefixes φ^n(0) and letting n → ∞ gives x = 0ψ(x). Iterating,

x = 0 ψ(0) ψ²(0) ψ³(0) ψ⁴(x) = 0·10·010·10010 · ψ⁴(x),  with ψ⁴(0) = 01010010 and ψ⁴(1) = 10010.

## Step 2: the transform blockwise

Both blocks ψ⁴(0) and ψ⁴(1) end in 0010. Scan ψ⁴(0) = 01010010 from its first letter: the length-4 windows starting
at offsets 0, 1, 2, 3 are 0101, 1010, 0100, 1001, none equal to 0010, and the window at offset 4 is 0010, ending exactly
at the end of the block. For ψ⁴(1) = 10010 the window at offset 0 is 1001 and the window at offset 1 is 0010, again
ending at the block end. In the prefix 01001010010 the scan emits 0, 1, then 0010 at offset 2, then 1 at offset 6 (window
1001), then 0010 at offset 7, ending at offset 11. Hence the left-to-right replacement never straddles a block boundary
and

A285677 = 01212 · λ(x(0)) λ(x(1)) λ(x(2)) ...,  λ(0) = 01012, λ(1) = 12.

## Step 3: positions of 1 (A182761)

The 1s of 01212 are at positions 2 and 4 (1-indexed); λ(0) has 1s at offsets 2 and 4 of its 5 letters, λ(1) a single 1
at offset 1 of its 2 letters. So the gaps between consecutive 1s are: 2 inside the prefix; 2 inside each λ(0); and from
the last 1 of a block (which is always the second-to-last letter) to the first 1 of the next block, 3 if the next block
is λ(0) and 2 if it is λ(1). The gap sequence is therefore

2 · μ(x(0)) μ(x(1)) ...,  μ(0) = 3 2, μ(1) = 2.

Coding 2 → 0 and 3 → 1, this is 0·ψ(x) = x. So the first 1 is at position p_1 = 2 and p_{j+1} − p_j = 2 + x(j−1), giving

p_j = 2j + (x(0) + ... + x(j−2)) = 2j + ⌊jα⌋ = ⌊j(2 + α)⌋ = ⌊j(7 − √5)/2⌋ = A182761(j). ∎

## Step 4: gaps between 0s (A285678)

The 0s are at position 1 of the prefix and at offsets 1 and 3 of each λ(0); λ(1) has none. Since 11 is not a factor of
x, between two blocks λ(0) there is at most one block λ(1). The gaps are therefore: 5 from position 1 to the first 0 of
the first block (x(0) = 0, so that block is λ(0), starting at position 6); 2 inside each λ(0); and from offset 3 of a
λ(0) to offset 1 of the next λ(0), 3 if they are adjacent and 3 + 2 = 5 if one λ(1) lies between. So every gap is in
{2, 3, 5} ⊂ {2, 3, 4, 5}, and the conjecture holds (the value 4 never occurs). ∎
