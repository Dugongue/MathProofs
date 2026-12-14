# One tower on the chosen surface

Fix a smooth connected polarized projective complex surface $S$. Keep the bundle $B$, three classes, exact functor $E$ and polynomial $P$ of [the ordinary Quot comparison](Quot.md).

## 1. One countable increasing union

There is a chain of subbundles
$$
 \mathcal E_1\subset\mathcal E_2\subset\cdots,\qquad
 \mathcal E_\infty=\varinjlim_N\mathcal E_N
$$
with the following properties.

* Every stage is a simple Gieseker-semistable bundle of trivial determinant with polynomial $n_N P$. The union is a locally free quasi-coherent sheaf of countable rank with scalar endomorphisms.
* For each $d$ the functor of finite-rank subbundles of the union with fibre polynomial $dP$ is represented by an entire ordinary Quot scheme of one finite stage depending only on $d$. Require locally split injections with source a finite rank vector bundle. All finite flags are detected at finite stages.
* Every finite diagram in [the simultaneous theorem](Diagrams.md) over an affine complex base is realized by taking fibres of flag projections over a common coefficient parameter. The same union works for all diagrams. One imposes containment of a single parameter subbundle by all the variable subbundles in each diagram.

Enumerate the finite presentation shapes in §5 of the simultaneous theorem. A shape uses finite spaces in specified ranks, variable slots, lists of monomials with multiplicities and a finite list of active subsystems. It has no complex coefficients. Take separate blocks in that order with their universal integer evaluation maps. The parameter slot for a form is its vector of coefficients followed by a final $1$, treated as a line.

At each stage add an anchor vertex of dimension one with arrows spanning all new spaces and an identity arrow to the preceding anchor if one exists. Prescribe zero anchor subrank for the systems being represented. Apply the prime-weight construction of §2 of the simultaneous theorem in order, making each weight exceed the full dimension already used and large enough for all outgoing arrow multiplicities. This works since later blocks receive no arrows from earlier ones. Write $H_N$ for the finite coefficient space, $n_N=\dim H_N$ and $D_N,T_N$ for the operators. The earlier spaces are invariant with unchanged operators. Set $\mathcal E_N=E(H_N,D_N,T_N)$. Exactness gives subbundles. On the affine cover of $S$ used for Čech gluing, the inclusions are inclusions of coefficient spaces on the two graded pieces. This proves local freeness of the union.

The anchor scalars agree and the spanning arrows force scalar endomorphisms. Any map from a finite stage to the union factors through a finite stage by finite presentation and quasi-compactness, or by computing sections on a finite affine cover. By full faithfulness it intertwines the matrix pairs. The cyclotomic summands occurring in the source can map only to the same summands in the target by coprimality and intertwining of $D$. Hence an endomorphism of the union preserves each stage and the stage scalars agree.

Fix $d$ and choose $N$ so all later weights exceed $d$ and $n_N\ge d$. Over an affine test scheme a map from a finite locally free bundle on the product with $S$ to the union factors through some $\mathcal E_M$ with $M\ge N$, by the same finite-cover argument. A locally split injection remains locally split with this stage as target. Its quotient in that stage has polynomial $(n_M-d)P$. The ordinary Quot comparison gives an invariant rank-$d$ coefficient subbundle. By the projector and matrix-unit argument its pieces at later vertices have ranks divisible by weights larger than $d$ and hence vanish, also on nonreduced tests. It lies in stage $N$. Conversely any such subbundle there is locally split in the union. The factorization is unique as a subobject and glues. For flags use the largest rank.

A diagram in one block uses rank zero elsewhere. Uniqueness of the digit expansion enforces these zeros. Activate every coefficient slot in each system of this block. The system with only these slots active has Grassmannian the product of parameter projective spaces. Taking the fibre of each forgetful projection over the coefficient section gives all prescribed schemes and maps.

For a fixed coherent bundle there are countably many Hilbert polynomials and only finitely many connected components per Quot scheme. The same countability bound holds for the stabilized tower in this range. Complex elliptic curves have uncountably many isomorphism classes. Thus even allowing unions of components separately at each rank cannot suffice without parameters or varying the source.

## 2. All finite-dimensional representations on the same surface

Let $\Lambda$ be any unital associative complex algebra on finitely many generators, with any relations. A finite-dimensional module is a vector space $V$ with operators $X_1,\ldots,X_k$ satisfying these relations. There is an exact fully faithful functor from these modules to bundles on $S$, valid also in families on locally free coefficient modules. Submodule Grassmannians and flags become entire ordinary Quot schemes and their flags. Simple modules give Gieseker-stable bundles.

Indeed on $V^{\oplus l}$, $l=\max(2,k)$, use a diagonal operator with distinct scalar labels on the copies, and a second operator with identity arrows around a directed cycle of the copies and diagonal entries the $X_i$, padded by zeros. The diagonal projectors are polynomial in the first operator. An intertwiner is block diagonal, the cycle forces all blocks equal, and the remaining equations are exactly module linearity. Invariant subbundles split by the projectors. The cycle of inclusions forces the same subbundle at each copy, preserved by all $X_i$. Conversely every submodule subbundle gives one. A rank-$d$ submodule is specified by the single total rank $ld$. These are identities on arbitrary tests. Apply $E$ and [Quot.md](Quot.md). One may separate a countable list of algebras by disjoint scalar labels, giving zero intertwiners between different blocks.

For finite-dimensional $\Lambda$ the left regular module yields a bundle with endomorphism algebra $\Lambda^{\mathrm{op}}$. Passing to the opposite algebra realizes either handedness. Full faithfulness and control of subobjects do not imply that every extension of two images is in the image. No equivalence of the ambient deformation theories is asserted.
