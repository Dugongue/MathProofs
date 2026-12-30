# Independent spectra of primitive multisections with local points and index one

Let $\ell_n$ enumerate the positive rational primes, $L_n=\mathbb Q(\sqrt{\ell_n})$, and $F_n=L_n(t)$. A closed point over a field $F$ is **primitive** if its residue field has no strictly intermediate field over $F$. For an integral multisection use this condition at the generic point.

**Theorem.** Fix $B\ge 2$. For each $2\le m\le B$ prescribe an arbitrary computably enumerable set $S_m$ of indices. There is a smooth geometrically integral projective variety $X/\mathbb Q$ with a flat surjection to $\mathbb P^1_t$, with smooth geometrically integral generic fibre $V$ over $\mathbb Q(t)$. Both $X$ and $V$ have ample canonical bundle. The dimension can be arbitrarily large.

* $V_{F_n}$ has no rational point. It has a primitive closed point of degree $m$ if and only if $n\in S_m$, simultaneously for all these $m$. Equivalently this prescribes primitive integral multisections over $L_n$ by taking closures.
* If only degrees $B/2<m\le B$ are activated, meaning all smaller sets are empty, the same equivalence holds for ordinary closed points in degrees $2,\dots,B$. In this case it also holds for existence of a point over some extension of the specified degree.
* Over every number field $L$ the variety $V_{L(t)}$ has index one, has points over all completions at nontrivial absolute values and over every $L_v(t)$, and every closed fibre of the model over $L$ has a point over its residue field.

In particular the least degree of a multisection can distinguish any computably enumerable set from its complement by taking the values $B$ and greater than $B$, despite all the local tests and index one. The other primitive tests can encode independent sets in the same variety. Conversely all the indicated existence predicates are computably enumerable. One can enumerate finite extensions by irreducible monic polynomials, search coordinates and verify that they generate the residue field. Intermediates are decidable by the finite subgroup lattice in a normal closure, using standard effective polynomial factorization over number fields and their finite extensions of rational function fields.

