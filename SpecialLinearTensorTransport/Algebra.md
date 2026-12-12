# One extra matrix next to a split simple algebra

Fix $k=\mathbb F_q$. Use bilinear comparisons
$$
 h\,L(z)x=L'(fz)gx
$$
for pencils $L:Z\to\operatorname{Hom}(X,Y)$. Here the three determinants are those of $g,h,f$, in that order. Inverting coordinates converts the other action conventions and leaves the all-one test unchanged.

**Main result.** Over each fixed finite field, the unrestricted reduction in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) is equivalent under deterministic polynomial-time Turing reductions to its restriction to pencils with matrix space
$$
 (I_{d+1}\otimes M_d(k))\ \oplus\ k B,\qquad
 B^2=0,\quad\operatorname{rank} B=d,\quad q-1\mid d.
 \tag{1}
$$
In fact only the special extra matrices in Section 4 are needed. The split simple algebra and all its coordinates can be given. All the pencils are concise. Their three sides are $d(d+1),d(d+1),d^2+1$. Section 6 gives another equivalent family with larger first two spaces, maximal slice rank, and analytic rank within $O_q(q^{-d})$ of the smallest side. The construction also gives an equivalent question on **multiplication tensors of local associative algebras** of bounded radical nilpotency index, with a bound depending on $q$ alone.

The two sides of the following distinction have explicit algorithms and determinant calculations.

* Deleting $c<d$ dimensions from $I_t\otimes M_d(k)$ leaves a problem reducing to the missing $c$-dimensional matrix space. This works in arbitrary independent bases with the ambient algebra unknown. In particular $c=O(\log N)$ gives a polynomial-time reduction to ordinary TI, where $N$ is the input length.
* Adding one square-zero matrix can retain an arbitrary tensor problem. For the entire family of extensions in Section 2 the embedded tensor can also be extracted in polynomial time from the raw pencil. That calculation gives positive cases beyond the deletion result.

This is a written proof. The equivalences concern restrictions of the original decision problem. They do not prove the unrestricted containment. For $q=2$ the two groups already coincide, so the universal construction below may assume $q>2$.

## 1. Deletions from the simple algebra

Suppose the concise label space identifies with a subspace $\mathcal L$ of codimension $c<d$ in $\mathcal C=I_t\otimes M_d(k)$, allowing independent basis changes on the two spaces of dimension $td$. Assume $d,t$ specified, or try all factorizations. The adjoint algebra of the pencil is
$$
 E=\{(a,b)\in\operatorname{End}X\times\operatorname{End}Y\mid bA=Aa\ \ (A\in\mathcal L)\}.
$$
It is the full copy of $M_t(k)$ acting on the multiplicity indices at both ends. Indeed on each block the requirement is $D M=M C$ on a subspace of $M_d$ of codimension $c$. If $C$ is nonscalar choose $x$ with $x,Cx$ independent. Then $M\mapsto DMx-MCx$ is onto $k^d$, impossible. For scalar $C$ the discrepancy has rank at least $d$ as a map on matrices unless $D$ is the same scalar. This proves the assertion, including $d=1$.

Compute $E$ by linear equations, decompose it by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18), deterministic for fixed $k$, and use matrix units to read the two modules in multiplicity coordinates. In detail, choose a basis of the first diagonal image and apply the first column of matrix units. The intertwiners for this common action are exactly $\mathcal C$. These tests also verify the promised form. Any comparison carries the adjoint algebra to the target adjoint algebra and acts on it by an inner automorphism after the coordinate choices. This follows by aligning matrix units. Removing the inner action gives
$$
 g=R\otimes P,\qquad h=R\otimes Q
$$
with $R\in GL_t(k)$ and $P,Q\in GL_d(k)$. Conversely these pairs work exactly when $A\mapsto QAP^{-1}$ on $M_d$ takes the source subspace $L$ onto the target $L'$ in the reduced coordinates.

Take $K=L^\perp$ using $\langle D,A\rangle=\operatorname{tr}(D^t A)$ and similarly $K'$. The equivalent condition is that $D\mapsto Q^{-t}DP^t$ take $K$ onto $K'$. Let the determinant on these $c$-dimensional spaces in given bases be $\kappa$. Compute the joint attainable triples $(p,u,\kappa)$, with $p=\det P$, $u=\det Q$, by the prescribed-determinant comparison of the $c$-slice pencil on $K$. Its two large maps are $P^{-t},Q^{-t}$, so invert their determinant coordinates. For $c=0$ take $p,u$ free and $\kappa=1$.

