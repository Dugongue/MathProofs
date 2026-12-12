# Orthogonal orientation survives all three invertible contractions

Fix a finite field $k=\mathbb F_q$ of odd characteristic. A **system** uses named finite-dimensional spaces with independent general linear comparisons, some of which must preserve given nonsingular symmetric pairings. Its constraints are named tensors of order at most three with repeated and dual spaces allowed. For each orthogonal space use identical pairing matrices at the two ends. Different but isometric matrices can be put in these coordinates in polynomial time, with the basis determinants recorded. Choose any subset of the orthogonal spaces and let $\chi$ be the product of the determinants on this subset. Call testing for a comparison with $\chi=1$ the orientation problem.

**Theorem.** In deterministic polynomial time construct two multiplication cubes whose set of comparison determinant triples is exactly
$$
                \{(s,s,s):s=\chi(g)\text{ for a system comparison }g\}.
                \tag{1}
$$
They are concise, have geometric border rank equal to their side $N$, and have an invertible contraction in each mode over $k$. Both algebras are commutative associative local Gorenstein algebras with identity, residue $k$, radical $J$ satisfying $J^5=0$ and $\dim J^4=1$. They are smoothable over the algebraic closure. We have $2(q-1)\mid N$.

Conversely, determining the attainable triples for arbitrary commutative Frobenius multiplication cubes reduces by polynomial-time Turing reduction to the orientation problem. Thus for reductions to ordinary TI decision the following three cases are equivalent under polynomial-time Turing reductions.

* The orientation problem for systems.
* Special-linear TI on the restricted pairs in the theorem.
* Special-linear TI on all commutative Frobenius multiplication cubes, including all minimum-border-rank cubes with an invertible contraction in each mode over the algebraic closure by [TwoSocle, Section 5](TwoSocle.md).

