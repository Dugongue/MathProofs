# Which integer observations can one cost matrix support?

Fix $k\ge1$, put $n=k+2$, and mark $m+1$ identity blocks $I_n$ in a finite zero-one matrix $C$. Require the blocks to have disjoint row sets and disjoint column sets. The first block is indexed by zero. On the product of the row and column simplices let

$$
Y_t=\{(p,q):p^\top Cq\le t\}.
$$

For each marked block take the sphere $D_j$ of pairs supported there with disjoint supports. These are copies of $S^k$ by the difference-vector identification in [Marked.md](Marked.md). The observed set is

$$
E_t(C)=\{(\deg(r|_{D_1}),\ldots,\deg(r|_{D_m})):\ r:Y_t\to D_0\text{ is a retraction}\}.
$$

The target mark fixes one degree exactly. This normalization matters.

## Classification

For any fixed $0\le t<1/n$, as $C$ varies the possible sets are precisely the following.

| Sphere dimension | Possible sets in $\mathbb Z^m$ |
|---|---|
| Even | Every computably enumerable set |
| $1,3,7$ | The empty set and all affine lattices |
| Other odd dimensions | The empty set and all sets $a+\{v\in L:v\bmod 2L\in R\}$, with $L\le\mathbb Z^m$ a subgroup, $a\in\mathbb Z^m$, and $R\subseteq L/2L$ arbitrary |

In each realization the **same matrix** works at every $0\le t<1/n$. For $t\ge1/n$ all spectra are empty by contraction of the target mark. In each odd dimension the complete finite description of the spectrum is effectively recoverable from $C$ and a rational threshold.

### Why the comparison retains degrees

Orient $D_j$ by identifying it with the boundary $A_j$ of the marked row simplex up to homotopy via row projection. This projection is a homotopy equivalence, as in [Marked.md](Marked.md). The block order fixes the orientation of $A_j$.

For any $C$ we have the comparison from [Games.md](Games.md) between $Y_t$, its row image $U_t$ and the largest union $|K_t|$ of row simplex faces contained in $U_t$. Each $A_j$ lies in $|K_t|$ because a row law missing a marked letter can choose the corresponding column of its own block at zero cost. The comparisons restrict to the marked equivalences and commute with all the inclusions of marks. Precomposition with a homotopy equivalence bijects homotopy classes of maps to $S^k$. Thus the simultaneous degree vectors of maps to $S^k$ agree on all three spaces.

A map of degree one on the target mark can be made the identity there, after identifying the target with that mark. Indeed self-maps of a sphere are classified by degree and homotopy extension applies to all these closed semialgebraic pairs. The other degrees are unchanged. It follows that $E_t(C)$ is exactly the degree-one slice of the joint degree vectors for $|K_t|$.

Conversely, every finite complex with disjoint marked copies of $\partial\Delta^{n-1}$ admits a simultaneous realization. Subdivide relative to the union of the marks as in [Marked.md](Marked.md). A nonface containing vertices from distinct marks already contains a nonface pair. The remaining nonfaces contain a nonface pair or an entire set of $n$ vertices of one mark. Use columns for maximal faces and all marked facets, setting entries to one for nonincidence. Uniform mass on a nonface of size at most $n$ forces every column to cost at least $1/n$. Therefore at every level below that threshold and at least zero, the row complex is precisely the relative subdivision. This proves the claimed simultaneous transfer in both directions.

### A common realization of equations

Start with finitely many disjoint copies of $\partial\Delta^{k+1}$ and join selected basepoints by a tree. Collapsing the tree identifies this space up to homotopy with a wedge of $k$-spheres. Write $x_i$ for the degree on sphere $i$ and reserve $x_0=1$. Arbitrary initial degrees are possible by based maps constant along the tree. The following additions impose equations.

* An integral linear equation $\sum_i c_i x_i=0$ is imposed by attaching a $(k+1)$-cell along the sum of inclusions with these coefficients. For circles use the corresponding word of loops. The image is null precisely when its degree is zero.
* For $k\ge2$, attach a $2k$-cell along $\sum_{ij} c_{ij}[\iota_i,\iota_j]$ in the wedge, transferring the attaching map back across the tree collapse. Naturality and bilinearity of Whitehead products give the exact obstruction
  $$
  \left(\sum_{ij} c_{ij}x_i x_j\right)[\iota,\iota]\in\pi_{2k-1}(S^k).
  $$
  Here $\iota$ is the identity of the target sphere.

All attachments are made to the same initial space, so the conditions are jointly sufficient. One can stay with finite simplicial complexes throughout. Replace each attaching map by a simplicial approximation from a subdivision of its domain. For each simplex $\sigma$ of this new domain adjoin the join of $\sigma$ with its image simplex in the initial complex, using fresh domain vertices. Then cone off the domain. The joins give a homotopy between the domain inclusion and the attaching map, so extendability forces nullity of the composed map. In the other direction the joins admit a map to the initial complex extending the attaching map and fixing that complex, and the nullhomotopy fills the cone. Use distinct domain and cone vertices for different equations. This leaves all marked spheres as specified.