In bases for $L,L'$ completed by elements dual to the chosen bases of $K,K'$, the quotient comparison on $M_d/L$ has determinant $\kappa^{-1}$. The determinant on the whole matrix space is $(u/p)^d$ in standard coordinates. Hence, up to the known determinants of those basis choices, the attainable triples are
$$
 (p^t r^d,\ u^t r^d,\ (u/p)^d\kappa),\qquad r=\det R\in k^\times .
$$
More explicitly, if the determinants of the completed bases in standard coordinates are $\beta,\beta'$, multiply the last entry by $\beta/\beta'$ when using the chosen label bases. Restore all other ambient changes of basis as usual. There is no compatibility test on $r$ since it is free. The $c$-slice problem takes $q^{O(c)}\operatorname{poly}(N)$ time with ordinary TI queries by [the pinned-quotient lemma](Pinned.md) with [quotient map recovery](Heavy.md), taking the whole label as one quotient and zero quotients on the other two modes.

## 2. Extracting the tensor inside one extra matrix

Let $U,V$ have dimension $d$ and let $W$ have dimension $t-1\ge1$. Use
$$
 X=(W\otimes U)\oplus U,\qquad Y=(W\otimes V)\oplus V.
$$
Let $S:U\times W^*\to V$ be bilinear and injective as a pencil on $W^*$. Write $B_S:U\to W\otimes V$ for the corresponding linear map. Define a new pencil on $\operatorname{Hom}(U,V)\oplus k$ by
$$
 L_S(A,b)=
 \begin{pmatrix}
 1_W\otimes A & b B_S\\
 0 & A
 \end{pmatrix}.
 \tag{2}
$$
After identifying $U,V$ by bases, this is one extra square-zero matrix next to $I_t\otimes M_d$. We allow arbitrary independent basis changes on all three spaces.

The adjoint algebra $E$ of Section 1 for (2) first commutes with all $I_t\otimes A$. Thus its elements act by the same $t$-by-$t$ matrix on the multiplicity spaces. The extra condition is commutation with every matrix $N_w$ taking the final basis vector to $w\in W$ and killing $W$, since the coefficient matrices of $B_S$ are independent. In blocks the common commutant is
$$
 \left\{\begin{pmatrix}aI_W&w\\0&a\end{pmatrix}: a\in k,\ w\in W\right\}.
$$
Its radical $J$ is the square-zero ideal of all $N_w$. Therefore $JX=W\otimes U$, $JY=W\otimes V$ are intrinsic, and evaluation gives intrinsic isomorphisms
$$
 J\otimes(X/JX)\longrightarrow JX,\qquad
 J\otimes(Y/JY)\longrightarrow JY.
$$
The kernel on labels of the induced pencil $X/JX\to Y/JY$ is the line of the extra matrix. Any generator maps $X/JX$ to $JY$. By the second evaluation isomorphism this recovers $B_S$ up to a scalar, and hence recovers $S$ in bases.

For an explicit conversion back to (2) choose splittings arbitrarily. In the just constructed coordinates each label acts diagonally by $1\otimes A,A$ with an additional upper block $D$. Choose a section of the quotient labels. The unknown changes of splittings have the form of upper unitriangular matrices on $X,Y$. Killing the upper blocks on the chosen section, modulo a multiple of $B_S$ for each basis label, is a linear system since the correction to $D$ is a sum of a left shear times $A$ and $1\otimes A$ times a right shear, with the appropriate signs. A solution exists under the promise, since the intrinsic quotient and radical bases merely change the original product coordinates and a different section only adds multiples of the extra matrix. Adjust the section by those multiples. Conversely checking these equations and the displayed form certifies the construction from raw data.

