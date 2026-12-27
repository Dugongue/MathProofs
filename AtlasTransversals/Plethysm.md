# Joint minor orders and a Foulkes multiplicity bound

ProofAtlas 436 asks for $S\le T$, where $S,T$ are the multiplicities of $s_\lambda$ in $h_a[h_b],h_b[h_a]$ respectively, with $b>a$. Work over the complex numbers. This note proves a sufficient condition allowing gaps linear in $a$ and gives an exponential multiplicity gain in one such family. The full conjecture remains open here.

For background see Liu's [maps and rank defects](https://hexagonmath.org/pdf/2612.05491v1), [determinant constructions](https://hexagonmath.org/pdf/2612.05490v1) and [inequalities near a rectangle](https://hexagonmath.org/pdf/2612.05492v1). The method here separates several determinant averages by their orders along the same varying flag. We compare multiplicities without asserting injectivity of the canonical Foulkes–Howe map.

## Statement

Let $\lambda$ partition $ab$ with at most $a$ rows, padding with zeros. Longer shapes have $S=0$ by Pieri. Write

$$
d=b-a,\qquad m=\lambda_a,\qquad k=b-m.
$$

Assume $k>0$. Suppose for some $1\le h<a$ the bottom rows satisfy

$$
\sum_{i=a-h+1}^a(\lambda_i-m)<k.
$$

Define $L$ by the parities of $a,d$.

| $a$ | $d$ | $L$ |
|---|---|---|
| even | even | $0$ |
| even | odd | $a$ |
| odd | even | $d$ |
| odd | odd | $\max(a,d)$ |

Assume $m\ge L$. Put

$$
M=\lfloor(m-L)/2\rfloor,\qquad D=(ad-L)/2,\qquad H=\min(h,d).
$$

**Theorem.** Let $p$ count partitions of $D$ into at most $M$ parts each at most $H$, including the empty partition for $D=0$. Then $T\ge pS$. In particular $D\le MH$ suffices for Foulkes' inequality, by filling successive parts up to $H$.

## Polynomials and positions

Use the usual slot realization. The highest polynomials on an $a$ by $a$ matrix $A$ of weight $\lambda$, symmetric in columns of separate degree $b$, have dimension $S$. The corresponding space on $b$ columns of degree $a$ has dimension $T$. We use row operations in which adding an earlier row to a later one preserves highest polynomials. These descriptions follow by taking permutation invariants in the tensor product of the symmetric powers. The standard flag-minor description, equivalently the tableau basis for the highest subspace in the polynomial ring, gives a factor $\det(A)^m$ from the full columns of the diagram. Thus the source consists of

$$
\det(A)^m P(A),
$$

with $P$ of degree $k$ in each column, transforming by the $m$th power of the sign under column permutations, with row degrees $\lambda_i-m$. Let $W$ be the span of the last $h$ coordinate vectors. The bottom-row condition implies that $P$ vanishes if even one column lies in $W$. Indeed every monomial would need at least $k$ occurrences of bottom coordinates to survive there.

Take $d$ new columns in a matrix $B$. For equally large subsets $I,J$ of old and new positions let $[I,J]$ denote the determinant obtained from $A$ by replacing columns $I$ by $B_J$ in increasing order. On invertible $A$ this equals

$$
\det(A)\det((A^{-1}B)_{I,J}).
$$

The empty replacement is permitted.

## Assigning replacements

First choose $L$ single replacements, recording the counts at the old and new positions as $r_i,c_j$ respectively. We require $r_i\le d$, $c_j\le a$, with $r_i\equiv d$ and $c_j\equiv a$ modulo two. On each side counts should differ by at most two.

For both even use none. If just $d$ is odd give every old position one and distribute $a/2$ pairs cyclically among the new positions. If just $a$ is odd interchange the roles. If both are odd give each position on the larger side one, and each on the smaller side one plus a cyclic distribution of the remaining pairs. These counts respect the bounds since the average on either side is at most its upper bound and that bound has the prescribed parity. Match the two lists of occurrences arbitrarily.

