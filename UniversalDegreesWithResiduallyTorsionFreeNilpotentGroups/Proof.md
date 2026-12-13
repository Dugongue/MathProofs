# Universal degrees with residually torsion-free nilpotent groups

**Theorem.** One can fix a smooth closed connected oriented aspherical nine-manifold $N$ and integers $r,D$ such that every computably enumerable subset $S$ of the integers containing zero equals $D(X,N)$ for some smooth closed connected oriented nine-manifold $X$ satisfying all of the following.

* The group $\pi_1 X$ embeds as a subdirect product of $r$ copies of $\Gamma=\pi_1N$.
* Both groups are residually torsion-free nilpotent, admit finite classifying spaces and embed in $\operatorname{GL}_D(\mathbb Z)$.
* Every degree occurs by a map surjective on fundamental groups. In fact every nonzero degree map is surjective on fundamental groups.
* The minimum number of generators of $\pi_1X$ is bounded independently of $S$.

In particular one fixed pair has a computably enumerable complete degree set under all these restrictions. The existence of finite classifying spaces refers to the groups. Only the target is asserted to be aspherical.

We combine [the nine-dimensional construction](../OneAsphericalNineManifoldRealizesAllMappingDegreeSets/Proof.md) for [Ganz's Question 10.21](https://hexagonmath.org/pdf/2612.00860v1) with the [finite projection method](../UniversalMappingDegreesInsideOneIntegralMatrixGroup/Proof.md). There is a new issue. The additional summands selecting a residue can give different surface homomorphisms at different coordinates. Finite generation of a subgroup of a product of surface groups would not by itself justify the surgeries needed below.

## 1. Splitting off a nilpotent quotient

Use the target and notation of the nine-dimensional construction. In particular $\Gamma$ is an extension of the genus-two group $\Pi$ by the two-step lattice $H$ on $Y,X_1,X_2,X_3,c_1,c_2,c_3$. The surface lifts $q,h,r_0,s_0$ act by $T_1,T_2,I,I$, respectively, and satisfy $[q,h][r_0,s_0]=c_3$. Here $r_0$ denotes the generator called $r$ in that proof.

Killing $r_0,s_0$ gives a quotient $U$ **injective on $H$**. Indeed start with $H\rtimes_{T_2}\langle h\rangle$. On this group $x\mapsto T_1x$ for $x\in H$, $h\mapsto c_3 h$ defines an automorphism. This follows since $T_1,T_2$ commute and $c_3$ is central in $H$, with inverse acting by $T_1^{-1}$ and taking $h$ to $T_1^{-1}(c_3^{-1})h$. Extend by $q$ using this automorphism. The presentation is exactly the quotient in question. It is torsion-free by its successive cyclic extensions.

It is nilpotent. A central series starting at the bottom adds successively $c_1,c_2,c_3$, then $X_1,X_2,X_3$, then $Y$, then $q,h$. Indeed conjugation by $q,h$ on the indexed coordinates is upper unitriangular, and commutators inside $H$ are central in $H$. The remaining quotient after adjoining $H$ is abelian. Consequently
$$
\Gamma\hookrightarrow \Pi\times U
$$
by the surface projection and the displayed quotient, whose kernels intersect trivially.

Here $\Pi$ is [residually torsion-free nilpotent](https://doi.org/10.1215/ijm/1299679751) and embeds in an integral linear group. For the latter fact one may realize the genus-two surface as a degree-eight reflection cover of a compact right-angled hyperbolic pentagon. Map the five successive side reflections of its Coxeter group to $e_1,e_2,e_1,e_2,e_3$ in $(\mathbb Z/2)^3$. Adjacent images are independent, so the kernel meets each stabilizer trivially by the chamber description of stabilizers. It preserves orientation since the sum of the three coordinates detects reflection parity. The cover has area $8\pi/2=4\pi$, giving genus two. The Coxeter geometric representation is faithful and integral for a right-angled Coxeter group. Also $U$ is integral linear by [the unitriangular embedding theorem for finitely generated torsion-free nilpotent groups](https://www.sciencedirect.com/science/article/pii/S0021869317300522). Thus every subgroup of any fixed finite power of $\Gamma$ has both residual and integral linear properties with a common matrix size.

## 2. A single active residue summand

Recall from §§2–5 of the nine-dimensional proof that there is a fixed main source $M_0$ with group $\Lambda$ and a fixed multiplier $k>0$. With the standard fiber generators and surface lifts the main maps have degree $kn$ for arbitrary integers $n$. They are onto on fundamental groups, since $U_1,B_i$ map to $Y,X_i$ and the surface lifts are preserved. An optional copy of $N$ is controlled by a bit $t$ and contributes $t$ to the degree. In standard realizations its group homomorphism is the identity for one and trivial for zero.

Use $j$ copies for each $1\le j<k$, and identify all their generators within that block of $j$ copies. Keep the frame relations of §5 there on each copy with its main frame, and the same commutations with $r_0,s_0$ of all copies. Use just one bit $t_j$ for each block. Impose by the same commutator circuit a universal integer Diophantine representation of
$$
t_j\in\{0,1\},\qquad \sum_j t_j\le1,\qquad
kn+\sum_j j t_j\in S.
$$
Precisely, apply the integer representation theorem to this computably enumerable relation with the index of $S$ as another input, then specialize that input by a constant gate. In particular the number of generators is bounded independently of $S$. Let $L$ be the finitely presented group so obtained, including the newly adjoined arithmetic generators. Let $\xi\in H_9(L,\mathbb Z)$ be the sum of the images of the main and optional fundamental classes.

For every homomorphism $f:L\to\Gamma$, the coefficient of $f_*\xi$ relative to $[N]$ belongs to $S$. Indeed if any summand contributes nonzero degree, the frame relations force the main frame to span and each optional frame to be its bit multiple on fiber abelianization. The calculations of §§3–5 there give the displayed expression for the degree, since each optional block repeats its map $j$ times. Moreover the main surface map is an automorphism and the main fiber map is onto. Its abelianization contains the whole lattice since the frame has determinant $\pm1$, and the commutators of its lifts generate the central lattice. This proves surjectivity in this case. If every contribution vanishes, use $0\in S$.

Conversely use all standard realizations from integer solutions, denoting this family by $\mathcal F$. Every value occurs, using its Euclidean remainder $j$ to activate just the block $j$ if $j>0$. For remainder zero all blocks are trivial. These maps are all surjective, even at degree zero. In particular the all-inactive pattern occurs.

## 3. The simultaneous image

Let $G$ be the image of $L$ in $\Gamma^{\mathcal F}$ under the family. In the surface quotient the value of a word depends only on which block is active. Let $p\le k$ be the number of patterns that actually occur, including the all-inactive pattern. The image in $\Pi^{\mathcal F}$ is exactly $\Pi^p$, with coordinates repeated by pattern. In fact the main surface lifts give the diagonal. Each active pattern has a separate block whose surface lifts give its individual factor, since that block is trivial in every other pattern. Multiplying by these individual factors isolates the all-inactive coordinate of the diagonal as well.

Now apply the quotient to $U$ in every coordinate. Its simultaneous image $V\le U^{\mathcal F}$ is torsion-free nilpotent of bounded class and generated by a bounded number of elements. It therefore has bounded Hirsch length. For example with $l$ generators and class at most $c$ use $\sum_{i=1}^c l^i$ by the generators of the lower central quotients given by iterated commutators. Thus $V$ embeds by projection to a bounded number of coordinates. While the current kernel is nontrivial, select a coordinate detecting a nontrivial element of the kernel. Its image there is infinite by torsion-freeness, so the kernel Hirsch length drops strictly. Length zero forces triviality since the kernel is torsion-free polycyclic.

Together with one representative of each surface pattern these coordinates detect all of $G$ by §1. Repeat coordinates if necessary to reach a fixed $r$. This is a subdirect embedding in $\Gamma^r$ since all the selected maps are onto. Importantly every omitted map still factors through $G$ by its definition as the simultaneous image.

The kernel of $G\to\Pi^p$ embeds into $V$. It is thus a finitely generated torsion-free nilpotent group, since subgroups of finitely generated nilpotent groups are finitely generated. It has a finite classifying space by its compact nilmanifold realization. The quotient has the product of closed surfaces as a finite classifying space. The group extension gives a fibration of classifying spaces up to homotopy, so $G$ also has a finite classifying space. Explicitly, filter the finite base by cells. Over each closed attaching disk the pulled-back fibration is fiber homotopy trivial. Attaching along the boundary via the resulting homotopy pushout preserves finite homotopy type at every step, using a finite model of the fiber and cellular approximation. In particular $G$ is finitely presented.

## 4. Returning to manifolds

Take the connected sum of the main and repeated optional manifolds with one $S^1\times S^8$ for each adjoined arithmetic generator. Its group maps onto $L$ and hence $G$. The kernel of the composite is finitely normally generated by finite presentability. Over $BG$ perform surgery on disjoint embedded circles representing these normal generators, using the triviality of oriented normal bundles on circles. The classifying map extends over the traces since those loops are null in $BG$. Thus van Kampen gives a closed oriented connected smooth $X$ with group $G$, whose fundamental class image in $BG$ is the image of $\xi$ by the connected sum pinch formula.

All maps $X\to N$ correspond to homomorphisms $G\to\Gamma$ up to conjugacy by asphericity of $N$. Precomposing with $L\to G$ gives their degrees by evaluation on $\xi$. Section 2 bounds these degrees by membership in $S$ and gives surjectivity whenever the degree is nonzero. All values occur by the factorizations of the original family, which remain surjective. This proves the theorem.
