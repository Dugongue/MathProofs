# Everywhere locally isomorphic cubic cohomology with arbitrary global invariant schemes

There are smooth rational affine cubics over the rationals whose cohomology representations are isomorphic over **every completion, at every coefficient prime**, but between whose first positive cohomology groups there is no nonzero global intertwiner. Even the scheme of invariant subspaces of a single rank can be prescribed independently on the two sides. One can choose one side to have an invariant plane over all coefficient fields, and the other to have none over any algebraically closed coefficient field.

The examples below have scalar global endomorphisms. They also distinguish rational from real mixed Hodge theory. They use neither special-value conjectures nor a local-to-global conjecture.

## 1. The theorem

Fix $n,d\ge2$, and positive bounds $D,H$. For every closed scheme $X\subset\mathbb P^{n-1}_{\mathbb Q}$ cut out by degree-$d$ forms there is a smooth geometrically integral, geometrically factorial, rational affine cubic hypersurface $C_X/\mathbb Q$. There are common integers $j,r$ with the following properties. Write

$$
V_{X,\ell}=H^j_{\mathrm{et}}(C_{X,\overline{\mathbb Q}},\mathbb Q_\ell).
$$

* For every prime $\ell$ and every place $v$ of $\mathbb Q$, the restrictions of all the $V_{X,\ell}$ to $G_{\mathbb Q_v}$ are isomorphic. This includes $v=\ell$ and all ramified places. For all but finitely many $\ell$ the corresponding integral lattices are isomorphic locally at **every** $v$. The finite exceptional set is independent of $X$.
* For every $\ell$ and every number field $F$ of degree at most $D$, the full scheme of rank-$r$ subspaces of $V_{X,\ell}$ invariant under $G_F$ is $X_{\mathbb Q_\ell}$. The global Hom spaces are

$$
\operatorname{Hom}_{G_F}(V_{X,\ell},V_{Y,\ell})
=\begin{cases}
\mathbb Q_\ell\,1 & X=Y,\\
0 & X\ne Y .
\end{cases}
\tag{1}
$$

  Distinct here means distinct as embedded closed schemes. The same conclusions hold over any finite extension of the base number field $\mathbb Q$ with solvable normal closure, of any degree. The invariant scheme is defined by the actual equations from the tautological subbundle to the quotient, retaining all infinitesimal structure.
* In degree $j$ the real mixed Hodge structures are all isomorphic, even retaining complex conjugation from the real variety. The rational mixed Hodge structures satisfy (1) with $\mathbb Q$ in place of $\mathbb Q_\ell$.
* The complex points have the same homotopy type, a wedge of spheres of connectivity at least $H$, with first positive cohomology in degree $j$. The cubics have a common ambient dimension and are pairwise piecewise isomorphic over a common localization of $\mathbb Z$. Thus their point counts agree over all finite extensions at each remaining prime. In every other degree the global rational cohomology representations already agree.

The Hom formula in fact holds over **all** number fields. Fixing the dimensions on the two weight grades also recovers $X$ over every number field in the Galois problem and over $\mathbb Q$ in the Hodge problem (Section 8). Section 9 prescribes invariant schemes even over prime-power rings.

Every finite list of projective schemes over $\mathbb Q$ fits in one such format by projective embeddings, padding and multiplication of equations by all monomials needed to reach a common degree. One may also vary $X$ over infinitely many inputs of fixed format.

The starting points are the two geometric constructions in [OpenAI, *The least higher Chow degree of an extension*, Lemmas 11.5 and 11.7](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XVI.A/paper.pdf) and the [invariant Grassmannian construction](../ProjectiveSchemesAndLimits/Cubics.md). The latter compares local representations away from the coefficient prime. At the coefficient prime an entire matrix of local logarithms intervenes. We arrange the equations so that **every possible value of that matrix** can be handled by a change of basis. The argument does not have to decide which logarithms vanish.

## 2. Preserving the scheme while making all pairs of contractions surjective

We first construct, in common rational spaces $A,B,U$ with dimensions $a,b,q$, injective maps

$$
i_X:A\longrightarrow B\otimes U
$$

with three properties.

1. The rank-one locus in $\mathbb P(i_X A)$ is $X$ as a scheme, and distinct inputs give distinct subspaces.
2. Every nonzero element of $(i_X A)^\perp\subset B^*\otimes U^*$ has matrix rank at least three, even over the algebraic closure.
3. The maps have integral matrices. Outside a fixed finite set of primes they remain split injections and property 2 holds on all geometric residue fibers.

