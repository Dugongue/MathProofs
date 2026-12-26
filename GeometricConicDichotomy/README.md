# Geometric classification of conic tests and a jump from genus zero to genus one

Informal proofs. The classifications for fixed families are nonuniform. No priority claim is made.

For a c.e. set $A$, let $C(A)$ ask whether every entry of a finite list belongs to $A$, allowing a permanent false symbol and the empty true list. Write $D_h(A)$ for a disjunction of at most $h$ such tests. Degrees below are many-one degrees. For a complete c.e. choice these languages are c.e. complete.

We construct two infinite totally real multiquadratic fields $L_P,L_H$. Both have decidable membership and effective Northcott property even after arbitrary finite extension. The same set $A$ can be prescribed in both.

**Geometric dichotomy.** For either field $L$, any finite extension $M/L$, and any fixed nonempty open $U\subseteq\mathbb A^d_{\mathbb Q}$ take
$$
u^2-f(v)w^2=g(v),\qquad v\in U(\mathbb Q),
$$
with $f,g$ rational functions regular and invertible on $U$. Ask for a point over $M$. If the generic conic has a point over $\overline{\mathbb Q}(v)$, the test is decidable. Otherwise any nonempty solubility language has exactly degree $C(A)$. We give a finite description of the degree of every finite disjunction, including correlated local failures. On each fixed algebraic curve, even with parameters and coefficients over $M$, arbitrary fixed affine quadratic families are decidable for field points.

**[Curves and integral points](Curves.md).** Over $L_H$ a single integer parameter in $Y^2=t+t^3X^4$ gives degree $C(A)$ over every ring between the integers and the field on positive squarefree inputs. Its projective models are torsors of one fixed elliptic curve. We identify the entire subgroup of torsor classes from positive rational parameters. Smooth projective models of $Y^2=f(X)$ for nonconstant squarefree rational polynomials satisfy a local criterion with infinite Jacobian rank in positive genus whenever soluble. For positive squarefree norm coefficients, field points imply integral points of degree at most two on every integral nonzero level.

**[Twists of one surface](Surfaces.md).** Over $L_P$, comparison within an explicit family of everywhere locally soluble smooth projective surfaces has degree $C(A)$ even though comparison to each fixed reference is decidable. Over a different tower even one fixed reference gives degree $C(A)$. We classify pairs up to isomorphism, birationality and stable birationality. Rational pullbacks of Zhu's ternary quartics have at most three degrees.

## Inputs

