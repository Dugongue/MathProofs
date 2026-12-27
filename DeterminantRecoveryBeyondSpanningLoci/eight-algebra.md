# Determinant transfer through arbitrary extensions of a nonconcise restriction

Let $T,T'$ be trilinear forms over $k=\mathbb F_3$ on three ordered spaces $V_i,V_i'$. Prescribe subspaces $X_i,X_i'$ and maps on the quotients $H_i=V_i/X_i$. For the restrictions to the three $X_i$, let $N_i$ be their separate mode kernels and put $A_i=X_i/N_i$. Use primes on the target. The concise restriction is the form on the $A_i$. The $N_i$ need not be kernels in the original tables, and **all terms involving the heads $H_i$ are unrestricted**.

**Transfer theorem.** Suppose that, after fixing a projected action on a polynomial-size list of labels, one can mark the determinant on any transporter-compatible pair of subquotients of corresponding $A_i,A_i'$. Compatibility means that every transporter in the projected case carries the specified subspaces to their partners. Determinants are in prescribed bases. Then the full set of determinant triples on the $V_i$ is recoverable with polynomial overhead and ordinary tensor isomorphism queries, allowing these markings. One only needs to constrain three sign products simultaneously per query. No actual transporter on the $A_i$ is required. The projected action is understood to be a permutation action on data of the active core, with prescribed images enforceable by ordinary tensor markings. The labels can be omitted when unnecessary.

In particular the following bounds hold, with $N$ the input length.

* For a concise restriction given by a product of finite field multiplication forms, the bound is polynomial in $N$, with **no smoothness hypothesis** on any multiplicative order.
* For a product of matrix multiplication forms over finite extensions with matrix sizes at most $d$, the bound is $2^{O(d^2)}\operatorname{poly}(N)$, independent of the extension degrees in the exponent.
* More generally, the two-sided split dimension bound $2^{O(ab)}\operatorname{poly}(N)$ of *Determinant transport through large nonsplit simple factors* applies to the concise restriction, with arbitrary additional mode kernels and arbitrary terms outside the restriction.

The first statement removes the smoothness condition of *Extending through a nonzero semisimple restriction*. Unlike a search for multiplicative scalars, the proof retains just determinant characters. It also provides a sufficient test when no small split factors are available, described at the end.

## The linear category with moving heads

Identify the original heads by their prescribed maps. Choose splittings
$$
V_i=N_i\oplus Y_i,\qquad Y_i=A_i\oplus H_i.
$$
The all-$N$ block vanishes. Terms with two $N$ arguments give bilinear forms $B_{ij,h}$ on $N_i,N_j$, labeled by a vector $h$ of the remaining $H$ since an $A$ label gives zero. Include transposes. Terms with one $N$ give maps
$$
L_i:D_{jl}\longrightarrow N_i^*,\qquad
D_{jl}=(Y_j\otimes Y_l)/(A_j\otimes A_l).
$$
For shears $z_i:Y_i\to N_i$ write
$$
(\partial_B z)_i(y_j,y_l)(x)=
 B_{ij,\bar y_l}(x,z_j y_j)+B_{il,\bar y_j}(x,z_l y_l),
$$
where bars denote projections to $H$.

Allow forward maps on $Y$ of the form
$$
P_i=\begin{pmatrix}a_i&b_i\\0&\lambda I\end{pmatrix}
$$
with a recorded common scalar. On $D_{jl}$ define $P_{jl}^{[1]}$ by the following linear rule. On $A_j\otimes H_l$ use $a_j\otimes I$, and on $H_j\otimes A_l$ use $I\otimes a_l$. On $H_j\otimes H_l$ use $\lambda I+b_j\otimes I+I\otimes b_l$ into the three summands. These maps compose, including for zero scalar, by block multiplication. At scalar one this is exactly the induced tensor product. The omitted quadratic term lies in the eliminated $A_j\otimes A_l$. Write $L'P^{[1]}$ for entrywise composition.