**The initial subspace.** Let $A_0$ have one coordinate $x_\beta$ per degree-$d$ monomial in $n$ variables. For an input take a basis of the integral lattice of degree-$d$ forms vanishing on $X$, padded with zero rows to $\dim A_0$. Form a matrix with $n$ rows and the following columns.

* $(x_{\alpha+e_i})_{i=1}^n$ for every degree-$(d-1)$ monomial index $\alpha$,
* $g(x)e_1$ and $g(x)e_2$ for each row $g$ of the padded list, using the linear evaluation on the monomial array.

The image $L_X$ is a subspace of a fixed matrix block $S=B_0\otimes U_0$. Projection onto selected entries of the first columns recovers the entire input array integrally. The rank-one locus in $\mathbb P(L_X)$ is exactly $X$. Indeed, on a chart with a unit entry the minors say all columns are multiples of one vector $v$ with $v_s=1$. Then $x_{\alpha+e_i}=v_i x_{\alpha+e_s}$, so $x_\beta=v^\beta x_{de_s}$ and the last factor is a unit. The two columns for each $g$ force $g(x)=0$. The inverse is the Veronese map. This local argument works over rings with nilpotents. The intrinsic set of degree-$d$ equations determines $X$, so equality of the subspaces forces equality of the inputs.

**The enlargement.** Embed the fixed block $S$ in $T=B\otimes U$ by coordinate inclusions, taking both dimensions large. Choose an integer $e$ with

$$
2(b+q-2)\le e,\qquad e+\dim S+b+q-2\le bq .
$$

There is a rational $e$-plane $P\subset T$ such that $P\cap S=0$, the image of $\mathbb P(P)$ in $\mathbb P(T/S)$ misses the closure of the projection of the Segre variety from $\mathbb P(S)$, and $P^\perp$ has no nonzero matrix of rank at most two. Indeed the projected variety has dimension at most $b+q-2$, and the projective variety of matrices of rank at most two has dimension $2(b+q-2)-1$ by choosing the image plane and a map into it. The two inequalities give disjointness for general planes in the respective Grassmannians. On the open of planes disjoint from $S$ the projection to the quotient Grassmannian is dominant by lifting bases. The two open conditions therefore hold simultaneously, and rational points are dense by the affine chart.

Set $i_X A=P\oplus L_X$ using a fixed integral basis of a lattice in $P$ and the displayed parametrization of $L_X$. The projection argument excludes new geometric rank-one points. It also excludes first-order motion in the $P$ direction. At a rank-one point of the block, every tangent vector to the affine Segre cone is the derivative of a curve $(v+t v')\otimes(w+t w')$. If its image modulo $S$ is nonzero, the projective image of that derivative belongs to the closed projected variety by taking the limit along the curve. Thus no nonzero $P$ component can occur.

For scheme equality first intersect the Segre variety with $\mathbb P(P\oplus S)$. It contains the smooth smaller Segre in $\mathbb P(S)$. The tangent calculation shows equality of tangent spaces there, since inside the block the minors are precisely the smaller Segre equations. In the smooth ambient projective space the smaller Segre ideal has generators with independent linear parts locally. Hence the restricted minors span its minimal generator space and generate the ideal by Nakayama's lemma. Intersect now with $\mathbb P(P\oplus L_X)$ to obtain the claimed equality even for singular $X$. The integral injection follows outside one finite set by a nonzero minor of the projection of $P$ modulo $S$ and the selected entries recovering $A_0$. The rank assertion spreads out by properness of the projective incidence for $P^\perp$, independently of $X$.

Write $M_k:A\to B$ for the $q$ columns. Given a finite-dimensional space $J$ and one or two independent tensors $\lambda_i\in J^*\otimes U^*$, the stacked map

$$
J\otimes A\longrightarrow B^{\oplus t},\qquad
w\otimes x\longmapsto
\left(\sum_k\lambda_{ik}(w) M_k x\right)_{i=1}^t
\quad (t=1,2)
\tag{2}
$$

is onto. A relation with coefficients $b_i^*\in B^*$ would put $\sum_i b_i^*\otimes\lambda_i(w)$ in $(i_X A)^\perp$ for every $w$. Its rank is at most two, so it vanishes for every $w$. Independence forces all $b_i^*=0$. This holds on the good residue fibers as well.

## 3. A symmetric group with abelian local images

Choose an odd prime $m\ge5$ with $m>D+1$ and $h=m-1>a-1+b$. Let $K$ be generated by a root of $z^m-z-1$ and $E$ its normal closure. Modulo $m$ Frobenius on the roots acts by translation by one, proving irreducibility. At any finite prime the polynomial has at most one repeated root, and that root has multiplicity two if present. Indeed at primes dividing $m$ or $m-1$ the polynomial and its derivative have no common root. Else a common root must satisfy $(m-1)z=-m$ and the second derivative is nonzero there. In particular characteristic two was already excluded in the first case.

