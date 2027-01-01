# Few witnesses from the identity component in arbitrary dimensions

These are informal proofs. The argument uses earlier research lemmas on tensor sections and canonical finite Lie group frames, identified below. Its conclusion depends on those lemmas. There is no hypothesis about a complexity class, recognition of a maximum, or the existence of an isomorphism oracle.

## 1. The bound

Use explicit finite fields $k=\mathbb F_q$ of characteristic $p$, with algebraic closure $\Omega$ and $q$-power Frobenius $F$. Work with dense three-tensors on named spaces, using independent changes of basis. We can also use the dense tensor systems of [the section calculation](../FiniteFieldTensorEPAudit/circuits.md), with shared spaces and dual slots, and prescribe products of signed powers of determinants with nonzero targets. The homogeneous source conditions use target one. Let $n\ge1$ be the total dimension and $N$ the input length, charging all dimensions. The changes of basis act faithfully on the direct sum $V$ of the named spaces.

Take the geometric reduction $G$ of the **ordinary** source stabilizer, ignoring determinants, and put $C=G^\circ$. For the list of determinant characters $\theta$, put
$$
 H=(G\cap\ker\theta)_{\rm red},\qquad D=H^\circ,\qquad
 b_F=|(H/D)^F|.
$$
For ordinary isomorphism take $\theta=1$. For special-linear isomorphism take each of the three determinants. All group arguments below concern geometric points or the indicated finite point groups.

**Theorem.** Suppose on positives the ordinary stabilizers are smooth. More generally it suffices to have a uniquely verified value of $d=\dim C$ on each side on positives. There is a polynomial-time verifier with no accepting words on negative inputs and between one and $b_F$ accepting words on positives. In particular any polynomial bound on $b_F$ gives promise FewP, and $b_F=1$ gives promise UP.

There is no size restriction on a tensor mode or the field, no complete reducibility assumption and no requirement concerning the Frobenius cycles of a maximal torus. The number of **geometric** components may be much larger than $b_F$. Even $b_F$ can be replaced by the index in Section 7. For smooth stabilizers $d$ is given by the tangent equations at the identity. A separate sufficient condition for the dimension input is the polynomial local nilpotence bound of [the maximal torus theorem](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Tori.md).

The goal is to select flags associated to a rational Borel of $C$, with a unique transcript in the given coordinates. An isomorphism can then be adjusted to respect the flags. We choose the Borel by a Sylow subgroup in a large extension and descend that **subgroup**, avoiding any enumeration of geometric chambers. The first flags, used to find this Sylow subgroup, are forced by linear spans of Lang maps.

### Dependencies and encoding

The following specific prior results are used as inputs. In particular the frame selectors are substantial prerequisites of this proof.

* Use [the arithmetic and graded section lemmas](../FiniteFieldTensorEPAudit/circuits.md) with fixed field conventions. On graded spaces of given flags they test lifting of a specified invertible graded map and supply a fixed lift on success. They give generators and order of the strict kernel. For a commutative reduced unital algebra $A$ of graded endomorphisms and a fixed graded isomorphism $g$, they count the graded maps of $gA^\times$ admitting lifts, also with determinant targets. For differing choices of adapted bases $S,T$ the determinant constant is evaluated on $TgS^{-1}$. Only lifts with a **specified** graded map are needed as matrices. Counts on an entire coset need no selection of a generator of a large multiplicative group.
* Use the [Lie model and coordinate tests](../FiniteFieldTensorEPAudit/algebra.md), [model conventions](../UnambiguousTensorComparison/matrix.md), [classical frame selector](../UnambiguousTensorComparison/algebra.md) and [bounded-rank selector and Lang procedure](../UnambiguousTensorComparison/lang.md).

Here is exactly the frame use. For a commuting product of quasisimple groups of Lie type in characteristic $p$ acting semisimply on the specified grades, we use sorted canonical frames, each giving a surjection from a standard finite simply connected model to its given matrix image. The simple quotients here are large, outside the bounded exceptional isomorphisms. They are ordinary finite-field forms, including diagram twists. We use only models with field parameter $Q^j$, $1\le j\le n$, where $Q$ is specified below. We can check these frames, require commuting images and semisimplicity, read the simple orders and evaluate words and positive group coordinates. For a fixed embedded factor there is one retained model and frame. As in the cited model convention use a single representative for the standard coincidences, including types B and C in characteristic two. For a fixed product the factors are intrinsic. Indeed modulo its center they are the individual minimal normal subgroups, and the derived groups of their inverse images recover the factors. Use the earlier polynomial list of outer representatives and unique affirmative coordinates for inner identifications in the simple quotient. These are uses of the individual frame lemmas, without guessing an entire finite stabilizer certificate.

