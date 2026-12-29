# Triangle parity and canonical cosets for binary pair strings

Let $A$ be a binary labeling of the unordered pairs of a nonempty $k$-element set $I$. Equivalently, $A$ is a simple graph with symmetric adjacency matrix and zero diagonal. All linear algebra below is over $\mathbb F_2$. We study the action on pairs induced by permutations of $I$.

Triangle parity gives a ternary relation. Its natural coordinates give a **single proper coset of labelings** when the coordinates fill their ambient space with uniform multiplicity and the dimension is at least four. Two further results give polynomial-time canonical forms for the original graph. One covers quadratic majority functions on the coordinate space, with no restriction on their polar forms. The other allows sparse exceptions to a constant multiplicity pattern. A reduction at the end explains the outstanding general case.

## 1. Coordinates from triangle parity

For distinct letters put

$$
T(i,j,h)=A_{ij}+A_{jh}+A_{hi}.
$$

Extend $T$ by zero on repetitions. Switching replaces $A_{ij}$ by $A_{ij}+b_i+b_j$. This leaves $T$ unchanged. Conversely, if $A$ and $A'$ have the same $T$, fix $o\in I$ and set $b_i=A_{io}+A'_{io}$. The identities on triples containing $o$ give $A'_{ij}=A_{ij}+b_i+b_j$. Thus $T$ classifies switching on a fixed labeled set.

Write

$$
E=\left\{x\in\mathbb F_2^I \mid \sum_i x_i=0\right\},\qquad
R=\operatorname{rad}(A|_{E\times E}),\qquad V=E/R.
$$

The induced form $\omega$ on $V$ is alternating and nondegenerate. Let $r=\dim V$ and $N=2^r$. For a temporary origin $o$, put $p_i=[e_i+e_o]$ and $u_i=A_{io}$. The differences $p_i+p_j$ span $V$. Expanding the matrix products gives

$$
T(i,j,h)=\omega(p_i+p_h,p_j+p_h),\qquad
A_{ij}=\omega(p_i,p_j)+u_i+u_j. \tag{1}
$$

The form on $E$ itself is independent of switching, since the added matrix is $b\mathbf1^t+\mathbf1 b^t$.

**Coordinate lemma.** For two such representations a bijection $\sigma$ preserves $T$ exactly when

$$
p'_{\sigma(i)}=Lp_i+a
$$

for a symplectic isomorphism $L$ and a translation $a$. It preserves $A$ exactly when in addition there is a constant $c$ with

$$
u'_{\sigma(i)}=u_i+\omega'(Lp_i,a)+c. \tag{2}
$$

Indeed, for fixed $o$ the Gram matrices of the spanning lists $p_i+p_o$ and $p'_{\sigma(i)}+p'_{\sigma(o)}$ agree when the triple parities match. The kernel of each Gram matrix is precisely the space of linear dependencies, by spanning and nondegeneracy. The correspondence therefore extends to a unique linear isometry on differences. The image of $p_o$ determines $a$. Substitution into (1) gives (2), since a vector of bits with all pairwise sums zero is constant. The same substitutions prove sufficiency. In particular one may freely change coordinates by (2) while retaining the graph.

## 2. One proper coset

A set $C(A)$ of bijections from $I$ to a fixed ordered target is covariant if $C(A^\sigma)=C(A)\circ\sigma^{-1}$ for input relabelings $\sigma$. A single coset has the form $H\circ g$ for one labeling $g$ and one target group $H$. It suffices to return $g$ and generators of $H$.

**Theorem 1.** Suppose each point of $V$ occurs as a $p_i$ exactly $d>0$ times and $r\ge4$. One can produce in deterministic polynomial time a single covariant proper coset for the pair string, using only $T$. Its target group is

$$
H=(S_d)^N\rtimes\operatorname{ASp}(V,\omega).
$$

