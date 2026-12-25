# Frankl's conjecture for sparse separating families

Frankl's union-closed sets conjecture says that in a finite union-closed family (not just {∅}) some element lies in at least half of the members. It is **open**. This package treats families with few members compared with the number n of elements. A family is *separating* if different elements lie in different sets of members.

Let c be the best universal constant: some element always lies in at least c·m of the m members. It is known that c ≥ (3−√5)/2, and the conjecture is c = 1/2.

**Results** ([full proofs](Proof.md))

1. In a separating family some element lies in at least c·m + (1−c)·n − O(m/√log m) members.
2. Hence the conjecture holds for large separating families with m ≤ C·n whenever C < ρ = 2(1−c)/(1−2c). The known value of c gives every C < 3+√5 = 5.236…. If the conjecture is false, it fails for infinitely many separating families with m ≤ C·n, for every C > ρ.
3. For all sizes: the conjecture holds for separating families with m ≤ (10/3)·n, and with m ≤ 4n if m ≥ 135.
4. In a large counterexample fewer than 19.1% + o(1) of the members contain at least half of the family. The general form is sharp in terms of c.

**What was known.** The range m ≤ 2n follows from work of Falgas-Ravry, and Maßberg (2015) reached 2n + 2n/(log₂n − log₂log₂n). Hu showed that any range C·n with C > 2 implies a constant frequency bound. Result 2 is the converse, with matching constants.

**Method.** The largest members avoiding each element, together with the top, form a staircase of n+1 members. An element with an inclusion-maximal column lies in all but one of them. The entropy method then applies to the remaining members, although they are not union-closed.

**Status.** Hand proofs, no computation used, not independently audited. Item 3 quotes published small cases. The literature search (arXiv, Hexagon, web) found no earlier linear range beyond 2n, but it cannot be complete.