We build on [the conic parameter threshold](../ConicParameterThreshold/README.md) and [the quadratic degree spectrum](../QuadraticDegreeSpectrum/README.md), extending the separation of root tests and multivariable equations in [D. Ganz, 2612.00860](https://hexagonmath.org/abs/2612.00860v1). We use the inertia method of [T. Zhu, A fixed norm equation in a totally real multiquadratic field, Lemma 2.2 and Theorems 2.6–2.7](https://hexagonmath.org/abs/2612.08156v1) and the prime set from [T. Zhu, Locally soluble quartics in three and four variables, Section 3](https://hexagonmath.org/abs/2612.08158v1). Only the applications over Zhu's elliptic base depend on that draft's Lemma 3.2.

## Common construction

Fix an effective increasing exhaustion $K_s$ of the algebraic closure by finite Galois number fields. A label is a fresh prime $p>3$ split completely in $K_s$, the current tower and $\mathbb Q(\zeta_{24})$. Each receives a mark in the alphabet of $C(A)$. Until enumerated true the mark and label are pending. A false symbol stays pending forever. True marks release their labels, including on assignment if already enumerated. At each stage assign at least one extra permanent label. Fresh primes exceed $2^s$, the stage, earlier cutoffs and all previously selected primes and prime factors of preceding radicands. Existence and search follow from Chebotarev.

Each new radical is positive rational, represented by an integer after clearing square denominators. It has a fresh odd prime to odd order, absent from all preceding radicands. Later reuse is allowed. Pending labels must split in each new radical.

* In $L_P$ adjoin at each stage the square root of a fresh prime $q\equiv1\bmod24$ at which 2 is a noncube. Require $q$ square at pending labels, nonsquare at released labels and at every nonlabel $3<p\le s$. Chebotarev applies since the splitting field of $X^3-2$ meets the cyclotomic field of the combined modulus in $\mathbb Q(\sqrt{-3})$ and a three-cycle is compatible. At 2 and 3 the tower splits. At released labels it eventually gives the unramified quadratic extension. At other primes above 3 it gives this extension with $\sqrt p$ added precisely when $p$ is a generator prime.
* In $L_H$ perform the tasks in [Curves.md](Curves.md). Also at every stage supply all rational local square classes at each released label and each nonlabel $p\le s$. For each class choose a positive integer in that open local class, square at all pending labels, of valuation one at a fresh odd prime different from $p$. The Chinese remainder theorem suffices, using representatives of valuation zero or one and sufficient precision at 2. The local field then contains all square roots from $\mathbb Q_p$ and can grow no further.

In either tower the local field of a permanently pending label is $\mathbb Q_p$. Label status is decided by stage $p$. At any other prime above 3 every rational quaternion algebra splits in the eventual local field by the local invariant formula under even degree extension. This holds also at 2 and 3 for $L_H$.

## Effectivity and the curve bound

Write $M=EL$ for a number field $E$. Over the normal closure of $E(\alpha)$ times a layer past its ramified rational primes, all subsequent radicals remain independent by the fresh prime of the last radical in any finite product. Equality of relative degrees thus reduces membership of $\alpha$ to this finite layer. Root tests follow. For height, order radicals individually. Beyond the ramification of the normal closure of $E$, when $\alpha$ first appears, inertia at the new prime $p$ acts by the same nontrivial sign change $\sigma$ at every place above $p$ and moves $\alpha$. The earlier compositum is unramified there and the new index is two. Inertia on integral elements and on inverses of nonintegral elements gives
$$
|\alpha-\sigma\alpha|_v\le p^{-1/2}\max(1,|\alpha|_v)\max(1,|\sigma\alpha|_v)
$$
at those places with $|p|_v=p^{-1}$. The product formula gives $p\le4H(\alpha)^4$ for absolute multiplicative height. Thus bounded height reduces to finitely many stages and ordinary bounded-degree height enumeration.

We use the local criterion proved in [the parameter threshold argument](../ConicParameterThreshold/README.md). For a nonsingular homogeneous form of rank at least three take a finite layer of $M$ containing the coefficients. Check archimedean places and the finitely many places over 2 or nonunit diagonal coefficients, using the completions composited with the eventual local fields above. Elsewhere finite-field isotropy and lifting apply. A common finite layer realizes all required local extensions, at every prolongation since the radicals are rational. Hasse–Minkowski there proves sufficiency. Real embeddings persist. For a rational conic only the places $2,3,\infty$ and the pending labels can therefore matter.

For a fixed affine quadratic family on a curve, diagonalization and translation on an open reduce to elementary linear tests, univariate roots or such a homogeneous form. A smooth isotropic quadric has dense points by projection, allowing dehomogenization. On the smooth proper normalization split all zeros and poles of the diagonal functions, the square roots of their leading coefficients in local parameters and $\sqrt{-1}$ over a finite number field containing the data. Outside finitely many primes these marked points extend to disjoint sections of a good model and the functions locally have the form $z^{m_i}$ times a unit with the given leading value. Every sufficiently late label splits this auxiliary field. At any specialization over a finite local extension, either all coefficients are units or the point reduces to a section and all unit factors are squares by lifting. In the latter case two exponents have equal parity so a negative ratio is square. Thus late labels are automatic. The finitely many early label bits and deleted points can be hardcoded. This is the same curve proof for both towers, since all nonlabel local fields are computable.

## Finite disjunctions

Fix $h$ pairs $(f_i,g_i)$ on the same open. At a prime $p$ a local parameter gives a subset of $\{1,\ldots,h\}$ consisting of the conics insoluble over $\mathbb Q_p$. Call this its obstruction set. There is a finite collection $\mathcal B$ consisting of exactly the attainable sets at each sufficiently late label.

Here are details of stabilization. Realizability of any specified set is a first-order sentence in the field, including rational constants. In a nonprincipal ultraproduct along distinct labels the residue field is pseudofinite of characteristic zero containing $\overline{\mathbb Q}$, since every fixed number field eventually splits completely. All such residues are elementarily equivalent by Ax's theorem on finite fields. The value groups are elementarily equivalent to $\mathbb Z$. By the equicharacteristic zero Ax–Kochen–Ershov theorem the ultraproducts are elementarily equivalent. Infinite subsequences with opposite answers would contradict Łoś's theorem. The empty obstruction set is eventually attainable by a fixed rational parameter where all values are nonzero units outside finitely many primes.

Take a threshold $N$ beyond which this holds and all labels split in the normal closure of $E$. Let $\mathcal I$ consist of the subsets $I$ of branches passing **all** tests at $2,3,\infty$ and labels below $N$, attained by rational inputs. Use the actual eventual completions, including $E$. This finite collection and one representative per member may be hardcoded.

The precise equivalent language takes $I\in\mathcal I$ and a finite list of pairs $(B_j,m_j)$ with $B_j\in\mathcal B$ and marks $m_j$. It accepts exactly when
$$
I\setminus\bigcup_{j: \ m_j\ \mathrm{false}}B_j\ne\varnothing,
$$
where false means permanently false or outside $A$. For the upper reduction compute $I$ using the early constants, then list the obstruction sets and marks for late labels dividing numerators or denominators of the specialized values. All other late labels are harmless. The criterion follows from the local test applied to each branch.

## Scheduling the converse reduction

In both constructions dovetail all rational open presentations, finite lists of pairs of invertible functions, thresholds, rational early representatives and finite requests $(B_j,m_j)$. It suffices to use principal opens on which numerator and denominator polynomials are nonzero. Shrinking to a dense such open preserves attainable finite local patterns by openness and weak approximation. Repeat every request at arbitrarily late stages. Interleave the extra list tasks in the two companion proofs, using their indicated tower and the same fresh prime rule. Each stage handles finitely many requests, one after another.

For a request past its threshold allocate one fresh label per pair bearing the given mark. At these labels require the indicated obstruction sets. At all other assigned labels at least $N$ require the empty set. At smaller labels and $2,3,\infty$ match the square classes of every function value at the early representative. Reject malformed requests. Local realizability at the finitely many requested finite primes is decidable by the uniform decision procedure for $p$-adic fields (equivalently use the recursive complete axiomatization of $p$-adically closed fields of $p$-rank one for the given prime). If impossible leave the labels in place and skip the request. Otherwise the requirements are open by local constancy of square classes. Weak approximation and enumeration give a rational parameter satisfying all of them. Raise the cutoff above every prime dividing a numerator or denominator of its values before assigning any more labels.

For the true data every sufficiently late attempt succeeds. The output is recovered effectively by waiting for that scheduled success. All subsequent labels see units, earlier releases are governed by the same fixed marks, and the early tests match the representative. This proves the reverse reduction without deciding which marks will remain pending. The scheduling uses only the input representative, never its unknown ultimate truth value.

## Geometric meaning

For a single conic let $\beta=(f,g)$ be the quaternion class over $\overline{\mathbb Q}(v)$. If it vanishes, a norm witness exists on a dense open after a finite extension of constants. Every late label splits those constants. By density of that open locally and local constancy of the Hilbert symbol, all inputs then pass. Conversely, if $\beta\ne0$, purity and the vanishing of the Brauer group of affine space over algebraically closed constants give a geometric prime divisor with nonsquare tame residue. We recall how this yields local obstructions.

On a smooth open of that divisor take a local equation $z$ and write $f=z^r u,g=z^s w$ with units $u,w$. The residue $(-1)^{rs}u^s/w^r$ defines a geometrically connected étale double cover after shrinking. The data descend to a finite number field. At every large label splitting it the reduced cover stays geometrically integral. Lang–Weil on the base and cover shows that some residue points have nonsquare value, since the number of base points with square value is half the number of cover points. The divisor has positive dimension since the residue is geometrically nonsquare. Lift such a point transversally to valuation one of $z$ by smoothness, avoiding the excluded closed set by local density. The odd-prime Hilbert symbol formula gives obstruction. Thus $\{1\}\in\mathcal B$. If any input is soluble, $\{1\}\in\mathcal I$ as well and arbitrary conjunctions are realized. This proves the dichotomy.

More generally if each branch has a divisor with geometrically nonsquare residue where all others have square residue, the same lifting realizes every singleton obstruction set. If all branches can pass the early tests together, the degree is $D_h(A)$ by assigning one list per singleton. For instance $(a,t),(a,t-1)$ have private divisors $t=0,1$ and the common specialization $a=1,t=2$ passes. Over $L_P$ Zhu's Lemma 3.2 makes the disjunction exactly the ternary quartic
$$
(B_a-t)(B_a-t+1)=Z^3,\qquad B_a=(Y+X/2)^2-a(X/2)^2
$$
on $a t(t-1)\ne0$.

For every rational pullback to an open in affine space with these three factors invertible, the degree is decidable, $C(A)$ or $D_2(A)$. Indeed for each early survivor set discard constant cases. A sole possible survivor gives a conjunction. For two survivors, if both singleton obstructions occur, arbitrary paired lists occur. Otherwise one branch's failure implies the other's, leaving at most one conjunction. The finite union with the early set supplied as a tag has the strongest of these degrees. No strictness is presumed.

## Classical inputs

The logical inputs are J. Ax, *The elementary theory of finite fields* (1968), Ax–Kochen and Ershov on elementary equivalence of henselian valued fields in residue characteristic zero, and the decidability of the theory of each $\mathbb Q_p$ uniformly in the prime (Ax–Kochen, Ershov, or Macintyre's quantifier elimination with the standard axioms). For purity, residues and the Brauer group of rational varieties see [Colliot-Thélène and Skorobogatov, The Brauer–Grothendieck group](https://www.imo.universite-paris-saclay.fr/~jean-louis.colliot-thelene/BGgroup_book.pdf). The counting argument uses Lang and Weil, *Number of points of varieties in finite fields* (1954).