**Proof.** Identify $V$ with the standard symplectic space of dimension $r$ by successively splitting off paired basis vectors. Label each letter by its coordinate and a distinct slot in $[d]$ at that coordinate. The coordinate lemma gives exactly the displayed group for the possible changes of labeling preserving $T$. The target triple relation is fixed independently of the input choices. It is nonconstant, since from the origin there are two distinct nonzero vectors pairing to zero and also two pairing to one. The alternating group on $k\ge16$ letters is transitive on ordered triples of distinct letters, so $H$ does not even contain it.

For generators use within-fiber transpositions, translations by basis vectors and all linear transvections $x\mapsto x+\omega(x,v)v$. To see generation of the symplectic group, two vectors pairing to one are interchanged by the transvection in their sum. Distinct nonzero vectors pairing to zero can be joined via a vector pairing to one with both, by nondegeneracy. After fixing a first vector $e$, any two partners $f,g$ pairing to one with $e$ can be matched by a transvection in $f+g$ if they pair to one. Otherwise pass via $f+e$ if $f\ne g$. The required directions are orthogonal to $e$. Induction on the orthogonal complement of the matched pair completes the proof. There are only $N\le k$ possible directions. The hypothesis is testable before enumerating the ambient space, by comparing the number of distinct coordinates to $2^r$ and checking multiplicities. $\square$

For an alternating input group, fix the orders used to identify source and target with $[k]$. If $H$ has an odd element, keep just the even labelings in the coset. One odd generator adjusts the representative, and the even subgroup has generators from the two parity classes by the index-two Schreier construction. If $H$ is entirely even, compose the whole coset on the target with a fixed transposition when the representative is odd. This parity choice is invariant under even input relabelings. Either operation gives one proper covariant coset for $A_k$.

Some cases need less structure. Unequal positive fiber sizes give a nonconstant unary color by fiber size. Equal sizes $d>1$ with at least two occupied points give a proper coset by labeling equal-coordinate blocks consecutively in arbitrary block order. The target group permutes the blocks and their slots. These conclusions hold for incomplete support too. For constant $T$ the graph is a cut or the complement of a cut, by the switching observation.

### A second coset criterion at high rank

There is also a criterion with no support assumption. Let $k\ge5$ and let $W$ be either the radical $R$ above or its ordinary dot-product orthogonal complement in $\mathbb F_2^I$. Suppose

$$
\dim W\le C\sqrt{\log_2 k},\qquad
W\not\subseteq\langle\mathbf 1\rangle,\qquad E\not\subseteq W
$$

for a fixed constant $C$. A single proper covariant coset can again be found in polynomial time. In particular this can apply when the form on $E$ has rank close to $k-1$.

Both spaces are determined by triangle parity. Take a matrix with an ordered basis of $W$ as its rows. For every change of row basis, sort the columns lexicographically. Choose the least resulting matrix. All permutations taking $W$ to its canonical row space are obtained by the minimizing trials with arbitrary reorderings inside equal columns. Indeed a permutation carrying the space to that target carries some basis to the displayed ordered basis. There are at most $2^{(\dim W)^2}$ trials. From one minimizing permutation per trial, take their ratios to a fixed representative together with equal-column transpositions on the target. These generate the full target stabilizer, so the output is a single coset.

If $W$ were invariant under $A_k$, choose a nonconstant vector in $W$ and a triple on which it takes both values. Adding its image under a 3-cycle gives a weight-two vector in $W$. Its alternating orbit spans $E$, a contradiction. Thus the target group misses part of $A_k$. The parity adjustment above applies unchanged.

These results restrict the next group without branching. They make no assertion about the cost of solving an arbitrary remaining problem under that group. In particular a proper subgroup need not give a strict decrease of the logarithm of the current orbit size.

## 3. Canonization for quadratic majority