The forward embedding (1) is many-one for the identity test. This identifies the remaining sign problem in the odd-characteristic endpoint of [Frobenius](Frobenius.md). It leaves the general reduction of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) open. For context see [Jelisiejew, Landsberg and Pal](https://arxiv.org/abs/2205.05713) on the 111-algebra and minimum border rank, [*Symmetric Powers: Structure, Smoothability, and Applications*](https://academic.oup.com/imrn/article/2025/18/rnaf277/8262203), and [Li et al., Section 5](https://arxiv.org/pdf/2604.00591#page=30) on average orthogonal comparison. The construction below is worst-case. We check the degeneration on structure constants directly, including the moving quotient. For broader background on tensor operations in families see [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf).

## 1. One orthogonal transformation and a space of quadrics

First replace the system by one orthogonal space $(U,P)$, of even dimension at least two, with named linear, bilinear and trilinear forms. The determinant of the one map $f$ must equal $\chi$. Take an orthogonal direct sum with one copy of each selected orthogonal space, two tied copies of each unselected orthogonal space, and a hyperbolic pair $X\oplus X^*$ for each general linear space. Add fixed lines as necessary. Preserve each summand and each of the two individual isotropic halves by marking their projections $D$ via $P(Dx,y)$. Mark the map identifying any tied copies the same way. Fix the extra lines pointwise by linear forms. Hyperbolic preservation forces inverse dual changes on the paired halves, hence determinant one on the pair. Use projections and the dual identifications to store the given tensors as forms. These operations exactly preserve comparisons on the original spaces. Scalar requirements can be checked directly, or encoded on a fixed line.

We now construct an even-dimensional space $(V,B)$ and a subspace
$$
                \mathcal L\ \subseteq\ (S^2V)^*,\qquad B\in\mathcal L.
$$
The pairing $B$ and the dimensions are the same at both ends. The maps $G$ of interest satisfy
$$
                 G^t B G=\lambda B,\qquad G^*\mathcal L'=\mathcal L
                 \quad(\lambda\in k^\times),
                 \tag{2}
$$
where the second pullback acts on both slots. We will have, for $n=\dim V$,
$$
                  \{\lambda^{-n/2}\det G\}=\{\det f\}.
                  \tag{3}
$$

Use a bipartite graph of spaces with named left and right vertices in the construction. Their names will follow from the subspace itself. Each vertex is either a copy of $U$ or a scalar line. Take $V$ to be their direct sum and $B$ the orthogonal sum of $P$ on the copies and the form $[1]$ on the lines.

Use at least two copies on both sides and sufficiently many to allocate the edges below, with an odd total number of copies. The scalar vertices alone have the edges of a tree with a central left vertex and three arms of lengths $1,2,2h$, where $h$ is sufficiently large and even. This tree has no nonidentity automorphism, and there are $h+2$ scalar vertices on each side. All the allocations below can be made greedily with linearly many vertices in the number of named forms. In particular one can use a fresh noncentral pair of copies for each requested edge between copies beyond the initial stars, followed by enough scalar vertices to assign all the requested copy-to-line edges with distinct line endpoints.

Include in $\mathcal L$ all symmetric diagonal blocks independently. The remaining blocks are cross terms on edges, entered once from left to right with their transposes in the reverse positions. Use no edge twice. The cross subspace is the sum of the following spaces of arrays.

1. Include **one common line** spanned by a single array. It has coefficient one on each scalar tree edge. Between the copies use two stars, from the first left copy to all right copies and from all left copies to the first right copy, using their common edge once. Place $P$ on every star edge. Place each named bilinear form on a separate remaining copy-to-copy edge. Place each named linear form on a separate left-copy to right-line edge, using the scalar coordinate in the other slot.
2. For each named trilinear form $T$, use one further copy-to-copy edge and two left-copy to right-line edges. Use the subspace parametrized by $v\in U$ with entries
$$
                   T(v,-,-),\quad P(v,-),\quad P(v,-).
$$
The slots denoted by dashes use the fixed copy coordinates. These subspaces are independent for different names.
3. For each copy use two further edges to scalar vertices on the opposite side, placing an arbitrary common covector of that copy on both. Reserve their scalar endpoints exclusively for this copy among all copy-to-line edges.

Every nonzero cross array uses at least two edges. For the common line this follows from the tree. For the other summands it follows from their duplicated covectors and the disjoint allocations. Consequently the nonzero rank-one squares $\ell^2$ in $\mathcal L$ are exactly the squares supported on individual vertices. Indeed the support of $\ell$ must be a clique, hence has size at most two, and size two would require a single cross edge. This argument applies over $k$ itself. The maximal linear spaces of covectors with square in $\mathcal L$ are the individual dual blocks, since summing vectors supported on two different vertices is impossible within such a space. Thus any comparison permutes blocks and preserves the graph of nonzero cross projections. Scalar vertices are recognized by dimension. Their tree fixes them all. The reserved endpoints of item 3 now fix every copy.

Each scalar multiplier squares to $\lambda$. Divide $G$ by the multiplier of the central line. It is now an isometry. Pulling back the target common array, every scalar edge must have one common value $\delta$, necessarily a sign. By connectedness the normalized scalar maps are one on the left and $\delta$ on the right. No other summand uses a star edge, so on these edges the isometries satisfy $f_l^t P f_r=\delta P$. They are one common $f$ on the left and $\delta f$ on the right. The remaining entries of the common array now impose the exact linear and bilinear comparisons, since their edges are exclusive to it. In item 2 a target parameter $v'$ must go to $\delta f^{-1}v'$ by the covector entries. The other entry gives precisely
$$
                  T'(fv,fx,fy)=T(v,x,y).
$$
Item 3 is preserved automatically. Conversely any such $f$ works with all scalar multipliers one. The number of right scalar vertices and the dimensions of the copies are even, and the total number of copies is odd. The normalized determinant is therefore $\det f$. This proves (3).

## 2. A short local algebra and a specified quotient

Let $W=\mathcal L^*$ and let $\beta:S^2V\to W$ be evaluation. Write $b\in W^*$ for $B$, so $b\beta(x,y)=B(x,y)$. Let $K=\ker\beta$. It is nonzero since some cross blocks within a side are excluded. Define an algebra $C$ by the following vector space and products, including the identity as displayed.
$$
            C=k1\oplus V\oplus W\oplus kz\oplus K\oplus zK
                            \oplus\text{additional summands}.
$$
Here $V\cdot V=\beta$ and $z$ maps $K$ identically to its copy $zK$. All other products in the radical vanish except for the following padding. Each additional summand is $Y\oplus S^2Y$ with $\dim Y=1$ or $2$, with only $Y\cdot Y$ nonzero, the usual symmetric product. All positive summands of different padding blocks annihilate each other and the preceding radical. Thus $C$ has radical cube zero. Choose the padding so that
$$
                   d=\dim C,\qquad d+1+n/2\equiv0\pmod{q-1}.
                   \tag{4}
$$
The dimensions two and five of the available summands suffice, since every sufficiently large integer is a sum of twos and fives. Use equal choices on both sides.

We have a quotient
$$
        \pi:C\longrightarrow A=k1\oplus V\oplus k\omega,\qquad
                 xy=B(x,y)\omega\quad(x,y\in V),
$$
using $b$ on $W$ and killing the auxiliary summands, including $z,K,zK$. The radical of $A$ kills $\omega$. Let $\tau$ read the $\omega$ coefficient, so $\tau(aa')$ is a perfect product pairing on $A$.

Write $C=k1\oplus U_0\oplus W_0$ with $U_0$ the first generators $V,z,K$ and the padding generators, and $W_0$ their products. The products span $W_0$ and their common radical in $U_0$ is zero, using $K\ne0$ and nonsingularity of $B$. Extend $b$ by zero on the other product blocks. Choose bases starting with a vector of $W$ of $b$-value one followed by a basis of its kernel, and use matching orders, with dual bases in dual spaces.

## 3. Adding a middle orthogonal action

Take the vector space
$$
                       D=C\oplus eA\oplus C^*.
$$
Keep the product on $C$, let it act on $eA$ via $\pi$ and on $C^*$ by the dual regular action, and set
$$
        (ea)(ea')=[x\mapsto\tau(aa'\pi(x))]\in C^*,
            \qquad (eA)C^*=(C^*)^2=0 .
$$
The displayed pairing is $C$-balanced and $C$-linear in each variable, and products of three elements of $eA\oplus C^*$ vanish. This proves associativity. It is a commutative local algebra with radical $J=\operatorname{rad} C\oplus eA\oplus C^*$. Evaluation of the $C^*$ component at one gives a perfect product pairing by duality on $C,C^*$ and by the perfect pairing on $A$.

Write $s\in C^*$ for the residue functional and abbreviate $e1$ by $e$. The notation $V^*$ inside $U_0^*$ uses the indicated direct sum coordinates. Direct multiplication gives
$$
\begin{aligned}
 J^2 &= W_0\oplus eV\oplus ke\omega\oplus kb\oplus U_0^*\oplus ks,\\
 J^3 &= ke\omega\oplus V^*\oplus ks,\\
 J^4 &= ks,\qquad J^5=0 .
\end{aligned}
$$
Indeed $e^2=b$, $bV$ spans $V^*$, and $U_0 W_0^*$ spans $U_0^*$ by the zero common radical. The line $ks$ is the socle by perfection. These formulas give intrinsic data controlling all isomorphisms, even if they mix the original summands.

The fourfold product on $J/J^2$ takes values in $ks$. Its radical $R$ consists of the auxiliary generators $U_0/V$ in the displayed splitting and $W_0^*/kb$. On the quotient $E=(J/J^2)/R=ke\oplus V$ the only nonzero pattern is
$$
                       e\,e\,x\,y=B(x,y)s .
$$
Nonsingularity proves the radical assertion. In $E$ the hyperplane $V$ is intrinsic. For $u\in V$ the pairing $u\,u\,{-}\,{-}$ has rank at most one, whereas for $u$ with nonzero $e$-coordinate its restriction to $V$ is nonsingular of rank $n\ge2$. Thus an algebra isomorphism acts on $E$ by $x\mapsto Gx$ on $V$ and $e\mapsto t e'+u'$ for $t\ne0,\ u'\in V'$. Write $s\mapsto c s'$. The fourfold product implies
$$
                    G^tBG=\lambda B,\qquad c=t^2\lambda.       \tag{5}
$$

The cubic product on $R$ is well defined in $ks$. Indeed representatives of $R$ kill $J^3$, and multiplying three such representatives gives only a socle component by the product table. Its radical is
$$
                              R_0=W^*/kb .
$$
On the auxiliary generators and their dual product blocks the cubic is the symmetric pairing of two generators with a dual product. It has zero radical there by testing a dual against two generators and a generator against a generator and a dual. This uses spanning and zero common radical on each auxiliary block, including $kz\oplus K$ with products $zK$. All of $W^*/kb$ kills this cubic.

Now use one argument from $R_0$ and two arguments lifting $V\subset E$. Their product is a socle value and recovers a space of symmetric forms on $V$ **modulo $kB$**. To verify this, choose representatives of $R_0$ in $W^*$ and of $V$ in the original $V$. The product is exactly evaluation on $\beta$. Changing the $V$ representatives by $R$ does not contribute since $W^*$ kills auxiliary generators and other duals. Changes by $J^2$ in those slots vanish since $R$ kills $J^3$. Changing the $R_0$ representative by $J^2$ contributes only the fourfold product, a multiple of $B$ by the displayed pattern. Thus the recovered image is precisely $\mathcal L/kB$. Together with (5) this forces (2).

Conversely a map satisfying (2) acts on $W$ by transporting $\beta$, fixes the auxiliary spaces in matching bases, and gives an isomorphism $h:C\to C'$ inducing $\bar h:A\to A'$ with $\omega\mapsto\lambda\omega'$. For any nonzero $t$ extend by $t\bar h$ on $eA$ and $c h^{-t}$ on $C^*$, where $c=t^2\lambda$ and $h^{-t}$ means inverse transpose. The product formula verifies the extension.

## 4. No determinant lost in unmarked layers

For an arbitrary algebra isomorphism use the filtration by powers of $J$ and refine the first two layers by the following subspaces. All pairings in this calculation are products into $ks$.

* The identity quotient and the socle together contribute $c$. The spaces $E$ and $J^3/J^4$ pair perfectly and contribute $c^{n+1}$.
* On $J^2/J^3$ the radical of the product is $L_0=\ker(b:W_0\to k)\oplus(U_0^*/V^*)$. It pairs perfectly with $R$ by multiplication of representatives. Indeed the representatives in $R$ kill $J^3$, those in $L_0$ kill $J^2$, and the pairing is duality of $W_0^*/kb$ with $\ker b$ and of auxiliary generators with their duals in $U_0^*/V^*$. This contributes $c^{d-n-2}$.
* The remaining quotient $(J^2/J^3)/L_0$ consists of the line of $b=e^2$, the copy $eV$, and the product line from $W_0/\ker b$. Products of $R$ with first-layer elements disappear in this quotient, as the table shows. Consequently the change on the three pieces is triangular in the displayed order, with diagonal maps $t^2,tG,\lambda$ by (5).

The perfect pairings of complementary layers have identical matrices in the chosen orders at the two ends, since they use the original dual bases or the common pairing $B$. Filtration reorderings cancel. Multiplication gives
$$
       \det(D\to D')=c^d t^{n+2}\lambda\det G
          =t^{2d+n+2}\lambda^{d+1}\det G
          =\lambda^{-n/2}\det G
$$
by (4). In particular $N=2d+n+2$ is divisible by $2(q-1)$. Multiplication by a unit has determinant its residue to the power $N$, hence one. Every three-map comparison between the multiplications of unital commutative algebras has form $(u\phi,v\phi,uv\phi)$ for an algebra isomorphism $\phi$ and two units by evaluating on the identities. Together with (3) this proves (1).

## 5. Smoothing with the quotient retained

We work over the algebraic closure in this section. It is essential to smooth $\pi:C\to A$ together with the algebra. We describe a moving basis argument related to [Smooth, Section 3](Smooth.md).

First choose $n+2$ points of $V^*$ whose evaluations on constants and linear functions are independent as columns, and on which the remaining quadratic evaluation direction is exactly $B$. In some initial coordinates use
$$
                  0,\ e_1,\ldots,e_n,\ a .
$$
Choose all $a_i$ nonzero and $\sum a_i\ne1$. The functional on values given by evaluation at $a$ minus $\sum a_i$ times the respective evaluations at $e_i$ plus $(\sum a_i-1)$ times evaluation at zero kills the constant and linear columns. On products of linear functions its matrix is $aa^t-\operatorname{diag}(a)$, invertible by the determinant lemma. Change coordinates to realize $B$ by congruence. Thus these rows are independent for polynomials of degree at most two. Extend to a set of evaluation points giving an invertible square matrix on all these polynomials, possible over an infinite field. Call this group zero.

Choose a basis $Q_i$ of the kernel $K\subset S^2V$ and lifts $P_j$ of a basis of $W$, with $b$-values $1,0,\ldots,0$. Use a second group of $1+\dim K$ points, with arbitrary functions $Q_i'$ completing the constant function to a basis on that group. Write $\widehat Q_i$ for the concatenation of the evaluations of $Q_i$ on group zero with $Q_i'$ on group one. Use a parameter $r$, fix $M=4$ and take the following columns in the split coordinate algebra on these groups.

* Take $1,z$ with $z$ equal to zero on group zero and $r$ on group one.
* Take $r^{3M}\widehat Q_i$ and $zr^{3M}\widehat Q_i$ for $K,zK$.
* Take $r^{2M}$ times the linear coordinates and $r^{4M}$ times the $P_j$ on group zero, all extended by zero on group one, for $V,W$.

These columns are independent by the two group bases and interpolation at $0,r$. The dimension agrees with the part of $C$ before padding. Multiplication by $z$ uses $z^2=rz$. Products of two linear columns give exactly the required $W$ coefficients and kernel coefficients divisible by $r^M$ before interpolation, which loses at most one power of $r$. All other products of weighted columns have order at least $5M$, while basis conversion costs at most $4M+1$ powers. Thus the product constants specialize to those of $C$ before padding.

Restrict the coordinates to the original $n+2$ points. There use $1$, the same weighted linear columns and the first weighted $P_1$ column for $1,V,\omega$. This is a basis by the quadratic functional above. The other $P_j$ and all $Q_i$ restrict to linear plus constant functions before weighting, so their weighted columns specialize to zero in this basis. The quotient map specializes to $\pi$ on these blocks and the multiplication on the quotient specializes to that of $A$, since the top coefficient of the product of two weighted linear columns is exactly $B$. All higher weighted products vanish at the limit.

For each padding summand take a separate evaluation set on $Y^*$ including zero and giving a basis of evaluations through degree two. Identify its origin with the original origin. Add its linear and quadratic columns scaled by $r$ and $r^2$ respectively, extended by zero away from that group. All nonconstant columns vanish at the origin, so cross products with other groups vanish. The additional columns give exactly the required truncated product in the limit, and restrict to zero on the quotient. This completes the family for $\pi$.

Use the same top functional $\tau$ in the moving quotient basis. The product pairing on that quotient is generically nonsingular by its nonsingular special value. The construction of $D$ uses polynomial operations on the product constants, quotient map and functional, with ordinary transpose for the dual action. It therefore specializes to the displayed $D$. Generically $C$ is split and the quotient retains a subset of its points. At each omitted point the dual adds one square-zero generator. At each retained point the coefficient of $\tau$ on the primitive idempotent is nonzero by perfection, so the new local algebra is a truncated polynomial algebra of length three, with the added $e$ direction squaring to a nonzero multiple of the dual generator. Thus the generic product is a product of length-two and length-three truncated polynomial algebras. Each is smoothable by replacing its defining power with a monic polynomial with distinct roots tending to zero. It follows by closure that $D$ is smoothable. Equivalently the generic point belongs after scalar extension to the closure of split products, so the polynomial equations of that closure also hold on specialization.

The multiplication tensor consequently has geometric border rank at most $N$. The identity gives invertible contractions in the two argument slots and the perfect product pairing gives one in the output dual. This proves concision and the lower bound $N$ as well. The geometric auxiliary points are used solely in the proof. The actual construction in Sections 1–4 is polynomial time over $k$ by linear algebra.

## 6. Reverse reduction, including residue extensions

Here we use the algebra extraction, filtration and local-to-global determinant accounting of [Frobenius, Sections 1–4](Frobenius.md). It suffices to find the determinant set between two local factors for each fixed identification of their residue fields $F$ of degree $d_0$ over $k$. Use this identification to work with the same $F$ on both sides. The induced maps on the intrinsic layers $E_{ij}$ are $F$-linear. The socle multiplier $u\in F^\times$ and the diagonal matrices $M_i$ on $E_{ii}$ satisfy
$$
                      M_i^t P'_i M_i=uP_i
$$
for nonsingular symmetric pairing matrices $P_i,P'_i$ in fixed socle coordinates. The off-diagonal paired determinant contributions over $k$ depend only on $\operatorname{Norm}_{F/k}u$ and known bases and pairings. We must do all diagonal signs on the same comparison.

Try the two representatives $u_0$ of square classes in $F^\times$, using [Residue, Section 1](Residue.md), and introduce a variable scalar map $w$ of an extra $F$-line, required to satisfy $u=u_0 w^2$. Try each value $a\in k^\times$ for $\operatorname{Norm}_{F/k}w$. Impose this norm by the repeated tensor products of lines over $F$ in [Frobenius, Section 3](Frobenius.md). Each power map is forced by bilinear product arrows, and the final one has exponent $(q^{d_0}-1)/(q-1)$. All arrows are expressed over $k$ with residue multiplication and the residue identification included. For the scalar equation one can use the product from two copies of the extra line to the socle with coefficient one at the source and $u_0$ at the target. Thus there is no enumeration of an extension field.

On separate copies of the diagonal layer spaces force maps $L_i$ by multiplication of that extra line with each copy into the original layer, giving $M_i=wL_i$. Then $L_i^t P'_i L_i=u_0P_i$. Use a single orthogonal space, the direct sum of the copies with pairings
$$
          \bigoplus_i\operatorname{Tr}_{F/k}(u_0 P_i)
                 \quad\text{and}\quad
          \bigoplus_i\operatorname{Tr}_{F/k}(P'_i).
$$
Here trace is applied to the values of the $F$-bilinear pairings, yielding perfect $k$-bilinear pairings by trace duality. Force the sum map by inclusions. These isometry conditions follow from the equations already imposed. If there are no copies use the empty product. Otherwise put the pairings in common coordinates by [Residue, Section 3](Residue.md), rejecting incompatible types and recording the determinant adjustments. Query the orientation test for each sign, obtaining the second test by changing target coordinates by a reflection throughout the system (for a nonzero sum space). The exact product of $k$-determinants on the original diagonal layers is the resulting sum-map determinant in the original coordinates times $a^{\sum_i\dim_F E_{ii}}$. Also $\operatorname{Norm}_{F/k}u=\operatorname{Norm}_{F/k}(u_0)a^2$ is fixed. Every true algebra comparison occurs in some trial by taking a square root of $u/u_0$, and the equations prevent spurious sign choices.

The rest uses only changes of bases, products of determinant sets, permutation signs on repeated local factors and unit-multiplication contributions as in [Frobenius](Frobenius.md). All feasibility tests for ordinary systems are orientation tests with empty selected subset. There are polynomially many systems with named tensors of degree at most three. This proves the reverse reduction, and by (1) only smoothable local cubes of socle degree four are needed for the sign queries.