Thus inertia permutes at most two letters. The group generated by all finite inertia groups is the full Galois group, since its fixed field is unramified at every finite prime and Minkowski's discriminant bound excludes a nontrivial such field over $\mathbb Q$. A transitive group generated by transpositions is $S_m$, by connectedness of the graph of transpositions. Each decomposition group is abelian, since its inertia has order at most two and is central, and the quotient is cyclic. The same conclusion at infinity is immediate.

Write $W$ for the augmentation space of the $m$ letters. For each $1\le k\le q$ choose two separate rational primes splitting completely in $E$, all different, by Chebotarev. At each such $p$, choose a generator $\beta_p$ of a positive power of one prime of $K$ above $p$ by finiteness of the class group. Set

$$
u_k=\prod_{p\text{ chosen for }k}\frac{\beta_p^m}{N_{K/\mathbb Q}\beta_p}.
$$

Each $u_k$ has norm one. At a supporting prime, its valuations on the letters are a positive multiple of a permutation of $(m-1,-1,\ldots,-1)$, and all other $u$'s are units. For each $1\le c\le b$, $1\le i<a$, let $\rho_{ci}$ be the product of two further completely split primes. Use disjoint pairs away from all previous supports. Set $\rho_{ca}=1$. These pairs will force scalar endomorphisms.

In $Y=(\mathbb G_m)^b\times\mathbb A^1$ put a union $Z_X$ of $a$ disjoint copies of $\operatorname{Spec}K$, using distinct integral translates of a primitive element as last coordinates with disjoint conjugate sets. On copy $i$ the torus coordinates are

$$
P_{ci}=\rho_{ci}\prod_{k=1}^q u_k^{(M_k)_{ci}}.
\tag{3}
$$

Let $R$ denote $\mathbb Q_\ell$ or, where indicated, $\mathbb Z_\ell$. Suppress scalar extension in the notation. The dual of the relative degree-one cohomology of this pair, denoted $P_X$, is an extension

$$
0\to B(1)\to P_X\to D_0=(W\otimes A)\oplus T_0\to0,
\qquad T_0=R^{a-1}.
\tag{4}
$$

The quotient is the space of degree-zero combinations of marked points. For $T_0$ use the average on each copy minus the average on the last copy, inverting $m$ integrally. The torus supplies $B(1)$.

We recall precisely the geometric conversion used here. [Sections 4–5 of the cubic construction](../ProjectiveSchemesAndLimits/Cubics.md) apply to these pairs. In affine space present the torus by $x_c x'_c=1$. Cut out the points on it by the polynomial of the last coordinates and $b$ interpolation equations for (3). The last coordinates are fixed and separable, so these equations have independent differentials. In the flag construction $f=Ha$ there, $a$ is the column defining the torus and $f$ the equations on it. The resulting complete intersection has first positive cohomology $H^1(Y,Z_X)(-b)$ in degree $2b$. The conversion of that complete intersection to a single cubic adds the common shift $2s+2$ and twist $-s-1$ for sufficiently large $s$. Thus

$$
j=2b+2s+2,\qquad V_{X,\ell}=P_X^\vee(-b-s-1).
$$

Only the interpolation coefficients vary. All coordinates in (3) are units away from fixed primes. The same monomial list, good base localization and arbitrarily high connectivity work uniformly. The piecewise comparison uses translation by the inverse marked section over its finite étale parameter scheme, unchanged by the extra factors $\rho_{ci}$. The other positive cohomology groups are shifted higher cohomology of the split torus. The same conversion applies to mixed Hodge structures by the localization and transverse Gysin sequences for algebraic pairs, with their Tate twists. Equivalently the natural cofiber comparisons of XVI.A, Lemmas 11.1, 11.5 and 11.7, can be taken before realization. The integral étale comparison uses smooth-pair purity at finite coefficient levels and inverse limits, as in the cited construction.

## 4. Global separation

Choose compatible roots in the Kummer description of (4). Specifically, the torsors of $\ell^s$-th roots of the torus coordinates lift to relative classes after choosing roots at all marked points. Galois acts on the choices by ratios, modulo the common constant. Duality gives the off-diagonal block of (4) up to a common sign. Choose roots on each conjugate of $u_k$ with product one, possible by choosing the last as the inverse of the product of the others. Use the same roots for all copies and the same rational-prime roots across the letters of each copy. Thus every off-diagonal block lies in