Now fix any comparison to $L_{S'}$. Write $P,Q$ for its quotient maps on $U,V$, $R$ for the induced map of the radicals $W\to W'$, and $\eta$ for the multiplier on the extra label line. Evaluation forces the maps on the two large subspaces to be $R\otimes P$ and $R\otimes Q$. On the quotient labels the map is $A\mapsto Q A P^{-1}$. The extra label gives
$$
 (R\otimes Q)B_S=\eta B_{S'}P,\qquad
 Q S(x,y)=S'(Px,Hy),\qquad H=\eta R^{-t},
$$
where the two equalities are equivalent by evaluating against a covector. Conversely every comparison $(P,H,Q)$ of $S,S'$ and every nonzero $\eta$ gives a comparison of the larger tensors by taking $R=\eta H^{-t}$, zero shears and the indicated label maps. Thus if $p=\det P$, $u=\det Q$, $v=\det H$, the exact simultaneous output is
$$
 \boxed{\left(p^t r^d,\ u^t r^d,\ \eta (u/p)^d\right),\qquad
 r=\eta^{t-1}/v,\quad \eta\in k^\times .}
 \tag{3}
$$
This calculation accounts for all comparisons, including comparisons not preserving a chosen splitting of the labels. In particular when $t=d+1$ and $q-1\mid d$ it simplifies to $(p,u,\eta)$.

Consequently (2) admits a polynomial reduction to ordinary TI whenever $t-1=O(\log N)$, again by the pinned-quotient lemma on $S$. More generally this holds whenever $S$ has logarithmic analytic rank by [the contraction-value reduction](Heavy.md). The next sections explain how much information the two visible determinants can carry in general.

## 3. Encoding any determinant character in a local algebra

We give a direct construction so that no equivalence result about auxiliary tensor problems is needed. It uses the ordered slots idea of [the homogeneous relation construction](SingleRelation.md). Here the algebra is noncommutative, so the slots stay ordered and no large Frobenius exponents are required.

Use natural-action input tensors $A,B\in X_1\otimes X_2\otimes X_3$. Initially assume positive dimensions, since a zero side is immediate. Let $m=q-1$ and choose arbitrary integers $0\le a_i<m$. We will encode the character
$$
 \chi(g_1,g_2,g_3)=\prod_{i=1}^3(\det g_i)^{a_i}.
$$
Set $X_0=k$ with basis $z$. Make a space $W_0$ with distinct summands, for each $i=0,1,2,3$ one dual copy $X_i^*$ and $1+a_i$ primal copies of $X_i$. Call the first primal copy the main one. Write $U_0=ke\oplus W_0$ and choose $0\le a_0<m$ so that $b=\dim U_0$ is divisible by $m$. This is possible by the extra copies of $X_0$.

For each primal summand $V$ choose its partner $V'$ to be its type's dual. For each dual choose the main primal of its type. Choose a positive multiple $D$ of $m$ at least seven plus the number of summands. Take ordered slots $0,\ldots,D-1$ and give each summand $V$ a distinct partner slot $j(V)\ge7$. Define $F_A\in U_0^{\otimes D}$ as the sum of the following terms, filling unspecified slots with $e$:

* the pure word $e^{\otimes D}$,
* the input $A$ in slots $1,2,3$ on the main copies,
* $z,z,z^*$ in slots $4,5,6$,
* for every $V$ the canonical pairing tensor in $V\otimes V'$ at $0,j(V)$.

Suppose $f^{\otimes D}F_A=\lambda F_B$ for an invertible $f$. The support in slot $j(V)$ is exactly $ke\oplus V'$, by contracting the unused slots and then slot zero. The intersection of these supports is $ke$, so divide $f$ by its multiplier on $e$ and assume $f(e)=e$. Write $f(w)=Pw+\ell(w)e$ on $W_0$ with $P$ invertible. The part having just the slot $j(V)$ occupied in $W_0$ must vanish. Only its pairing can contribute there. Nondegeneracy and invertibility of $P$ force $\ell|_V=0$. Hence $\ell=0$ and the pure coefficient gives $\lambda=1$ in the normalization.

Each pairing is now fixed separately by its slot positions. Its slot-zero support forces $P$ to preserve $V$, and the pairing equations make all primal copies of type $i$ act by the same $g_i$ with the dual acting by $g_i^{-t}$. The term in $4,5,6$ forces $g_0=1$. The remaining equation is exactly $(g_1\otimes g_2\otimes g_3)A=B$. These maps also suffice. Restoring the common scalar changes neither $\det f$ nor $\lambda$ over $k$, since $m$ divides $b$ and $D$. In particular $\det f=\chi(g_1,g_2,g_3)$.

Take the truncated tensor algebra on $U_0$ through degree $D$, with all products above that degree zero, and divide its degree-$D$ part by the line $kF_A$. Denote the resulting unital associative algebra by $\mathcal A_A$. Its positive-degree ideal $J$ is nilpotent and the quotient is $k$, so it is the radical and the algebra is local. Its dimension is
$$
 d=1+\sum_{j=1}^D b^j-1=\sum_{j=1}^D b^j,\qquad m\mid d .
$$
Products of generators span each homogeneous component, so $J^i$ consists of the terms of degree at least $i$. Any algebra isomorphism induces $f$ on $J/J^2$ and its tensor powers on the successive quotients, with the top map taken modulo the relation. Thus it must identify the relation lines. Conversely each permitted $f$ extends by grading.

Use the same coordinate bases in the lower degrees. In the top quotient take all basis words except $e^{\otimes D}$, whose coefficient in the relation is one. Appending the relation in that position gives a change of determinant one in each algebra. Therefore the determinant of an algebra isomorphism is
$$
 \lambda^{-1}(\det f)^{\sum_{j=1}^D j b^{j-1}}=\chi(g_1,g_2,g_3),
$$
because the exponent is one modulo $m$. The conclusion also holds for nongraded isomorphisms by the filtration formula.

For multiplication tensors, any invertible triple satisfying $Q(xy)=P(x)H(y)$ comes from an algebra isomorphism and units. Indeed $a=P(1)$ and $b'=H(1)$ are units since their multiplication maps are bijective. Then $Q(xy)=Q(x)(ab')^{-1}Q(y)$, so $x\mapsto(ab')^{-1}Q(x)$ is the required isomorphism. Left and right multiplications by every unit have determinant one, since a unit is a nonzero scalar times one plus a radical element, with $m\mid d$. Thus $P,H,Q$ all have the same determinant as this isomorphism. Conversely three copies of any isomorphism give a comparison. With the specified bases the attainable triples are exactly
$$
 \{(c,c,c):c\in\chi(\operatorname{Iso}(A,B))\}.
 \tag{4}
$$
The length $D$ is bounded solely in terms of $q$. Consequently the construction has polynomial size at fixed $q$, even using dense multiplication tables.

## 4. The unrestricted equivalence

Use the multiplication tensor of Section 3 as $S$ in (2), taking its two input spaces and output in their specified bases. Here $t=d+1$. The identity of the algebra implies both that the coefficient matrices are independent and that $B_S$ has rank $d$. Indeed if $x$ has zero product with all second inputs it has zero product with the identity, and the other side is identical. In particular the extra matrix has the exact properties in (1). The enlarged pencil is concise since its label map is injective and the simple summand contains the identity.

Combining (3) and (4) gives the exact output
$$
 \{(c,c,\eta):c\in\chi(\operatorname{Iso}(A,B)),\quad \eta\in k^\times\}.
$$
Thus a single all-one comparison on this family asks precisely whether the character can be one. Ordinary comparisons exist exactly when the original ordinary comparisons exist.

When nonempty, the original determinant image is a coset in $(k^\times)^3$. A coset contains one exactly when its image under each character into $k^\times$ contains one. Indeed the quotient by the underlying subgroup is a finite abelian group of exponent dividing $m$, and its cyclic factors separate points and embed into $k^\times$. All characters are the monomials already used, by cyclicity. The empty case fails the trivial character test too. Hence at most $(q-1)^3$ nonadaptive special-linear queries suffice, for either the local multiplication class or the single-extension class. The converse is immediate by restriction. This proves the claimed equivalences. The same argument can test any prescribed tuple by changing the bases of the original target first.

## 5. Rank of the resulting instances

Their analytic rank is at least $3d^2/4-\log_q(C_q(d+1))$ for a constant $C_q$. For uniform independent inputs in the first large space and the dual of the second, a zero contraction must vanish already on the simple summand. Write the first input as a $d$-by-$t$ matrix of columns. Conditional on its rank $j$, the span of its images under $I_t\otimes M_d$ has dimension $dj$, so the annihilation probability is $q^{-dj}$. The probability of rank $j$ is at most
$$
 C_q q^{-(d-j)(t-j)}
$$
by choosing the column space and then all columns in that space, with $C_q=\prod_{i\ge1}(1-q^{-i})^{-1}$ from the Gaussian binomial formula. With $t=d+1$, $(d-j)(t-j)+dj\ge 3d^2/4$ by completing the square. Sum over the $d+1$ ranks and take the negative base-$q$ logarithm. Thus the single auxiliary matrix retains the unrestricted question even at analytic rank linear in the side lengths.

## 6. Nearly maximal analytic rank and maximal slice rank

For $q>2$ the equivalence still holds with the following simultaneous restrictions. Take a split simple matrix space $I_{3d+1}\otimes M_d$ and one square-zero matrix of rank $d$. Require slice rank exactly $d^2+1$, the smallest side, and analytic rank at least
$$
 d^2+1-\log_q(1+2(q-1)q^{-d}).
$$
Thus the gap to the smallest side may be exponentially small in $d$. These restrictions are on instances from the construction or pairs of such instances. They can also be imposed as promises on a larger class of pencils of this format.

To see this, write $t=3d+1$ and insert an inactive multiplicity space $K$ of dimension $2d$ between $W$ and the last slot in (2). Use $1_K\otimes A$ on it and no other blocks meeting it. The extra matrix still goes from the last slot to $W\otimes V$ as before. It is important to control comparisons that need not preserve this added summand.

The new adjoint algebra acts on both multiplicity spaces $W\oplus K\oplus k$ as
$$
 \begin{pmatrix}
 aI_W&C&w\\
 0&D&v\\
 0&0&a
 \end{pmatrix},\qquad
 D\in\operatorname{End}(K),
$$
with all displayed parameters independent. This follows again by commuting with all $N_w$. The radical $J$ consists of the strictly upper blocks, since that ideal is nilpotent and the quotient is $k\times M_{2d}(k)$. Its square is precisely the space of $N_w$. Consequently $JX$ consists of the first two summands and $J^2X$ is the first, with the same description for $Y$.

A comparison induces maps $P,Q$ on $X/JX,Y/JY$. On the first summands the maps are $R\otimes P,R\otimes Q$ by evaluation of $J^2$. On the middle quotients $JX/J^2X,JY/J^2Y$ they are $R_0\otimes P,R_0\otimes Q$. Indeed the elements of $J$ carrying $X$ into $J^2X$ have $v=0$, and the same condition holds on $Y$. The quotient of $J$ by that common subspace identifies with $K$ by $v$, and evaluation on the last quotients identifies its tensor product with $U,V$ with the middle quotients. Here $R_0$ is the induced map of these copies of $K$.

The extra label line is still the kernel on quotient labels and the same equation $(R\otimes Q)B_S=\eta B_{S'}P$ holds. Conversely the previous block-diagonal lift extends by any $R_0\otimes P,R_0\otimes Q$ in the middle. The two first determinants in (3) therefore acquire $2d$ extra powers of $p,u$ and a common factor $(\det R_0)^d$. All these corrections are one. The character tests in Section 4 remain exact.

For the rank estimate use the equivalent formula for analytic rank from averaging over labels,
$$
 q^{-\operatorname{arank} L} = q^{-(d^2+1)}\sum_{A,b} q^{-\operatorname{rank} L(A,b)} .
$$
This follows directly by averaging a nontrivial additive character of the trilinear form over the other two inputs. The terms with $A=0$ contribute $1+(q-1)q^{-d}$ to the sum. A matrix $A$ of rank $j\ge1$ gives rank at least $tj$ by the diagonal blocks. There are at most $q^{2dj}$ matrices of rank $j$ since each factors through $k^j$. The remaining contribution is at most
$$
 q \sum_{j=1}^d q^{-(d+1)j}
 \le \frac{q^{-d}}{1-q^{-(d+1)}}
 \le (q-1)q^{-d}
$$
for $q>2$. This proves the analytic estimate. 

For the slice claim suppose the tensor vanishes on a product of subspaces of codimensions $\alpha,\beta,\gamma$ on $X,Y^*$ and the labels respectively with sum at most $d^2$. The surviving labels meet the simple summand in dimension $\ell\ge d^2-\gamma\ge\alpha+\beta$. If $\ell>0$ let $j$ be the maximum rank in the corresponding reduced space of $d$-by-$d$ matrices. Factoring through $k^j$ gives $\ell\le 2dj$, whereas the vanishing condition on the two large spaces gives $tj\le\alpha+\beta$, a contradiction. If $\ell=0$ both large spaces are unrestricted and at least one label survives. This contradicts injectivity on labels. Expanding along the labels gives the matching upper bound.
