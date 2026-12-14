# Four restricted results from geometric approaches

These informal proofs address four distinct open questions. The arithmetic and Rota arguments improve the bounds from the earlier trial. The arrangement result covers an unbounded family. The symmetry result restricts possible constructions. **All four unrestricted questions remain unresolved here.**

Each note has a separate internal review. These checks used the same AI model family and do not establish external verification or priority. None of these follow-up results enters the earlier forecast scores.

## Rational cycles

For rational c, the [common-support argument](Cycles/Proof.md) gives a computer-assisted proof that every rational periodic point of x²+c has period at most three if the reduced denominator of c involves at most **nine distinct primes**. An exact six-cycle would require at least eleven. The preceding bound from this project covered four primes. Eliahou and Fares treat two in [Theorem 3.16](https://arxiv.org/pdf/1903.08865#page=14).

For a proposed cycle, each bad prime supplies a binary word. The same collection of words has to work at every good test prime, even as the coefficients of the associated linear combinations change. The six-cycle test uses this compatibility across primes. Other periods use tests that eliminate many mandatory factors at once. All denominator supports beyond the stated bounds remain outside the conclusions of these tests.

[Review](Cycles/Review.md) · [C++17 checker](Cycles/Check.cpp) · [Output](Cycles/Results.txt)

## Rota’s basis conjecture

The [deterministic construction](Rota/Proof.md) places n given bases in rows with independent columns when every hyperplane in the labelled occurrence matroid has at most n−1+αn elements, for any fixed α below **1/4** and sufficiently large n. The proof also gives the shrinking-gap bound n/4−10√(n log n) for the excess. The earlier sufficient constant was 3−2√2. Neither argument establishes the endpoint.

The proof charges existing obstructions and future hazards to the same proper flat. A deterministic swap procedure then controls all future elements simultaneously. Variants permit forbidden positions, a partial placement, and different matroids in the destination columns under explicit hypotheses.

[Review](Rota/Review.md) · [Python checker](Rota/Check.py) · [Output](Rota/Results.txt)

## Terao’s conjecture

For a complete triangular line arrangement including all three sides, if the intersection lattice admits **one real realization**, the [label criterion](Terao/Proof.md) gives the same freeness answer for every complex realization. The proof allows three pencils of unbounded sizes and gives an abstract sufficient test using real labels satisfying one equation per triple point.

A [2019 announcement](https://www.mat.ucm.es/mmatavan/wp-content/uploads/sites/12/2019/09/bookofabstracts.pdf#page=7) concerns roots-of-unity arrangements. The [later comparison question](https://epiga.episciences.org/11263/pdf#page=19) makes the extent of that overlap worth checking. No priority claim is made here.

[Review](Terao/Review.md) · [Python checker](Terao/Check.py) · [Output](Terao/Results.txt)

## Equality in Gerzon’s real bound

For an extremal set in dimension n=q²−2 with odd q≥3, the [large-prime restriction](Gerzon/Proof.md) shows that any projective orthogonal symmetry of prime order p>q fixes exactly **0, 1, 3 or 6 lines**. It restricts the primes for each count and forces the Sylow p-subgroup to have order p. In dimension 119 the only surviving primes above 11 are 13, 17, 29 and 59. A configuration could lack such symmetries altogether.

[Review](Gerzon/Review.md) · [Python checker](Gerzon/Check.py) · [Output](Gerzon/Results.txt)

## Checking the calculations

From this directory use GCC with C++17 support and Python 3.10 or later. Leave assertions enabled. No external packages are used.

~~~sh
g++ -std=c++17 -O3 -Wall -Wextra Cycles/Check.cpp -o cycle-check
./cycle-check
python -B Rota/Check.py
python -B Terao/Check.py
python -B Gerzon/Check.py
~~~

The cycle enumeration and the small-parameter Gerzon calculation are parts of their proofs. The Rota and Terao scripts exercise finite examples of analytical arguments. No computation verifies an unrestricted conjecture. The published SHA-256 digests use LF line endings.
