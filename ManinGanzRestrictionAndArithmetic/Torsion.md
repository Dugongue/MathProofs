# Torsion, covers and the seeded domino problem

## The decision problem can be in the deck group

For a simply connected finite target with zero reduced rational homology, extension on a cyclic cover is decidable in all dimensions by [the cyclic-cover theorem](Cutoff.md). What happens for other deck groups? A single three-dimensional target already recovers an entire family of group decision problems.

Fix a finitely presented group $G$ with a finite generating set. A **seeded local problem** asks for a labeling of $G$ by a finite alphabet satisfying a finite list of allowed patterns at every translate and finitely many conditions at named positions. Positions are words, and offsets act on the right. A seed can prescribe an allowed subset of the labels on a finite window at the identity. Write $\mathrm{Seed}(G)$ for this problem. We compare it with the extension problem on universal covers of finite connected complexes with fundamental group $G$. Give the deck identifications as part of the presentation, for example by labels in $G$ on the oriented edges representing the covering. A finite marked subcomplex is given by simplex representatives and word labels for lifts. Validity of the presentation and compatibility of the marking are promised.

**Theorem 1.** For each $m\ge2$ let $M_m=S^2\cup_m D^3$ be a Moore space. The following problems are equivalent by computable many-one reductions for the window convention above.

1. $\mathrm{Seed}(G)$.
2. Extension to the fixed target $M_m$ on universal covers of finite complexes with fundamental group $G$ and dimension at most four.
3. The same extension problem with no dimension bound.

In the hard direction the marking may be confined to a fixed number of spheres at one vertex. The upper reduction works for **every** simply connected finite rationally acyclic target, even on regular $G$-covers that need not be universal. The lower reduction works for every simply connected finite target $Y$ admitting a nonzero Whitehead pairing
$$
\pi_r(Y)\times\pi_s(Y)\longrightarrow\pi_{r+s-1}(Y),\qquad r,s\ge2,
$$
with source dimension at most $r+s$. Thus for a rationally acyclic target admitting such a product there is an exact equivalence in that dimension and above. The reductions for a fixed target may use fixed representatives of finitely many homotopy classes.

**Theorem 2.** For the fixed $M_2$ and free abelian deck group $\mathbb Z^a$ there is the following table for finite markings on regular covers. The lower bounds already hold for universal covers.

| Deck rank | Source dimension at most three | Dimension four and above |
| --- | --- | --- |
| $0,1$ | decidable | decidable |
| $a\ge2$ | decidable | $\Pi^0_1$-complete |

For $a\ge2$ one fixed finite four-complex suffices, with just the finite marking varying. More precisely, the bit assignments to a designated family of spheres obtainable by actual extensions realize all effectively closed subsets of Cantor space. We prove this for the projected assignments. A given assignment may have several relative homotopy classes of maps.

There are two independent reasons for the threshold. Torsion keeps the relevant state alphabet finite. Two translations permit an unbounded computation on that finite alphabet. This contrasts with the higher analytical complexity that free abelian homotopy groups can already give on **one** translation, as in [the visible-coordinate theorem](Universality.md).

## 1. Finite tables and arbitrary groups

