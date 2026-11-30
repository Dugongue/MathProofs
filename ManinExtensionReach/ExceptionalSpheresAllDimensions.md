# Polynomial extension for the exceptional odd spheres

## Results

**Theorem.** Let $Y$ be a fixed finite simply connected simplicial complex and $D\ge 2$. Suppose its integral Postnikov truncation $P=P_{D-1}Y$ admits an H-space multiplication $\mu$. Suppose there is a map
$$
q:P\longrightarrow B=\prod_{2\le d<D}K(L_d,d)
$$
with finite-rank free abelian coefficient groups $L_d$. Require that $q$ is a rational equivalence, that its homotopy fiber is simply connected, and that the cohomology coordinates of $q$ are primitive for $\mu$. In other words, $q\mu$ is homotopic to the sum of the two projections followed by $q$. Then ordinary relative extension to $Y$ from finite simplicial pairs of dimension at most $D$ is in deterministic polynomial time.

In particular, **extension to $S^3$ and $S^7$ is in P for every fixed source-dimension bound**. A local-coefficient extension of the theorem below also gives P for any fixed compact connected Lie group. Rational piecewise-linear robust zero detection for four or eight output equations on finite simplicial domains is in P for every fixed source-dimension bound, using the uniform $\ell_1$ perturbation radius. The algorithm in this theorem works with ordinary finite simplicial input and fixes $Y,D$.

A separate exact topological statement applies to arbitrary finite connected $Y$. The single-suspension test reflects extendability for all bounded pairs of dimension at most $D$ precisely when $P_{D-1}Y$ is an H-space. That test reduces extension to one pointed nullhomotopy decision. The polynomial-time assertion above uses the finite congruence and Mal'tsev argument below.

## Finite congruence models