$$
\mathcal N_X=
\left\{w\otimes x\longmapsto\sum_k\lambda_k(w)M_kx\mid \lambda_k\in W^*\right\}
\oplus\operatorname{Hom}(T_0,B).
\tag{5}
$$

The norm-one part vanishes on the averages and the rational-prime part vanishes on $W$. In particular the scalar coefficients of the $M_k$ in this expression are common across the family.

In the group algebra image, the span of differences of pure shears from the identity contains all of (5). Indeed use the inertia at a supporting prime away from $\ell$. It acts trivially on both graded terms and gives the valuation vector times the surjective $\ell$-adic tame character, since units have prime-to-residue-characteristic roots over the maximal unramified extension. Permuting the prime above it gives all permutations of the vector, which span $W^*$. The two supporting primes of each $\rho_{ci}$ similarly supply the elementary map on $T_0$, using whichever prime differs from $\ell$.

After restriction to any finite extension of $\mathbb Q$ the inertia intersections have finite index, so the rational span is unchanged. If $[F : \mathbb Q]\le D$, the image on the letters contains $A_m$ by simplicity and the action on at most $D$ cosets. The same holds when the normal closure is solvable. Subtract (5) from group elements to obtain the diagonal actions. An element of $G_{EF}$ with nontrivial cyclotomic character separates the kernel in (4) from the quotient. The span on $W$ contains all matrix units since $A_m$ is doubly transitive, hence the augmentation representation is absolutely irreducible by the commutant dimension formula. Averaging separates the trivial part. These arguments are valid on direct sums of any two members, with the **same** shear coefficients and the same diagonal operations on both.

