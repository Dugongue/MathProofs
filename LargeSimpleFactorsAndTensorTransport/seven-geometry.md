# Special-linear isomorphism reduces to absolute simplicity in every pair

Over $k=\mathbb F_3$, the full special-linear three-tensor decision problem reduces by at most seven nonadaptive tests to square trilinear forms for which **every ordered pair is absolutely simple**. More precisely, writing the common dimension as $D$, for each contraction space $\mathcal B$ from one mode to the dual of another,
$$
\dim\mathcal B X>\dim X\quad (0<\dim X<D)
$$
even over an algebraic closure, and every label acts faithfully in the sense that the map from the label space to the matrix space is injective. Hence the coefficient recursion of *Recovering transporter characters inside large canonical flag jumps* cannot even start below budget $D$. This leaves the reduction to ordinary general-linear decision open.

## Construction

Let $T$ be any trilinear form on $V_1,V_2,V_3$ of positive dimensions $n_a$ and fix a nonempty subset $S$ of the modes. We encode the character $\chi_S(g)=\prod_{a\in S}\det g_a$. Put $\epsilon_a=1$ on $S$ and zero elsewhere, $s=\sum_a n_a$ and $m=s+2$. Each new mode consists of a head $H$ and a copy of the same space
$$
R=\bigoplus_{a=1}^3(V_a^{\oplus(m+\epsilon_a)}\oplus (V_a^*)^{\oplus m}).
$$
Call these the positive and negative copies and put $r=\dim R$. Between two copies of $R$ take the label space $L$ of all pairings given by independent scalar multiples of evaluation for every opposite-sign pair of copies of the same color $a$. Use the same coordinate indexing for all three pairs, ordering each pair by mode number.

Take a list of vectors $v_b$ in $L$ consisting of every coordinate vector and the sum of every two different coordinate vectors. Duplicate the first entry if needed to make the list length even. For any two nonzero linear functionals on $L$ some list entry has both values nonzero. Indeed either their coordinate supports intersect, or a sum across the two supports works.

Let $H$ be the product of fields $K_b/k$ of distinct odd degrees greater than $3r+3$, using consecutive odd degrees above that threshold. Set
$$
\pi(x)=\sum_b\operatorname{Tr}_{K_b/k}(x_b)v_b.
$$
On the three enlarged modes use the following form $F_T$, extended by trilinearity.

* On three heads use $\sum_b\operatorname{Tr}(x_b y_b z_b)$.
* On one head and two radicals $R$ use the pairing labeled by $\pi$ of the head.
* On two heads and one radical use zero.
* On three radicals use $T$ on the first positive copy of color $i$ in mode $i$, ignoring all other coordinates.

