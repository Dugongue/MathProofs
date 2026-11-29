# The Complexity Lens

## Open-problem applications

These are AI-assisted informal proofs. The numbered items state the result proved in each case. Some answer explicitly numbered questions in the literature or existing project gaps. Others settle a distinct restricted-input or fixed-target classification. Scientific priority and Lean verification remain open.

## 1. Counting surjections to a fixed finite group

For a fixed finite group $G$, counting epimorphisms from a finitely presented group $\Gamma$ is in FP when $G$ is abelian and is #P-complete under polynomial-time Turing reductions when $G$ is nonabelian. This answers problem (4) in Samperton and Weiß, §1.6. The argument was available in the project's prescribed-quotient counting theorem, with the prescribed quotient set to the trivial group. [Open question and hardness input](https://arxiv.org/html/2602.02885v2#S1.SS6)

Put $N_H=\#\operatorname{Hom}(\Gamma,H)$ for each subgroup $H$ of $G$. Counting maps by exact image and using Möbius inversion in the subgroup lattice gives
$$
\#\operatorname{Epi}(\Gamma*F_k,G)=\sum_{H\le G}\mu(H,G)N_H |H|^k .
$$
There are constantly many distinct orders. Group by order and query $k=0,\ldots,t-1$ for $t$ distinct orders. Invert the fixed Vandermonde system. The coefficient of $|G|^k$ is exactly $N_G$. Their Theorem 1 gives hardness, and configurations of generator images are #P certificates. For abelian $G$, every $N_H$ is computable by Smith normal form, followed by the same subgroup inversion at $k=0$.

The same dichotomy holds when the input is a closed connected oriented triangulated 3-manifold and $\Gamma=\pi_1(M)$. To apply interpolation use connected sum with $k$ copies of $S^1\times S^2$, which has polynomial triangulation cost and changes the fundamental group to $\Gamma*F_k$. Galindo's theorem applied to the category of $G$-graded vector spaces gives the required homomorphism-count hardness in this regime. Its Drinfeld center has a simple object of dimension greater than one when $G$ has a noncentral conjugacy class. The untwisted invariant is the homomorphism count divided by $|G|$. [Galindo, Turaev–Viro dichotomy](https://arxiv.org/abs/2605.06984) · [Normalization and relation to the open questions](https://arxiv.org/html/2602.02885v2#S1.SS7)

## 2. Deciding existence of a nontrivial homomorphism