Fix a partition padded with zeros to $q_1\ge\cdots\ge q_M$. Choose $|I_l|=|J_l|=q_l$ with old and new occurrences respectively

$$
(d-r_i)/2,\qquad(a-c_j)/2.
$$

Both lists sum to $D$ and differ internally by at most one. In each alphabet independently read $D$ letters in a repeated cyclic ordering, placing the higher-count letters first. Cut the string into lengths $q_l$. No segment repeats a letter because $q_l\le\min(a,d)$. This gives the required sets.

Form $G_q(A,B)$ as the product of the $L$ single determinants, the squares of all $[I_l,J_l]$, and $m-L-2M$ unmodified determinants. This uses $m$ determinants. Every old position is omitted $d$ times and every new position occurs $a$ times. Therefore

$$
\mathcal T_q(P)=\sum_{\sigma\in S_b}\sigma\big(P(A)G_q(A,B)\big)
$$

has separate degree $a$ and is a target highest polynomial of weight $\lambda$.

## Separation under one specialization

Suppose $\sum_q\mathcal T_q(P_q)=0$. Restrict every column of $B$ to $W$. Only permutations preserving the old and new sets separately survive. Put $Y=A^{-1}B$. Extracting $\det(A)^m$ cancels the old permutation sign of $P_q$. We get

$$
\sum_q P_q(A)\,F_q(Y)=0,
$$

where $F_q$ sums over independent row and column permutations of $Y$ the product of the indicated single entries and the squares of the indicated minors. Row and column reorderings inside a squared minor have no effect. In particular all terms are nonnegative on real matrices with positive entries.

Let $E$ be the $a$ by $h$ matrix of the last $h$ coordinate vectors. Specialize

$$
B=E U\,\operatorname{diag}(t^{e_1},\ldots,t^{e_h})V,
\quad e_i=(M+2)^{i-1},
$$

with $U$ real invertible of size $h$ and $V$ real of size $h$ by $d$. Choose real $A,U,V$ so that the first column of $A^{-1}EU$ and the first row of $V$ are positive. These are nonempty open conditions. Require also that every minor on the first $j$ columns of $A^{-1}EU$ using any $j$ rows, and every minor on the first $j$ rows of $V$ using any $j$ columns, is nonzero for $1\le j\le H$. These are dense open conditions because $A^{-1}EU$ ranges over all full column rank matrices. We can further require every nonzero polynomial $P_q$ in the relation to be nonzero at $A$, by real Zariski density.

By Cauchy–Binet each minor of size $j$ in $Y$ has initial power $t^{e_1+\cdots+e_j}$, from the unique least-weight intermediate subset. Every entry has positive leading coefficient. Thus the order of $F_q$ is exactly

$$
L e_1+2\sum_{i=1}^h e_i\,\#\{l:q_l\ge i\}.
$$

There is no cancellation since all leading products are positive. Subtract the fixed term and divide by two. The digits in base $M+2$ recover the conjugate partition. Consequently the least order among the nonzero summands of the relation occurs only once, which is impossible. This proves joint injectivity from $p$ copies of the source.

## An exponential comparison

For $n\ge1$ take $a=8n$, $b=12n$, $m=10n$ and let the bottom $4n$ parts equal $m$. Here $M=5n$, $H=4n$ and $D=16n^2$. Take $3n$ parts of size $4n$ and, for each $1\le j\le n$, a pair $2n+i_j,2n-i_j$ with $i_j$ chosen independently from $\{2j-1,2j\}$. Sort and discard zeros. The parts strictly below $2n$ recover the choices, with a missing last small part indicating zero. Hence $T\ge 2^n S$. For instance the shape $(10n+16n^2,(10n)^{8n-1})$ has a nonzero source vector given by the determinant power times the product of the $2n$th powers of all first-row entries.

When the bottom-row inequality fails, the same specialization may retain many different placements of the old positions. The separation argument does not control their joint cancellations.
