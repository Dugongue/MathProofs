# Sharp degree cutoff and prime-power groups for Hawaiian recognition

## A sharp last-dimension argument

Let $X=L^+$ and $Y=M^+$ be connected compactifications as in [the Hawaiian recognition theorem and telescope construction](Proof.md), with both polyhedra of dimension at most $d$. Isomorphisms of the positive Hawaiian groups through degree $d$ suffice.

Write $C$ for the reduced mapping cylinder. Use the simultaneous filling construction for $X\subset C$. For a shrinking sequence of maps $(D^k,S^{k-1})\to(C,X)$ the boundary maps have shrinking fillings in $X$ using only injectivity in degree $k-1$ when $k\ge2$. Indeed each marked boundary can be transported to the common basepoint by shrinking paths in $X$, and the given disks kill the resulting Hawaiian class in $C$. Undoing the paths after applying injectivity gives the fillings. For $k=1$ use shrinking paths through the basepoint. Only the subsequent comparison of the chosen disks with the original disks uses surjectivity in degree $k$, to insert an inverse of the glued sphere class.

Construct the homotopy of $Y\hookrightarrow C$ into $X$ on successive simplices using the full comparison through dimension $d$. Its endpoint $g:Y\to X$ satisfies $fg\simeq1_Y$, and inside $C$ one has $gf\simeq1_X$. Regard the latter homotopy as a map on $(L\times I)^+$ relative to both ends and infinity. Deform the relative $d$-skeleton into $X$ as before. For each remaining $(d+1)$-simplex its bottom map and the side tracks in its prism form a $(d+1)$-disk with boundary in $X$. Fill those boundaries simultaneously in $X$ by the first part above. The top maps now piece together to give the desired homotopy $gf\simeq1_X$ in $X$. No homotopy comparing the final disks is needed. Local finiteness and the finite number of dimensions preserve continuity at infinity.

For sharpness collapse an $S^d$ attached at the initial vertex of a ray. For $1\le k<d$ the Hawaiian groups at infinity vanish since all but finitely many members of a shrinking family contract in the tail interval, and the rest contract by $\pi_k(S^d)=0$. The collapse fails on degree $d$ homology.

## Both reduced groups for arbitrary sets of odd prime powers

Let $S$ be any set of odd prime powers. In the telescope construction one can arrange in both parities $s=0,1$ that

$$
\widetilde K^s(X_S)\cong\bigoplus_{b\in S}(\mathbb Z/b)^{(\mathbb N)}
$$

with parentheses denoting a countable direct sum. In particular restricting $S$ to powers of one fixed odd prime still gives continuum many homotopy types.

Write $M_r(b)$ for the cofiber of degree $b=p^e$ on $S^r$. Use $q(b)=2(p-1)p^{e-1}$. [Adams, Theorem 1.7](https://doi.org/10.1016/0040-9383%2866%2990004-8) gives $M_{r+q(b)}(b)\to M_r(b)$ inducing an isomorphism on reduced complex $K$-theory in sufficiently large bottom dimensions, by suspending the odd-dimensional case. Both parities are covered by cofiber exactness. This remains an isomorphism after smashing with any finite based CW complex by induction over cells.

In the stable category let $M(b)$ be the cofiber of degree $b$ on the sphere spectrum. Then $\pi_0 M(b)=\mathbb Z/b$ and $\pi_1M(b)=0$ since $b$ is odd and the first stable stem has order two. Applying stable maps into $M(b)$ gives $[M(b),M(b)]=\mathbb Z/b$ additively, so $b$ times its identity vanishes. Smashing with $M(c)$ takes the cofiber of $c$ times this identity. For coprime $b,c$ the result is zero by Bézout. If $b\mid c$ the result splits as $M(b)\vee\Sigma M(b)$ with first inclusion by the bottom sphere of $M(c)$.

For $a$ a sufficiently large multiple of $q(b)$ and $r=a+q(b)$ use
$$
M_r(b)\times M_r(b)\to M_r(b)\wedge M_r(b)\to M_{2r}(b)\to M_a(b).
$$
The middle arrow realizes the stable retraction just proved, after enough suspensions to realize the map and identity composite up to homotopy. The last arrow is an Adams iterate. The first kills both factor inclusions, hence all positive homotopy groups. The composite induces a split injection on reduced $K$-theory even after smashing with any finite complex. The smash quotient splits stably by the usual suspension splitting of a product, and the middle arrow has a homotopy section. Replacing one factor at a time in the stable product splitting shows the same split injectivity for products of such composites.

Enumerate all odd prime powers $b_j$, choose $a_j>j+2$ sufficiently large multiples of $q_j=q(b_j)$, and take at stage $i$ the product of $2^{i-j}$ copies of $M_{a_j+(i-j)q_j}(b_j)$ for each $j\le i$ with $b_j\in S$. Pair the factors of each old type as above, projecting away any new type. The connectivity bounds and the simultaneous annihilation of homotopy groups persist, so the same compactified telescope argument gives weak contractibility and vanishing of the infinite-dimensional Hawaiian group at infinity.

At each stage the stable product splitting and the two smash calculations show that only cyclic elementary divisors selected from $S$ occur in either parity. Every two-element subset of identical factors of order $b_j$ supplies one copy of $\mathbb Z/b_j$ in each parity. The multiplicities thus tend to infinity. The reduced groups of the compactification are the degree-shifted direct limits by the finite telescope cofiber sequences and continuity. Each limit is the direct sum of the initial group and successive complements because the injections split. Uniqueness of finite elementary divisors gives the stated formula. For either group $G$, the quotient $(p^{e-1}G)[p]/(p^eG)[p]$ is nonzero exactly when $p^e\in S$, with brackets denoting elements killed by $p$. This recovers $S$ without using a uniqueness theorem for decompositions of infinite groups.