All sizes are polynomial in $s$. Finite fields of the specified degrees can be constructed deterministically in polynomial time over the fixed prime field by the standard deterministic irreducible polynomial construction of [Shoup](https://www.shoup.net/papers/detirred.pdf).

## Recovering the heads

Over the ground field, each $R$ is exactly the locus of contraction rank at most $2r$. Its contraction has zero head-head block, whereas a nonzero head component produces a head-head block of rank at least the least field degree. Thus any transporter preserves these radical spaces.

In fact it preserves the chosen heads without shifts. Write the three head images as graphs of maps $t_i:H\to R$, parametrized by target head coordinates. Evaluate the identity on two such graphs in modes $i,j$ and a pure negative vector of color $a$ in mode $k$. The three-radical term vanishes. Fix a particular negative copy $c$ in mode $k$. The resulting equation is
$$
\sum_d \pi(y)_{dc}\, t_i(x)^+_{a,d}
+\sum_d \pi(x)_{dc}'\, t_j(y)^+_{a,d}=0,
$$
where the two sets of coordinates refer to their respective pair orderings. If the column indexed by $c$ in the second term vanishes, varying $y$ forces every displayed component of $t_i(x)$ to vanish. The kernels of two different such column projections in $x$ sum to all of $H$ by surjectivity of $\pi$. Thus the positive parts are zero for every mode. Repeating with positive test vectors gives the negative parts, since the three-radical term now also vanishes.

The head maps are therefore transporters of the trace form. They are componentwise $x_b\mapsto u_{i,b}\sigma_b(x_b)$, with a common field automorphism per block and $\prod_i u_{i,b}=1$. Indeed the perfect trace pairing converts the first two maps into a multiplication isotopy. Evaluation at the units and division by their images gives a common algebra automorphism, and trace invariance forces the third map. Distinct degrees exclude permutations.

Each head map preserves $\ker\pi$ by the one-head equations and independence of the pairings. On each block it preserves the trace-zero hyperplane, so trace nondegeneracy gives $u_{i,b}\in k^\times$. The induced action on $L$ preserves each listed line, so is scalar $\lambda_i$, and every $u_{i,b}=\lambda_i$. Thus $\prod_i\lambda_i=1$. Every head determinant is one by the even total head dimension and odd orders of the field automorphisms.

Individual evaluation pairings now transform by the scalar $\lambda_k^{-1}$ when mode $k$ is the head. Their left and right kernels force each copy to transform separately, since each coordinate kernel is preserved. Varying the opposite copy shows all positive copies of color $a$ in mode $i$ have one map $g_{i,a}$ and the negative copies one map $h_{i,a}$. The equations $h_{j,a}^t g_{i,a}=\lambda_k^{-1} I$ for distinct $i,j,k$ imply
$$
g_{i,a}=\lambda_i g_a,\qquad h_{i,a}=\lambda_i g_a^{-t}.
$$
The three-radical equation says exactly that the $g_a$ transport $T$. Conversely every such triple lifts with identity heads. The determinant in mode $i$ is $\lambda_i^r\chi_S(g)$. Their product is exactly $\chi_S(g)$, even when $r$ is odd. Therefore a special-linear lift exists precisely when some original transporter has character $+1$, by taking identity heads for sufficiency.

On a nonempty transporter the three signs form an affine subspace in binary coordinates. It contains zero precisely when every nonzero linear functional attains zero, by separation from a linear subspace. Empty transporters fail every test. This proves the seven-test assertion directly, with no conciseness hypothesis on the input. A zero-dimensional mode makes the entire form zero and is immediate. One can even recover the whole sign image by testing both values of each character, changing a target basis by determinant minus one in a selected original mode for the negative test.

## Strict expansion over the ground field

Fix two modes as source and target and the remaining one as label. Write $Y=\mathcal B X$, $A=X\cap R$, $B=\operatorname{pr}_H X$, $a=\dim A$. Let $P$ be the set of field blocks supporting $B$, let $p$ be their total dimension, and put $d=p-\dim B$.

The projection of $Y$ onto $H^*$ contains the full dual of these blocks, by varying pure head labels. Moreover $Y\cap R^*$ contains the images of $A$ by all the pairings in $L$. For each color take the spans of the coordinates of $A$ on its positive and negative copies, of dimensions $u_i,w_i$. The latter images span a space of dimension $\sum_i(mu_i+(m+\epsilon_i)w_i)$, whereas $a\le\sum_i((m+\epsilon_i)u_i+mw_i)$. Thus
$$
\dim Y\ge p+a-s.
$$
If strict expansion fails then $d\le s$.

Suppose first $A\ne0$. Projecting the images from $A$ under radical labels onto $H^*$ gives a subspace of $\pi^*L^*$ of dimension at least $m$: vary the opposite copies against any nonzero coordinate. At most $s$ dimensions can survive outside the blocks $P$, by the preceding bound and failure of strict expansion. Thus some nonzero functional in $L^*$ pulls back to a vector supported on $P$. By the simultaneous nonvanishing property the vectors $v_b$ for $b\in P$ span $L$. In particular $P$ is nonempty.

Every block in $P$ is supported by $X\cap H$, since the latter has codimension at most $d+r$ inside the sum of these blocks, less than each block dimension. Pure head labels acting on $X\cap H$ therefore give the full dual on $P$ **inside** $Y$. Also $\pi(X\cap H)$ need not be large, but $\pi(B)$ has codimension at most $d<m$ in $L$.

The projection of $Y$ onto $R^*$ must be full. Indeed any annihilating vector in the target radical, tested against negative labels and all of $X$, must have zero positive part. Otherwise varying the opposite negative copies gives at least $m$ independent linear constraints on $\pi(B)$, since the three-radical term vanishes. With positive part zero the same argument using positive labels kills the negative part. Hence $\dim Y\ge p+r$. Failure of strict expansion forces $a=r,d=0$. Then all of $R$ lies in $X$, so the head projection contains $\pi^*L^*$ as well. Every block occurs in its support, forcing $P$ to be all blocks, hence $X$ is full.

If $A=0$ and $X\ne0$, failure forces $d=0$. Again $X\cap H$ supplies the pure dual on $P$. Since $B$ is the full sum of these nonempty blocks, $\pi(B)\ne0$. Testing negative or positive radical labels gives a nonzero radical projection of $Y$: if the available pairings only use positive labels, project onto the negative target copies so that the three-radical term disappears. This is a contradiction.

## Absolute simplicity

The endomorphism algebra of this labeled matrix tuple is scalar. An endomorphism consists of maps $C,D$ on the first two modes satisfying $F_T(Cx,y,z)=F_T(x,Dy,z)$ for all arguments, with modes reordered as needed. Strict expansion implies every nonzero endomorphism is invertible: the kernel and image pairs are subrepresentations, and the two dimension inequalities must both be equalities by rank-nullity. Here the target endomorphism is $D^t$, and the full source has full image by the pairings and trace. Thus $C,D$ preserve $R$ by the same contraction rank test.

Using three heads shows the induced maps on $H$ are multiplication by the same element $u\in H$, by trace nondegeneracy. For $x$ in the first radical, $y$ a head and $z$ a negative label, the identity gives
$$
\pi(y)(Cx,z)=\pi(uy)(x,z).
$$
The possible radical shift of $Dy$ contributes zero against a negative label. Choose a pairing coordinate using a negative label and any block $b$ on which this coordinate of $v_b$ is nonzero. Restrict $y$ to this block and choose $x,z$ supported on the corresponding copies with evaluation one. This forces $u_b$ to be a ground-field scalar by trace nondegeneracy. The endomorphism minus that scalar identity now has a singular head quotient, so must vanish.

Finally, over the algebraic closure any positive deficiency has a unique largest maximizing subspace by submodularity, hence descends by Frobenius and is impossible. If a proper nonzero tight subspace exists, take one of least positive dimension. Its distinct Frobenius translates are simple tight subrepresentations. Their sum descends and is tight, so is the whole tuple. This sum is a direct sum after discarding redundant summands: intersections of tight subrepresentations are tight by the dimension formula and nonnegative expansion, and a minimal tight summand meeting a partial sum nontrivially is contained in it. A proper such summand would therefore give a nonscalar projection, contradicting scalar endomorphisms, which persist under field extension by linearity of the equations. This proves absolute simplicity. Injectivity in every label follows already from the contraction rank test and nondegeneracy of the individual evaluation pairings.