Let $F$ be the homotopy fiber of $q$. Its homotopy groups are finite through the long exact sequence, and $F$ is $(D-1)$-truncated. The finite congruence theorem supplies a positive integer $m$ and a degreewise finite Kan fibration $E_m\to B_m$, with $B_m=\prod_dK(L_d/mL_d,d)$, such that we may use
$$
P=B\times_{B_m}E_m
$$
over $B$. The theorem applies to the comparison on $Y$ and the fiberwise truncation. Alternatively it follows by descending the finite-fiber classifying map of $q$ directly. We use the usual simplicial cocycle models for all generalized Eilenberg–Mac Lane spaces. The map $B\to B_j$ modulo $j$ is a simplicial abelian Kan fibration. For each multiple $j$ of $m$ set
$$
E_j=B_j\times_{B_m}E_m.
$$
Then $P=B\times_{B_j}E_j$. The fiber of $E_m\to B_m$ is equivalent to $F$. Since both $F$ and $B_m$ are simply connected, $E_m$ is simply connected as well. [Finite congruence theorem and proofs](https://github.com/Dugongue/MathProofs/blob/6ac8a360b14af45687c9c1dd5e942fa5f156b7ad/ManinExtensionComplexity/EffectiveCongruenceTables.md)

Write $U(P)\subset P^3$ for the union of the two diagonals $(x,x,z)$ and $(x,y,y)$. Define $U(E_j)$ similarly. Fix a finite coefficient group $C$. For each fixed $t$ the maps $P^t\to E_j^t$ induce
$$
\mathop{\mathrm{colim}}_j H^a(E_j^t;C)\cong H^a(P^t;C)
$$
for every fixed $a$. Indeed, the fiber of $P^t\to E_j^t$ is the product of $t$ copies of $\prod_dK(jL_d,d)$, and on the fiber a refinement $j\mid j'$ acts by multiplication by $j'/j$ in the lattice identifications. Multiplication by a sufficiently divisible integer kills all reduced cohomology with coefficients in $C$ in any bounded positive degree range. For $\mathbb F_p$ this follows by writing the multiplication-by-$p^e$ action as the $p^e$-fold convolution power of the identity in the cohomology Hopf algebra. On positive-degree classes all terms with a degree-zero argument vanish in the reduced convolution power, and $p^e$ can exceed the degree range. A filtration of $C$ by prime cyclic quotients and the coefficient exact sequences give the assertion for $C$. Taking filtered colimits of the Serre spectral sequences therefore leaves just the bottom row for each fixed total degree. This proves the displayed isomorphism by the edge map. Monodromy is trivial here because $E_j$ is simply connected.

Each $U(E_j)$ is two copies of $E_j^2$ glued along the diagonal copy of $E_j$, and similarly for $U(P)$. These simplicial inclusions are cofibrations. Mayer–Vietoris and exactness of filtered colimits give the same result for the unions. The pair sequence now gives
$$
\mathop{\mathrm{colim}}_j H^a(E_j^3,U(E_j);C)
  \cong H^a(P^3,U(P);C).
$$

## A ternary operation compatible with the integer coordinates

Fix the unit of $P$ and make the multiplication strictly unital by the homotopy extension property on the two axes. In a Kan model of $P$, this amounts to extending a pointed homotopy on the wedge to the product. The shear
$$
s(x,y)=(\mu(x,y),y)
$$
is a weak equivalence over the second coordinate. Each of its fiber maps is homotopic to the identity by connectedness and the unit law. Consider the source section $(e,y)$ and target section $(y,y)$. The shear preserves these sections, and the two product projections are Kan fibrations while the section inclusions are cofibrations. The shear thus has a homotopy inverse over the base and under these sections. Writing its first component as $d(x,y)$ gives $d(y,y)=e$ and a homotopy $\mu(d(x,y),y)\simeq x$ relative to $x=y$.

The map $(x,y,z)\mapsto\mu(d(x,y),z)$ is $z$ on $(x,x,z)$ and homotopic to $x$ on $(x,y,y)$ relative to the intersection. Extend these two compatible boundary homotopies to obtain a map $M:P^3\to P$ with the exact identities
$$
M(x,x,z)=z,\qquad M(x,y,y)=x.
$$
Primitivity and the inverse shear identity give
$$
qM\simeq (x,y,z\mapsto qx-qy+qz).
$$
This homotopy can be taken relative to $U(P)$. To see it, the two maps already agree on $U(P)$. For every coefficient group the restriction $H^a(P^3)\to H^a(U(P))$ is surjective. In the Mayer–Vietoris sequence the map from the two $P^2$ copies onto a copy of $P$ is onto, because the diagonal has a projection retraction. So a class on $U(P)$ amounts to a pair $(u,v)$ of classes on $P^2$ agreeing on the diagonal. The class $u$ extends to both copies by pullback under $(\operatorname{pr}_1,\operatorname{pr}_3)$. The remaining difference $v-u$ vanishes on the diagonal and extends supported on the second copy by pullback under $(\operatorname{pr}_1,\operatorname{pr}_2)$. This gives the surjection. Consequently the difference of our two maps to each $K(L_d,d)$ vanishes in relative cohomology, since it vanishes in absolute cohomology. The usual relative cocycle classification yields the claimed relative homotopy. Lift that homotopy along the Kan fibration $q$, fixing $U(P)$. We now have
$$
qM(x,y,z)=qx-qy+qz
$$
strictly, together with the two exact identities.

## Descending the ternary operation

Project $M$ to $E_m$. It is a lift of the affine operation modulo $m$, and its restrictions on $U(P)$ come from the ordinary projections on $U(E_j)$ into $E_m$. We descend this lift at a sufficiently divisible $j$, keeping the projections fixed.

Use the finite fiberwise Postnikov tower of $E_m\to B_m$. At any current $j$, the relative obstruction to lifting one stage belongs to $H^{a+1}(E_j^3,U(E_j);\pi_aF)$. It pulls back to zero because of the given lift on $P^3$. The relative colimit isomorphism kills the class at a further refinement. Once a lift has been chosen there, its difference from the prescribed lift after pullback lies in $H^a(P^3,U(P);\pi_aF)$. First align the previous-stage maps by relative homotopy lifting. Then the relative isomorphism lets that difference descend at another refinement, where we may adjust the lift. All local systems are constant since the base and the successive fibers are simply connected. There are only finitely many stages. At the end the comparison from the original fibration to its fiberwise tower is a weak equivalence over $B_m$. The maps from the cofibration $U(E_j)\subset E_j^3$ into these fibrant objects have equivalent spaces of relative lifts. Thus we obtain a strict simplicial map $\varphi_j:E_j^3\to E_m$ over ternary addition modulo $m$, equal to the prescribed projections on both diagonals.

Combining $\varphi_j$ with the ternary addition map in $B_j$ yields a strict simplicial operation $M_j:E_j^3\to E_j$ with
$$
M_j(x,x,z)=z,\qquad M_j(x,y,y)=x,\qquad
p_jM_j(x,y,z)=p_jx-p_jy+p_jz.
$$
Here $p_j:E_j\to B_j$ is the projection. The first two identities define a Mal'tsev operation. All identities hold in each simplex degree.

## The polynomial algorithm

Use the fixed comparison $Y\to P$ and compose the prescribed boundary map with it. This comparison is $D$-connected, so relative obstruction lifting preserves extension existence up to dimension $D$. Homotopy extension restores pointwise boundary agreement. In the Kan target $P$, a continuous relative extension exists precisely when a simplicial one exists, by derived mapping spaces and the cofibration of the input pair. [The relative comparison and integer lifting test](https://github.com/Dugongue/MathProofs/blob/6ac8a360b14af45687c9c1dd5e942fa5f156b7ad/ManinExtensionComplexity/EffectiveCongruenceTables.md)

An extension to $P=B\times_{B_j}E_j$ consists of integral cocycles extending the prescribed integral boundary labels, and finite $E_j$ labels matching their reductions. Solve the integral cocycle and boundary equations by Smith or Hermite normal form. If feasible, they describe an affine lattice $z_0+V\mathbb Z^h$ with polynomial-size binary data. The attainable residue vectors are the affine image $z_0+V(\mathbb Z/j)^h$ modulo $j$. Express membership in this image with fresh coefficient variables and a sequence of addition, scalar, and constant constraints on $\mathbb Z/j$. Introduce variables in the finite $E_j$ simplex sorts for every input simplex, pin the boundary and impose the face and degeneracy constraints. Tie their projected cocycle coordinates to the attainable residue variables. The equality constraints, addition, scalar and constant relations on residues all admit the affine Mal'tsev operation. The face, degeneracy, boundary and coordinate-projection relations admit the operations $M_j$ together with affine subtraction on the residue sorts.

There are only finitely many sorts and relations, fixed with $Y,D,j$. A single-domain encoding on their disjoint union also has a Mal'tsev operation. On triples in a single sort use its existing operation. For nonsingle-sort triples use the last entry when the first two sorts agree and otherwise the first entry. Thus all homogeneous typed relations are preserved, and the Mal'tsev identities hold for mixed sorts as well. Bulatov–Dalmau's Mal'tsev CSP algorithm solves this finite problem in deterministic polynomial time. Both directions are exact because every feasible residue vector lifts to the original integer lattice by definition. The algorithm decides existence. Its complexity fixes the tables and the source-dimension bound. Once a congruence table is available, the required refinement can be found by enumerating the fixed higher moduli and testing finite Mal'tsev tables through the required degrees. It suffices to find operations satisfying the constraints used by the algorithm in those degrees. The existence proof above guarantees that this search ends on the stated target class. [Integer normal forms](https://doi.org/10.1137/0208040) · [Bulatov–Dalmau](https://doi.org/10.1137/050628957)

## Applications

For $Y=S^n$ with $n=3$ or $7$, the usual unit-sphere multiplication in the quaternions or octonions gives an H-space. Products and truncation commute, so the truncated target inherits the multiplication. For $D>n$, take $B=K(\mathbb Z,n)$ and $q$ represented by the degree-$n$ fundamental class. This class is primitive since $H^n(P^2;\mathbb Z)$ is the sum of the two axis groups by connectivity. The fiber is $n$-connected and all its positive homotopy groups are finite by Serre's odd-sphere theorem. For $D\le n$ the target is sufficiently connected to extend over all relative cells. Thus the new polynomial branch extends the first unstable classification for $S^3$ and $S^7$ to all larger fixed bounds. The prior PL robust-zero reduction to the complement of sphere extension is dimension-preserving and polynomial for fixed output count and fixed domain dimension, and therefore gives P for four and eight outputs. [Adams and the exceptional spheres](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/adams1.pdf) · [Serre finiteness](https://doi.org/10.2307/1969789) · [Dimension-preserving PL reduction](https://github.com/Dugongue/MathProofs/blob/6ac8a360b14af45687c9c1dd5e942fa5f156b7ad/ManinExtensionComplexity/FirstUnstableTrichotomy.md#robust-zeros-of-rational-piecewise-linear-maps)

For a fixed simply connected compact Lie group $G$, ordinary multiplication is associative and unital. Its odd rational exterior generators can be chosen primitive, as cohomology suspensions of the polynomial generators of $H^*(BG;\mathbb Q)$. Take those of degree at most $D-1$, pull them to the Postnikov truncation by the inverse of its cohomology comparison in these degrees, and choose integral multiples. Multiplying again kills the integral torsion in the failed primitivity equalities on $P^2$. These equations have torsion differences because they are exact over the rationals, and all cohomology groups in question are finitely generated. The resulting map to $B$ is rationally an isomorphism on all retained homotopy groups. There are no degree-two factors in $B$, so the long exact sequence makes the fiber simply connected. Compact smooth $G$ admits a finite simplicial model, giving the polynomial-time result for every fixed dimension bound and prescribed triangulated group. [Borel on the universal bundle and transgression](https://doi.org/10.2307/1969728)

## Connected compact Lie groups

**Proposition.** In the finite congruence argument one may allow a connected $Y$, lattice factors $K(L_1,1)$ in $B$, and a connected homotopy fiber $F$ with abelian $\pi_1F$. Keep the rational equivalence and integral primitive-coordinate hypotheses. In degree one the rational equivalence assumption means that the induced map on the abelian fundamental groups becomes an isomorphism after tensoring with $\mathbb Q$. The fundamental group of $P$ is abelian because $P$ is an H-space. Under these hypotheses, ordinary relative extension into fixed $Y$ is in P for each fixed $D$.

The congruence comparison is unchanged. We describe the local-coefficient steps that replace the constant-coefficient steps. Fix a modulus $j_0$ and a finite local coefficient system $\mathcal C$ on $E_{j_0}^t$. Pull it back to all refinements $E_j^t$ and to $P^t$. It is constant on each fiber of the projection $P^t\to E_j^t$. The Serre spectral sequence now has a finite local system of fiber cohomology in each row. Multiplication by a sufficiently divisible integer kills the positive rows on each stalk, with the same multiplier for all stalks in a fixed degree range. The induced maps of those local systems are zero, regardless of monodromy. Thus the same bottom-row comparison gives the cohomology isomorphism in the colimit with these coefficients. Mayer–Vietoris on the same two diagonal copies uses the pulled-back systems, and the exact sequence of the pair again gives the relative comparison.

The connected fiber has a first fiberwise Postnikov stage with fiber $K(A,1)$, where $A=\pi_1 F$ is finite abelian. Its monodromy is a well-defined local system of abelian groups over $B_m$ because the ambiguities by inner automorphisms of $A$ are trivial. For the prescribed base map and boundary lift over $U(E_j)$, connectedness permits a lift through relative dimension one. The first obstruction is the relative two-cell obstruction in $H^2(E_j^3,U(E_j);\mathcal A)$, with the system pulled back along the base map. It is the complete obstruction for this first stage, since the fiber has no higher homotopy. Relative lift differences are represented by $H^1$ with the same coefficients. At each higher stage the obstruction and difference classes lie in the corresponding finite local systems, pulled back along the already chosen map to the preceding stage. At the modulus where we first encounter a class, fix that system, and use its pullback at every subsequent refinement. The relative cohomology comparison therefore kills the obstructions and supplies adjustments exactly as in the simply connected proof. The shear and its relative correction use no simple-connectivity assumption. The strict finite Mal'tsev table and the affine-lattice algorithm follow as before. [Finite congruence descent with local coefficients](https://github.com/Dugongue/MathProofs/blob/6ac8a360b14af45687c9c1dd5e942fa5f156b7ad/ManinExtensionComplexity/EffectiveCongruenceTables.md)

Every fixed compact connected Lie group $G$ satisfies this proposition in all fixed source dimensions. Its rational generators can be chosen primitive in the same way, with integral multiples chosen to clear denominators and then to kill the torsion in the integral primitivity equations. In degree one, choose a basis of the free integral group $H^1(G;\mathbb Z)$ itself. Its associated map on $\pi_1(G)$ is the projection onto the torsion-free quotient and is onto. These degree-one classes are already integrally primitive, since multiplication on $\pi_1(G)$ is addition. With this degree-one choice the fiber is connected, and $B$ has no $K(L_2,2)$ factors. The exact homotopy sequence therefore identifies $\pi_1F$ with the finite torsion subgroup of the abelian $\pi_1G$. This supplies the required connected, abelian first fiber stage. [Borel on primitive transgressions](https://doi.org/10.2307/1969728)

## Exact scope of the single-suspension test

Let $Y$ be a finite connected simplicial set and $D\ge2$. Consider the following property for relative extension in all dimensions at most $D$: if the suspension of a based boundary map $f:A\to Y$ extends over $\Sigma X$, then $f$ extends over $X$. Its converse always holds by suspending an extension. If the starting map is unbased, handle each component of $X$ that meets $A$ by adjoining a whisker to a marked vertex, included in both $A$ and $X$. Prescribe a path on the whisker from the target unit basepoint to the marked value. This is an equivalent extension problem, based at the free whisker endpoint. Unmarked components extend constantly.

If $P_{D-1}Y$ is an H-space, choose a CW model with a strictly unital multiplication. The James construction $J(P)$ admits a retraction to $P$ given by folding words from the left, since insertion or deletion of a unit does not change the product. The left-fold convention works without associativity. The James equivalence $J(P)\simeq\Omega\Sigma P$ identifies the one-letter inclusion with the unit of suspension-loop adjunction. Thus $\Omega\Sigma Y\to\Omega\Sigma P$ followed by the homotopy retraction agrees on $Y$ with its Postnikov comparison, up to pointed homotopy. A suspended extension therefore gives an extension to $P$ by adjunction and composition. Since $Y\to P$ is $D$-connected, the obstruction to a relative lift over any cell of dimension at most $D$ vanishes. The original boundary map is recovered by homotopy extension. [James, Reduced product spaces](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/jamesred.pdf)

Conversely, take $X$ to be the $D$-skeleton of the finite simplicial set $Y\times Y$ and $A=X\cap(Y\vee Y)$. Let $f$ be the fold restriction. Its suspension extends up to pointed homotopy since one can pinch $\Sigma(Y\times Y)$ to two copies, apply the two suspended projections on their respective copies, and fold. On the two axes this is homotopic to the suspended fold, and the homotopies agree at the basepoint. Homotopy extension makes agreement exact. If suspension reflects extension on all such pairs, the unsuspended fold extends to $X$. Composing with $Y\to P$ and gluing the prescribed fold on the entire wedge gives a map of the $D$-skeleton and wedge into $P$. Extend it over the remaining product cells, since their boundary homotopy groups vanish in the $(D-1)$-type. The resulting map factors up to pointed homotopy through $P_{D-1}(Y\times Y)\simeq P\times P$ and has identity restrictions to the axes. This is an H-space multiplication on $P$.

For an equivalent nullhomotopy formulation, the reduced mapping cone $C_i$ of $i:A\hookrightarrow X$ has a quotient map $\delta:C_i\to \Sigma A$ collapsing $X$. Pointed exactness of the Puppe sequence says that $[\Sigma f]$ is in the image of restriction from $[\Sigma X,\Sigma Y]_*$ precisely when $(\Sigma f)\delta$ is nullhomotopic. All cones, products and quotients here are finite simplicial sets of size polynomial in the input at fixed source dimension. The target $\Sigma Y$ is simply connected. This gives a direct topological reduction to one nullhomotopy decision and a separate explanation for the truncated H-space condition. The 2013 preprint of Filakovský and Vokřínek explicitly claims a polynomial bound in this setting, while the published abstract states decidability alone. The polynomial theorem proved above uses the finite congruence argument and relies on neither a polynomial bound for general nullhomotopy nor the sizes of representatives in polycyclic group computations. [Filakovský–Vokřínek preprint](https://arxiv.org/html/1312.2337#S7) · [Published version](https://doi.org/10.1007/s10208-019-09419-x)

