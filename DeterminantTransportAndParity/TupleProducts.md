# Character products on tuples of arbitrary fixed arity

This note extends the unary determinant rules in [the abelian equation construction](LocalProductsFI.md) and [the local group construction](GroupWitnesses-v3.md). All the labels may be permuted, and all character contributions on pairs, triples, and higher tuples of bounded size may be included simultaneously. The coefficients can have torsion of any order. The proof uses integral relations between subsets and does not require division in the coefficient group.

## 1. An integral identity

Fix $j\ge1$. For a finite set $Z$ use a free abelian group with basis $[I]$ indexed by the $j$-subsets. Write $\partial[I]=\sum_{i\in I}[I\setminus\{i\}]$. For $j$ disjoint pairs take the alternating sum of the $2^j$ choices of one element per pair, with sign $(-1)^t$ for $t$ second choices. Call this an alternating relation.

**Lemma.** These relations generate $\ker\partial$ over the integers.

They belong to the kernel by pairwise cancellation. For $j=1$ the assertion is the augmentation kernel description. For larger $j$, if $|Z|<2j$ the map is injective. Indeed over the reals write $U$ for the adjoint raising map, summing over additions of one element. Counting replacements gives $\partial U-U\partial=(|Z|-2j)I$ in degree $j$, so $\|\partial v\|^2=\|Uv\|^2+(2j-|Z|)\|v\|^2$.

If $|Z|\ge2j$, fix $a\in Z$. In a kernel vector take the part indexed by sets containing $a$ and remove $a$. The result lies in the corresponding kernel in degree $j-1$ by looking at boundary terms containing $a$. Decompose it inductively. Extend each alternating relation by the extra pair consisting of $a$ and an unused element, possible since $|Z|\ge2j$. Subtract those extensions. The remaining vector avoids $a$ and induction on $|Z|$ finishes the proof.

Let $J$ be a $j$-set and let $C$ be disjoint from it, of size $b\ge j$. Average the alternating relations pairing the elements of $J$ with distinct elements of $C$, over all injections, with $J$ as the positive initial term. This gives the rational vector
$$
 [J]+\sum_{k=1}^j \frac{(-1)^k}{\binom bk}
   \sum_{\substack{I\subset J,\ |I|=j-k\\ A\subset C,\ |A|=k}}[I\cup A].
 \tag{1}
$$
Indeed the image of a prescribed $k$-subset under a uniform injection has the uniform subset distribution. Multiply by $m_b=\prod_{k=1}^j\binom bk$. This integral vector is in the kernel and hence is an **integer combination** of alternating relations supported on $J\cup C$, by the lemma.

The numbers $m_b$ for $j\le b\le j(j+1)$ have greatest common divisor one. A prime $p>j$ does not divide $m_j$. For $p\le j$ choose $b=p^a-1$ with $a$ minimal such that $p^a>j$. This is in range and the coefficients of $(1+x)^b$ are $(-1)^i$ modulo $p$, by multiplying by $1+x$. Thus no prime divides them all.

Use the initial segments of a single ordered anchor of length $j(j+1)$ for the various $C$. Take a Bézout combination of the integral vectors. We obtain a universal integral linear combination of alternating relations of the form
$$
 [J]+\sum_{I\subsetneq J}\sum_{|A|=j-|I|}c_{|I|,A}[I\cup A].
 \tag{2}
$$
Here $A$ lies in the anchor and the coefficients are **independent of the order of $J$**. This symmetry allows summation without choosing an ordering of the movable labels. Merely averaging a relation in a torsion group would not suffice.

## 2. Symmetric sums of local homomorphisms

Use the local group template of [GroupWitnesses](GroupWitnesses-v3.md), with arbitrary groups, maximum variable arity $r$, maximum equation arity $d$, assignment group $M(S)$ and homogeneous solution group $U(S)$. Its stabilization corollary gives a number $q=r+d+1$ such that the projection to a subset $T$ from $U(S)$ is unchanged by enlarging $S$ whenever $|S\setminus T|\ge q$. We allow an abelian target $A$ and write
$$
 h_n=\sum_{j=0}^t \sum_{\substack{J\subseteq S\\ |J|=j}} f_j(J),\qquad |S|=n .
 \tag{3}