The inputs are [Li's Theorem 1.2 and Corollary 6.1](https://hexagonmath.org/pdf/2612.12118v1), used as preprint results, and the low-degree rigidity argument used for [sparse matroids](../ArithmeticRankAndLocalDimension/Fields38.md). We give the geometric construction explicitly. It separates the degree of the field recording an index from the degree of the multisection. This distinction is important since merely obtaining a point after a degree-$m$ extension need not give a primitive point or even a point of degree $m$.

## 1. Keeping the tests independent

Write $F=\mathbb Q(t)$. Set $M_2=\mathbb Q(i)$. For $3\le m\le B$ choose a degree-$m$ field $M_m$ with normal closure group $\mathfrak S_m$ in its natural permutation action (here the symmetric group). Such fields exist by Hilbert irreducibility applied to the generic monic polynomial. For every $n$, the field $L_n M_m$ has degree $m$ over $L_n$ and this extension is primitive. Indeed the group after adjoining $L_n$ is the symmetric or alternating group, both primitive for $m\ge3$, including cyclic prime degree for the alternating group on three letters. The quadratic case is immediate. Moreover
$$
           L_j\hookrightarrow L_n M_m \quad\Longleftrightarrow\quad j=n .
$$
For $m>2$ another quadratic field would give a forbidden intermediate extension of relative degree two. For $m=2$ the other quadratic subfields are imaginary.

For each $m$ take a smooth projective variety $Y_m/F$ from Li Corollary 6.1 with degree bound $2B$, using the upward closure of $\{L_j:j\in S_m\}$ among number fields of degree at most $2B$. This closure is computably enumerable by enumerating presentations and checking embeddings. Thus
$$
             Y_m((L_n M_m)(t))\ne\varnothing
                         \quad\Longleftrightarrow\quad n\in S_m.
$$
Use a projective model over $\mathbb P^1$ of $Y_m\times_F M_m(t)$, regarded as an $F$-scheme. Such a model is obtained by projective closure.

Over $F_n$ a point of the generic fibre of this model with residue field $E$ requires an embedding of $(L_nM_m)(t)$ over $F_n$ into $E$. Indeed the constant extension still has degree $m$ and is primitive by the same Galois correspondence, unchanged on adjoining $t$. For a primitive point of degree greater than one the embedding must be onto. Conversely a point over $(L_nM_m)(t)$ on the $Y_m$ factor gives a point whose residue field is exactly that field by the constant factor. For ordinary degree $d\le B$ the embedding forces $m\mid d$, hence $m=d$ whenever $m>B/2$. For the ordinary-degree assertion omit all models whose indices are in the prescribed empty lower half. The omission need only be made for this assertion.

## 2. Additional components

We construct auxiliary projective schemes over the line that introduce no points over extensions of $F$ of degree at most $2B$.

Choose distinct odd primes $p,q>2B$. Take a Galois extension with group $(\mathbb Z/p)^2$ and another with group $(\mathbb Z/q)^2$, with disjoint finite ramification. For each prime use the compositum of cyclic subfields of the given degree in two cyclotomic fields of distinct prime conductors congruent to one modulo that prime, with all four conductors distinct. Use as constant components the parameter line over every subfield of degree $p$ in the first extension and every subfield of degree $q$ in the second. They give zero-cycles of coprime degrees on the generic fibre. At each place $v$ of $\mathbb Q$ at least one extension has cyclic decomposition group, which lies in a subgroup of index $p$ or $q$ respectively. Thus some component admits a point over $\mathbb Q_v(t)$ and over any completion of $F$ nontrivial on $\mathbb Q$.

For horizontal places and closed parameters, take a central division algebra $A/\mathbb Q$ of degree $p$ with invariants $1/p,-1/p$ at two finite places and zero elsewhere, by the Brauer–Hasse–Noether theorem. Take projective closures over the line of two affine equations with separate components
$$
        \operatorname{Nrd}_A(x)=t,\qquad
        \operatorname{Nrd}_A(x)=(t-1)/(t+1).
$$

Use homogeneous coordinates $[x:u]$, multiplying the right side by $u^p$. Over an extension $E/F$ of degree at most $2B$ the algebra stays division, since it is division over $F$ by specialization or Laurent series, and degree prime to $p$ does not split it. Thus no projective boundary point has $u=0$. If the norm equation held, use the order at zero in the corresponding parameter $z=t$ or $(t-1)/(t+1)$. For a place above this order the residue degree and ramification index are at most $[E:F]<p$. The residual algebra remains division. Taking out the minimum coordinate valuation therefore shows that the valuation of the reduced norm is divisible by $p$, whereas the valuation of $z$ is the ramification index. This excludes all such points.

At every closed parameter at least one right side is finite and nonzero. It is a norm over the number-field residue field by the Hasse–Schilling–Maass theorem, since the algebra is split at real places. The norm equation is smooth there by homogeneity and characteristic zero. Thus points also lift over horizontal completions by Hensel's lemma. These and the nontrivial restrictions to constants cover all nontrivial absolute values. Passing to $L(t)$ preserves the local conclusions by extension of completions, since restriction through a finite extension stays nontrivial. The coprime zero-cycles also persist.

## 3. Replacing the union by one smooth model

Let $W$ be the disjoint union of all chosen models, embedded over the line in $Z=\mathbb P^1\times\mathbb P^N$. Choose $r$ sections of a common sufficiently positive $\mathcal O_Z(a,b)$ cutting out $W$ scheme-theoretically, by global generation of its twisted ideal. Take $b>N+1$, $a>2$, and pad by zero sections so $r>N+1$.

Choose a smooth projective curve $H/\mathbb Q$ of geometric gonality greater than $4B$ with a rational point $o$, for example a Fermat curve of degree above $4B+2$ by the plane curve gonality theorem. Only finitely many closed points have degree at most $2B$ by the symmetric-power argument of Frey and Faltings recalled in [§1 here](../ArithmeticRankAndLocalDimension/Fields38.md).
 In fact all points over extensions of $F$ of degree at most $2B$ lie on this finite reduced subscheme $T$. The sum of conjugates of such a point is an $F$-point of a symmetric power of degree at most $2B$, and its Abel image is constant since there are no nonconstant maps from the projective line to an abelian variety. Its effective representative is unique by gonality, hence constant as well, proving the assertion.

Take $P=H^h$ with $h-r+1>\dim Z$ and $h+1+N-r\ge 3$. On $P\times Z$ choose $r$ sections of the external product of a sufficiently ample line bundle on $P$ with $\mathcal O_Z(a,b)$. Prescribe their values over $T^h$ as follows, using a trivialization there. At $o^h$ prescribe the equations of $W$, and over every other point prescribe sections with no common zero on $Z$, possible since $r>\dim Z$. The common zero scheme $X$ therefore has precisely the points of $W$ over every extension of $F$ of degree at most $2B$, via the distinguished embedding, with the maps to the line respected.

For general choices $X$ is smooth of codimension $r$. Off the prescribed slices the varying sections span the fibres by global generation of the twisted ideal of $T^h$ and of $\mathcal O_Z(a,b)$. The universal zero locus there is smooth of expected codimension by variation of the sections independently, so generic smoothness applies. Over $o^h$ the derivatives in $P$ can be prescribed freely at any one geometric point of $Z$, by interpolation of first jets on the finite scheme and global generation on $Z$. Rank loss in the $r$ by $h$ matrix costs $h-r+1>\dim Z$, so a general choice has no such loss anywhere. The choices are possible over $\mathbb Q$ by density. The projection is surjective by the constant components.

Both the total space and generic fibre are geometrically connected as positive-dimensional complete intersections of ample divisors in smooth geometrically integral projective varieties. For instance, the Koszul resolution and Kodaira vanishing by duality give only constant global functions over the geometric field, since the negative terms have cohomology only in top degree and the codimension is smaller than ambient dimension. The total space is smooth, hence geometrically integral, and the generic fibre is smooth by characteristic zero and geometrically integral by connectedness. Flatness follows from dominance and integrality over a smooth curve. Adjunction gives ample canonical bundles on both spaces.

All auxiliary witnesses still lie on $X$ by the embedding of $W$. For a closed point over $F_n$ of degree at most $B$, its residue field has degree at most $2B$ over $F$, so it must come from $W$. The identification is a closed immersion and preserves residue fields. This proves all assertions. For the least-degree dichotomy use only the top mask. Existence over a specified extension degree in the upper-half case gives a closed point of degree dividing that degree, which must already equal it by the lower bound.