At each point $v$ record the two counts $c_0(v),c_1(v)$ of letters with the respective bits $u_i$. Suppose the unordered pair of counts is the same $\{h,l\}$ everywhere on $V$, with $h\ge l\ge0$ and $h>0$. If $h=l$ the table is already fixed. Otherwise write $f(v)$ for the bit with count $h$.

**Theorem 2.** If $h=l$, or if $h>l$ and $f$ has degree at most two as a Boolean function, the original graph admits a deterministic polynomial-time canonical form. The degree condition is independent of all choices of coordinates.

**Proof.** A standardized count table and form determine an adjacency matrix by ordering letters by coordinate, bit and slot and using (1). For $h>l$, equation (2) gives the entire action on the majority function,

$$
f'(Lv+a)=f(v)+\omega'(Lv,a)+c.
$$

This preserves the degree bound in both directions. Put $q=f+f(0)$ and $B_q(x,y)=q(x+y)+q(x)+q(y)$. Degree at most two is equivalent to bilinearity of $B_q$, as follows by expanding on a basis. Define $P$ by

$$
\omega(Px,y)=B_q(x,y)+\omega(x,y).
$$

This operator is self-adjoint and satisfies $\omega(Px,x)=0$. Under linear symplectic changes it transforms by conjugacy. Under a translation by $a$ the normalized function $q$ changes by exactly $\omega(Pa,\cdot)$, since translating its argument adds the polar term and (2) adds $\omega(a,\cdot)$ after removal of the constant.

Let $K=\ker P$. Once $P$ is matched, two normalized functions have the same polar and differ by a linear functional. The functionals obtainable by translation are exactly those vanishing on $K$, since $\operatorname{im}P=K^\perp$. Consequently it suffices to classify the self-adjoint operator $P$ up to symplectic conjugacy and the restriction $q|_K$ under isometries commuting with $P$. We do this explicitly.

### Paired cyclic blocks

Distinct primary components for $P$ are orthogonal by Bézout's identity and self-adjointness. Each is nondegenerate. Every cyclic subspace is totally isotropic. Indeed, in $\omega(x,P^j x)$ transfer half the powers to the left. For even $j$ use alternation of $\omega$ and for odd $j$ use $\omega(Py,y)=0$.

In a nonzero $p$-primary component let $g=p^e$ be its minimal polynomial and $b=\deg g$. Choose $x$ with annihilator $g$. There is a vector $y$ in this component such that

$$
\omega(s(P)x,y)=[t^{b-1}]s(t)\qquad(\deg s<b),
$$

by nondegeneracy. Thus the cross-pairing on the two cyclic lists is

$$
(s,z)\longmapsto [t^{b-1}]\left(sz\bmod g\right).
$$

It is perfect, since a nonzero $s$ of degree below $b$ pairs to one with $t^{b-1-\deg s}$. The two cyclic subspaces are therefore disjoint, each of dimension $b$, with nondegenerate direct sum. Split off the sum and repeat on its $P$-stable orthogonal complement. This gives paired copies of $\mathbb F_2[t]/(p^e)$ with $P$ acting as multiplication by $t$. Their numbers are intrinsic, because a block pair contributes $2\deg(p)\min(a,e)$ to $\dim\ker p(P)^a$. Successive differences recover the multiplicities. Order the blocks by a fixed order on polynomials and lengths.

### The restriction on the kernel

Only the $t$-primary component contributes to $K$. Collect its blocks of length $i$ as

$$
M_i=(\mathbb F_2[t]/t^i)^{2m_i},\qquad
\omega(x,y)=[t^{i-1}]\langle x,y\rangle_i,
$$

where the brackets are the standard alternating pairing of the module coordinates. Identify $U_i=t^{i-1}M_i$ with the space of its leading coefficients. Then

$$
K=\bigoplus_i U_i,\qquad K\cap\operatorname{im}P^{j-1}=\bigoplus_{i\ge j}U_i,\qquad
R_K=\operatorname{rad}(\omega|_K)=\bigoplus_{i\ge2}U_i.
$$