An invariant subbundle of rank $h+1$ in $P_X$ therefore has the form $L(1)\oplus(W\otimes U')\oplus T'$ by the diagonal projectors and matrix units, also over test rings. Locally $U'$ must have rank one since $h>b+a-1$. The other ranks sum to one. The joint kernel of the arrows is zero, forcing $L$ to have rank one and $T'=0$. Thus the only remaining condition is $M_k U'\subset L$ for all $k$. This identifies the scheme with the rank-one locus in Section 2. Indeed locally a unit entry of the matrix determines the image line, and the minors then give exactly the containment conditions. Taking annihilators gives the desired rank $r=ma-1+b-(h+1)$ in the actual cohomology.

An intertwiner of (4) is diagonal with blocks $b_0,1_W\otimes f,t_0$. Commuting with every simultaneous elementary shear $T_0\to B$ forces $b_0,t_0$ to be one common scalar $\lambda$, since both spaces are nonzero. The other shears require $i_Y f=\lambda i_X$. The images have equal dimension, so a nonzero scalar forces equality of the embedded inputs. If $\lambda=0$, injectivity forces $f=0$. This proves (1), also after duality.

## 5. Every local representation, including the coefficient place

Fix a finite place $p$, a prime $\ell$ and a completion $L$ of $E$ above $p$. Put $\Delta=\operatorname{Gal}(L/\mathbb Q_p)$, an abelian group. We will change coordinates only on $W\otimes A$, leaving both $T_0$ and $B(1)$ fixed on the graded pieces.

Over $G_L$ the quotient of (4) is trivial. By Kummer theory the extension class is a $\Delta$-equivariant map

$$
D_0\longrightarrow B\otimes R_L,\qquad
R_L=\left(\varprojlim_s L^\times/(L^\times)^{\ell^s}\right)\otimes_{\mathbb Z_\ell} R.
$$

The action on $R_L$ here is the natural field action. Equality of such restricted classes after a $\Delta$-equivariant change of source is enough over $\mathbb Q_\ell$, by restriction and corestriction, or by inflation-restriction. Integrally we use this only when $\ell$ does not divide the group order. Equality of extension classes gives the required isomorphism of middle terms, allowing a change of the vector space splitting.

**Rational comparison.** For $R=\mathbb Q_\ell$ the valuation contributes one trivial line. For $p\ne\ell$ there is nothing else, since principal units are pro-$p$ and residue units finite. For $p=\ell$ the units contribute the regular representation of $\Delta$. Indeed the logarithm on sufficiently deep units gives an open lattice in $L$ and the normal basis theorem applies. The valuation sequence splits over the coefficient field by averaging.

Pass temporarily to a finite splitting field for $\Delta$ over $\mathbb Q_\ell$. Each character $\chi$ in $R_L$ therefore occurs at most twice. On the $\chi$-space $J$ of $W$ the map on $J\otimes A$ has one or two components

$$
w\otimes x\longmapsto\sum_k\lambda_{ik}(w)M_k x
$$

in copies of $B$, or none. The tensors $\lambda_i$ are independent of $X$. They are obtained by taking the coordinates of the local Kummer classes of the conjugates of $u_k$ and pairing with $w$. The $T_0$ part, coming from the rational primes, is identical for all $X$.

After a common change among the copies of the same character in $R_L$, retain a basis of the rows $\lambda_i$ and zero rows. By (2) the retained map is onto the full sum of the corresponding copies of $B$. Thus the image of the original map on $J\otimes A$ is independent of $X$, even if there are unexpected relations among the local logarithms. Two maps onto the same image differ by an invertible change on their source. This change commutes with $\Delta$ on each character space. Together with the identity on $T_0$ it identifies the restricted classes. The change descends in the sense of existence over $\mathbb Q_\ell$. Indeed the intertwining equations on the source are linear over that field, and the determinant is nonzero somewhere on their solution space after scalar extension, hence already at a rational point over this infinite field.

At the real place rational representations of the group of order two are semisimple, so agreement of the graded pieces suffices. This proves all the rational local claims.

**Integral comparison with a uniform exceptional set.** Exclude the primes in Section 2, primes at most $m$, ramified primes of $E$, all supports in (3), and primes dividing the orders of the residue unit groups of $E$ over those supports. Work over $\mathbb Z_\ell$ for any remaining $\ell$.

For $p=\ell$ the extension $L/\mathbb Q_\ell$ is unramified and all the entries in (3) are units. The logarithm identifies the pro-$\ell$ part of the units with $\ell\mathcal O_L$. It is free of rank one over the integral group ring of $\Delta$, by lifting a normal basis of the finite residue extension and reducing the determinant modulo $\ell$. For $p\ne\ell$ at a support, the pro-$\ell$ completion has only the valuation part by our exclusions. For all other $p\ne\ell$ only the residue units can contribute to the classes, and their $\ell$-primary part is a single finite cyclic group, possibly zero. This last case cannot simply be discarded in an integral comparison.

Extend to the integers of a finite unramified splitting field for the characters of $\Delta$, which has order prime to $\ell$. The character idempotents split the lattices. In each character the relevant target factor in $R_L$ is now either zero, a free line or a cyclic module of length $e$. There is therefore just one row $\lambda$ to consider. In the cyclic case this assertion also follows by decomposing the scalar extension of a cyclic module over a local ring by the character idempotents. If the row is nonzero, divide its entries by their largest common power $\ell^v$, working modulo $\ell^{e-v}$ in the finite case. The resulting row is nonzero modulo $\ell$. By the residue version of (2), the divided map onto copies of the target line indexed by a basis of $B$ is surjective modulo $\ell$, hence surjective. The original image is precisely $\ell^v$ times that target, independently of $X$.

For clarity, the coordinate changes exist integrally over the **original** ground ring. In a character component, two maps from a free module onto that common image differ by a source automorphism. For a finite image first lift the divided matrices to the discrete valuation ring. A maximal minor is a unit, and each lift can be reduced to the same projection by column operations. For descent take one character per Frobenius orbit over the unramified ring generated by its values. Its idempotent, the character summand of the source and the relevant cyclic or free target are defined there. The preceding operations can be made there because the rank test holds over the algebraic closure of the residue field. Use the conjugate change on every conjugate summand. Their direct sum is Frobenius invariant and so is defined over $\mathbb Z_\ell$. The invariant extension comparison above finishes the proof. At infinity use averaging since $\ell$ is odd.

## 6. Logarithms and absolute separation

Here is a strengthening of (1). **The Hom formula holds over every number field**, without any bound or solvability restriction. We give the underlying linear argument since it also applies to rational Hodge theory.

Suppose maps $b_0$ on $B$ and $g$ on $D_0$ intertwine all the labeled arrows (5) for $X$ and $Y$. The arbitrary arrows on $T_0$ imply that $g$ carries $W\otimes A$ into itself, and that its induced map on $T_0$ and $b_0$ are a common scalar $\lambda$. The arrows on $W\otimes A$ kill the component of $g$ from $T_0$ into that space because their common kernel there is zero. Taking a basis of $W$ and using one dual coordinate at a time gives

$$
i_Y((gz)_j)=\lambda i_X(z_j)
\qquad (z\in W\otimes A)
$$

for every coordinate $j$. This forces both maps to vanish for distinct inputs and both to be scalar for equal inputs. For every finite $F$ the inertia argument still gives all simultaneous arrows and the cyclotomic argument still separates $B$ from $D_0$. No action on the letters is needed for this conclusion.

**Hodge comparison.** Work first in relative Betti homology with its sequence (4). Fix complex logarithms $l_{k,\sigma}$ of the conjugates $\sigma(u_k)$ with sum zero for each $k$, and real logarithms $s_{ci}$ of $\rho_{ci}$ for $i<a$, setting $s_{ca}=0$. A lift of a degree-zero combination of marked points is obtained by taking the corresponding combination of paths from one basepoint, with torus coordinates starting at one and ending with the logarithms

$$
s_{ci}+\sum_k(M_k)_{ci}l_{k,\sigma}.
\tag{6}
$$

Such paths exist by the exponential cover. The periods of the relative forms $d x_c/x_c$ are (6) on those paths and $2\pi i$ times the identity on the coordinate loops. These forms span $F^1$ in relative cohomology. Indeed they give logarithmic representatives on the product compactification, restrict to zero on the points and give a basis after passing to the torus. The kernel of restriction to absolute cohomology has type $(0,0)$.

Consequently, over $k_0=\mathbb Q$ or $\mathbb R$, maps on the two weight pieces lift to a mixed Hodge morphism precisely when they intertwine the period maps $D_0\to B\otimes(\mathbb C/2\pi i k_0)$ over $k_0$. In fact the annihilator of those forms is the zeroth filtration step in homology. Its graph in the chosen splitting has matrix minus the path periods divided by $2\pi i$. The off-diagonal block of a lift must correct the difference of the two graphs, and this is possible uniquely if the correction has entries in $k_0$.

Over $\mathbb Q$, the $s_{ci}$ with $i<a$ and the $l_{k,\sigma}$ with one letter omitted per $k$ are independent modulo $2\pi i\mathbb Q$. Clear denominators and exponentiate a relation. Valuations at the separate rational supports first kill the coefficients of the $s_{ci}$. For each $k$, permutations of the valuation vector then force the coefficients on its letters to be constant, and the omitted coefficient is zero. In (6) these independent periods have precisely the simultaneous coefficient maps spanning (5). Indeed elimination of the last letter gives differences of coordinate functionals forming a basis on $W$, and the $s_{ci}$ act on the averages. The preceding linear argument gives (1) for rational mixed Hodge structures.

Over $\mathbb R$ only the real parts survive. On $T_0$ they are fixed. On $W\otimes A$ they vanish on the negative eigenspace for the permutation of letters by conjugation. On the positive eigenspace the row of log absolute values is common to the inputs and is either zero or gives a surjection to $B$ by (2). Change coordinates on this positive source alone to identify the real period maps. This gives a real mixed Hodge isomorphism compatible with the geometric involutions. Indeed conjugating the lift by these involutions on both sides preserves the filtration condition since both exchange the filtration with its conjugate. It has the same graded maps, so uniqueness applies. Duality and the common twist give the assertions for the cubics.

In particular distinct cubics in the family are not isomorphic even over $\mathbb C$. Every algebraic morphism between two distinct members acts by zero in degree $j$, although topological homotopy equivalences exist.

## 7. The same subquotients in spite of zero Hom

At each coefficient prime and over any number field, every $V_{Y,\ell}$ is a subquotient of a finite direct sum of copies of any one $V_{X,\ell}$. In particular the two generate the same category under finite sums and subquotients alone. There is even a common bound of $N^2$ copies, where $N=ma-1+b$ is the cohomology dimension.

Indeed consider the algebra spanned by the simultaneous Galois matrices on the two objects. It acts faithfully already on the first. For the extension model all diagonal blocks are identical across inputs and all off-diagonal blocks have common coefficients in (5). These coefficients are uniquely recoverable on the first object. A nonzero relation among the $M_k$ would contradict (2) with $J$ one-dimensional. This proves faithfulness, also for the dual with common twist by applying the same argument to linear combinations of inverses followed by transpose and scalar multiplication. The left regular module of this algebra embeds into $N$ copies of the first object by evaluating on a basis. The second object is a quotient of $N$ copies of the regular module by evaluation on its own basis. Composing gives the assertion.

**A simultaneous version using a further preprint result.** For this paragraph invoke [OpenAI, *Galois density at one prime and extensions by positive twists*, Theorem 2.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XVI.B/paper.pdf). This input is unnecessary for Sections 1–6 and the preceding Galois assertion. In its category of simultaneous realizations over $F$, the same $N^2$ bound works, with one diagram over $\mathbb Q$ for every realization. For the fields in the invariant-scheme assertion of Section 1 the rank-$r$ scheme stable under the Betti tensor group is already $X$ over $\mathbb Q$.

To see the descent, take the rational algebra spanned by the Betti tensor group on the direct sum, meaning the annihilator of all matrix linear functionals vanishing identically on that group. This construction commutes with scalar extension by taking the kernel of the linear map to the coordinate ring before dualizing. By the cited density theorem its scalar extension is precisely the simultaneous algebra used above. Faithfulness on the first factor reflects back to $\mathbb Q$. The regular module argument now takes place over $\mathbb Q$, and its subspaces and maps are invariant under the tensor group. Tannakian duality gives the asserted diagram.

For the scheme assertion one must also identify its rational form. Use the path lifts (6) and coordinate loops as Betti coordinates in the relative model. Under Betti–étale comparison the roots of the marked coordinates in Section 4 can be taken to be the exponentials of (6) divided **in the exponent** by $\ell^s$. Indeed lifting the paths under the power map gives exactly those endpoints and the loop generator gives the compatible roots of unity. Equivalently, evaluation of each relative root torsor with these endpoint trivializations on the lifted path differences is zero. Thus the matrix units, projectors and arrow space of Section 4 span the scalar extension of an explicit rational block algebra in these Betti coordinates. Conversely each Galois matrix lies in that algebra after extension, by (4)–(5). Density and faithful scalar extension identify the Betti algebra with this rational one. Stability under a group scheme is stability under its linear span even on test rings, by applying the matrix coefficients from tautological subspace to quotient to the universal group matrix. Therefore Section 4 gives $X$ over $\mathbb Q$ itself. The cohomology identification used here is compatible with comparison by naturality of the pair and purity maps of Section 3.

## 8. One weight condition removes all bounds on the field

There is a version in which the full parameter scheme is unchanged even on restricting to $G_E$, or to **any** finite extension, and in which Galois and rational Hodge subobjects give exactly the same scheme.

Use the annihilator description, so we look at subspaces of dimension $h+1$ in (4). Impose graded dimensions $1,h$, meaning a line in $B(1)$ and a rank-$h$ subbundle in $D_0$. On the Hodge side use stability under the tensor group of rational mixed Hodge structures in Betti coordinates. The prescribed stratum in either problem is $X$ over the respective coefficient field. Thus in the cohomology itself one prescribes the complementary dimensions on the dual grades with the common Tate twist.

**Hodge algebra.** In the path coordinates the linear span of the Hodge tensor group on (4) consists of independent scalar diagonals on the two weight grades and all arrows (5). To see this, take any finite number of copies. A rational subspace on that sum has intersection $L$ with the lower weight part and projection $U'$ to the upper part. It is the graph modulo $L$ of a rational map on $U'$. It is a mixed Hodge substructure exactly when the induced extension over $U'$ modulo $L$ admits this graph as a Hodge splitting, by strictness and the subobject and quotient filtrations. By (6) this means that the path periods on $U'$ modulo $L$ coincide up to sign with $2\pi i$ times the graph map. Independence modulo $2\pi i\mathbb Q$ forces each coefficient map to carry $U'$ into $L$ and the graph map to be zero. Conversely these conditions suffice.

Thus the claimed algebra and the Hodge tensor group have the same stable subspaces on every finite power, by Tannakian duality. This determines the algebra. Indeed for a vector space of dimension $N$ take the tuple of basis vectors in its $N$th power. The smallest stable subspace containing that tuple is the evaluation of the linear span algebra on the tuple, and evaluation there is injective on all endomorphisms. This proves the assertion independently of the density theorem of Section 7. The same argument on sums of different inputs uses the same independent logarithms and gives the simultaneous arrows. It follows also that the subquotient assertion of Section 7 holds in rational mixed Hodge structures.

**The graded stratum.** For either problem we therefore have the weight projectors and all arrows (5), even though a finite Galois base change may destroy the matrix units on $W$. Write a stable subbundle of the stated type as $L(1)\oplus U'$ with ranks $1,h$. Every map from $T_0$ to $B$ occurs. Consequently the projection of $U'$ into $T_0$ vanishes, also on test rings, by using a coordinate in the nonzero free quotient by $L$ locally. For each of the $h$ coordinates of $W$, the projection of $U'$ to $A$ must lie in

$$
K_L=\{x\in A:i_X x\in L\otimes U\}.
$$

Over a residue field this kernel has dimension at most one. Indeed the rank-one scheme in Section 2 projects by its column line to $X$ in the original $\mathbb P(B_0)$, and there the monomial array is uniquely specified up to scale by that line. The rank $h$ forces dimension exactly one.

Locally on any test scheme choose one projected vector $x$ from $U'$ nonzero on the residue field. It spans a direct summand in $A$ and belongs to $K_L$. The map from a complement to $(B/L)\otimes U$ is injective with a unit maximal minor by the field calculation. Hence $K_L$ is precisely the line generated by $x$ over the local ring. The inclusion $U'\subset W\otimes K_L$ is now equality by reduction and Nakayama. Conversely every solution line of Section 2 yields this subbundle, stable also under the residual permutations of letters. These inverse constructions give the claimed scheme isomorphism.

For example take as inputs in the same projective line the empty scheme, a rational point and a thickening of that point of any chosen length, using a sufficiently large common degree. The complete local representations cannot tell whether a global subobject of these weight dimensions exists, or whether the unique geometric one has a reduced parameter scheme. This remains true over every number field.

## 9. Prescribing the exceptional global congruences exactly

One can keep **all** the global invariant schemes of rank $r$ empty in characteristic zero and still prescribe, independently, the global schemes modulo prime powers. Even the local integral representations at the chosen primes do not reveal the answer.

Fix $n,d,D,H$ as before and a positive bound $c$ for the number of degree-$d$ equations. There is a fixed finite set of primes $\Sigma$ with the following property. Choose any positive integer $M$ supported outside $\Sigma$. For each $\ell^k\Vert M$ choose any closed subscheme $Z_\ell$ of $\mathbb P^{n-1}_{\mathbb Z/\ell^k}$ defined by at most $c$ such equations, without a flatness requirement. Then one smooth cubic of common format has, for every $[F : \mathbb Q]\le D$, the following global rank-$r$ invariant schemes in its degree-$j$ cohomology.

* Over every $\mathbb Q_\ell$ the scheme is empty.
* On the $\mathbb Z_\ell$ lattice for each $\ell^k\Vert M$ the scheme is exactly $Z_\ell$ viewed over $\mathbb Z_\ell$. This includes its structure over every $\mathbb Z/\ell^t$ by base change.
* Over $\mathbb Z_\ell$ for $\ell\notin\Sigma$ not dividing $M$ it is empty.

As all the prescriptions and $M$ vary, every local representation remains fixed up to isomorphism, rationally for all $\ell$ and integrally for every $\ell\notin\Sigma$. Distinct prescriptions defining distinct closed schemes over $\mathbb Z[1/\prod_{p\in\Sigma}p]$ give zero global Hom even rationally over every number field and in rational mixed Hodge structures.

**Proof.** Allow a fixed list of $c+\dim A_0$ rows in Section 2 with arbitrary integer coefficients, using the list itself in place of the basis of vanishing forms. Pad the $c$ local rows by zeros and lift their coefficients simultaneously by the Chinese remainder theorem. Append the rows $M x_\beta$ for every monomial coordinate. On projective space the last equations impose exactly $M=0$ since one coordinate is locally a unit. The Veronese calculation is valid over the base ring. The enlargement works over a fixed localization as well. Indeed the intersection with $\mathbb P(P\oplus S)$ equals the smaller Segre there after inverting finitely many primes, by equality of the two coherent ideal sheaves on the generic fiber and quasi-compactness. This equality involves no varying rows. Subsequent intersections are scheme-theoretic base changes. The column injection still splits by the same fixed coordinates. Equality of two rational image spaces would imply equality of every integral row because the selected entries recover the monomial array and $P$ is disjoint from $S$. This proves the separation assertion by Sections 4 and 6.

It remains to ensure that the full algebra argument is integral outside fixed primes. Add to $\Sigma$ the exclusions of Sections 2 and 5, primes dividing the chosen ideal powers in Section 3, primes at most $D$ and all denominators needed for fixed rational matrix-unit identities in the span of $A_m$ on $W$. At a supporting prime the inertia image after restriction has index at most $D$ in the original image. Thus at coefficient primes outside $\Sigma$ the valuation differences still span the full arrow lattice, since the vectors on the letters differ by unit multiples of coordinate differences. Also exclude $\ell$ with $\ell-1\le D[E : \mathbb Q]$. The cyclotomic image of $G_{EF}$ is then nontrivial modulo $\ell$ by the index bound, so the scalar separating the two weights can be chosen a unit. Averaging on $A_m$ is integral after the same exclusions. All projectors and matrix units used in Section 4 therefore exist integrally and act after arbitrary base change. The subbundle argument gives exactly the asserted schemes. Section 5 used only the fixed contraction property and so still applies. This proves the result.

For instance prescribe just a point over $\mathbb Z/\ell^k$. A global invariant direct summand of the stated rank exists modulo $\ell^k$ but none exists modulo $\ell^{k+1}$. Another member with $M=1$ has none even modulo $\ell$. Both have isomorphic restrictions of their entire $\mathbb Z_\ell$ lattices to every decomposition group. By comparison with a member constructed from a horizontal rational point in the same row format, both even have such local summands over $\mathbb Z_\ell$ itself.