Use fixed primary arithmetic, echelon bases, factor orderings, and padding throughout. All dimensions, list lengths and transcript lengths are polynomially capped, rejecting malformed data. In statements about systems over extensions use polynomial tower degrees and compatible field presentations as in the cited arithmetic lemma. The constructions in Sections 2–6 are performed separately for the ordinary stabilizer on each side. Only the last comparison needs the determinant targets.

## 2. Geometric size bounds

Write $U=R_u(C)$, $R=C/U$, $T=Z(R)^\circ_{\rm red}$ and $C_1$ for the preimage of $R_{\rm der}$. This last group is connected and normal, with $C/C_1$ a torus. Put $u=\dim U$, $t=\dim T$, $v=\dim R_{\rm der}$, so $d=u+t+v$. None of these groups other than their specified finite images needs to be input.

Write ordinary equations including inverse matrices, in $s$ equations of degrees at most $a\ge2$. Use $\Delta=a^s$. The sum of degrees of the geometric components is at most $\Delta$, with the same bound for further affine linear cuts of the group or one of its components. A set so obtained of dimension at most $j$ has at most $\Delta Q^j$ points over $\mathbb F_Q$, also for cuts not defined over that field. See [Lachaud and Rolland, Theorems 1.1 and 2.1](https://arxiv.org/pdf/1405.3027#page=3). In particular if a linear subgroup condition misses some point of $C$, it contains no full component of $G$ and retains at most $\Delta Q^{d-1}$ points. For negative dimension the relevant set is empty.

Use the structure of connected groups, rational Borel conjugacy and Lang's theorem as in [Milne, Algebraic Groups, Chapters 14–21](https://www.jmilne.org/math/Books/iAG2017.pdf). For sufficiently large $Q=q^m$ we use the following estimates. A connected reductive group of rank at most $n$ and dimension $l$ has between $Q^l/2$ and $2Q^l$ rational points. Indeed for $Q\ge 8(n+1)$ the torus contribution relative to the corresponding power of $Q$ lies between $(1-1/Q)^n$ and $(1+1/Q)^n$ by the order determinant on the character lattice. In the rational Bruhat decomposition use a rational Borel and a rational maximal torus therein. The longest Weyl element is fixed, and at distance $i$ from its length there are at most $n^i$ elements, by multiplication by that element and counting words. The normalized flag contribution lies between $1$ and $(1-n/Q)^{-1}$. A connected unipotent group over the finite field contributes exactly the corresponding power. The rank bound here follows from the faithful action of a maximal torus of $C$ on $V$.

Let $K_*$ be the image in $R(\mathbb F_Q)$ of the rational points of the simply connected cover of $R_{\rm der}$. This is a normal product of commuting quasisimple groups. In the cover the factors over the finite field arise by grouping Frobenius orbits of the geometric simple factors. Each finite factor is a simply connected group with parameter $Q^j$, for orbit length $j$, with a possible diagram twist. This follows by choosing a rational Borel pair and pinning up to conjugation by the adjoint torus, or by the usual finite-field classification. See [Steinberg's lectures](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf) for the finite groups and their root subgroups. All fields are taken above the small exceptions. Conjugation by $R(\mathbb F_Q)$ acts through the adjoint group. The quotient $R(\mathbb F_Q)/K_*$ is abelian. Indeed a commutator of two geometric lifts to the cover times the central torus is fixed by Frobenius when both elements downstairs are rational, since their lift errors are central. It belongs to the semisimple factor.

Put $Z_0=4^n$, $D_0=8Z_0$. The product of center orders of the simply connected finite factors is at most $Z_0$ by the Cartan determinants of the absolute simple factors, each bounded by $4^{\rm rank}$. The finite centers are the rational points of the geometric centers for these large fields. Thus
$$
      |K_*/Z(K_*)|\ \ge\ Q^v/(2Z_0),\qquad
      |K_*|\le 2 Q^v.
$$
A central quotient of a perfect central cover does not change its simple quotient here. Also $|T(\mathbb F_Q)|\ge Q^t/2$.

Two technical choices will be useful.

1. Every nontrivial permutation action of one of these quasisimple factors has degree at least $(Q-1)/2$. The highest root is diagram-invariant. Its fixed root group in the finite form has order $R_0=Q^j$, since on its parameter Frobenius acts by a nonzero constant times the $R_0$-power map. The fixed coroot torus acts by the squares of $\mathbb F_{R_0}^\times$. A nontrivial action has central kernel and is nontrivial on this root group. In the complex permutation representation a nontrivial additive character therefore occurs. Its torus orbit has at least $(R_0-1)/2$ members, since no scalar other than one preserves such a character. This proves the assertion.
2. Take prime degrees $m$ larger than $6n\log_2 q+10$ and coprime to $|\mathrm{GL}_n(q)|$, with
$$
        Q=q^m > 100 D_0^2\Delta^3 5^{2n^2} q^{n^2}(n+1).
$$
Increase the lower cutoff by absolute constants if needed for the finite models. All requirements have polynomial bit or degree cost. Let $P=G/C$ and $L=(1+\lceil\log_2\Delta\rceil)^2$. At most $L$ primes divide the order of $F$ acting on $P$, since $|P|\le\Delta$ and $|\operatorname{Aut}(P)|\le |P|^{\lceil\log_2|P|\rceil}$ by successive subgroup enlargement. Take the first $2L+1$ eligible primes. They have polynomial size by the prime number theorem, since the ambient group order excludes only polynomially many primes. For a strict majority, every geometric component fixed by $F^m$ is fixed by $F$. Call such degrees good. We never need to identify them.

## 3. A large subgroup forces the graded data

Guess flags $\Phi$ on the named spaces **over $k$**, with distinct successive steps. For each chosen $m$ let $\Gamma$ be the subgroup of $G(\mathbb F_Q)$ preserving the flags, $\pi$ its action on the associated grades and $P_0$ the strict kernel. Use adapted bases over $k$.

Guess the following data at this degree.

* A commuting product $K$ of the framed groups of Section 1, acting semisimply on the grades, possibly empty. Test lifts for all specified generators to require $K\le\pi\Gamma$.
* A commutative reduced unital graded block algebra $A$ over $\mathbb F_Q$, centralizing $K$. Use sections to count $Z=\pi\Gamma\cap A^\times$.

Require
$$
  |P_0|\, |K/Z(K)|\, |Z|\ \ge\ Q^d/D_0. \tag{1}
$$
The middle order is the product of the simple orders. Require that (1) fail for every maximal proper unital subalgebra of $A$ in its place. There are polynomially many. In a product of finite fields, either a coordinate is restricted to a maximal proper subfield over the base or two isomorphic coordinates are equated via a base-field isomorphism. Indeed each factor of a reduced subalgebra embeds into its target coordinates, partitioning them according to its primitive idempotents. This proves the list by maximality. Factorizations and all field identifications use the unique arithmetic convention.

**Forcing.** Write $\Gamma'=\pi^{-1}(KZ)$ inside $\Gamma$. It has order at least the left side of (1), since $K\cap Z\le Z(K)$. Thus $C$ preserves $\Phi$ by the linear cut bound. Moreover $U$ acts strictly on these flags. To see this, $\Gamma'\cap U(\mathbb F_Q)$ projects to a normal $p$-subgroup of $KZ$, hence acts trivially on the grades. The group $KZ$ has only central kernel of order prime to $p$ over its product of simple groups.
The index of $\Gamma'$ in $G(\mathbb F_Q)$ is at most $\Delta D_0$. Hence the strict subgroup contains at least $Q^u/(\Delta D_0)$ elements of $U(\mathbb F_Q)$. Consider the strict intersection $J$ in $C$ for the **proposed** flags. As $C$ preserves these flags, $J$ is normal unipotent and is contained in $U$ on geometric points. Indeed its image in $R$ is a normal unipotent subgroup, trivial since even a finite reduced normal subgroup of a connected reductive group is central. The group $J$ is a linear cut of $C$, so if it were proper in $U$, the bound $\Delta Q^{u-1}$ would contradict the displayed index estimate. Thus $J=U$.

We can now identify the graded image of $C$ with $R$ on geometric points. This identification and its inverse commute with Frobenius even if the morphism has infinitesimal kernel. The image of $C(\mathbb F_Q)$ is $R(\mathbb F_Q)$ by Lang on $U$. It is normal of index at most $\Delta$ in $\pi\Gamma$. The candidate $K$ lies in it, since a nontrivial image of any candidate factor has order greater than $\Delta$ by Section 2. Perfectness gives $K\le K_*$. Conversely $K_*$ acts trivially on the cosets of $KZ$ in $\pi\Gamma$ since the index is at most $\Delta D_0$. Thus $K_*\le KZ$, and taking derived groups gives $K_*\le K$. This proves $K=K_*$. In particular $K_*$ is the derived group of $R(\mathbb F_Q)$ since it is perfect with abelian quotient.

The algebra $A$ must contain the geometric central torus $T$ after scalar extension. First, every member of $Z\cap R(\mathbb F_Q)$ centralizes all of $R$. It centralizes $K_*$ and $T$, and the preimage in $C$ of its graded centralizer is a linear cut containing the rational preimage of $K_*T(\mathbb F_Q)$. This gives at least
$$
           Q^u |K_*/Z(K_*)| |T(\mathbb F_Q)|\ge Q^d/D_0
$$
points, forcing all of $C$. Next take the inverse image in $C$ of $Z(R)$, a linear cut of dimension $u+t$. Its additional intersection with the linear condition that the graded matrix be in $A$ contains no whole component if $A$ misses part of $T$. Indeed the invertible matrices in $A$ form a group, and a whole component would give the identity component by translation. Consequently in that case $|Z\cap R(\mathbb F_Q)|\le\Delta Q^{t-1}$ by counting lifts.
This gives
$$
 |\Gamma'|\le \Delta\, Q^u |K|\,|Z\cap R(\mathbb F_Q)|
       \le 2\Delta^2 Q^{d-1},
$$
since the intersection with $C(\mathbb F_Q)$ has index at most $\Delta$ in $\Gamma'$ and projects into $K(Z\cap R(\mathbb F_Q))$. This contradicts (1). The span of the geometric torus, descended to $\mathbb F_Q$, is itself a commutative reduced unital algebra satisfying (1) by the preceding lower bound. Minimality forces it to be $A$. In particular, **even at degrees which are not good**, once the flags are fixed the auxiliary data have at most one accepting transcript.

## 4. Forcing the flags by Lang differences

Form $\Gamma_1=\pi^{-1}(K)$ in $\Gamma$. Use generators for $P_0$ and the fixed lifts of the framed generators. Compute
$$
       \mathcal L_m=\operatorname{span}_{\mathbb F_Q}
                   \{h^{-1}F(h):h\in\Gamma_1\}.
$$
Start with $I$ and close the vector space under the linear maps $X\mapsto s^{-1}X F(s)$ for generators and inverses. This takes polynomial time by dimension and gives the displayed span by induction on word length.

At a good degree, $F(h)$ is in the same component as $h$, hence $h^{-1}F(h)\in C$. Its graded action lies in $K_*$ since $F$ preserves the flags and the derived group of $R(\mathbb F_Q)$. Thus every difference belongs to $C_1$. The map $h\mapsto h^{-1}F(h)$ has fibers of size at most $|\mathrm{GL}_n(q)|\le q^{n^2}$, since equal images give $F$-fixed left ratios. We obtain at least
$$
            Q^{u+v}/(2 Z_0 q^{n^2})
$$
distinct elements of $C_1$.

We record the degree bound behind this step. Since $U$ is now a linear cut of $C$, its degree is at most $\Delta$. The map
$$
            U\times C\times C\longrightarrow C_1,\qquad
              (u,g,h)\longmapsto u[g,h]
$$
has dense image. Indeed in the semisimple derived group a Coxeter element has no fixed vector on the rational character space. For the product of simple reflections this follows by expanding the difference from the identity in the successively transformed simple roots, a triangular basis. Thus commutation with a representative maps the maximal torus onto itself by an isogeny. Conjugate tori cover a dense set by regular semisimple density. Lifting the commutators and multiplying by $U$ proves density. For the trivial semisimple group the assertion is immediate. With inverse coordinates this is a polynomial map of degree at most five. The graph is cut out in separate source coordinates by the three sets of equations and the output equations, taking the indicated components. Hence its degree and that of the closure of its linear projection are at most
$$
          \Delta_1=\Delta^3 5^{2n^2}
$$
by Bézout and the linear projection degree inequality. The degree cutoff in Section 2 already includes this factor.

A proper linear cut of $C_1$ therefore has too few points to contain all the differences. This proves
$$
         \mathcal L_m\otimes\Omega=\operatorname{span}_\Omega C_1
$$
at every good degree. This is a unital algebra. Compute its radical $J_m$ over $\mathbb F_Q$ and take the flags given on each named space by the distinct powers $J_m^i V_j$, in increasing inclusion order. Use the radical calculation of [the tensor proof](../GraphCertificateTransport/Tensor.md) or verify the nilpotent ideal and separable quotient by linear equations. Reject a degree's flag comparison if the span is not an algebra. Require equality with the proposed flags at a **strict majority** of degrees. Compute each test with fixed rules, with no guess of a majority subset.

Thus the flags are uniquely forced. Conversely the radical filtration of the geometric span of $C_1$ descends to $k$ because $C_1$ is Frobenius stable. Radicals commute with scalar extension here by separability of a semisimple algebra over a perfect field. These flags are $G$-stable by normality. The grades are semisimple for $C_1$, so $U$ acts trivially on them by unipotent fixed vectors and normality. The kernel on $C$ is exactly $U$ by the normality argument in Section 3. The genuine $K_*$ acts semisimply on the grades as required by the frame tests. Indeed the inverse image of $K_*$ in $C(\mathbb F_Q)$ lies in $C_1$ and has at least $Q^{u+v}/(2Z_0)$ elements. Its span is therefore the span of $C_1$ by the same cut estimate. This argument works at **every** chosen degree. Consequently $K_*$ and the torus span satisfy (1) and the minimality test there, and the good degrees give the required majority. We obtain a unique full set of flag and frame data.

## 5. Descending a Sylow subgroup

Take just the first chosen degree from now on. Goodness is unnecessary. On the grades the group $K_*$ is stable under $F$. Our aim is to choose, with one transcript, a Sylow $p$-subgroup of $K_*$ invariant under $F$. It need not be pointwise fixed.

The automorphism induced by $F$ has order dividing $m$. Each quasisimple factor is preserved since there are at most $n<m$ factors. Use the selected frame for a factor with simple quotient $S$ and simply connected model
$$
 L=\mathbf L^\Psi,\qquad \Psi=\gamma\,{\rm Fr}_{q^{mj}},
$$
where $\gamma$ is a pinned diagram symmetry of order $\delta\le3$. Put $r=q^j$. Choose $a$ with $am\equiv1\bmod\delta$ and put $\Psi_0=\gamma^a\,{\rm Fr}_r$. Then $\Psi_0^m=\Psi$.

The induced action of $\Psi_0$ on $S$ has order $m$, as seen on the highest root group by the field action. Also $m$ does not divide $|S|$ since $m\nmid|\mathrm{GL}_n(q)|$ and $q^m\equiv q\bmod m$, and $S$ is a section of a subgroup of $\mathrm{GL}_n(Q)$. It does not divide $|Z(L)|$ by the simple center formulas and $m>6n$. By the diagonal, field and graph description of automorphisms, the $m$-part of $|\operatorname{Aut}(S)|$ is exactly $m$. Indeed the diagonal factor is bounded by the simple Cartan determinant, graph multipliers involve only two and three, and the field exponent $mj\log_p q$ has $m$-part $m$. See [Broto, Møller and Oliver, Section 3](https://arxiv.org/pdf/1601.04566#page=25) and the cited frame coordinates.

If $F$ induces the identity, take the standard positive Sylow subgroup in the model. Triviality on the simple quotient implies triviality on the perfect central lift. Otherwise by Sylow conjugacy one can change the frame by an outer representative and raise the action to a power $1\le i<m$ so that the induced automorphism on $S$ becomes
$$
                        \operatorname{Int}(g)\Psi_0 .
$$
Indeed a conjugator in the full automorphism group differs from the chosen representative by an inner automorphism. The outer class and inner coordinate are uniquely checked using the frame routines. More explicitly, provide the decomposition into the fixed outer list and an inner element of $S$ for the induced map, verified on model generators. It is unique since $S$ is centerless and the list represents distinct cosets. Enumerate the polynomial list of changed outer coordinates and powers, and choose the first pair giving the desired outer class. Group-coordinate products and identifications in these lists can equally be verified by their uniquely determined decompositions on generators. Transport the final subgroup back by this change of frame. Invariance under $F^i$ suffices.

Lift the inner coordinate $g$ to $L$ so its norm $g\Psi_0(g)\cdots\Psi_0^{m-1}(g)$ equals one. The initial norm is central by the action identity in $S$ and is fixed by $\Psi_0$ by cycling the product. Multiplication by a fixed central element corrects it because powering by $m$ on the fixed center is invertible. Use fixed lifts and ordered central lists. The lifted action agrees on the matrix image by perfectness.

For exceptional types, triality and bounded rank, use [the bounded-rank Lang selector](../UnambiguousTensorComparison/lang.md) for $x^{-1}\Psi_0(x)=g$. The norm condition holds at period $m$, so $\Psi(x)=x$. A period divisible by the diagram order for the selector is obtained by using $\delta m$. Conjugation by $x$ carries the given action to $\Psi_0$. Pull back the standard positive Sylow subgroup.

For the remaining classical models one can choose an invariant maximal isotropic flag, or a complete flag in linear type. We give details to avoid requiring a Lang selector of growing rank.

* In the split linear, symplectic and orthogonal models, take the natural matrices over $\mathbb F_{r^m}$, using the natural image of the spin cover in orthogonal type. The action is implemented by the semilinear map $s=g{\rm Fr}_r$, of order dividing $m$.
* In unitary type take the natural Hermitian module over $\mathbb F_{r^{2m}}$, with involution $\mathrm{Fr}_{r^m}$. On the finite unitary group the graph operation in the pinned model equals $\mathrm{Fr}_{r^m}$. Thus the semilinear operator is $s=g{\rm Fr}_{r^{m+1}}$ in the standard form coordinates. The field part has order $m$ with fixed field $\mathbb F_{r^2}$ and respects the involution. Use the standard anti-diagonal model with the pinned transpose-inverse operation. In a skew-Hermitian convention rescale by a trace-zero scalar in $\mathbb F_{r^2}^\times$ to obtain the Hermitian form.

* In twisted orthogonal type $D$ use the fixed space of $J{\rm Fr}_{r^m}$ in the split natural model over $\mathbb F_{r^{2m}}$, with $J$ swapping the last hyperbolic pair. Here $s=gJ{\rm Fr}_r$ on this space. It preserves the space, acts semilinearly on its $\mathbb F_{r^m}$ structure, and its $m$th power is the identity there. In even characteristic use the symplectic model for type $B$.

In each case $s^m=1$ by the norm equation. Take its fixed vectors by prime-field linear algebra. Semilinear Galois descent gives a full basis over the fixed field which is also a basis after extension. For instance the fixed sums $\sum_{i=0}^{m-1}s^i(av)$ span after extension by independence of distinct field automorphisms in the variable $a$, and independence of fixed vectors persists by subtracting a normalized shortest dependence from its transform. In the formed cases the form descends since $s$ respects it up to the field action. The fixed form has the same Witt type after extension back, and the maximal flag dimensions agree already over the fixed field. For quadratic forms this uses odd extension degree, preserving the square class or the absolute trace invariant. For Hermitian and alternating forms it follows from dimension.

Choose fixed bases and, as applicable, Witt bases by the [classical form rules, Section 4](../UnambiguousTensorComparison/algebra.md). Equivalently use the normal form calculation there to identify the descended form with the standard Witt form of the same invariants. This supplies a full linear or maximal totally isotropic flag stable under $s$. Take the positive Sylow subgroup associated with this flag. Concretely, extend the Witt basis back and transport the standard unipotent generators by the corresponding basis change or isometry, using standard adapted bases on each side. The subgroup is invariant under $s$ since it is the unipotent radical of the flag stabilizer. In split even orthogonal type one can use either maximal family, since the full orthogonal isometry group normalizes the natural derived group.

To pass generators through the frame, use positive group coordinates for the resulting projective elements and take the $p$-part of each lift by powering. A $p$-element of a central quotient by a $p'$-kernel has exactly one $p$-element lift. The projective coordinates can be tested against the conjugated natural matrices as in [the classical selector, Section 5](../UnambiguousTensorComparison/algebra.md). A polynomial list of generators for the standard positive groups is given by their successive root coordinates, using field bases on ordinary root orbits and on the trace kernels for paired adjacent roots in the twisted unitary group. In more detail, in the positive unipotent group filter by absolute root height. Each quotient is an additive sum of root spaces, permuted semilinearly. Take a prime-field basis of its fixed space. Lift in order of height, using the ordered root coordinates and the fixed-point equations for the higher layers. Each new layer gives an affine prime-field linear system. Solvability follows by Lang on the remaining connected unipotent group, and rational solutions use the field fixed by the diagram-order power. This produces all successive generators by linear solving with fixed pivots. These coordinates have polynomial size and can be evaluated as in [the finite model calculation](../FiniteFieldTensorEPAudit/algebra.md). The same procedure provides standard positive generators in bounded rank.

This finishes the choice of a Sylow subgroup $\Sigma$ in the central product $K_*$, by multiplying the chosen subgroups. Commuting factors have only central overlaps of order prime to $p$. Every choice used one transcript, including the trivial action branch.

## 6. Recovering a rational Borel flag

On each grade of $\Phi$ take successive fixed spaces of $\Sigma$ on quotients, in order, until the grade is exhausted. Lift these flags to the original spaces, obtaining a refinement $\Xi$. The flags descend to $k$ since $\Sigma$ is $F$-stable. This can be checked on the echelon bases.

Over $\mathbb F_Q$ choose a rational Borel $\mathcal B$ of $C$ whose unipotent radical maps on the grades to a group with rational point image $\Sigma$. To see existence, start with any rational Borel, which exists by Lang, and project to the reductive quotient. Its positive unipotent group has the same rational point image as that of the simply connected cover, since central isogenies identify the positive unipotent groups. The image is Sylow by Bruhat decomposition. All Sylow subgroups are conjugate in $K_*$ and the conjugator lifts to $C(\mathbb F_Q)$ by Lang. Write $W=R_u(\mathcal B)$.

The flag calculation gives exactly the geometric successive fixed spaces of $W$ on the grades. Indeed $W$ has degree at most $\Delta$. Choose complete flags triangularizing $\mathcal B$. The identity component of their stabilizer in $C$ is $\mathcal B$ by maximal connected solvability. The identity component of the strict kernel is exactly $W$, since the unipotent elements of a connected solvable group are its unipotent radical. These are linear cuts on $C$. Now $|W(\mathbb F_Q)|=Q^{\dim W}$, which cannot fit in a proper linear cut of $W$. The condition of fixing a vector on any successive quotient is such a linear condition, proving the assertion inductively.

Consequently $\mathcal B$ preserves $\Xi$ and $W$ acts strictly. Conversely the strict kernel in $C$ on $\Xi$ is unipotent, with identity component containing $W$. Maximality of a Borel unipotent radical gives equality of the identity component with $W$. The flag stabilizer in $C$ therefore normalizes $W$, so equals $\mathcal B$ by the normalizer theorem, applied in the reductive quotient. In particular this Borel is defined over $k$, as the flags are. Its dimension is
$$
              d_{\mathcal B}=d-\sum_i j_i|\Phi_i^+|,
$$
subtracting the number of positive roots over the closure from the ordinary dimension, using the orbit lengths and root systems of the finite models.

Compute a final algebra $A_{\mathcal B}$ on the grades of $\Xi$ by a unique size test. Namely $\mathcal B$ acts there through its torus quotient. Take the $k$-descent of the span of this geometric action. To verify it, guess a commutative reduced unital graded algebra over $k$, extend to $\mathbb F_Q$, and count **all** flag-preserving ordinary self-comparisons over $\mathbb F_Q$ whose graded maps are units of that extended algebra, by multiplying the graded count by the strict kernel order. Require at least $Q^{d_{\mathcal B}}/2$ such maps, and fewer for every maximal proper unital $k$-subalgebra. The genuine algebra passes the lower bound since $\mathcal B$ does. Conversely any passing algebra contains the geometric action after scalar extension. In fact the geometric flag stabilizer in $G$ has identity component $\mathcal B$, and the further graded restriction is a linear cut by a subgroup condition. Missing a point of $\mathcal B$ leaves at most $\Delta Q^{d_{\mathcal B}-1}$ points. This proves uniqueness by minimality.

## 7. Counting comparison witnesses

Require matching flag dimensions and use adapted coordinates. Guess a single echelon subspace of graded maps of the form $g A_{\mathcal B}$, with $g$ invertible. As in [the solvable argument, Section 6](../IsomorphismWithFewWitnesses/Tensors.md), extract an invertible representative by taking the first nonzero projected basis member on each primitive idempotent and summing. For a genuine translate, each contribution is the corresponding invertible block times a nonzero element of its field. Check invertibility and equality with the space generated by the extracted representative. Require a lift in $g A_{\mathcal B}^\times$ by the section test over $k$, now including the prescribed determinant targets.

Acceptance always gives a feasible comparison. On positives a rational comparison transports the intrinsic first flags because it conjugates $C_1$ and its matrix algebra.
It can be adjusted on the target by a member of the rational constrained identity component to carry the selected Borel to the selected Borel. Indeed $C_1\le D$ since every determinant character kills $U$ and the derived group. Also $C=D\mathcal B$ on geometric points since any maximal torus maps onto the torus quotient. Thus $D$ acts transitively on the Borels, with connected stabilizer $D\cap\mathcal B$. To see connectedness, project to $C/C_1$. The kernel on $\mathcal B$ is a Borel of $C_1$ because a Borel intersects the derived reductive group in a Borel in the reductive quotient. The image of $D\cap\mathcal B$ is the connected torus $D/C_1$. Lang's theorem now gives the required rational adjustment. It preserves the determinant conditions. The resulting comparison transports $\Xi$ by the geometric description using successive fixed spaces.

Let $H_\Xi$ be the source constrained subgroup preserving $\Xi$, and $\pi_\Xi$ its graded action. Exactly one word is retained per coset counted by
$$
   [H_\Xi(k) : \{h\in H_\Xi(k)\mid\pi_\Xi(h)\in A_{\mathcal B}^\times\}].
$$
Indeed the nonempty flag-preserving comparison set is a translate of $H_\Xi(k)$ and equality of the guessed subspaces is exactly equivalence by this subgroup. This subgroup contains $(D\cap\mathcal B)(k)=(D\cap H_\Xi)(k)$. Thus the index is at most $[H(k):D(k)]=b_F$ by Lang, proving the theorem. The index itself suffices whenever it is polynomially bounded. No counts on lower score rows or estimates for the true full stabilizer order are needed.

The argument does not supply a dimension certificate for arbitrary nonsmooth tensor schemes. Nor does it bound the residual index for arbitrary component actions. In particular it does not establish unrestricted FewP for either tensor problem.

### Two scope checks

When $C$ is solvable, the geometric semisimple quotient is trivial. One can require empty frame lists throughout and skip Section 5, obtaining this version without the Lie frame selectors. In that version $C_1=U$, the grading already has a torus as its connected image, and $\Xi=\Phi$.

The index improvement can be exponential on dense systems. Over an odd finite field take one space with basis $e_1,\ldots,e_{2h}$ and the $h$ separately named tensors $(e_{2i-1}\otimes e_{2i})^{\otimes 2}$. An ordinary stabilizer fixes all lines individually by equality of nonzero pure tensors, and its diagonal parameters satisfy $(t_{2i-1}t_{2i})^2=1$. The stabilizer is smooth, as the linearized conditions kill every off-diagonal entry and impose one independent diagonal relation per pair. The identity torus has distinct weights on all basis lines, so its span is the full diagonal algebra. The flags are trivial, the comparison index is one and $b_F=2^h$. This example concerns the tensor-system statement.
