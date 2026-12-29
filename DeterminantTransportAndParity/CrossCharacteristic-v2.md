# A cross-characteristic obstruction to tensor markers for affine orientation

Let $q$ be an odd prime power of characteristic $p$, let $V=\mathbf F_q^n$, $n\ge6$, and let $K$ be a field of characteristic zero or of characteristic $\ell\ne p$. Write
$$
 S=\operatorname{SL}(V),\quad G=\operatorname{GL}(V),\qquad
 H=\{g\in G\mid \det g\in B\},
$$
where $B$ is the prime-to-$\ell$ part of $\mathbf F_q^\times$, or the entire group in characteristic zero.

An orientation marker here consists of finite-dimensional $K$-spaces including the point permutation space $K[V]$, and fixed tensors in products of at most $d$ of the spaces and their duals, with $d\ge2$ and $n>4d$. It has **coherent lifts** of $S$ if the spaces are given $K$-linear actions of $S$ preserving all the tensors, with the indicated permutation action on the point space. Multiplicativity of the lifts is required. The auxiliary spaces may be arbitrary representations, including nonsplit extensions in positive characteristic.

**Theorem 1.** Set $r=\lceil n/(4d)\rceil$. If every individual space has dimension strictly less than
$$
 D_q(n,d)=\prod_{i=0}^{r-1}(q^{n-r}-q^i),
 \tag{1}
$$
then the actions extend to $H$ over $K$, preserving all the tensors and giving the point permutation action of $H$ on $K[V]$.

For odd target characteristic or characteristic zero, $B$ contains a nonsquare. Thus a marker admitting the specified lifts cannot enforce even permutation sign on all affine point permutations unless some space has dimension at least (1). At fixed $d$ this is $\exp(\Omega(n^2\log q))$, superpolynomial in $N=q^n$ as $n$ grows. At arity at least three this scale is attained up to constants in the exponent. We give the construction and explain the change in the defining characteristic in Section 6.

This concerns a particular route to determinant-restricted tensor isomorphism. A transported mode with an intrinsic affine point basis can carry a permutation sign. The theorem constrains fixed marks on this basis. It gives no lower bound on general pair-dependent reductions or on constructions without coherent lifts. The extension in characteristic two only treats $B$ as defined above.

Sections 1–2 give an elementary proof for semisimple actions when $\operatorname{char} K=0$ or the characteristic does not divide $|S|$. Sections 3–5 remove the semisimplicity assumption using the block separation theorem of Broué and Michel. The key distinction is that low-rank constituents need not split off as submodules. A central block idempotent chooses the required extensions without splitting those constituents.

## 1. Rank and fixed complements

For a decomposition of $V$ into two spaces $X,Y$ use the abelian unipotent group
$$
 U_{X,Y}=\left\{\begin{pmatrix}I&Z\\0&I\end{pmatrix}:Z\in\operatorname{Hom}(Y,X)\right\}.
$$
Temporarily extend coefficients to an algebraic closure of $K$. Its characteristic differs from $p$, so every representation splits into weight spaces on this group. For a fixed nontrivial additive character $\psi$ of $\mathbf F_q$, the weights are
$$
 Z\longmapsto\psi(\operatorname{Tr}(CZ)),\qquad C:X\to Y .