From an object $(B,L)$ to a second object $(B',L')$ take forward maps $(F,P)$ on $N,Y$ and reverse maps $(G,Q)$ of the same types, with independent reverse scalar. Require
$$
B'_{ij,h}(F_i x,y)=B_{ij,h}(x,G_j y),\qquad
G^tL-L'P^{[1]}\in\operatorname{im}\partial_{B'},\qquad
F^tL'-LQ^{[1]}\in\operatorname{im}\partial_B.
$$
These are linear conditions, using ordinary pullback of covectors. They are closed under composition, with the reverse maps composed in reverse order, because
$$
G^t\partial_B z=\partial_{B'}(Fz),\qquad
(\partial_{B'} z')P^{[1]}=\partial_{B'}(z'P).
$$
The second identity follows on the three summands above and the first from the transposed adjoint equations. Exchanging forward and reverse maps gives an involution.

For isometries, meaning morphisms whose involute is inverse, normalize the forward scalar to one by multiplying the entire morphism by its sign. The reverse scalar is then one. Such normalized isometries are precisely the diagonal blocks of changes
$$
\begin{pmatrix}F_i&z_i\\0&P_i\end{pmatrix}
$$
preserving every term containing an $N$ argument. Indeed the one-$N$ equations are $G^t L=L'P^{[1]}+\partial_{B'}z$, the two-$N$ equations are the adjoint equations, and the reverse condition follows by inversion. This is the **upper** problem. It omits the entire all-$Y$ array, including the active core multiplication. A solution is used only as a reference, never as evidence for equivalence of full tables.

## Visible and invisible factors

Find one normalized upper isometry $r$ by the partial-isometry procedure of *Determinant recovery at bounded three-sided slice rank*. Its proof applies unchanged: take the algebra of two-by-two morphism blocks, with transpose of blocks and the involution just defined. Compare the two object projections modulo the radical by ordinary matrix ranks and classical forms, lift a partial isometry and correct its norm by an inverse square root in the radical. Failure excludes any true lift.

Let $R$ be the source endomorphism algebra with involution. It acts on $N_i$ by $F_i$, on $A_i$ by $a_i$, and on a distinguished line by $\lambda$. Filter each of these modules by radical powers and decompose each layer into simple modules of $R/\operatorname{rad}R$. These polynomial operations use the explicit finite-algebra structure theorem [Ivanyos and Qiao, Theorem 19](https://opus.lib.uts.edu.au/bitstream/10453/130877/1/main_arxiv_v2.pdf). A simple matrix factor $M_e(E)$ contributes the sign
$$
\chi=\operatorname{Nm}_{E/k}(\det_E g)
$$
once per occurrence of its simple module, by restriction of scalars. Inside an orbit of two factors exchanged by involution the two signs agree on isometries, since the matrices correspond by field isomorphism, contragredience and conjugation. Count multiplicities by orbit.

Call an orbit visible if a constituent occurs on an $A_i$ or the distinguished line. The sign for the latter is one after normalization. For every other visible orbit choose one occurrence on an $A_i$, i.e. a pair of nested invariant subspaces whose quotient is that simple module. On the target take their images under $r$, with transported bases. Every true transporter carries this pair to the prescribed target pair: dividing its upper part on the left by $r$ gives a source isometry. Hence the determinant on this quotient measures exactly the required sign relative to $r$.

For an invisible orbit the possible signs on its isometry group are both signs for exchanged factors or a symmetric form of positive rank over a field of odd degree over $k$. Only sign one occurs for symmetric forms over even-degree fields and for alternating or Hermitian forms. This follows from a diagonal nonsquare on the general linear factor, the orthogonal determinant constraint and a reflection with norm sign $(-1)^{[E:k]}$, determinant one on the symplectic factor, and trivial field norm on unitary determinants.

**Invisible signs lift independently to genuine automorphisms.** Take any such isometry on one invisible orbit, identity elsewhere. Lift in the source corner by the same radical correction. Its scalar is one. Its maps on the $A_i$ act trivially on all constituent layers and are therefore unipotent. Its maps $P_i$ on $Y_i$ are also unipotent. Choose any shear solving the upper equations. A sufficiently large power of three makes all $P_i$ identity, preserving the signs on the $N_i$. With $P_i=I$ the upper automorphism acts on the remaining all-$Y$ array by translation: the pure all-$Y$ term is unchanged and every correction uses at least one $N$ argument, hence is independent of that array. Cubing now preserves every all-$Y$ array in characteristic three. This gives an actual automorphism with the original signs, fixing the $Y_i$ quotients pointwise. In particular it preserves all labels and pins imposed solely there. No conclusion about arbitrary upper isometries extending is needed.

## Reading the full signs

Take a projected case on the active core. For each of the three modes the normalizing reference contributes its known determinant on $N_i$. Multiply it by the visible signs to their multiplicities on $N_i$, by the determinant of the actual map on $A_i$, and by the prescribed head determinant, with the ordinary adapted-basis corrections. Mark the three resulting products on the **original** tensor pair, testing their eight values. Enlarge every successful triple by the subgroup generated by the invisible sign vectors with their multiplicities on the three $N_i$. Necessity follows from the radical filtrations. Sufficiency follows from the independent invisible lifts: any actual witness to a successful test can be corrected by the invisible subgroup, including cancellation of its own invisible signs.

For projected actions on polynomial lists, obtain one projected transporter and generators for the projected automorphisms by stabilizing list entries successively. Test possible next images using the original tensors with all earlier pins and complete successful prefixes. One representative per next image gives the stabilizer transversals. Apply the sign procedure over the projected identity, projected generators and one projected transporter, using identity head maps for automorphisms. The identity fiber supplies the kernel signs. The remaining lift signs generate and translate in the determinant group. Empty transporter searches give empty answers.

## Marking compatible subquotients

Suppose the active modes have matched flags after the projected case is fixed. Suppose each step, after scalar extension to a finite field of polynomial degree, admits matched refinements with jumps of dimension at most $b$ over that field. All these matches must be respected by every transporter under consideration. For a compatible subquotient $U/Z$ of an active mode intersect the flags with $U$ and project modulo $Z$. On a single step the resulting quotient is a subquotient of that step, so extend it over the same field and repeat the intersection and projection with the split refinements. This gives the same bound $b$ for every required subquotient, with no need for a common splitting field.

Use exterior multiplication from degree one to the top on each split jump to force the determinant as a line map. The images span, so the only possible action is the induced one. Use extension spaces as underlying ternary spaces, enforcing extension linearity by multiplication operators for a basis. Copies of a rational action over an extension are linked by the maps into its basis components. Multiply line maps by field multiplication, including the fixed ratios of adapted-basis determinants, to obtain the original rational step sign. This is a ternary scalar, hence can be linked to a ternary line by the field inclusion. Multiply those signs again with the rational basis corrections and pin the requested product. Quotients and inclusions are named maps. Systems can be packed as in *Determinant transport through large nonsplit simple factors*, using separate ports and projections and the fixed-signature reduction of [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135). The size is $2^{O(b)}\operatorname{poly}(N)$.

For the matrix multiplication examples, identify the active axes with products of matrices using the regular-module construction in *Extending through a nonzero semisimple restriction*. Mark the action on the center by evaluation on the first active mode. Its component idempotents and Frobenius conjugates of field generators give polynomial lists. Each active transporter permutes matching blocks and acts on each by field automorphism and left and right multipliers, by unital isotope normalization and Skolem–Noether. Thus after the projected match is fixed each block is linear over the matched field. Extending a rational block over its coefficient field splits it into conjugate copies of dimension $d_j^2$ each, with their matching fixed by the center map. This gives $b=\max d_j^2$, in particular one for field products. In the more general split-factor setting the cited construction gives active jumps of sizes at most $a,b,ab$ after the projected action is fixed. The same intersection argument applies, even when the visible simple constituent flags have no prior relation to the split flags.

## A cancellation test without any split bound

One may dispense entirely with active markings if the visible sign vectors on the **combined** modules $N_i\oplus A_i$ lie in the span of the invisible sign vectors, ignoring the distinguished scalar and factors of forced sign one. Here each vector has three entries, the constituent multiplicities modulo two. Indeed compare any actual transporter to the reference upper isometry. The ratio of total signs then lies in the invisible subgroup, which lifts independently. A single ordinary existence test on the full marked tables suffices, followed in the positive case by translating that subgroup by the reference signs including head and basis corrections. This test allows arbitrarily large absolutely simple active blocks. Failure of the test only means that some signs remain to be determined.