The polar of $q|_K$ is $\omega|_K$. Thus $q|_K$ consists of a nonsingular quadratic refinement on $U_1$ and a linear functional on $R_K$.

Each constant symplectic matrix on the coordinates of $M_i$ commutes with $P$ and acts in the same way on $U_i$. We also need maps between lengths. For $i<j$ and constant vectors $u,v$ of the two respective blocks, define on $M_i\oplus M_j$

$$
D(x,y)=\left(u\langle y,v\rangle_j\bmod t^i,\quad
t^{j-i}v\langle x,u\rangle_i\bmod t^j\right).
$$

The second term is independent of the lift modulo $t^i$. The map commutes with $P$ and is self-adjoint, since extracting coefficient $j-1$ after multiplying by $t^{j-i}$ extracts coefficient $i-1$. Alternation gives $D^2=0$. Hence $1+D$ is symplectic. On the kernel it adds $\langle z_i,u\rangle_i v$ to the coefficient $z_j$ of a vector, leaving every other coefficient fixed.

If $q|_{R_K}\ne0$, take the largest $j\ge2$ with nonzero restriction to $U_j$. This is intrinsic by the displayed flag. Make that nonzero covector the first coordinate functional by a constant symplectic matrix, using transitivity on nonzero vectors and duality. Choose $v$ on which the covector is one. The maps $1+D$ then add arbitrary linear functionals on shorter lengths to the restriction of $q$. They remove the shorter linear parts and turn the refinement on $U_1$ into the standard sum of paired coordinate products, because two refinements of the same form differ linearly. Thus $j$ completely specifies this case.

If $q|_{R_K}=0$, the refinement descends to $K/R_K$. Split off a hyperbolic plane whenever there is a nonzero vector $e$ of value zero. Take a partner pairing to one and add $e$ to the partner if necessary to give it value zero. In dimension at least four there is always such an $e$, since otherwise two orthogonal independent nonzero vectors of value one have sum of value zero. The remainder has dimension zero or is an anisotropic plane. These possibilities are distinguished by the sign of the sum of $(-1)^q$ on the quotient, because the sum multiplies on orthogonal sums and equals $2$ on a hyperbolic plane and $-2$ on an anisotropic plane. This gives a unique type and a fixed representative, realizable on $U_1$ by a constant symplectic matrix.

### Returning to the graph

In the ordered block model extend the standardized restriction to a quadratic function with polar $\omega(P\cdot,\cdot)+\omega$. For instance, take a fixed basis extending the displayed basis of $K$, prescribe value zero on the additional basis vectors, and extend by the polar identity. The translation argument proves that this extension lies in the required orbit after a possible global bit toggle. Use it as the majority bit with counts $h,l$ and apply (1). All isomorphic inputs give the same graph, and the output is isomorphic to the input.

Here $2^r\le k$. Even enumerating all vectors for the basis choices or all monic polynomials through degree $r$ for the primary decomposition takes polynomial time. Linear algebra, testing the polar identity and writing the count table also take polynomial time. $\square$

## 4. Exceptions to constant counts

The following separate criterion includes graphs with missing points in their coordinate representation. The two counts are now ordered, and both may be zero off the support.

**Theorem 3.** Fix constants $C,B>0$ and assume $N\le k^B$. Suppose that in some choice of coordinates and bit toggle a fixed baseline pair agrees with the count table except at exactly the points of $D$. Each of the following conditions suffices for polynomial-time graph canonization.

* The dimension of $W=\operatorname{span}D$ is at most $C\sqrt{\log_2 k}$.
* The number $m=|D|$ is at most $C\log_2 k$.
* The space $W$ is nondegenerate and $m\le(\log_2 k)^C$.