The Whitehead square has infinite order for even $k$, as used in [Čadek, Krčál, Matoušek, Vokřínek and Wagner](https://arxiv.org/pdf/1302.2370#page=6). For odd $k$ it vanishes in dimensions $1,3,7$ and has order two in all other odd dimensions, by the classical Hopf invariant one theorem and Whitehead product identities, summarized in [Ravenel's account](https://www.sas.rochester.edu/mth/sites/doug-ravenel/mybooks/esht-new.pdf#page=24).

### Even dimensions

By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.cs.cmu.edu/~cdm/resources/Davis1973-Hilbert-10.pdf#page=32), any computably enumerable subset of $\mathbb Z^m$ has a polynomial equation with existential integer witnesses. One can pass from natural to integral variables by encoding each input as a difference of naturals and imposing nonnegativity by sums of four squares. Expand arithmetic expressions into linear equations and multiplication equations $uv=x_0w$, with constants represented by multiples of $x_0$. The common realization gives precisely the required output set, using unobserved spheres for existential witnesses.

Conversely the row complex is finite. For any fixed finite complex enumerate simplicial maps of increasingly fine barycentric subdivisions into the target sphere and record their degrees on the marks. Simplicial approximation captures every homotopy class, and degrees are read on integral homology. Keeping only first degree one proves enumerability. For rational thresholds the row complex itself is effectively specified by finitely many rational linear feasibility tests from [Games.md](Games.md).

In particular there is one fixed matrix with a target, a code mark and an output mark for which fixing the degree of the code mark to $e$ produces the $e$-th computably enumerable subset of the integers. Apply the realization to a universal computably enumerable relation of two variables.

### Odd dimensions

For any finite complex $P$ with these marks let $S\subseteq\mathbb Z^{m+1}$ be its joint degree vectors before setting $x_0=1$. It contains zero and is closed under negation by postcomposition. In dimensions $1,3,7$ sphere multiplication adds degree vectors, so $S$ is a subgroup. The slice is empty or an affine lattice. Every affine lattice is realized by the linear equations expressing $x=a x_0+\sum_j v_j u_j$ for generators $v_j$ of its direction lattice. The equation $x_0=0$ realizes the empty slice.

In other odd dimensions the map on $S^k\vee S^k$ with degrees one and two extends to a map $\mu:S^k\times S^k\to S^k$. The only additional cell is attached by the cross Whitehead product, and the obstruction is $2[\iota,\iota]=0$. On cohomology this map adds the first input and twice the second. Consequently

$$
S+2\langle S\rangle=S,
$$

where the brackets denote the subgroup generated by $S$. For a nonempty slice choose $(1,a)\in S$ and set $L=\{v:(0,v)\in\langle S\rangle\}$. The slice lies in $a+L$ and is invariant under translations by $2L$, as asserted.

Conversely choose a basis $v_j$ of $L$ and use the linear equations $x=a x_0+\sum_j v_j u_j$. The residues of the $u_j$ modulo two determine the class in $L/2L$. Any prescribed finite Boolean condition on these bits can be written using addition, multiplication and the constant one over the two-element field. For example a single bit pattern is selected by the product of $u_j$ for required ones and $1+u_j$ for required zeros. Add the indicators of the allowed patterns. Introduce one integer variable per gate, replacing constants by $x_0$ and homogenizing every linear term to degree two with $x_0$. Attach the quadratic cells for these gate equations and the final acceptance condition. Since the Whitehead square has order exactly two, these equations impose precisely the residue condition. Every satisfying bit assignment extends to integer choices of gate variables by using zero and one. This proves sufficiency.

### Recovering the full odd-dimensional spectrum

For a rational threshold work on the finite complex $P=|K_t|$. Membership in $S$ is decidable by prescribing simplicial maps on the marks of the given degrees and using [Vokřínek's extension theorem for odd spheres](https://arxiv.org/abs/1401.3758). For $k=1$ use integral first cohomology directly.

The lattice $J$ obtained by restricting $H^k(P;\mathbb Z)$ to the marks contains $S$ and can be found by integer linear algebra. Every element of $J$ has a positive multiple in $S$. To see this for odd $k\ge3$, represent a cellular cocycle by a map constant on the $(k-1)$-skeleton and of the specified degrees on the $k$-cells. The cocycle equations extend it across the next skeleton. In higher dimensions the relevant homotopy groups of the sphere are finite by [Serre finiteness](https://drewkh.folk.ntnu.no/MA3408/serres-finiteness-theorem.html). At any such step postcompose by a sufficiently divisible even degree to annihilate the finitely many obstructions.

For the last assertion, denote a based map of degree $a$ by $d_a$. The operation $\mu$ above exists also when the square vanishes. The map $\mu(d_a,\mathrm{id})$ on a single sphere has degree $a+2$. On every higher homotopy group the induced map is $(d_a)_*+(d_2)_*$ by the direct product decomposition. Thus $(d_{2b})_*=b(d_2)_*$ for positive integers $b$. Taking $b$ a common exponent kills the obstructions. There are only finitely many skeletons.

Now enumerate vectors of $S$ until their rational span has rank equal to that of $J$. They generate a finite-index subgroup $J'\le J$. Membership is constant on cosets of $2J'$ in $J$ by the addition rule. Test one representative per coset. This gives all of $S$, hence also the subgroup $\langle S\rangle$ and the complete description of the degree-one slice by integer linear algebra. No complexity bound for this procedure is claimed.