A finite list of constraints using different offsets can be combined on their union. The window version is equivalent under a finite disjunction of instances to the conventional nearest-neighbor seeded domino problem with a specified tile at the identity. Indeed add a coordinate for each required word and its suffixes, including the empty word. For a generator $a$ require coordinate $aw$ at $g$ to agree with coordinate $w$ at $ga$. Thus all stored values come from the underlying labeling. Impose the local tests on this enlarged alphabet. Try each admissible origin tile for the seed. Neither this argument nor the reduction below requires a word-problem algorithm. For context see [Bitar, *Contributions to the Domino Problem*](https://arxiv.org/abs/2312.08911).

For a simply connected finite rationally acyclic $Y$, all its positive homotopy groups are finite by rational homotopy theory and finite generation. For source dimension $d$ use an effective Postnikov comparison inducing isomorphisms through $d-1$ and surjecting in degree $d$. Here the base of the tower in [the finite table construction, §2](Cutoff.md) is a point. Each stage adds cochains with finite coefficients and finite local coboundary tests. Equivalently apply [Čadek, Krčál and Vokřínek, Theorem 3.3](https://arxiv.org/pdf/1307.6444#page=16) directly to $Y\to *$. This yields a Kan model with effective finite tables in all required degrees. Extension of the prescribed map to this model is equivalent to actual extension to $Y$ by relative lifting in dimension $d$, also for infinite sources. For $d\le1$ use connectedness.

At $g\in G$ store the simplex labels of the model on the $g$-translates of a chosen lift of each nondegenerate base simplex. Each face incidence is a test with one fixed group offset. These tests and the marking are precisely one instance of $\mathrm{Seed}(G)$. This proves the upper reduction.

In particular negative instances are computably enumerable even if $G$ has unsolvable word problem. Put a variable at each **word**, enumerate the translated conditions and the equalities coming from proofs that words represent the same element in the presentation. Search finite subsystems for a contradiction. Compactness of the product of finite alphabets proves completeness of this search.

## 2. From any nonzero pairing to a finite alphabet

Here is the algebra needed for the reverse construction. Suppose $B:U_0\times V_0\to W$ is any nonzero biadditive map of finitely generated abelian groups. We allow variables on either input side, constants, and rows asserting that an integral linear combination of values of $B$ vanishes. We show that finite Boolean circuits with shared wires can be imposed by these rows, in the following sense. Every bit solution lifts, and a single fixed decoding takes every simultaneous row solution to a bit solution. We require neither division in the input groups nor cyclicity of a primary component.

Quotient the input groups by their radicals and write $U,V$ for the results. The pairing separates elements in each slot. Fix finite generating lists $u_i,v_j$ and lifts. Define
$$
A=\{(P,Q)\in\operatorname{End}(U)\times\operatorname{End}(V)^{\mathrm{op}}
       :B(Pu,v)=B(u,Qv)\}.
$$
Both projections determine a pair by separation. Multiplication is $(P,Q)(P',Q')=(PP',Q'Q)$. Its center $C$ is a nonzero commutative unital ring, finitely generated as an abelian group. The identity is nonzero by the hypothesis on $B$.

Represent a pair by the columns $P u_i,Qv_j$. Impose additivity on the finite relation lists of the generator presentations, testing zero by pairing with all opposite generators. Impose the adjoint equations on generator pairs. To commute with a fixed pair $(P',Q')$ it suffices to impose
$$
B(PP'u_i,v_j)=B(Pu_i,Q'v_j).
$$
The first inner column is an integral combination of columns of $P$. Use finitely many additive generators of $A$ as the fixed pairs. This defines the elements of $C$ modulo the radicals. For $x,y,z$ in this ring the rows
$$
B(P_x u_i,Q_y v_j)=B(P_z u_i,v_j)
$$
give precisely $xy=z$. Addition, equality and pins are tested on columns by separation. These formulas work also in finite characteristic and in the presence of torsion. They are the elementary central-adjoint-ring construction, cf. [Ganz, §2](https://hexagonmath.org/pdf/2612.00484v2).

Use $b^2=b$ on Boolean variables, $1-b$ for NOT and $bc$ for AND. The elements 0 and 1 give honest lifts. Conversely choose a maximal ideal of $C$ once and reduce **all** the idempotents into its residue field. Each becomes zero or one. Thus the same Boolean circuit is satisfied at every site and across every shared wire. A separate choice of component at each site would not suffice. For finite $C$ the decoding can be a fixed finite table. This proves the algebraic assertion.

## 3. The lower reduction on a universal cover

Begin with the finite presentation complex of $G$, with one vertex. Its universal cover contains the labeled Cayley graph. Put an $r$-sphere or an $s$-sphere at each vertex for each variable of the corresponding type, including separate spheres for the constants. Force constants to propagate by attaching $(r+1)$- or $(s+1)$-cells along the differences between neighboring copies, using paths along the generators. Prescribe the constant sphere maps at the identity. Since $Y$ is simply connected, change of basepoint in these homotopy groups is unambiguous. We can always take the original presentation complex upstairs to map constantly.

For every translated row attach an $(r+s)$-cell by the sum of Whitehead products of the appropriate spheres, with transport along the specified words. Pinching and integer multiples are taken in the attaching homotopy group. An extension exists across that cell exactly when the row vanishes. All these choices repeat under left translations and the quotient is finite. The spheres and attached cells preserve the fundamental group downstairs and simple connectivity upstairs. Finite CW constructions can be replaced by simplicial models by subdividing representatives and using mapping cylinders and cones, preserving the dimension bound and marking up to relative homotopy equivalence.

Represent each tile with a fixed-length bit tuple and check its validity and all local rules by finite Boolean circuits at every site. For the seed use a designated bit $q$ at each site. Enforce the implication from $q$ to the window condition, and prescribe $q=1$ at the origin. Elsewhere $q$ may be zero. To prescribe $q=1$ one may mark its representing columns by the fixed lifts of the identity endomorphisms. Thus the number of marked spheres depends only on the pairing. All constants on the input groups come from the fixed generator lists and their lifts. The algebra in §2 proves both directions of the reduction.

For $M_m$, the group $\pi_2$ is $\mathbb Z/m$ by Hurewicz. The [Whitehead exact sequence and the universal quadratic group](https://www.maths.gla.ac.uk/~mpowell/stable-spin-classification-amsbook.pdf#page=25) identify $\pi_3(M_m)$ with $\Gamma(\mathbb Z/m)$ since $H_3$ and $H_4$ vanish. Under this identification the self-bracket of the generator is twice its universal quadratic value. To see its order directly, a homogeneous quadratic map on $\mathbb Z/m$ is determined by $q(1)$ via $q(j)=j^2 q(1)$. Periodicity requires and suffices that both $m^2$ and $2m$ annihilate this value, and the polarization is biadditive. The universal value therefore has order $m$ for odd $m$ and $2m$ for even $m$. Its double has order $m$ in both cases. This proves Theorem 1. In particular for $m=2$ one may simply read each variable in $\mathbb F_2$ and test quadratic rows by the self-bracket of order two.

## 4. The abelian table

For a finite cover one can enumerate all finite model assignments. With one translation the local tests reduce to a finite graph on overlapping windows. A seed extends if a compatible central path can be joined to infinite paths on both sides. In a finite graph this means reachability from and to directed cycles. This proves the first line of Theorem 2.

**Dimension three.** The map $M_2\to K(\mathbb F_2,2)$ representing the fundamental mod-two class induces an isomorphism on $\pi_2$ and a surjection on $\pi_3$ of the target. Thus in dimension at most three it suffices to extend the pulled-back 2-cocycle. Homotopy extension makes the given representatives exact. An equivalent direct argument lifts over each skeleton using the 2-connected homotopy fibre. The linear cocycle equations are periodic, with finitely many exceptional prescriptions on the marking.

For any $a$ write
$$
R=\mathbb F_2[t_1^{\pm1},\ldots,t_a^{\pm1}].
$$
The finite-support test rows on $b$ tracks form $R^b$, with each Laurent monomial representing a position. Homogeneous constraints span the submodule $N$ generated by their finitely many row types. A full assignment is just an $\mathbb F_2$-linear functional on $R^b$, feasible exactly when it factors through $R^b/N$. Write the exceptional rows and values as $(u_i,c_i)$. A functional as required exists precisely when
$$
\sum_i \epsilon_i u_i\in N\quad\Longrightarrow\quad\sum_i\epsilon_i c_i=0
\qquad(\epsilon_i\in\mathbb F_2).
$$
This is extension of a linear functional from a subspace by a basis. There are finitely many tests, and submodule membership is decidable by polynomial module Gröbner bases, adjoining variables $v_j$ and relations $(t_j v_j-1)e_l$ on each free basis vector. Thus even unbounded abelian rank presents no difficulty at dimension three. The argument does not assume that a consistent boundary has a periodic extension.

**Dimension four.** We give a fixed finite template to make the uniformity in the lower bound explicit. In the grid with coordinates $(i,t)$ use two bit tracks $h_i,k_t$, constant along the suppressed coordinate and nondecreasing along the displayed one. Seed $h_{-1}=k_{-1}=0$ and $h_0=k_0=1$. This forces the two coordinate axes to be recognizable by the changes. In particular the initial row and its origin are locally identifiable. Use a vertically constant input bit track, zero for $i<0$, arbitrary on $i\ge0$. All machine symbols below the initial row have one blank value.

On row zero start a deterministic universal Turing machine with its head at the origin. It reads a finite program in unary on a separate track of this row, followed by an end marker and blanks. Force this with a left blank region, a nonnegative region of ones up to the marker, and only blanks after it. Seed the marker at position $e$ and the required prefix, so the possible infinite string of ones is excluded. Initialize work tapes blank. The immutable input bits are available on all rows. After reading its program the machine dovetails the enumeration of forbidden cylinders and checks each against the input bits by moving its head. It enters a forbidden state as soon as it finds a match. A computation that finishes its enumeration without detecting a violation idles forever. A single work tape with extra tracks suffices.

Encode each tape cell by a tape symbol with an optional head state. For each position the next cell is determined by its own and its two neighbors' symbols and their read-only input symbols, since a head moves by at most one. Illegal local conflicts can be forbidden. Starting at the forced single head this gives exactly the consecutive configurations by induction on $t$. No spurious head can arrive from infinity. Use the row-zero program track as an additional tape track initialized by the local rule, then update it by the same transition. The finite list of local constraints is fixed independently of $e$.

Thus the allowed input streams are precisely the members of the effectively closed set with index $e$. To reduce nonhalting, use a program enumerating the empty-prefix cylinder just if the specified computation halts. This proves $\Pi^0_1$-hardness. For $a>2$ demand constancy in all additional directions. The local template is still finite. Translate to spheres and cells by §3 using the mod-two pairing. A varying finite seed is imposed directly on the designated bit spheres, so the quotient complex stays fixed. The upper bound in §1 completes the proof.

## 5. What finite arithmetic sees

The same seeded problem for **any** finitely presented deck group $G$ is equivalent under the window convention to periodic core-equation feasibility with finite markings over a fixed finite group $H(A)$, where $H$ is any split connected reductive group scheme having a simple component of rank at least two and $A$ is any nonzero finite commutative ring with identity. Here periodic means that the equations repeat at every group position, with arbitrary solutions permitted.

One direction uses the finite group as an alphabet. For the other direction take the Boolean circuit of §3, encode its bits as idempotents in $A$ and apply [the core-diagram theorem](Reductive.md), Theorem A. Each translate uses its own finite gate list with shared offset inputs. A maximal ideal of $A$ again decodes a Boolean solution, while 0 and 1 lift any tiling. In a local ring the bit encoding and the gate auxiliaries are unique. This remains valid on a nonabelian Cayley graph since only the specified offsets matter.

The three descriptions therefore compare the same existence question using finite labels, equations on finite groups and extensions into one fixed Moore space. For $G=\mathbb Z^2$ there is a sharp change from linear tests over a mod-two Laurent ring to arbitrary finite local tests when the first quadratic obstruction is available. In this finite-alphabet setting every failure has a finite certificate of inconsistency. This last property distinguishes it from analytic hardness with automatic compact extendability.

## 6. Full second-order arithmetic with a rationally acyclic target

**Theorem 3.** For $M_2$ there is a fixed finite four-complex with fundamental group $\mathbb Z^2$, a finite marking on its universal cover and two fixed lifted self-maps preserving the marking such that the first-order theory of their action on relative homotopy classes is many-one equivalent to true second-order arithmetic. The two operators are idempotent with a common image.

Here the yes/no extension problem for the same target and deck group still has only computably enumerable **negative** instances. The additional complexity comes from quantifying over the solutions and comparing their restrictions.

**Proof.** Use a fixed effectively closed reflexive directed graph $R$ on Cantor space. Apply §4 with two independent binary streams and a fixed program enumerating the complement of $R$. Use the standard torus presentation with universal cover the grid plane. Apart from the plane the construction for $M_2$ can use just variable spheres and 4-cells. To see this, put a unit bit at each site, require equality of neighboring units by their two self-products added together. Indeed the self-bracket of a sphere with bit $c$ gives $c^2=c$ times the fixed generator of order two in the bracket image. This implements all linear tests by self-products with no unit needed. Fix the unit at the origin and use it for constants. Use the direct mod-two circuit interpretation, so every bit is read on a single sphere. The marker, program and unit pins can all be on finitely many spheres independent of the two streams.

In the resulting cover $G'$ take $T$ to consist of the plane and the spheres for the forced unit, axis and initial-program data, shared by every use of the construction. The initial program can also be built into the finite control and omitted. Take no 4-cells in $T$. Include in $T$ every pinned sphere. Use the two separate stream families, each constant vertically in its bit values, zero to the left of the origin, and read on the nonnegative part of row zero. The assignment on $T$ is unique for maps extending to $G'$ by the local rules. For this assertion the initial-program symbols, if used, are a separate fixed track propagated vertically, and work tape symbols are separate.

Identify the two stream families in $G'$ pointwise to obtain $J$, keeping all other cells. Any stream gives a map on $J$ with the required pins by reflexivity. Now take two copies of $J$ over the common $T$ and a fresh copy of $G'$ attached to them by identifying $T$ and the respective first and second stream families with their counterparts. Call the union $L$. All constructions are equivariant. The resulting complexes are simply connected since after the common plane there are only spheres and 4-cells. All quotients by translations are finite. There is a common retraction $s:L\to J$ of the two inclusions $i_1,i_2$, using the quotient on the fresh copy. On relative classes put $P=s^*i_1^*,Q=s^*i_2^*$. As in [the graph construction, §10](Cutoff.md), they are induced by self-maps, have the same image and are idempotent.

For two points of this common image, define incidence by asking whether they are $Pz,Qz$ for some $z$. Incidence is precisely $R$ on their readout streams. Necessity uses the fresh copy. For sufficiency, normalize the two chosen maps on the plane to the constant map relative to the finitely many marked vertices. This is possible by simple connectivity of the target and vanishing of $H^2$ of the plane relative to those vertices, or by contracting the plane and correcting the vertex loops by homotopy extension. Use the same fixed representatives on all shared spheres, keeping the prescribed maps on the pins. Normalize also on the stream spheres, whose classes agree with those required on the fresh copy. Homotopy extension on each copy of $J$ preserves its given relative class. A fresh solution for the edge then glues by choosing the same representatives. Therefore the quotient by equality of both incoming and outgoing neighborhoods recovers $R$ whenever its vertices have distinct neighborhoods.

We specify a suitable graph on Cantor space to address the difference between compact inputs here and Baire inputs in [the graph on integer streams, §6](Universality.md). Use finitely many disjoint binary prefix types for numbers, sets, tuples, ports and markers. Encode a number by $1^n0^\infty$ and include the limit $1^\infty$ as an extra number $\infty$. Encode sets by arbitrary binary sequences. Use interleaving for products. Use true addition and multiplication triples on finite numbers and include every triple with at least one infinite entry. Use membership and nonmembership pairs for finite numbers and include all pairs with infinite number in both types. These are effectively closed vertex sets, since a false instance on finite numerical entries is detected by a finite test. Ports store the same tuples and their positions. Join each tuple to its own ports and each port to its argument. These incidences are closed coordinate tests.

Use the marker chain, mutual companions and private sinks of the cited graph construction, including one additional marker with a one-way arrow to the single infinite number. All marker, companion and sink points have fixed computable tails. Include loops everywhere, and leave all unused codes otherwise isolated. As there, the only distinct mutually adjacent vertices are marker-companion pairs and their outgoing neighborhoods differ. The extra marker defines the infinite number using its unique non-marker target with an incident non-loop arrow to or from another non-marker. Discard that number and restrict the tuple tests to finite numerical arguments. We have interpreted the full two-sorted structure of arithmetic and all subsets of the naturals in the incidence quotient. Conversely one can code maps and homotopies by real sequences of uniform piecewise linear approximations on each simplex, as in [§10 of the cyclic-cover paper](Cutoff.md). Thus the entire first-order theory translates into second-order arithmetic. This proves the theorem.