$$
Each summand is a homomorphism $M(J)\to A$ applied by restriction and natural under bijections, with coefficients allowed to depend on $n$. For instance one may sum characters on all ordered injective tuples, grouping by support, or take the product of determinants over blocks indexed by unordered subsets. Fix
$$
 a=\sum_{j=1}^t j(j+1),\qquad N=a+2t+q .
$$

**Theorem.** For $n\ge N$ and a fixed ordered anchor $B$ of $a$ distinct labels, $h_n$ has an integral decomposition into a sum of local homomorphisms. Each uses the anchor or a portion of it and an unordered set of at most $t$ outside labels. The list is equivariant under permutations fixing the anchor pointwise. Writing $\Gamma=h_n(U(S))$, the image of each local homomorphism on the solutions on its support **extendible by $q$ additional labels** belongs to $\Gamma$. The sum of these local images is exactly $\Gamma$.

At intermediate steps some labels subsequently used as anchors may belong to a variable subset. These summands are retained separately, with the chosen anchor positions among them regarded as fixed. The decomposition is independent of $\Gamma$.

**Proof.** Descend from $j=t$ to $1$. At each stage let $B_0$ be the initial part of the anchor already used. The remaining homomorphism has image in $\Gamma$ on $U(S)$ and is a sum over subsets of size at most $j$ outside $B_0$, the summands supported on those subsets together with $B_0$. They are natural under bijections preserving the ordered $B_0$. For subsets of size exactly $j$ denote the summand by $f(J)$, including its dependence on $B_0$.

For any $j$ disjoint pairs outside $B_0$, apply the remaining homomorphism on $n$-sets with $n-j$ fixed entries including $B_0$ and with one element from each pair. Use a common homogeneous solution on $n+j$ elements and choose the $n-j$ entries disjoint from all pairs. Take the alternating sum modulo $\Gamma$. Every term missing one of the choices cancels. The only survivors are the alternating relation applied to $f$. Thus this relation vanishes modulo $\Gamma$ on the restriction of every such solution. By stabilization it vanishes on every homogeneous solution on the support $B_0$ and the paired labels that extends by $q$ labels. The size condition ensures enough space for this argument.

Take the next $j(j+1)$ anchor entries as $C_0$. For each $j$-set $J$ outside $B_0\cup C_0$ record the local map obtained by evaluating (2) on $f$ with anchor $C_0$. The integral relation shows that this map takes values in $\Gamma$ on all extendible solutions on its support. Indeed these extend to a set of size $n+j$ by stabilization. Subtract all recorded maps from the remaining homomorphism. The terms on $j$ labels outside $B_0\cup C_0$ cancel exactly. All other terms use at most $j-1$ outside labels. Group them by their outside support, retaining the enlarged anchor as parameters. By (2) they still have the required symmetry, with multiplicities depending only on the support size and $n$.

Finally record the term depending only on the anchor. Its required image condition follows from the remaining homomorphism property and stabilization. Every recorded image is contained in $\Gamma$ and their sum contains $\Gamma$ since every solution restricts to extendible solutions and the maps sum to $h_n$. This proves equality. $\square$

## 3. Finite groups and the exact local permutation condition

Assume fixed finite groups, color tables with fixed stabilizers as in [the local group comparison](GroupWitnesses-v3.md), and a fixed finite abelian target $A$. We seek a comparison $x$ above a label bijection $\sigma$ with $h_n(x)=\delta$. The following gives a deterministic polynomial reduction to ordinary TI if
$$
 \gcd(|A/\Gamma|,t!)=1 ,
 \tag{4}
$$
and more generally under the local condition below. The same construction works for a joint vector of products. Small $n<N$ can be handled by exhaustive full ordered tuple colors, as all parameters are fixed.

For each ordered anchor enlarge it by $q+t$ further fixed labels and regard any of these extra labels used by a summand as fixed positions. Use the full enlarged anchor together with the outside labels $J$ of the summand as the local set. A homogeneous solution on this set takes the recorded map $L$ into $\Gamma$ because it includes at least $q$ labels beyond the original support. At most $t$ of the added labels can be in the original support. This is possible by $n\ge N$. Thus in every case the image on this local set equals its stabilized image. Compute $\Gamma$ by finite tables and the image formula in Section 2. All representatives and summand coefficients use bounded sets and integer multiplicities of polynomial bit length.

