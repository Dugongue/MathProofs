# Exact residue fields and counts of multisections

Let $F=\mathbb Q(s)$. Consider the extension schemes of a fixed linear space on a smooth rational cubic over $\mathbb Q$. Suppose that each level $X_i$ for $1\le i\le n$ has a morphism to the parameter line, compatible on the flag schemes. Thus for a nested pair of extensions the parameters agree. We count integral horizontal curves on $X_i$ by the isomorphism class over $F$ of their function field. This is the count of closed points of that residue type on the generic fibre, by taking closures. The curves carry no markings or parametrizations.

## Classification through any finite bound

Fix $B\ge1$. At each level $i$ prescribe a finite multiset $\mathcal L_i$ of finite extensions of $F$ of degrees at most $B$, up to $F$-isomorphism. Allow the empty multiset. For each such field $E$ prescribe the following count at level $j$.

* If some $L\in\mathcal L_i$ for $i>j$ embeds over $F$ in $E$, the count is countably infinite.
* Otherwise the count is the multiplicity of $E$ in $\mathcal L_j$.

These counts are realized on one cubic with one mark. They hold simultaneously for **all** fields through degree $B$. The total spaces and local conclusions are as in [the multisection degree theorem](../MultisectionDegrees/README.md), including smooth geometrically integral total spaces with ample canonical bundle, index one on the generic fibres, points at every completion and lifts over the residue fields of every closed parameter.

The infinity rule is necessary even without these geometric and local conclusions. We do not assert every possible field profile is finitely generated.

## Why infinitely many are forced

Suppose a level $i$ extension has field of definition $L$ and let $E$ be a finite extension of $F$ admitting an embedding of $L$. Over $E$ its intermediate extensions of level $0<j<i$ form a Grassmannian $\operatorname{Gr}(j,i)$ embedded in the ambient Grassmannian of level $j$ by the inclusion of the quotient vector spaces modulo the original mark. Compatibility puts the entire subvariety over the generic parameter.

Infinitely many of its $E$-points have residue field exactly $E$ over $F$. To see this, take a finite Galois closure $M/F$ of $E/F$. On a standard affine cell of positive dimension $q=j(i-j)$ write the coordinates in an $F$-basis of $E$. Over $M$ these $q[E:F]$ scalar parameters are carried by an invertible linear change to independent coordinates on one cell for each embedding of $E$ in $M$, by separability. For each distinct pair of embeddings, equality of the two image planes cuts out a proper closed subset, since the cell maps are nonconstant with independent arguments and the ambient Grassmannian is separated. Avoid the finite union. The $F$-rational parameter tuples are dense even over $M$, so infinitely many choices remain. All conjugate planes are then distinct, proving the residue assertion. Each closed point accounts for only finitely many choices. Countability follows from countability of the fields.

## Realization

In §4 of [the multisection degree proof](../MultisectionDegrees/README.md) replace the variable blocks of level $i$ by the disjoint union of the normalizations of the parameter line in the fields of $\mathcal L_i$, using separate copies with separate projective coordinates for repetitions. These are projective finite covers with generic fibres $\operatorname{Spec} L$. They need not be geometrically connected. Keep the two common auxiliary blocks $W_{B+1}$ and $\mathbb P^1\times Z$ at the last level. Neither has a point on its generic fibre over any extension of degree at most $B$ by the norm transfer and the choice of primes there. Both remain available for the local and index assertions. The incidence construction applies to arbitrary projective inputs and gives the stated geometry.

Bounded-degree confinement sends every point under consideration to the distinguished auxiliary slice. There each geometric block of index $i$ has exactly the first $i$ columns zero and the other columns independent. Thus the reduced locus over that block at level $j\le i$ on this slice is
$$
 \operatorname{Spec}L\times_F \operatorname{Gr}(j,i).
$$
Indeed the zero columns give a constant coordinate kernel on the reduced block and the block coordinates are retained in the incidence. A point of residue type $E$ requires an embedding $L\hookrightarrow E$. When $i=j$ the Grassmannian is one point, so this copy contributes exactly one closed point with residue type $L$ and none with any other residue type. When $i>j$ the preceding argument gives infinitely many for each allowed $E$. The blocks are disjoint and no other points through the bound occur.

## Forgetting the fields

Consequently a list of arbitrary subsets $S_j\subseteq\{1,\dots,B\}$ occurs as the exact horizontal degrees through $B$ if and only if for positive integers $d,e$
$$
 d\in S_i,\quad j<i,\quad d\mid e,\quad e\le B
 \quad\Longrightarrow\quad e\in S_j .
$$
For necessity any finite extension $L/F$ admits extensions of every positive degree, by Eisenstein at a closed point of its normal projective curve. Apply the infinity rule. For sufficiency take at level $i$ one copy of $F(u)$ with $u^d=s$ for each $d\in S_i$. The field at degree $e$ defined by $v^e=s$ contains that at degree $d$ whenever $d\mid e$. Hence all required degrees occur with rational normalization. More precisely the number of integral horizontal curves of degree $e$ at level $j$ can be any prescribed positive finite integer for an allowed degree not forced from above, by repeating its block, and is necessarily infinite for a degree forced from above.

At a single level there is no closure restriction on the set of exact degrees. A single rational section can coexist with no other horizontal curve of any degree up to an arbitrarily chosen bound.