The first assertion uses only elementary linear algebra. The last two use the quasipolynomial graph canonical form theorem of [Babai, STOC 2019](https://doi.org/10.1145/3313276.3316356).

**Proof.** Try all translations and both toggles in (2), with $L$ the identity, and all baseline pairs in $\{0,\ldots,k\}^2$. Take $D$ to be exactly the points disagreeing with the baseline. There are polynomially many trials. Arbitrary changes of initial representation permute the trials up to linear isometries, since linear symplectic transformations carry translations to translations with the corresponding correction in (2). Keep all qualifying trials for the given criterion.

In each trial we need the orbit of the colored set $D$ under the linear symplectic group. An isometry of the spans, including degenerate spans, extends to the ambient space. To see this, split a nondegenerate part off the span by successively choosing paired vectors. Its orthogonal complement in the ambient space contains the radical of the span. For an ordered basis of this radical choose a partner in the complement pairing to one with the first basis vector and to zero with all the others, possible by nondegeneracy. Split off that pair and continue. Complete the remaining symplectic basis arbitrarily. Carrying this out on both sides with the prescribed matched vectors gives the extension.

For the first criterion put $s=\dim W$. Try all ordered bases of $W$, at most $2^{s^2}$ choices. Record the Gram matrix and the full count table on $W$ in basis coordinates. Outside $W$ the baseline applies. Equality of records gives an isometry of spans and hence of ambient spaces. Conversely any isometry transports the lists of records.

For the second criterion try all subsets of $D$ forming a basis of $W$, at most $2^m$ choices. Make a colored graph on $D$ recording count colors, basis membership, all pairings, and, for each nonbasis point, the subset of basis points in its linear expansion. The last data are incidence bits on pairs with exactly one basis member. Such data are encoded by an ordinary graph of polynomial size in $m+2$ by introducing colored pair vertices adjacent to their endpoints, with disjoint palettes for points and pairs. Colors can first be replaced by ranks in a sorted palette retained in the record, then encoded by attaching distinct numbers of leaves, at least two per vertex. The original vertices of this last encoding are exactly the nonleaves. Canonize this graph, retaining the palette. Matching canonical records give a basis correspondence extending linearly, with the pairings and the nonbasis coordinates preserved. Conversely every linear isometry carries basis trials to basis trials.

For the third criterion omit the basis and coordinate data. The Gram matrix on $D$ now has kernel precisely the dependencies on $D$, by nondegeneracy of $W$. Thus a color and pairing preserving bijection extends to a linear isometry of spans. The running time for each graph canonization is $\exp((\log(m+2))^{O(1)})$ apart from polynomial overhead, polynomial in $k$ in both applications.

Take the least record over the qualifying trials in a fixed order, including the criterion, ambient dimension, baseline and all data needed to decode the record. A canonical graph is recovered directly. Take the ordered basis data in the record, or in the third case quotient the coordinate space on the ordered exceptional points by the Gram kernel. Embed the resulting space into the standard ambient space by the paired-basis construction above, using fixed deterministic choices on the record. Fill the remaining points with the baseline and order the slots as in Theorem 2. Extension of isometries ensures the output is in the input orbit. $\square$

## 5. Why unrestricted parity matching still contains graph isomorphism

Given a graph on $n\ge1$ vertices, add $n+1$ isolated vertices and form the resulting triangle relation on $2n+1$ letters. Two original graphs are isomorphic exactly when their padded triangle relations are isomorphic. Indeed, after a putative matching of triangle relations the two padded graphs differ by a switch. A switch across two nonempty parts gives every formerly isolated vertex a neighbor in the opposite part. At most $n$ vertices can then be isolated, contradicting the padding. Thus switching was trivial. Removing $n+1$ isolates recovers the original graph up to isomorphism.

This argument also works with only even matches of the padded letters, since two padding vertices can be exchanged to adjust parity. It distinguishes producing an invariant relation from finding a single useful coset for that relation. The results above give such a coset or a full canonical form under explicit structural conditions. They leave the general matching problem open.
