# Quantified Manin equations on the ternary cube

Informal proof for review. Fix **any** nonzero integral bilinear map $B : \mathbb Z^m\times\mathbb Z^n\to\mathbb Z^p$. Left and right variables range over their respective cubes with coordinates in $\{-1,0,1\}$. Allow a quantifier prefix and a conjunction of equations
$$
\sum_{ij} c_{ij} B(X_i,Y_j)=b
$$
with integer coefficients and constant vectors. In particular there is no disjunction, inequality, negation or implication in the matrix.

**Theorem 2.** Truth is PSPACE-complete. Even coefficients, right sides and terms per equation may be restricted to fixed finite choices depending on $B$ (variable names excepted). For $k\ge1$ fixed alternating blocks ending existentially the problem is complete for $\Sigma_k^P$ or $\Pi_k^P$ according to the first block. A final universal block can be dropped at polynomial cost, so the classification then uses the preceding blocks. With just universal variables it is in P.

This is a finite-domain counterpart to the unbounded existential problem of Manin, Conjecture 7.2. [Ganz, Theorem A](https://hexagonmath.org/pdf/2612.00484v2#page=2) establishes enumerable completeness in the unbounded setting. The proof below is independent of that result.

## Frames and the algebra of a bit

Work over the rationals modulo the left and right radicals, obtaining spaces $U,V$ and a pairing nondegenerate on both sides. Denote the projected standard generators by $e_i,f_j$. All equations on actual variables still use the original integral $B$. Write $C$ for the finite set of distinct projected left cube points.

Introduce existential frame variables $P_i,Q_j$ satisfying $B(P_i,Q_j)=B(e_i,f_j)$. Their images span the two quotient spaces. For example any linear dependence on the $P_i$ gives the same dependence on the $e_i$ by pairing with each $Q_j$, so the rank is at least $\dim U$. Now a dependence on the $e_i$ also holds on the $P_i$ by testing against the spanning $Q_j$. Likewise on the right. Thus the frames give invertible maps $P,Q$ preserving the pairing jointly. For each $c\in C$ require a left cube variable $Z_c$ with
$$
B(Z_c,Q_j)=B(c,f_j)\quad\text{for all }j.
$$
Then $P(C)\subseteq C$, hence $P(C)=C$. Normalize left and right values by $P^{-1},Q^{-1}$ throughout the proof. The pairing is unchanged and normalized universal left values still belong to $C$. The identity frame always works.

Let $\mathcal A$ consist of the endomorphisms $T$ of $U$ admitting an adjoint $T^*$ on $V$ for this vector-valued pairing. The adjoint is unique. This is a finite-dimensional unital rational algebra with adjoints reversing multiplication. For each bit introduce arrays $L_i,R_j$ and require
$$
B(L_i,Q_j)=B(P_i,R_j).
$$
In normalized coordinates these arrays are exactly the values $A e_i,A^* f_j$ of an adjoint pair, subject to cube bounds. Indeed the displayed tests force every relation among the generators on either side to hold on its array by nondegeneracy.

Force $A$ to be central. For a fixed rational basis of $\mathcal A$ and each basis element $T$, write $Te_i=\sum_k t_{ki}e_k$ and $T^* f_j=\sum_l u_{lj}f_l$. Require
$$
\sum_k t_{ki} B(L_k,Q_j)=\sum_l u_{lj} B(L_i,Q_l).
$$
These are precisely $AT=TA$ after testing, and denominators can be cleared. Products $C'=AD$ are imposed by
$$
B(L_i^D,R_j^A)=B(L_i^{C'},Q_j).
$$
Use this also to impose $A^2=A$. Sums, complements, zero and identity are linear tests against the frame. In particular AND is product and NOT is complement. All scalar bits 0 and 1 are realizable in the identity frame by zeros and standard generators.

Fix a primitive nonzero central idempotent $E$ in this algebra. Such a choice exists by repeatedly splitting the identity into orthogonal nonzero central idempotents, with ranks strictly decreasing along each split. For every central idempotent $A$, either $EA=0$ or $EA=E$ by primitivity. Reading this value gives a consistent Boolean interpretation of all gates, even when solutions use nonscalar bits. Since $E$ acts nontrivially on $U$, some $Ee_i$ is nonzero. All algebraic choices are fixed for $B$.

## A universal move without a guard

Replace each universal Boolean by a tuple of $m$ universally quantified left cube variables $X_r$. In the next existential block provide, for each $r$, one bit $A_{rc}$ per $c\in C$. Require their sum over $c$ to equal the identity. In normalized coordinates also require
$$
P^{-1}X_r=\sum_{c\in C} A_{rc}c.
$$
This is legal syntax. Fix integer expressions $c=\sum_i c_i e_i$ using cube representatives, and equate $B(X_r,Q_j)$ with $\sum_{c,i} c_i B(L_i^{A_{rc}},Q_j)$ for each $j$.

Decode the universal Boolean by an OR of all bits $A_{rc}$ for which $Ec\ne0$. Implement OR by complements and products. In the chosen component exactly one bit per row is 1 by the sum test in characteristic zero. Its selected $c$ satisfies $Ec=EP^{-1}X_r$. Hence two universal tuples force the Boolean regardless of later existential choices, **even if the frame is picked after the tuple**.

* The zero tuple forces false.
* The tuple of all original standard generators forces true, since their normalized images span $U$.

Conversely every tuple can be handled in the identity frame by ordinary scalar one-hot choices of its projected entries. This supplies an actual Boolean on every move.

Translate quantified Boolean circuits ending existentially, placing the frame in the first existential block, ordinary existential bits in their own blocks, universal decoders immediately after their moves, and remaining circuit gates in the last block. Require output identity. A winning Boolean strategy lifts using the scalar choices. In reverse, play the forcing tuples and read each existential bit on $E$. The frame is already chosen when an existential answer is read and cannot change later. Thus the extracted strategy respects every quantifier dependency. Each gate uses boundedly many fixed equations. This proves hardness by the usual quantified circuit characterizations. Membership follows by direct bounded quantification and polynomial-time matrix evaluation.

For a trailing universal block, after fixing earlier values each residual equation is a constant plus linear terms and mixed left-right products in the final scalar coordinates. Testing zero, single standard units and each left-right unit pair recovers all coefficients by subtraction. To avoid constants in variable slots, implement these tests in a frame.

More precisely, when there is a preceding existential block add frame variables there and require **both** projected cubes to be permuted, using the right-hand analogue of the $Z_c$ tests. Substitute the frame representatives for final standard units, omitting terms with zero slots. The lists are spanning on both sides, so the same coefficient test works in those bases, regardless of earlier values. Conversely the identity frame works whenever the original universal assertion holds. This preserves the raw syntax and proves the claimed elimination. Lower bounds follow by appending unused variables.

## Uniformity over fixed domains

The classification holds for **any two fixed finite vector domains containing zero on which the pairing is nonzero somewhere**, including Boolean cubes. Restrict first to their rational spans and quotient out the radicals there. Use the lists of all domain elements as the two generating lists in the proof. Every frame and scalar array still has its required witnesses, and every projected left value has a representative on the list. The forcing tuple uses the whole left list. For the last universal block, test all single nonzero slots and all pairs of opposite slots using these lists, with the rest zero. After subtracting single-slot and constant contributions these tests recover every mixed term on the domains. All lists have fixed size. If the pairing vanishes on the two domains, evaluating constant right sides decides the problem. This gives a finite-domain dichotomy.

## Two physical interpretations

By [Doron-Arad and Mossel, Lemma 1.3 and Theorem 1](https://arxiv.org/pdf/2612.22767#page=12), polynomial translation of these games to closed QBF gives promised rational planar launches with a distance threshold distinguishing truth even under the stated multiplicative approximation. Translation uses two bits per coordinate with a total surjection onto the ternary alphabet and polynomial-size evaluation circuits with existential gate bits at the end. Their reduction supplies the physical hardness. The theorem here supplies a uniform family of restricted arithmetic inputs for every nonzero pairing.

For the [fixed orbit](README.md), put instead a code for a machine searching for an integral solution of an **unbounded** system into a first-type progression tag. Search by increasing height. Existence of a high reading on the progression is exactly solvability. The same orbit handles all dimensions, maps and systems because their descriptions are data for one enumerator. By Ganz's theorem even fixing any single nonzero $B$ gives enumerable completeness on these progressions. A computable bound on the first high index for positive cases would decide solvability by bounded simulation. Each individual reading is nevertheless decidable.

More generally any enumerable problem admits such a tag. For example, continuous extension from a finite simplicial subcomplex into a finite complex can be searched by enumerating simplicial approximations on subdivisions and certificates that their restrictions are homotopic to the prescribed map. To see completeness, approximate an extension simplicially and triangulate the boundary homotopy, using simplicial approximation on a subdivided cylinder with endpoint maps carried by the given maps. Equivalently enumerate piecewise linear maps on rational subdivisions of the domain and boundary cylinder into a rational realization of the target, with exact matching endpoints. Relative PL approximation on the cylinder gives such witnesses for homotopic PL endpoints, with rational data by simplicial subdivision. Conversely a boundary homotopy extends across the domain by the homotopy extension property for subcomplexes. Thus the clock can also test the extension instances in the Manin–Ganz setting.