This answers problem (1) of Samperton and Weiß, §1.6, for finitely presented inputs and every fixed finite target $G$. The decision problem is in P if $G$ is solvable and NP-complete otherwise. [Statement of the question](https://arxiv.org/html/2602.02885v2#S1.SS6)

If $G$ is solvable, any nontrivial image in $G$ is solvable and has a nontrivial abelianization. It thus has a quotient $C_p$ for some prime dividing $|G|$. Conversely $C_p$ embeds in $G$ by Cauchy's theorem. Hence it suffices to test for nontrivial maps $\Gamma\to C_p$ by linear algebra for the fixed primes dividing $|G|$.

For hardness fix a nontrivial perfect subgroup $K$ of $G$, which exists as the final nontrivial term of the derived series. Reduce perfect-completeness gap Label Cover with soundness below $b^{-2}$, where $b=\lfloor\log_2 |G|\rfloor$. At a vertex $v$ with label set $L_v$ include the full multiplication presentation of $K^{L_v}$. For an edge with projection $\pi:L_v\to L_w$ identify the symbol for $x\in K^{L_w}$ at $w$ with the symbol for $x\circ\pi$ at $v$. Also identify the diagonal copy of $K$ at every vertex with a common copy, by generator identifications. Powers have fixed order because alphabets are fixed, so the output is a polynomial ordinary presentation with no target constants. A perfect labeling gives coordinate projections, hence a map with nontrivial image $K$.

Any homomorphism to $G$ yields maps $f_v:K^{L_v}\to G$ whose coordinate subgroup images commute pairwise. If some $f_v$ is nontrivial, some coordinate image is nontrivial and therefore perfect and nonabelian. Choose two elements with noncommuting images in this coordinate. The diagonal image of the first acts on the image of the second by that same coordinate conjugation, because all other coordinates commute with it. Consequently the common diagonal is nontrivial and every vertex map is nontrivial. For arbitrary $K$ the conclusion from this conjugation argument is that the diagonal image contains an element outside $Z(G)$. For the perfect group used here a nontrivial diagonal image is itself perfect and therefore nonabelian. Let $S_v$ consist of coordinates with nonabelian images. Each new member strictly increases the product of the preceding nonabelian coordinate images because it commutes with that product and could lie inside it only if abelian. Hence $1\le |S_v|\le b$. The edge identities give $S_w\subseteq\pi(S_v)$ since products of mutually commuting abelian images are abelian. Choosing labels independently uniformly from these sets satisfies each edge with probability at least $b^{-2}$, contradicting soundness of a NO instance. Membership in NP follows by guessing generator images. [Gap Label Cover, Theorem 5.8](https://arxiv.org/abs/1811.00970)

## 3. Epimorphism testing for fixed dihedral and related targets

Let $G$ be fixed and nonabelian, and put $e=\exp(G/[G,G])$. If every element of $G$ with order dividing $e$ lies in $Z(G)$, deciding whether a finitely presented group maps onto $G$ is NP-complete. In particular it is NP-complete for $Q_8$, where $e=2$ and the elements of order dividing 2 are central. This gives a nilpotent-target case of the finite epimorphism classification asked for by Samperton and Weiß. [Scope of the open classification](https://arxiv.org/html/2602.02885v2#S1.SS6) · [Recent dihedral epimorphism results](https://arxiv.org/html/2610.39487v1)

Use the same Label Cover presentation as in §2 with $K=G$. A perfect labeling gives an epimorphism by coordinate projection. For a putative epimorphism, if every vertex map has abelian image, those maps factor through $(G/[G,G])^{L_v}$. Every image element then has order dividing $e$. The vertex images together generate the total image, so this contradicts the hypothesis. Thus some vertex has a nonabelian coordinate. The conjugation argument in §2 makes the common diagonal contain an element outside $Z(G)$. At each vertex this forces a coordinate with image outside the center. An abelian coordinate image has exponent dividing $e$ and would lie in the center by hypothesis, so each vertex has a nonabelian coordinate. The same bounded set selection and edge argument excludes a soundness case. Generator images and generation of the fixed target can be checked in polynomial time. This criterion applies to $Q_8$. The next section gives a direct result for the dihedral case.

### All fixed dihedral targets

For every fixed nonabelian dihedral group $D$, deciding whether a finitely presented group surjects onto $D$ is NP-complete. The nilpotent case answers Elder–Shen–Weiß Open Question 4.1 for $D_8$ and extends to all higher dihedral 2-groups. Elder–Shen–Weiß already proved the nonnilpotent cases. The abelian dihedral groups have a polynomial-time test by Smith normal form. [Elder–Shen–Weiß, Section 4](https://arxiv.org/html/2610.39487v1#S4)

Let $D=\langle r,s:r^{2^k}=s^2=1,\ srs=r^{-1}\rangle$ with $k\ge2$, so $|D|=2^{k+1}$. Write $\bar g=(a\bmod 2,b)$ for $g=r^as^b$. The two parity coordinates give $D/\langle r^2\rangle=\mathbb F_2^2$. Define $c(g,h)=[g,h]^{2^{k-2}}$ and $j=r^{2^{k-1}}$, the central involution. With $h=r^{a'}s^{b'}$, the commutator exponent is $(1-(-1)^{b'})a+((-1)^b-1)a'$. Hence
$$
c(g,h)=j^{\det(\bar g,\bar h)}.
$$
A list generates $D$ iff its parity labels span $\mathbb F_2^2$. For the forward implication use the quotient. For the reverse, the subgroup contains an odd rotation and a reflection, obtained by taking a product if its two independent labels are both reflections. The odd rotation generates all rotations.

Reduce Boolean circuit satisfiability with AND and NOT gates. Create two lists of group generators $X_i,Y_i$, with anchors $X_0,Y_0$ and one pair $X_i,Y_i$ for each input or gate wire indexed $i>0$. Use the following relators, writing each displayed equality as a word equal to the identity.
$$
\begin{aligned}
c(X_i,X_j)=c(Y_i,Y_j)=1,\qquad
&c(X_i,Y_j)=c(X_j,Y_i) &&\text{for all } i,j,\\
c(X_i,Y_i)&=c(X_i,Y_0)&&\text{for all } i,\\
c(X_i,Y_j)&=c(X_\ell,Y_0)&&\text{for an AND gate with output }\ell,\\
c(X_i,Y_0)c(X_\ell,Y_0)&=c(X_0,Y_0)&&\text{for a NOT gate with output }\ell .
\end{aligned}
$$
For the output wire $o$ require $c(X_o,Y_0)=c(X_0,Y_0)$. All relators use only powers of commutators and have polynomial total length.

In a surjective assignment, each list of labels lies on one line by the first two within-list conditions. The two lines must be distinct and nonzero to span the quotient. Write the labels as $\alpha_i u,\beta_i v$ using their respective nonzero generators. The cross matrix is $\alpha\beta^{\mathsf T}$. It is nonzero and symmetric, so $\beta=\alpha$. Choose an index with $\alpha_i=1$ and use the diagonal relation to conclude $\alpha_0=\beta_0=1$. The remaining relations make the $\alpha_i$ a satisfying Boolean assignment. Conversely, take a satisfying assignment with bit $1$ at index zero, choose lifts of any independent pair $u,v$, and raise the two lifts to the prescribed bits in their respective lists. The anchors already generate $D$, and every relator holds. Target assignments are NP certificates.

The same proof applies to $Q_8$, with $c=[-,-]$ and the parity quotient replaced by $Q_8/Z(Q_8)$. In both the dihedral and quaternion cases, if there are $s$ nonanchor wire pairs, the number of epimorphisms for this construction is $6\,|\Phi(D)|^{2(s+1)}$ times the number of satisfying Boolean input assignments, using $Q_8$ in place of $D$ and its Frattini subgroup $\Phi(Q_8)$ in the quaternion case. The factor counts six independent ordered quotient labels for the anchors and all independent lifts of each generator. The construction uses only relators depending on quotient labels. This is a direct scaled counting reduction. For the two order-eight targets, adding fourth powers and all triple commutators to the source presentation preserves the solutions and makes the source itself a finite group of nilpotency class at most two and exponent dividing four.

## 4. Detecting a noncentral image in the quaternion group

For a related decision question raised by Samperton–Weiß, deciding whether a finitely presented group has a homomorphism to $Q_8$ with image outside the center is NP-complete. In the quaternion construction add $X_i^2=[X_i,Y_0]$ and $Y_i^2=[X_0,Y_i]$ for every index, including zero. The satisfying assignments still lift by taking the powers of two independent quaternion generators. Under any map with abelian image, all the commutators are trivial, so the new relations force every generator to have square one. Then the image lies in the center, since the only elements of square one in $Q_8$ are central. Any noncentral image is therefore nonabelian, hence is all of $Q_8$. Apply the original soundness proof. [Samperton–Weiß, Section 1.3 and footnote 3](https://arxiv.org/html/2602.02885v2#S1.SS3)

## 5. A single fully symmetric tensor gives a complete orbit-closure problem

The orbit-closure intersection problem for the action of the complex orthogonal group on $\operatorname{Sym}^9(W)$, with dimension of $W$ allowed to vary, is TOCI-complete. This gives an affirmative answer to Lysikov–Walter Question I.14. The reduction is affine over the rationals and preserves and reflects orbit-closure intersection over the complex numbers. [Lysikov–Walter, Corollary I.3 and Question I.14](https://arxiv.org/html/2411.04639v2#S1.SS4)

We will use the following orbit-closure fact. Suppose a group $K$ acts linearly on data and marker spaces, and the orbit of a fixed marker $m$ is closed. Let $H=K_m$. Suppose near $m$, each $m'$ in its orbit has a continuous choice of $g(m')$ with $g(m')m=m'$ and $g(m)=1$. Then the fiber over $m$ of the closure of $K\cdot(x,m)$ equals $\overline{H\cdot x}\times\{m\}$. Indeed, if $(g_jx,g_jm)\to(y,m)$, replace $g_j$ by $g(g_jm)^{-1}g_j\in H$ without changing the limit of the data. The reverse inclusion follows directly from the stabilizer. Any common orbit-closure point has marker in the closed marker orbit and can be moved into this fiber. Euclidean and Zariski closures of these algebraic group orbits agree.

Start from two ordinary cubic tensors on $V$ for $\mathsf O(V)$, a TOCI-complete problem by Corollary I.3. Set $U=V_1\oplus V_2\oplus V_3$, an orthogonal sum of three copies of $V$. Embed each cubic into $\operatorname{Sym}^3(U)$ by symmetrizing with exactly one input in each copy. The component of degree $(1,1,1)$ is canonically the original tensor space. There are two quadratic markers in $\operatorname{Sym}^2(U)$, which we identify with symmetric operators using the form. Let $P$ have eigenvalues $0,1,2$ on the three copies respectively. Let $Q$ have identity blocks in the four positions $12,21,23,32$, with all other blocks zero. The stabilizer is the diagonal $\mathsf O(V)$, since preserving $P$ means preserving each copy and preserving $Q$ then identifies the actions on adjacent copies.

The orbit of $(P,Q)$ is closed. Its equations require $P$ to satisfy $P(P-1)(P-2)=0$ with specified traces of its three polynomial spectral projectors $P_i$. The off-diagonal operators $P_iQP_j$ vanish for forbidden blocks. For adjacent $i,j$, their two composites equal the corresponding spectral projectors. Since the operators are self-adjoint, each adjacent block defines an isometry between the corresponding nondegenerate eigenspaces. These equations define precisely the orbit. Choose an isometry on the first eigenspace and use the adjacent block isometries to transport it to the second and third. For a marker near the original one, choose the first isometry continuously by projecting the old first space onto the new one and correcting its Gram matrix by the inverse square root near the identity. The resulting full isometry tends to the identity by the same transport. The orbit-closure fact now shows completeness of the format with two symmetric cubic slots and two symmetric quadratic slots.

To compress all four slots, take $W=U\oplus\mathbb C e$ with an extra unit vector. Let $z$ be its coordinate and $q_W$ the standard invariant quadratic. Via the form we view symmetric tensors as homogeneous polynomials. The Fischer decomposition writes homogeneous polynomials of degree 9 as the direct sum of $q_W^{(9-k)/2}\mathcal H_k(W)$ for $k=1,3,5,7,9$, where $\mathcal H_k$ is the kernel of the Laplacian in degree $k$. These projections are rational and orthogonally equivariant. For clarity, the identity $\Delta(q_W^s h)=2s(2k+\dim W+2s-2)q_W^{s-1}h$ for harmonic $h$ of degree $k$ proves the decomposition by induction. In particular the harmonic projection in degree $k$ along $q_W$ times degree $k-2$ identifies $\mathcal H_k$ with the quotient by that multiple space.

Put the fixed vector $z$ in the degree-one harmonic summand. Place the four old slots $f_i$ of degrees $d_i\in\{2,3\}$ in the four remaining harmonic degrees $k_i\in\{3,5,7,9\}$, by taking the harmonic projection of $z^{k_i-d_i}f_i$. The output is the sum of those projections with their respective powers of $q_W$, and $q_W^4z$. Each slotwise map is $\mathsf O(U)$-equivariant and injective. The quadratic $q_W$ is coprime to $z$ and is monic of degree two as a polynomial in $z$, so it cannot divide $z^{k_i-d_i}f_i$ for any nonzero polynomial $f_i$ independent of $z$. Injectivity follows from the harmonic quotient description. The unit-vector orbit is closed, defined by norm one, and its stabilizer is $\mathsf O(U)$. A local section again follows by projecting a basis of the original orthogonal complement into the new orthogonal complement and correcting its Gram matrix near the identity, then adjoining the new unit vector. Apply the orbit-closure fact with the degree-one marker, using the equivariant direct-sum projections to regard the one output polynomial as split into marker and data. This gives the desired closure equivalence. All linear maps have polynomial bit complexity because the degree is fixed and the rational harmonic projection can be found by polynomial-size linear algebra. Membership in TOCI follows from the symmetric inclusion into the full ninth tensor power and the equality of the orthogonal and general-linear TOCI classes in Corollary I.3.

## 6. Counting maps from 3-manifolds with torsion-free first homology

Fix a finite nilpotent group $G$ of class at most two. On connected closed oriented triangulated 3-manifolds $M$ with torsion-free $H_1(M;\mathbb Z)$, counting homomorphisms $\pi_1(M)\to G$ is polynomial-time for abelian $G$ and #P-complete under polynomial-time Turing reductions for nonabelian $G$. This strengthens the input restriction in the class-two case of the general manifold hardness result of Galindo. Samperton–Weiß had posed the unrestricted $D_8$ case explicitly. [Samperton–Weiß, Section 1.6](https://arxiv.org/html/2602.02885v2#S1.SS6) · [Galindo](https://arxiv.org/html/2605.06984v2)

Let $A=Z(G)$ and $B=G/A$, finite abelian groups, and let $\kappa\colon B\times B\to A$ be the alternating biadditive commutator pairing. For a simple input graph $X$ with $n$ vertices and $m$ edges, give $H^1(M;\mathbb Z)$ the basis with a vector for each vertex and edge. Arrange that $H_1(M;\mathbb Z)=\mathbb Z^{n+m}$ and the integral triple cup form is
$$
T=\sum_{e=(i,j)} v_i^*\wedge v_j^*\wedge w_e^*,
$$
with a selected ordering of the endpoints of each edge. Sullivan's realization produces this topology. For an explicit polynomial-size implementation, take the closure of the trivial braid on $n+m$ strands and insert a Borromean pure string braid on the three strands $i,j,e$ for each edge. Move the selected strands next to each other by a permutation braid and undo that braid after the insertion. Each insertion has zero pairwise linking and contributes one signed triple coefficient on those three labels. A standard construction of the Borromean braid uses a commutator of two ordinary three-strand pure-braid generators. The sign is selectable by taking its inverse. The length-three invariants add for these algebraically split string links. The closure thus has zero pairwise linking and the required triple form for zero-framed surgery. Routing and insertion use polynomially many crossings. The zero surgery matrix gives free integral first homology. Lackenby–Yazdi's explicit polynomial diagram-to-triangulation construction applies to integral surgery with these size bounds. [Sullivan, integral realization and additivity](https://www.math.stonybrook.edu/~dennis/publications/PDF/DS-pub-0019.pdf) · [Borromean surgery description, Suciu, Section 15.1](https://ems.press/content/serial-article-files/37053) · [Lackenby–Yazdi, Theorem 1.8](https://doi.org/10.1112/plms.12500)

Every homomorphism to $B$ factors through $\mathbb Z^{n+m}$. Write $a_i\in B$ for its vertex labels and $b_e\in B$ for its edge labels. The obstruction to lifting to $G$ on $\mathbb Z^{n+m}$ is the extension class with coefficients in $A$. In $H^2(\mathbb Z^{n+m};A)$ it is determined by evaluating on the coordinate two-tori, where its value is $\kappa$ on the two labels. The class pulls back through the classifying map to $H^2(M;A)$. It vanishes there exactly when the map lifts, since the canonical map $H^2(\pi_1(M);A)\to H^2(M;A)$ is injective. One way to see the injection is to build $K(\pi_1(M),1)$ from $M$ by adding only cells of dimension at least three. Poincaré duality identifies a degree-two class with its evaluations against the chosen integral degree-one basis. The triple form makes these evaluations the edge equations $\kappa(a_i,a_j)=0$ and the vertex equations
$$
\sum_{e=(i,j)}\kappa(a_j,b_e)-\sum_{e=(j,i)}\kappa(a_j,b_e)=0\quad\text{at }i .
$$
Every liftable labeling has $|A|^{n+m}$ lifts, by the free transitive action of $\operatorname{Hom}(\pi_1(M),A)$.

For a fixed set of vertex labels passing the edge tests, expand each vertex delta as $|A|^{-1}\sum_{\chi_i\in\widehat A}\chi_i$ on the vertex equation. Summing independently over each $b_e$ gives $|B|$ when the two endpoint characters $\chi_i\circ\kappa(a_j,-)$ and $\chi_j\circ\kappa(a_i,-)$ coincide, and zero otherwise. Define a finite undirected looped graph $H_G$ on $B\times\widehat A$ by the edge conditions
$$
(a,\chi)\sim(b,\psi)\iff
\kappa(a,b)=0\quad\text{and}\quad
\chi\circ\kappa(b,-)=\psi\circ\kappa(a,-).
$$
Consequently the exact formula is
$$
\#\operatorname{Hom}(\pi_1(M),G)
=(|A||B|)^m\,\#\operatorname{Hom}_{\mathrm{graph}}(X,H_G).
$$
Every vertex has a loop. The state $(0,1)$ is universal, and if $G$ is nonabelian then a pair with nonzero commutator shows that the graph is incomplete. The Dyer–Greenhill dichotomy gives #P-hardness for this fixed connected reflexive noncomplete graph. Membership in #P uses the standard polynomial-size group presentation from a triangulation and guesses the fixed-size labels of its generators. For abelian $G$ the count is simply $|G|^{b_1(M)}$. [Dyer–Greenhill, graph homomorphism dichotomy](https://pages.cs.wisc.edu/~jyc/880/Dyer-Greenhill.pdf)

## 7. Symplectic bundle extension has its first hard dimension at $4m+4$

This closes gap G5 in the project audit. Fix $m\geq2$ and a dimension bound $D$. An input consists of a finite simplicial pair and a prescribed boundary classifying map to $BSp(m)$, represented in the project's effective Postnikov model. The problem asks whether the boundary map extends. For $D\leq4m+3$ it is in P. For $D\geq4m+4$ it is NP-complete. The upper bounds use the project's effective Postnikov algorithms. These are statements for fixed $m,D$.

Stabilization $BSp(m)\to BSp$ is $(4m+3)$-connected since the successive stabilization homotopy fibers are $S^{4s+3}$ for $s\ge m$. Thus the stages through $4m+2$ agree with those of the infinite loop space $BSp$, giving the existing polynomial-time extension algorithm. The rationalization of $BSp(m)$ is $\prod_{i=1}^m K(\mathbb Q,4i)$, so the project's rationally linear upper-bound theorem gives NP membership for every fixed dimension.

For hardness, choose a generator $\alpha\in\pi_4 BSp(1)$ and a stable quaternionic class $\beta\in\pi_{4m} BSp(m)$, whose top classes evaluate as follows. Write $q_i=(-1)^ic_{2i}$ for the symplectic classes, with sign conventions inessential here. Choose $\alpha$ with $q_1$ evaluation a unit. To obtain $\beta$, quaternionify a generator $\xi$ of reduced complex K-theory on $S^{4m}$. Its underlying complex class is $\xi+\bar\xi=2\xi$ because conjugation acts by $+1$ in this degree. Stabilization is an isomorphism on $\pi_{4m}$, so $\beta$ is represented in rank $m$. Complex Bott integrality gives $|\langle q_m,\beta\rangle|=2(2m-1)!$.

The exterior Whitney sum extends the pair of classifying maps $\alpha\vee\beta$ from the wedge to $S^4\times S^{4m}$ in rank $m+1$. Its $q_{m+1}$ number is $\pm2(2m-1)!$ by the Whitney sum formula. The two-sphere product has just one cell beyond the wedge. The difference between any two extensions on that cell is a spherical class, and its $q_{m+1}$ number is divisible by $(2m+1)!$ by the same integrality theorem. Since $0<2(2m-1)!<(2m+1)!$, the classifying map on the wedge cannot extend in rank $m$, where $q_{m+1}=0$.

The product cell attaches by the Whitehead product. Hence $[\alpha,\beta]\in\pi_{4m+3} BSp(m)$ is nonzero. This homotopy group is finite since the target is of finite type and has zero rational homotopy in degree $4m+3$. The project's finite-image Whitehead-product criterion now gives NP-hardness at $D=4m+4$. The same inputs are available at every larger cutoff.

Bott's Theorem 2 already gives the symplectic Samelson product directly. For generators in degrees $3$ and $4m-1$ its order is $k_{m+1}/(k_1 k_m)>1$, where $k_s=(2s-1)!$ for odd $s$ and $2(2s-1)!$ for even $s$. The closure is the complexity deduction from this topological input. [Bott, A Note on the Samelson Product in the Classical Groups](https://doi.org/10.5169/seals-26635)

## 8. Counting maps to the 5-sphere is hard at the last polynomial-time decision dimension

This settles the $S^5,D=9$ test case of O4 in the project's counting notes. Existence of a relative extension into $S^5$ from a simplicial pair of dimension at most 9 is polynomial-time by the fixed-connectivity extension algorithm. Counting the full relative homotopy classes is $\#\mathrm P$-hard under polynomial-time Turing reductions, already on simply connected inputs with boundary a single pinned point and finite answers. [Čadek, Krčál, Matoušek, Sergeraert, Vokřínek and Wagner](https://arxiv.org/abs/1211.3093)

Set $E=J(S^5)\simeq\Omega S^6$, the James reduced product, and $Z=J(S^{10})\simeq\Omega S^{11}$. The second James–Hopf map $h:E\to Z$ sends a word to the word of pairwise smash products. It sends the length-one stage $S^5$ to the basepoint and restricts on the length-two stage to the quotient onto $S^{10}$. The pair $(E,S^5)$ is 9-connected with first relative homology $\mathbb Z$ in degree 10. Relative Hurewicz shows $\pi_{10}(E,S^5)\to\pi_{10}Z$ is an isomorphism since it sends the sole degree-10 cell to a generator. Compare the exact homotopy sequences of this pair and the homotopy fiber of $h$. The map $S^5\to\operatorname{hofib}(h)$ is an isomorphism on $\pi_i$ through $i=9$. Thus the two have the same based homotopy classes out of a 9-dimensional complex. [James, Reduced Product Spaces](https://doi.org/10.2307/2007107) · [James–Hopf maps](https://arxiv.org/abs/math/9510209)

Let $z$ generate $H^{10}(Z;\mathbb Z)$, and write $u=h^*z$ and $x\in H^5(E;\mathbb Z)$ for the bottom generator. The James product $\mu$ satisfies
$$
\mu^*u=u_1+u_2+x_1\smile x_2.
$$
In the indicated degree these are the only Künneth summands. The coefficients on the factors are 1 by the unit and the cross coefficient is 1 because the Pontryagin product of two bottom generators is the length-two generator, with the orientation used in defining $z$.

Take a bipartite graph with $n$ left vertices, $m$ right vertices and $r$ edges. For each left vertex use a Moore space $M_i=M(\mathbb Z/2,4)=S^4\cup_2e^5$. For each right vertex use a sphere $S_j=S^4$. Start with their wedge $W$, then glue $M_i\times S_j$ along $M_i\vee S_j$ for each edge. Call the result $X$. It has dimension at most 9 and a triangulation of polynomial size, using fixed simplicial models for the Moore and product pairs and gluing along their axis subcomplexes. Its suspension splits up to based homotopy as
$$
\Sigma X\simeq \Sigma W\vee\bigvee_{ij\text{ an edge}}\Sigma(M_i\wedge S_j).
$$
For example, use the suspension pinch maps, the projections $X\to M_i$, $X\to S_j$ and the quotient to $X/W$. The resulting map to the displayed wedge is a homology isomorphism by the product splitting on each attached pair and is a homotopy equivalence by simple connectivity. The cellular cochains, or the same splitting and restriction to edge products, give $H^5(X;\mathbb Z)=(\mathbb Z/2)^n$, $H^4(X;\mathbb Z)=\mathbb Z^m$, and $H^9(X;\mathbb Z)=(\mathbb Z/2)^r$. The product of a degree-5 class $a$ and degree-4 class $t$ has coordinate $a_i t_j\bmod 2$ on edge $ij$.

By adjunction and the splitting, $[X,E]_*$ is a product of the classes from $W$ and the edge smash factors $M(\mathbb Z/2,8)$. The classes from $W$ are exactly $a\in(\mathbb Z/2)^n$, because $E$ is 4-connected with $\pi_5 E=\mathbb Z$. The edge factor has two classes by the cofiber sequence for multiplication by 2 on $S^8$, since $\pi_8 E=\mathbb Z/24$ and $\pi_9 E=0$. The latter are the third and fourth stable stems in this range. Thus there are $2^r$ stabilized classes over each $a$.

Every map $f:X\to E$ has $hf$ nullhomotopic since $Z$ is 9-connected. Lifts to the homotopy fiber over the component of $f$ are parameterized by the set of nullhomotopies of $hf$, modulo the action of loops of $f$ in $\operatorname{Map}_*(X,E)$. The parameter set before this quotient is an affine copy of $H^9(X;\mathbb Z)$, because $Z$ agrees with $K(\mathbb Z,10)$ through dimension 10. Translation by $f$ in the group-like loop space of maps identifies every loop up to homotopy with $f\cdot g_\theta$ for a loop at the zero map. The latter is a map $g\colon\Sigma X\to E$. Its pullback of $u$ vanishes on $\Sigma W$ by dimension. On every remaining summand $M(\mathbb Z/2,9)$ it factors up to homotopy through the top $S^{10}$ because $\pi_9 E=0$. The image of $\pi_{10}E\to\pi_{10}Z$ is $2\mathbb Z$, by the homotopy sequence and $\pi_9 S^5=\mathbb Z/2$. These even values also vanish in $H^{10}(M(\mathbb Z/2,9);\mathbb Z)$. Thus $g^*u=0$. The class $g^*x$ corresponds to $t\in H^4(X;\mathbb Z)$, and every $t$ is attained by the summands $\Sigma S_j$. The product formula for $\mu^*u$ now says that the loop obstruction is exactly $a\smile t$ in $H^9(X;\mathbb Z)$. Its sign has no effect because this group has exponent 2.

For each $a$ let $T_a:(\mathbb Z/2)^m\to(\mathbb Z/2)^r$ be $t\mapsto(a_it_j)_{ij}$. The fiber over each of the $2^r$ stabilized classes of type $a$ has $2^{r-\operatorname{rank}T_a}$ classes. Therefore
$$
2^m\# [X,S^5]_* = 2^{2r}\#\{(a,t):a_it_j=0\text{ on every edge}\}.
$$
The count on the right is precisely the number of independent sets in the graph, by interpreting each bit as vertex membership. This identity yields exact recovery with one oracle query and ordinary integer arithmetic. Exact bipartite independent-set counting is $\#\mathrm P$-complete under polynomial-time Turing reductions. This proves hardness for the sphere count. The reduction gives no matching upper bound for arbitrary sphere inputs. [Provan and Ball](https://doi.org/10.1137/0212053)

## 9. Property (T) for graph incidence groups

**Theorem.** The graph incidence group $\Gamma(G)$ and every colored group $\Gamma(G,b)$ have Kazhdan's property (T) exactly when $G$ has neither $C_2\sqcup C_2$ nor $K_{3,6}$ as an ordinary graph minor. Here $C_2$ consists of two parallel edges joining two vertices. Equivalently, property (T) and finiteness coincide for these groups. This answers Problem 6.2 of Paddock, Russo, Silverthorne and Slofstra. [Original problem and finiteness theorem](https://arxiv.org/html/2205.04645)

### The remaining minor

The quotient $\Gamma(G,b)\longrightarrow\Gamma(G)$ has central kernel of order at most two, generated by the class of $J$. Property (T) is equivalent across a finite-kernel quotient. The uncolored graph-minor map is a surjection on incidence groups by Lemma 3.4 of the paper. Theorem 1.4 gives finiteness, hence property (T), whenever the two minors are absent. The first minor has group $C_2*C_2$, an infinite amenable group, so it lacks property (T). For the other minor, Proposition 5.24 gives a surjection $\Gamma(K_{3,6})\to H_{3,3}$. Its target is infinite by Lemma 5.23. We prove that $H_{3,3}$ has polynomial word growth. It is then another infinite amenable quotient, which supplies the remaining obstruction. [Graph-minor maps and the group $H_{3,3}$](https://arxiv.org/html/2205.04645)

### From normal forms to word growth

Use the complete rewriting system for $H_{3,3}$ from Figure 10 and Lemma 5.22 of the same paper. Denote $y_i$ by the digit $i$. First eliminate $1,5,9$ via the displayed substitutions, which at most double length. The letters $3$ and $8$ are involutions. The relevant rewrites are equivalent to the following conjugation identities.

| $x$ | $3x3$ | $8x8$ |
|---|---|---|
| $2$ | $2$ | $2$ |
| $4$ | $242$ | $76764$ |
| $6$ | $6$ | $767$ |
| $7$ | $272$ | $7$ |
| $8$ | $87272$ | |

Move all copies of $3$ to the left. Each original remaining letter is conjugated by either $3$ or the identity, by parity of the copies of $3$ to its right. Do the same for $8$ in the resulting suffix. This produces an equal word $3^\epsilon8^\eta w$ with $w$ over $2,4,6,7$ and $|w|\le50n$ for an original word of length $n$. All generators are involutions, so this applies to the ordinary symmetric word metric.

Normalize $w$ using the restricted rewriting system. All its right sides use the same alphabet, and in each restricted rule the number of copies of $7$ does not increase. This follows directly by counting the copies on both sides of the rules in Figure 10. In a normal word over this alphabet, a maximal consecutive substring without $7$ has length at most six. Indeed the only permitted successive pairs over $2,4,6$, after testing the two-letter forbidden words, are $24,26,42,64$. A $6$ can only end the substring or occur as part of its last pair $64$, since $642$ is forbidden. Before that final part the substring alternates $2,4$, and $4242$ is also forbidden. Thus a word of length at most $n$ represents a product of one of four prefixes and a normal suffix of length at most $350n+6$. The bound on word length is needed because the published rewrites can increase length. [Complete rewriting system, Figure 10](https://arxiv.org/html/2205.04645)

### Finite certificate for the suffix count

The restricted forbidden words are the following left sides from Figure 10.

```text
44 77 22 66 47 46 642 62
6767 2727 4242
274267 267267 2767267 2427267 2427674267
242674267 426727267 2427427 2742767 2672767
2426727 267427 276727
426724267 242767427 42726727 427427267
4267426727 42724267 4267242767 427242767
```

Use the empty word and all proper prefixes of the forbidden words as states. On appending a letter, disallow the transition if a forbidden word is now a suffix, and otherwise retain the longest suffix that is a state. Starting from the empty state, this records precisely the words containing no forbidden substring. There are 78 states and each nontrivial strongly connected component is one of the following directed cycles, read left to right and back to the first state.

```text
24 242 2427 24276 242767 27672
24272 42724 427242 4272427
26 267 2672 26727 272
2674 26742 426 4267 42672 426727 274 2742 27427 4272 42726 427267
276 2767 4 42 427
42674 426742 4267426 42674267
4274 42742 427427
```

The table below gives a certificate for completeness. Every transition either decreases the listed rank strictly or runs along one of the displayed cycles. The empty suffix is printed as $\epsilon$. Ties between different components do not give transitions at equal rank.

```text
20 epsilon
19 7
18 6
17 67
16 2
15 27
14 26 267 2672 26727 272 276 2767 4 42 427
13 2674 26742 274 2742 27427 426 4267 42672 426727 4272 42726 427267
12 4267272 4272672
11 24 242 2427 24276 242767 27672
10 2426
9 24267 42674 426742 4267426 42674267
8 242672 426742672
7 426724
6 4267242 4274 42742 427427
5 42672427 4274272
4 24272 42724 427242 4272427
3 242674 24274 2427674
2 2426742 242742 24276742
1 24267426 242726 242767426 26726 267276 27426 274276 276726 42672426 426724276 42672726 4272426 42724276 42742726 676
0 424 64
```

For a direct verification of the table, form the transition by concatenating one of $2,4,6,7$ to each listed state. Discard suffixes ending in a forbidden word, and take the longest suffix in the rank table for each other transition. The equal-rank edges are exactly the cyclic successors listed above. This finite check uses the left sides only.

Every path consists of at most 78 states outside of full circuits around the seven cycles, after deleting repeated full turns. A path has a bounded number of choices for its route and exits. Each cycle contributes at most $n+1$ choices for its number of turns in a path of length at most $n$. Hence the suffix count is $O((n+1)^7)$, sufficient for polynomial growth. For a sharper bound the longest path in the condensed graph meets four cycles, but this refinement is unnecessary. Combining the growth bound with infinitude, the group is amenable and lacks property (T). Passing back along the quotient completes the forbidden-minor classification.

This is an informal proof using the published complete rewriting system. Searches for a prior resolution of the exact Problem 6.2 found the original paper and copies of it, without establishing publication priority.

## 10. The sharp nilpotency threshold for fixed-group linear systems

For every fixed modulus $d\ge2$ with least prime factor $p$, all finite nilpotent response groups of class less than $p$ give classical linear solvability, while some fixed group of class exactly $p$ gives NP-completeness. This closes the sharpness question for the project’s earlier Lazard bound. [Existing below-threshold theorem](../NilpotentLinearSystemGames/README.md) · [Odd-prime witness](https://arxiv.org/html/2609.20746v1)

The project lower-class theorem classicalizes every group solution via the Lazard correspondence, and powers of the marked central element lift every classical solution. At $p=2$ take the real two-qubit Pauli group with its sign element. The magic square gives a classicality gap. At odd $p$ use the group in the magic-rectangles paper, the semidirect product of the additive functions represented by bivariate polynomials of total degree at most $p-1$ with translations of $\mathbb F_p^2$. Commutation with a translation lowers degree. Repeatedly commuting the monomial $x^{p-1}$ with unit translation in $x$ gives a nonzero $(p-1)$-st difference, so the class is exactly $p$. Theorem 5.2 of that paper gives $[J]=0$ for the marked element in the commuting-product abelianization at modulus $p$.

To pass to $d$, adjoin a central $C_d$ generated by $j$ and identify $j^{d/p}$ with $J$ by the central product. Both original groups inject and the nilpotency class is unchanged. The relation $(d/p)[j]=[J]=0$ persists in the commuting-product abelianization at modulus $d$, since the original $p$-torsion appears there as well. The cyclic factor modulo the subgroup of order $p$ detects exact order $d/p$ for the marked class. The Complexity Lens dichotomy gives NP-completeness at this target. The potential collision of P and NP-completeness has the usual P versus NP qualification.

## 11. Counting linear-system solutions inside a fixed finite group

For a fixed marked finite group and modulus $d$, counting individual solutions is in FP exactly on the structural branch where the elements of order dividing $d$ commute pairwise, and is #P-complete under polynomial-time Turing reductions on the other branch. This answers the counting analogue of the project's fixed-target decision problem.

When the elements commute pairwise, they form a fixed abelian subgroup and Smith normal form counts the compatible tuples. In the other case form the reflexive graph whose vertices are the elements of order dividing $d$ and whose edges express commutation. It is connected via the identity and noncomplete. From a graph introduce one variable per vertex and, per edge $uv$, a fresh $z_{uv}$ with the three-variable row $x_u+x_v-z_{uv}=0$. The row requires $x_u,x_v$ to commute and determines $z_{uv}$ uniquely as their product. The product still has order dividing $d$. Thus this reduction preserves the count and the Dyer–Greenhill dichotomy gives hardness. Fixed-group assignments give #P membership. For an explicit separation of the two structural criteria take the dihedral group of order 8 with $d=2$ and mark the central involution. Its reduced quadratic space has Witt index 1, giving polynomial-time decision by the project’s binary test. Two reflections can fail to commute, giving #P-complete counting. [Graph homomorphism counting](https://pages.cs.wisc.edu/~jyc/880/Dyer-Greenhill.pdf)

## 12. Exact transfer to cubic graph incidence games

Fix $d\ge2$, a group $G$, and a central element $j$ of order $d$. Write $D=\{g\in G:g^d=1\}$. Define $U_d(G)$ as the abelian group with generators $[g]$ for $g\in D$ and relations $[1]=0$ and $[g]+[h]=[gh]$ for every commuting pair in $D$. This is the first homology of the $d$-torsion commuting nerve. A graph incidence system assigns an element $X_e\in D$ to each directed edge. At each vertex the incident labels commute pairwise, and the product of incoming labels times the inverses of outgoing labels equals $j^{b_v}$.

**Theorem.** There exists such a solution with total vertex weight $b\in\mathbb Z/d$ on a finite connected graph if and only if $b[j]=0$ in $U_d(G)$. When this holds, the graph can be chosen simple and cubic, with arbitrarily large girth. The same fixed target $G$ is used throughout. In particular, the attainable weights are exactly the multiples of the order of $[j]$ modulo $d$. [Commuting nerve presentation](https://arxiv.org/html/2305.07974)

### Recovering a graph from the relations

For necessity, replace every group element by its class in $U_d(G)$. Each vertex equation becomes a signed sum, using commuting additivity and $[g^{-1}]=-[g]$. On summing over vertices every edge class cancels, leaving $b[j]=0$.

For sufficiency take $0\le b<d$. If $b=0$, a graph with all labels and weights trivial suffices. Otherwise use the presentation to express $-b[j]$ in the free abelian group on the symbols $[g]$ as a finite integer combination of the defining relators $[g]+[h]-[gh]$ and $[1]$. Introduce one root vertex carrying $b$ positive half-edges labeled $j$, with prescribed weight $b$. For each summand of the expression introduce a weight-zero vertex and one signed half-edge for each term in the relator or its negative. The three labels $g,h,gh$ commute, with signed product the identity. The identity relator is immediate. For each group label, the positive and negative half-edges occur equally often. Pair them to make edges, directed towards the positive endpoint, preserving that label. Any same-vertex pair can be discarded because it is a pair of mutually inverse contributions within one commuting product. This yields a loopless directed multigraph. The connected component containing the root inherits a solution and has total weight $b$, since all other weights are zero.

### Degree and girth

At a vertex of degree greater than three, replace its signed product equation by a chain of ternary product equations. Use $X^{\pm1}$ for each signed incident value, and assign the new internal edges consecutive partial products with signs chosen to cancel at their two endpoints. All old incident values commute, so the internal products also commute where required. Every internal edge label is killed by $d$, since it is a product of commuting $d$-torsion elements. Put the old weight on the final new vertex, and zero on the others. This amounts to replacing the vertex by a tree, giving a connected graph of maximum degree three. At each remaining missing incidence, take a fresh copy of the graph obtained by subdividing one edge of $K_4$ once, and attach its unique degree-two vertex by a bridge to the deficient vertex. Give every new edge the identity value and every new vertex weight zero. The resulting connected multigraph is cubic.

Choose a prime $\ell$ not dividing $d$. A finite connected graph has a finitely generated free fundamental group. For any girth threshold $L$, choose one based conjugate of every closed nonbacktracking walk of length at most $L$, over all base vertices. Each nontrivial such walk gives a nonidentity element of the free group. Free groups are residually finite $\ell$-groups. Choose finite $\ell$-group quotients separating these finitely many elements and combine them in a finite product. The kernel defines a finite connected regular cover of degree $t$ an $\ell$-power, with none of those walks lifting to a closed walk. Thus the cover has girth greater than $L$. Taking $L\ge2$ also excludes parallel edges and loops. [Residual finiteness at a prime, Gruenberg](https://doi.org/10.1112/plms/s3-7.1.29)

Since $t$ is relatively prime to $d$, choose $a$ with $ta\equiv1\pmod d$. Before lifting the assignment to the cover, replace each label $X_e$ by $X_e^a$ and each weight by $ab_v$. This respects every row, by its commutation constraints. The cover, with the induced labels and weights, has total weight $tab=b$ in $\mathbb Z/d$.

### Consequence for exact matrix dimension

For $G=U(h)$ and $j=\exp(2\pi i/d)I$, a classicality gap for *any* linear system implies $[j]$ has order less than $d$. Indeed if its order were $d$, a homomorphism from its cyclic subgroup to $\mathbb Q/\mathbb Z$ taking $[j]$ to $1/d$ would extend to $U_d(G)$ by divisibility. The whole image lies in the $d$-torsion, so it would give a commuting-product valuation into $\mathbb Z/d$ sending $j$ to 1, yielding a classical solution to every group-solvable input. Conversely if the order is less than $d$, use that order as a nonzero total weight in the graph theorem. The graph has no classical solution because the sum of classical signed incidence equations has zero left side. This gives a finite-dimensional witness in the *same* exact dimension as the original operator solution.

Consequently for every $h\ge3$ and $\gcd(d,h)>1$, and every girth bound, there is a connected simple cubic graph whose incidence system has an exact $h$-dimensional operator solution but no classical solution. These are precisely the parameter pairs allowing such witnesses, by Frembs's Theorem 6. Slofstra and Zhang's Example 1.5 gives a broad high-girth class with commuting-operator solutions and explicitly leaves open whether their examples have finite-dimensional solutions. This construction proves the existence of finite-dimensional examples within their high-girth class for every permitted dimension and modulus. It does not prove that an arbitrary graph satisfying their girth condition has a finite-dimensional solution. Their broader original existence question for nonbinary linear systems has a published solution. The exact attainable-weight criterion and cubic high-girth construction above are informal deductions. [Slofstra and Zhang, Example 1.5 and Problem 2.9](https://arxiv.org/html/2412.10305) · [Frembs, Theorem 6](https://arxiv.org/html/2609.16490v2) · [van Dobben de Bruyn, van Dobben de Bruyn and Zeman](https://arxiv.org/abs/2609.20746)

## Exact relative counting for finite homotopy groups belongs to $\#\mathrm P$

This is the finite-homotopy-group case of O3. Fix the dimension $D$ and a simply connected target with finite homotopy groups through degree $D$. In the explicit finite-stage simplicial model, counting homotopy classes of extensions relative to a prescribed boundary is in $\#\mathrm P$. The flat count has the same upper bound under finiteness through degree $D-1$. The fixed-target condition allows the cochain Postnikov models and their needed simplicial levels to be chosen once. This result addresses the upper bound for that case of O3.

Use the Postnikov stages $P_n$. Fix one representative $f:X\to P_{n-1}$ of a surviving lower class. Restrict throughout to the prescribed boundary at each stage. First solve the next lifting equation by Smith normal form. Given one lift, the homotopy classes of lifts *over that specific lower map* are an affine copy of $H^n(X,A;\pi_n)$, since differences are relative cocycles modulo coboundaries. To count homotopy classes where the lower map may also move, quotient the affine copy by the image of
$$
\pi_1(\operatorname{Map}_A(X,P_{n-1}),f)\longrightarrow H^n(X,A;\pi_n)
$$
under postcomposition with the $k$-invariant. This is the mapping-space homotopy-fiber action. Evaluating a loop with the fixed endpoint and boundary data makes the difference class explicit, by subtracting the constant loop at $f$.

To compute the image, use the generator construction in Filakovský–Vokřínek, Theorem C.2 and Sections 5–7. For the fibrewise problem, the lower space is the base and the target is its product with $P_{n-1}$, projected to the base, with diagonal zero section. The source map to the base is $f$. The relative suspended maps in that theorem are precisely the required loops. One can take the base to be a sufficiently high fixed finite skeleton of $P_{n-1}$. The product fibration over this finite base has the explicit Moore–Postnikov tower with second factor $P_i$, and Theorem C.2's generator algorithm runs directly on that tower. The finite levels needed for maps, loops, and their homotopies have polynomial-size cochain representatives. Alternatively, the product of the base with the same finite skeleton is a finite source for constructing this tower through the required degree. A finite skeleton of dimension at least $D+2$ retains all these mapping-space fundamental groups. Evaluating the $k$-invariant on the computed loop generators gives generators of its image. Smith normal form over the fixed finite abelian coefficients gives the quotient in invariant-factor coordinates and canonical representatives.

Guess one quotient coordinate tuple per stage. Each tuple can be encoded in a fixed-width block per invariant factor, rejecting out-of-range or duplicate encodings. Choose a representative of the new class deterministically from this tuple and the earlier choices. Obstructions kill the branch. Each surviving class at level $n$ projects to exactly one lower class and has exactly one tuple over its chosen representative. Consequently the accepting branches at the final stage are in bijection with relative homotopy classes. There are a fixed number of stages, and the coordinate and representative computations take polynomial time throughout. Empty extension sets yield zero accepting branches. Dimensional truncation identifies the final-stage count with the target count. [Filakovský and Vokřínek, Are two given maps homotopic?](https://arxiv.org/abs/1312.2337)