$$
This is a perfect parametrization by the trace pairing. The rank is that of $C$. We use the maximum rank for all such decompositions. Related notions are studied by [Gurevich and Howe](https://arxiv.org/abs/2107.02240).

A representation with dimension below (1) has maximum rank less than $r$. Indeed a weight of rank at least $r$ restricts to full rank on some rectangular subgroup with both dimensions $r$, by selecting suitable bases in $X,Y$ and retaining a nonsingular minor. Enlarge the second space of this subgroup by all unused coordinates, and extend the weight by taking any occurring weight on the enlarged group restricting to it. This is possible by simultaneous diagonalization. The resulting matrix is injective from an $r$-space to an $(n-r)$-space. The special linear group on the latter space acts transitively on such matrices since $n-r>r$, giving (1) distinct weights.

Suppose now that the maximum rank is $s<r$. We produce a nonzero vector fixed by a copy of $\operatorname{SL}_{n-2s}(q)$ acting on a complement of $2s$ coordinates. If $s=0$ the elementary transvections already act trivially. Otherwise, as above, take $\dim X=s$, $\dim Y=n-s$ and an occurring injective weight $C:X\to Y$. Write $Y=CX\oplus Z_0$.

On this entire weight space the special linear group on $Z_0$ acts trivially. Indeed, for an elementary transvection with image direction $e$ in a basis of $Z_0$, write $Y=Y'\oplus\langle e\rangle$ by omitting that basis vector. First restrict the weight to the subgroup with rectangle $(X,Y')$, still of rank $s$. Now decompose the restricted weight space under the rectangle $(X\oplus\langle e\rangle,Y')$. Every extending weight restricts to $C$ on $X$, hence sends $e$ into $CX$ by maximality of $s$. So every extending character is trivial on our transvection, whose off-diagonal functional vanishes on $CX$. This proves the claim.

For $s\ge0$ let $\mathcal X_s$ be the set of ordered lists of $2s$ vectors and $2s$ covectors in $V,V^*$ on which the covectors evaluate as the dual basis on the vectors. Both $S$ and $G$ act transitively. The stabilizers are the special and general linear groups of the common kernel of the covectors, respectively, acting trivially on the displayed vectors. In consequence every simple $S$-module of rank $s$ is a quotient of the permutation module on $\mathcal X_s$, by sending the basis element at a reference list to a nonzero fixed vector and extending equivariantly. This also works over $K$ itself because fixed vectors are solutions of linear equations over $K$.

## 2. Elementary argument in the semisimple case

Assume the characteristic is zero or does not divide $|S|$. Every role is a summand of a sum of the preceding permutation modules by Maschke's theorem. Use the given point permutation module directly for the designated role.

On products of any $d$ of these permutation sets, including copies of $V$, the $S$-orbits equal the $G$-orbits. Indeed a tuple specifies fewer than $n$ vectors and covectors in total, since $4d(r-1)<n$. One can choose a direction in the common kernel of the covectors outside the span of the vectors. Scaling this direction and fixing a complementary hyperplane containing the vectors realizes every determinant in the tuple stabilizer.

Invariant tensors on permutation spaces are exactly the arrays constant on orbits, also for dual spaces. Taking two factors shows every $S$-equivariant summand projection commutes with $G$, giving extensions on the summands. Taking up to $d$ factors shows that each given invariant tensor remains fixed, using the equivariant splittings also for the duals. This proves Theorem 1 in this case.

## 3. Separation of twists in positive characteristic

Assume henceforth $\ell>0$ and $\ell\ne p$. Write $M_j=K[V^j]$ for the permutation module on $j$ vectors. In this section use algebraically closed coefficients. For a character $\chi$ of $\mathbf F_q^\times$ use the same symbol for its inflation along the determinant.

**Block separation.** If $a+b<n$ and $\chi$ is nontrivial, then $M_a$ and $\chi\otimes M_b$ have disjoint sets of $\ell$-blocks of $G$.

Indeed lift these modules to characteristic zero as permutation modules, with the indicated twist lifted as a linear character of order prime to $\ell$. We use two results about ordinary characters and their blocks.

* By [Guralnick–Larsen–Tiep, Theorem 3.6(i) and its proof](https://arxiv.org/pdf/1708.03844#page=11), an ordinary constituent of $M_a$ has semisimple Lusztig parameter with eigenvalue $1$ of multiplicity at least $n-a$. Indeed its true level is at most $a$, so the partition for eigenvalue $1$ already has first part at least $n-a$. A twist by a linear character multiplies the parameter by the corresponding central element of the dual general linear group. The lifted nontrivial twist thus gives an eigenvalue $z\ne1$ of order prime to $\ell$ with multiplicity at least $n-b$ on the second set of parameters.
* By the block theorem of Broué and Michel, *Blocs et séries de Lusztig dans un groupe réductif fini*, J. reine angew. Math. 395 (1989), 56–67, the prime-to-$\ell$ part of the semisimple parameter is constant up to conjugacy in each $\ell$-block. See also [the block decomposition by modular Lusztig series](https://arxiv.org/pdf/1901.05703#page=5).

Passing to prime-to-$\ell$ parts preserves the indicated eigenvalues on their eigenspaces. A common block would force the sum of their multiplicities to exceed $n$. This proves separation, since reduction of a lattice can only involve blocks present on its characteristic-zero extension. In the usual splitting modular system this last assertion follows by applying the central block idempotents to the lattice before reduction. The result over any algebraically closed extension follows by extending the finite splitting field of the residual group algebra.

Put $t=4(r-1)$, so $dt<n$. Let $e$ be the sum of the central block idempotents meeting $M_t$, meaning those acting nontrivially there. This idempotent is defined over the prime field. Indeed Frobenius permutes the blocks and fixes the module, so fixes the sum. One may use a finite splitting field here. Its primitive central idempotents stay primitive over an algebraic closure, since the centre of each split block is local with residue field the coefficient field. Thus $e\in K[G]$ for every field of the stated characteristic.

In fact $e\in K[H]$. The quotient $G/H$ is an $\ell$-group. Every homogeneous component of $e$ in the grading by this abelian quotient is central, since each coset is invariant under conjugation. Raise $e$ to the power $|G/H|$. By Frobenius and commutativity of the components the result lies entirely in degree one of the group grading and equals $e$.

## 4. Selecting the extension

Let $W$ be one role, with the given $S$-action. Consider
$$
 I=K[G]\otimes_{K[S]} W,\qquad
 I_H=K[H]\otimes_{K[S]} W\subset I .
$$
Each simple composition factor of $I$ over an algebraic closure has rank at most $r-1$. Indeed $I$ restricts to a sum of $G$-conjugates of $W$, each below the dimension bound, and unipotent weight spaces are exact since the corresponding unipotent group has order prime to $\ell$.

Every such simple factor occurs in a twist of $M_t$. In fact let its rank be $s$. The fixed space from Section 1 for the complementary special linear group is stable under the complementary general linear group, which acts on it through the cyclic determinant quotient. Choose an eigenvector, giving a character that extends by determinant to $G$. Untwisting by that character, the simple module is generated by a vector fixed by the full complementary general linear group. Thus it is a quotient of the permutation module on $\mathcal X_s$.

The latter is a summand of $M_{4s}$ over the algebraic closure. First take the orbit summand for the mixed vector and covector lists. Then identify the covector permutation representation with the vector one by finite Fourier transform, sending a covector $f$ to $\sum_{v\in V}\psi(f(v))[v]$. This map is equivariant and invertible by character orthogonality. Also $M_{4s}$ is a summand of $M_t$ by padding with zeros.

Over the algebraic closure translate $e$ by all twists on the determinant quotient. The resulting idempotents are orthogonal by Section 3 since $2t<n$, and sum to the identity on $I$ by the preceding paragraph. Indeed the complementary idempotent kills every simple factor and so kills $I$. All these idempotents lie in the group algebra of $H$, hence their images give a direct sum decomposition of $I_H$ as well.

On $I_H$ the operator
$$
 g\otimes w\longmapsto \chi(\det g)\, g\otimes w
$$
permutes the images by translation of twists. Its restriction to the coset of $S$ is the identity. These characters run through all characters of $B$, each once, since they extend trivially across the $\ell$-part of $\mathbf F_q^\times$. Therefore projection to the identity coset
$$
 e I_H\longrightarrow W
 \tag{2}
$$
is an isomorphism. It is surjective because all the translates have identical projected images and together span $I_H$. They have equal dimension, which must be $\dim W$ since $[H:S]=|B|$. This proves the assertion after scalar extension and thus already over $K$. Since (2) is $S$-equivariant it supplies an $H$-extension over $K$.

## 5. Compatibility with all the tensors

Over the algebraic closure, each composition factor of (2) as an $H$-module occurs in $M_t|_H$. Indeed it occurs in $e I$ restricted to $H$, and each $G$-composition factor there occurs in $M_t$ by Section 4 and block separation. The same holds for duals, since permutation modules are self-dual. The natural point permutation extension to $H$ also has this property since $t\ge1$, so we may use it directly.

In a tensor product of at most $d$ such roles or duals, every composition factor occurs in $M_{dt}|_H$. This follows by exactness of tensor products over fields, refining one factor at a time, and using padding by zero entries.

No nontrivial character of $H/S$ occurs among the composition factors of this last module. Indeed, if such a character occurs on restriction of a simple $G$-factor of $M_{dt}$, that restriction is semisimple. The sum of translates of any simple $H$-submodule is the full $G$-module by normality and simplicity, proving the assertion of semisimplicity. Now the character in question is $G$-invariant, so the restriction consists entirely of it. Removing its extension to $G$ leaves a simple representation of the abelian $\ell$-group $G/H$, necessarily trivial. Thus the original character extension would occur in $M_{dt}$, contrary to block separation with $a=dt,b=0$.

The $S$-invariants of the indicated tensor product form a representation of $H/S$ and hence are fixed by $H$. This proves preservation of all the tensors and finishes the proof of Theorem 1.

## 6. Orientation and the change of characteristic

On the point set of $V$, a linear map has permutation sign equal to the quadratic character of its determinant. Elementary transvections have odd order and a generator of $\mathbf F_q^\times$ scaling one coordinate gives a single cycle of even length on the nonzero entries in each of $q^{n-1}$ parallel copies. These elements generate. Translations are even by their odd order. If $\ell$ is odd, the subgroup $B$ has odd index and therefore contains a nonsquare. This proves the sign obstruction.

For an upper bound of $q^{O(n^2)}$ at arity three one can list all ordered affine bases in the positive orientation class, measured by the quadratic character of the determinant of their ordered differences from the first point. Give both the point set and this list their coordinate algebras, with multiplication. Include the linear maps sending each basis indicator to the point indicator of its $i$th entry, for every position $i$. Since algebra isomorphisms permute primitive idempotents, an affine permutation extends exactly when it preserves orientation. All positive affine maps lift coherently. This includes a construction if we only need to distinguish the two classes within affine permutations.

Now take instead a comparison field $K$ of characteristic $p$. The orientation test needs only polynomial size in $N=q^n$, even for affine permutations on the underlying prime-field space, which include all affine semilinear permutations over $\mathbf F_q$. Write $m=\log_p N$. Copy the point coordinate algebra and link its point indicators by a linear map to the columns
$$
 (1,x)\in K^{1+m}\qquad(x\in\mathbf F_p^m)
$$
in fixed prime-field coordinates. The columns span, so an affine permutation forces the indicated homogeneous matrix and extends uniquely there. Conversely a linear transformation permuting the columns acts by an affine map over the prime field, as is seen on the zero point and basis points. Force the exterior powers by successive wedge multiplication with the degree-one space, including a pinned unit in degree zero. These maps force the exterior actions by spanning, with total dimension $2^{1+m}$.

Raise the top exterior multiplier to power $(p-1)/2$ by bilinear multiplication on lines, and mark the resulting value on a vector. This tests the actual permutation sign by the same calculation over $\mathbf F_p$. One can use the sign line without a mark to combine it with other determinants. This gives a same-field ordinary tensor comparison for affine orientation constraints. For instance, consider tensors with a polynomially recoverable ordered basis in each mode indexed by a prime-field affine space, such that every transporter acts between those bases by affine permutations. If $C_i,C_i'$ are the two basis matrices on a mode, require its sign line to have multiplier $\det C_i/\det C_i'$ by marking vectors on the two sides. This is equivalent to determinant one in the input coordinates. The calculation applies unchanged to arbitrary prescribed determinants by adjusting this ratio. For zero-dimensional affine spaces the permutation sign is fixed at one.

These tests use only named linear and bilinear maps and vectors and can be joined to the original tensor before ordinary comparison. For clarity, [the elementary packing argument in Section 5 of the bounded tuple note](LocalProductsFI.md) puts a polynomial list into a single ordinary three-tensor over $K$. No extension of the comparison field is used in the orientation construction. The hypotheses supply the affine bases and do not posit that they can be recovered from arbitrary tensors.


## 7. Which determinant subgroups occur?

For fixed $q$, fixed cross-characteristic $K$ and any subgroup $C\le\mathbf F_q^\times$, polynomial-size markers with coherent $S$-lifts can cut out precisely $\det^{-1}C$ among linear point permutations, at all dimensions, **if and only if** $B\subseteq C$. Necessity is Theorem 1. For sufficiency use the construction in *Projective and pair-kernel determinant observations*, section “Primary characters on projective blocks”. We recall why it applies.

Only positive characteristic $\ell$ and a nontrivial cyclic quotient of order $h=\ell^a$ need attention. Fix one representative vector on each projective line. The product of the scalars by which a map takes representatives to representatives is its determinant. This is a character, trivial on elementary transvections, and scaling the first coordinate by $u$ contributes $u^{q^{n-1}}=u$ using representatives normalized at the first nonzero entry.

Write $z=1+t$ in $K[t]/(t^{h/\ell+1})$. On all choices of one nonzero vector from each line take the product of $z$ to the individual scalar exponents in $\mathbf F_q^\times/C\cong\mathbb Z/h$. A linear point permutation changes the product by the constant factor encoding its determinant in the quotient. As $z$ has order $h$, preserving all coefficient functions is exactly the required condition.

Expanding about one expresses each coefficient by functions of at most $h/\ell$ choices at a time. The span of all functions involving at most that many choices inside the function space on all choices has a basis of products of at most $h/\ell$ indicator functions on distinct lines with one default entry omitted per line, including the empty product. Indeed on each line the constant and these indicators are a basis. Use the point coordinate algebra on lists of at most $h/\ell$ vectors from distinct lines, with the position maps to the given point space. Send each list indicator to the corresponding product of indicators, expanding default entries as one minus the sum of the others. These maps together are onto the indicated span and force its natural action, which respects composition. Mark the coefficient vectors there. This has polynomial size and arity at most three. To impose linearity itself one may mark addition and the scalar operations on point indicators.
