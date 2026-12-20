# Arithmetic pigeonhole arguments as a transfer method

[Scott Kominers's discussion](https://x.com/skominers/status/2134479832952037459) of the proof sketch in OpenAI's December 19 manuscript *The Tate conjecture for divisors in positive characteristic* suggests attacking existence by proving that a putative object would implement an impossible algorithm. No arithmetic conclusion of that manuscript is assumed here.

## A finite certificate for an impossibility

Let a budget-$q$ realization supply $q$ records. For tests $i$ assign each admissible record $z$ nonnegative integer contributions $a_i(z)$. Suppose the realization implies
$$
 \sum_{j=1}^q a_i(z_j)\ge b_i
$$
for each test. This implication must hold for **every** realization, including shared, mixed or rescaled records if allowed. Then for any nonnegative prices $\lambda_i$,
$$
 q\sup_z\sum_i\lambda_i a_i(z)\ \ge\ \sum_i\lambda_i b_i .
$$
This follows by summation. For finite record types the optimal price lower bound equals the minimum fractional covering cost by linear programming duality. If no record can meet a positive demand, infeasibility is immediate. This is a sufficient obstruction, not a general sufficiency theorem for constructing certificates.

A useful arithmetic instance takes a saturated rank-$r$ lattice with finitely many rational simple directions. Choose any list of primes and quotients of the reduced lattice. Give a primitive direction one unit at a test if its image is nonzero there. At a simple basis the demand is the dimension of the quotient. On the $k$th grouped power the corresponding first-slot quotient has dimension $b_i r^{k-1}$. As proved by contraction in [Powers](Powers.md), every simple direction still factors by slots. Each term contributes to tests only through its first direction. Thus **one strict price violation persists through every positive power**. This inference uses saturation and the equality budget. For larger budgets the spanning matrices can leave the space. The independent [sector argument](Sectors.md) deals with those external terms.

The same logic applies to protocol transcripts. If a rectangle can contain only $u$ admissible cells and there are $N$ cells to cover, then $u2^c\ge N$ at exact bit cost $c$. With staged oracle information the relevant constraint can instead be chain height in a partial order. The [parallel-query theorem](Parallel.md) gives an exact realization criterion, including the step forcing all demands onto a common index.

## An undecidable choice between zero and exponential excess

For a split matrix lattice $U$, write $\Delta_k(U)$ for its minimum integral spanning cost under grouped power $k$ minus its flattening rank there. There is a fixed format, with one integer entry varying, such that all prime-local excesses vanish and either
$$
 \Delta_k=0\quad\text{for every }k\ge1,
$$
or
$$
 \Delta_1=1,\qquad
 \left\lceil 2(2^k-1)/3\right\rceil\le\Delta_k\le 2^k-1
 \quad(k\ge1).
$$
In the second case $\Delta_2\ge2$. Deciding the first alternative is computably enumerable complete.

Use [Theorem 1.1 of the one-entry preprint](https://hexagonmath.org/pdf/2612.02756v1) with a complete enumerable set on positive inputs. Its split lattice $U_e$ has rank $r$ and every grouped power costs $r^i$ on success and $r^i+1$ on failure, with the lower cost over every prime localization. Pad by one independent scalar unit. The power now splits into $2^k$ diagonal sectors, one for each subset of slots choosing $U_e$. On success concatenate minimum lists. On failure each nonempty subset costs one extra individually. Concatenation proves the upper bound, while the sector inequality proves the lower bound even with external generators. Local lists concatenate at the flattening bound $(r+1)^k$.

More generally take $s$ independent scalar units and $k$ possibly different public instances of the same format. If $f$ of them fail, exactly
$$
 B=(s+1)^k-s^f(s+1)^{k-f}
$$
sectors fail, by the mixed-input conclusion of the same theorem. Thus $\lceil2B/3\rceil\le\Delta\le B$. No independence of the unknown minimizing decomposition was assumed. In particular $\Delta$ can grow exponentially even as the ratio of cost to flattening tends to one.

## A sharp budget hierarchy by independent copies

There is a separate exact hierarchy for **local failure detection** without assuming full rank additivity. Given any finite list of enumerable predicates, use the cited one-entry lattice for each. Weight the $i$th predicate by $4^i$ disjoint copies, starting at $i=0$. For a full tensor this gives $B=\sum_{i\ {\rm failing}}4^i$ bad blocks and excess between $\lceil2B/3\rceil$ and $B$. If the highest failed index is $j$, then
$$
 (2/3)4^j\le \Delta\le (4^{j+1}-1)/3 .
$$
The intervals for distinct $j$ are disjoint. Hence exact integral rank determines the highest failure and zero excess detects absence of failures. For nested predicates this recovers the whole threshold position. The number of copies is exponential in the list length, so this is a realization result without a polynomial-size claim. Each local rank remains independent of the truth vector.

These applications distinguish the elementary counting rule from the work of proving a forced decoding, a simultaneous test or a sector decomposition. A mere failure to find one efficient encoding supplies none of those implications.