On the local set the assignment group and the group permuting $J$ form a semidirect product. Since $L$ is invariant under these permutations, the function taking an assignment with any permutation to its $L$ value modulo $\Gamma$ is a homomorphism. The local condition is that it kill the stabilizer of every allowed local array in that semidirect product. It already kills the subgroup with trivial permutation, so the stabilizer image is a quotient of a subgroup of the permutation group on $J$. Thus (4) suffices. In general the condition is a finite table test.

When the condition holds, choose a representative for each orbit on local arrays meeting the allowed arrays. At an array $z$ record the homomorphism value of any element carrying this representative to $z$. This potential is well defined by the stabilizer condition and independent of the order used for $J$. Its difference under a lifted bijection is exactly $L(x)$ modulo $\Gamma$. Conversely the stabilizer condition is necessary for the existence of a potential with this difference rule on all allowed local arrays, by testing automorphisms.

Sum the potentials of all recorded maps on each enlarged anchor, with each outside support counted once per summand. Use identical local tables at corresponding positions of every anchor. For a lifted bijection the target minus source color is now $h_n(x)$ modulo $\Gamma$. Retain the bounded orbit colors that ensure a lift exists and add these new colors, shifting the source by $\delta$ modulo $\Gamma$. Matching them gives a lift with the required value modulo $\Gamma$. Right multiplication by a homogeneous solution on the full set realizes the exact value. Conversely any lift with that value preserves the new colors. Colored comparisons pack into one ordinary tensor comparison over the original field by the coordinate-algebra construction in the local group note.

For instance, joint products on unordered pairs with values in finite multiplicative groups of odd order satisfy (4). This includes nonzero scalars over any fixed finite field of characteristic two. Permutation signs in block determinants are separate from the character contributions treated here.

## 4. Linear equations and the torsion left by aggregation

For an arbitrary abelian group $A$ take a consistent system $D_S x=c$ satisfying the row restriction rule of [the scalar aggregation theorem](LocalProductsFI.md), with variable and equation arities bounded by $r,d$. Allow (3) with target $A^p$. Ordered tuple sorts modulo place symmetries are included by using ordered copies and imposing their equality on each tuple of distinct labels. These additional equalities have arity at most $r$, so use $d'=\max(d,r)$ when applying the bound. An assignment on quotient sorts always satisfies them. For $n\ge N$ take an ordered enlarged anchor $B$ of length $a+q+t$ as above and let $R_B$ sum the rows of each orbit fixing $B$ pointwise. For smaller $n$ use all labels. Then with $\Gamma=h_n(\ker D_S)$,
$$
 \Gamma\ \subseteq\ h_n(\ker R_BD_S),\qquad
 t!\ h_n(\ker R_BD_S)\ \subseteq\ \Gamma .
 \tag{5}
$$
In particular the usual equality holds if $A^p/\Gamma$ has no nonzero element killed by $t!$. It also holds if multiplication by $t!$ is invertible on $A$ with inverse commuting with the character maps and preserving $\Gamma$, as happens for integer matrices and groups of exponent prime to $t!$.

To see (5), take $x\in\ker R_BD_S$. For a record on $s\le t$ outside labels, use an abstract ordered set of $s$ places. Sum the pullbacks of $x$ on $B$ and these places over all injections of the places into $S\setminus B$. This is a homogeneous solution on the smaller set. Indeed each equation evaluated on that sum is a constant integer multiple of the orbit sum of the corresponding equation, by transitivity on injections and the row restriction rule. The equality equations for ordered copies hold individually.

Applying the record to that solution gives an element of $\Gamma$. By symmetry this is precisely $s!$ times the sum of the record over the unordered supports of this type. Multiply by $t!/s!$ and sum. This proves the second inclusion. The first is immediate. Subtracting a fixed solution gives the analogous result for inhomogeneous systems, as a statement about differences of attainable values. When equality holds, the orbit-product construction of the scalar aggregation theorem applies without a change to the ordinary tensor packing.

The torsion warning is essential even for pairs. Use variables on unordered pairs with values in $C_2$ and the equation $x_{\{i,j\}}=0$ on every **ordered** pair of distinct labels. Take the sum of all unordered variables. The original kernel is zero. For an anchor missing at least two labels an assignment supported on a single outside pair belongs to the aggregated kernel, since the two orders occur together. Its sum is nonzero. This example is a limitation of this aggregation rule, and gives no lower bound for tensor isomorphism itself.
