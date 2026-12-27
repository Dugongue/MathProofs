# Open families from a single integer sum

Identify finite subsets of the natural numbers with their indicator sequences and use the subspace topology from the Cantor cube. Write $\mathrm{Fin}$ for this space, including the empty set. Call a sequence of positive integers profinitely null if every positive modulus divides all sufficiently late terms.

**Theorem.** For $\mathcal O\subseteq\mathrm{Fin}$ the following are equivalent.

1. The family is open and omits the empty set.
2. There is a profinitely null sequence of positive weights, each larger than the sum of its predecessors, such that $F\in\mathcal O$ precisely when $1+\sum_{i\in F}w_i$ is divisible by a prime square.
3. With such weights, membership is equivalent to solvability over the integers of
$$
(5z+2)^2u=1+\sum_{i\in F}w_i .
$$

In fact one sequence works simultaneously for 2 and 3. For each prime the shifted sum modulo its square depends on only finitely many coordinates. The same holds for each fixed nonzero divisor in 3. Taking unions proves openness, and one has no divisor of either kind. We prove sufficiency below.

## A finite sieve

Suppose a finite list of shifts $h_1,\ldots,h_s$ is given and $x$ runs over a residue class $b$ modulo $M>0$. Suppose every prime at most $B$ divides $M$, with $B$ a positive integer larger than $2s$. Arbitrarily large positive $x$ in the class satisfy

$$
p^2\nmid x+h_j\quad\text{for all }j\text{ and all primes }p\nmid M.
$$

Take $b$ and the shifts positive, as suffices here. Among $x=b+Mt$ with $1\le t\le N$, each excluded congruence removes at most $N/p^2+1$ choices. Only primes up to $\sqrt{b+MN+\max_j h_j}$ matter. The total removed is at most $sN/B+O(\sqrt N)$ with the data fixed, since the sum of reciprocal squares beyond $B$ is at most $1/B$. This leaves arbitrarily many choices.

## Construction

For each member $F$ choose a cutoff $c_F>\max F$ such that every finite set agreeing with $F$ below $c_F$ belongs to the family. Such a cutoff exists by openness. Assign a distinct prime $p_F$ when the last index of $F$ is reached. We arrange for every finite $E$ that the primes whose squares divide its shifted sum are exactly

$$
\{p_F : F\in\mathcal O,\ E\cap[0,c_F)=F\}.
$$

Each prime is chosen congruent to two or minus two modulo five. Infinitely many exist since otherwise a positive integer congruent to two modulo five and one modulo every prime on the finite list would have only factors of residue one or minus one modulo five, an impossibility.

At stage $n$ write $h_T=1+\sum_{i\in T}w_i$ for $T\subseteq[0,n)$. These values are distinct by growth. Choose an integer $B$ larger than $2^{n+1}$, all earlier primes assigned, and all $h_T$. For every new member $F=T\cup\{n\}$ with maximum $n$ choose its prime above $B$ with $p_F^2>2^{c_F}$. Impose

$$
w_n\equiv-h_T\pmod {p_F^2}.
$$

This forces the square precisely for the indicated earlier subset among sets ending at $n$.

For each previously assigned prime whose cutoff has not passed, meaning $n<c_F$, choose a residue for $w_n$ modulo $p_F^2$ avoiding every $-h_T$. There are at most $2^n$ forbidden residues, fewer than the modulus. For every other prime $p\le B$ require $w_n$ divisible by $p^{n+2}$. In particular old assigned primes past their cutoff preserve the previous square decision.

Combine the constraints by the Chinese remainder theorem. Use the sieve on this class with the $2^n$ shifts to exclude every further prime square, choosing $w_n$ large enough for growth. For sets containing $n$ the three cases above create a new witness, exclude an early extra index, or preserve the previous decision after the cutoff. For sets omitting $n$ nothing changes, and new primes exceed all old shifted sums. Induction proves the displayed description. Every fixed prime is eventually within the bound and past any applicable cutoff, proving profinite nullity.

Each family member supplies its own witness and every witness forces membership by the cutoff property. A witnessing prime can be signed to equal $5z+2$. Conversely $|5z+2|\ge2$ so its square supplies a prime square.

## Consequences

A countable family of finite sets with no member properly contained in another is discrete in this topology. Requiring the finitely many coordinates of one member to be present isolates it within the family. Hence every binary labeling of such a family extends to an open family by taking the union of the corresponding positive cylinders, provided the empty set is absent. In particular every countable uniform hypergraph is represented on distinct vertices by a single shifted sum and the same cubic equation. One may also query different arities together on an antichain.

There is a fixed integral bilinear presentation with only one changing right side $H$. Use left variables $e,g,h,b$ and right variables $f,q,u$ and impose

$$
ef=1,\quad (g-5h)f=2,\quad gf=eq,\quad gq=bf,\quad bu=H .
$$

Normalize $e=f=1$ by simultaneous negation. Then $g=q=5h+2$ and $b=g^2$, proving equivalence. This gives a single varying right side for the open-family theorem. For arbitrary colorings on all nonempty finite sets the [two-sum construction](FiveEquations.md) uses a different decoder.

Informal proofs. No priority claim is intended.
