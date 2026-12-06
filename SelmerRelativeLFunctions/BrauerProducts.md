# Locally trivial Brauer groups of stable-map fibres

Let $E/\mathbb Q$ be any elliptic curve and write $\Sha=\Sha(E/\mathbb Q)$. For $\alpha_1,\ldots,\alpha_r\in\Sha$, let $C_{\alpha_i}$ be a genus-one torsor representing $\alpha_i$ and put $X_{\boldsymbol\alpha}=\prod_i C_{\alpha_i}$. The Cassels–Tate pairing for the canonical principal polarization on $E$ gives the product pairing
$$
 \langle\boldsymbol\alpha,\boldsymbol\beta\rangle
   =\sum_{i=1}^r\langle\alpha_i,\beta_i\rangle_{\rm CT}
 \qquad(\boldsymbol\beta\in\Sha^r).
$$
Define $B_{\rm loc,1}(X)=\ker\big(\operatorname{Br}_1(X)\to\prod_v\operatorname{Br}(X_{\mathbb Q_v})\big)$, where $\operatorname{Br}_1(X)$ is the kernel of restriction to $\bar X$. This group requires actual local vanishing. We will also use the group of classes locally constant modulo classes from the ground field.

The exact product formula is
$$
 B_{\rm loc,1}(X_{\boldsymbol\alpha})
   \simeq
   \boldsymbol\alpha^\perp
   \big/
   \{S\boldsymbol\alpha:S\in\operatorname{Sym}_r(\mathbb Z)\}.
$$
No finiteness hypothesis on $\Sha$ is needed. The presentation below gives the complete nondivisible primary group by integral linear algebra. Likewise, the minimal regular proper arithmetic models of all the genus-one fibres $C_\alpha$ have the same full Hasse–Weil zeta function as the model of $E$, including at bad primes. The local zeta data and the locally trivial algebraic Brauer group thus display different information about these fibres.

Any fixed finite collection of the $X_{\boldsymbol\alpha}$ occurs as the reduced degree-four, two-point genus-zero stable-map evaluation fibres of a single smooth projective geometrically integral canonically polarized variety over $\mathbb Q$. For each product, use $X_{\boldsymbol\alpha}\to\operatorname{Spec}\mathbb Q$ in the realization from [the stable-map geometry proof](../SelmerDivisionFibres/Geometry.md). The varieties $X_{\boldsymbol\alpha}$ contain no geometric rational curves since each projection of a projective-line map to a genus-one factor is constant. Consequently the proof applies to these products, including its scheme-level recovery by the unique node. The formulas refer to the reduced evaluation scheme.

## 1. A single genus-one fibre

For $\alpha\in\Sha$, the geometric Brauer group of $C=C_\alpha$ is zero by Tsen. The degree sequence on the geometric Picard group has kernel $E(\overline{\mathbb Q})$ and cokernel $\mathbb Z$; its connecting map sends $1$ to the class of $\operatorname{Pic}^1_C\simeq C$. Thus Hochschild–Serre, using $H^3(\mathbb Q,\overline{\mathbb Q}^{\,\times})=0$ and $H^1(\mathbb Q,\mathbb Z)=0$, gives
$$
 \operatorname{Br}(C)/\operatorname{Br}(\mathbb Q)
   \simeq H^1(\mathbb Q,E)/\langle\alpha\rangle .
$$
Since $C$ has points at every completion, $\operatorname{Br}(\mathbb Q)$ injects into $\operatorname{Br}(C)$ by Brauer reciprocity. Locally the degree sequence splits because of the local points. Therefore the subgroup of the displayed quotient whose local restrictions are constant is $\Sha/\langle\alpha\rangle$.

For such a locally constant Brauer class, choose a global representative $u$. For each $v$, its restriction is a unique $u_v\in\operatorname{Br}(\mathbb Q_v)$, since $C(\mathbb Q_v)\ne\varnothing$. The invariants $\operatorname{inv}_v(u_v)$ are zero at all but finitely many places by the usual finiteness of the Brauer–Manin sum on this proper variety. There is a unique global constant with those local restrictions if and only if their sum is zero, by the Albert–Brauer–Hasse–Noether exact sequence. Subtracting it then gives a unique representative that vanishes everywhere locally. Manin's equality identifies the sum, up to the convention for an overall sign, with $\langle\alpha,\beta\rangle_{\rm CT}$ for the class of $\beta\in\Sha$. Since the elliptic polarization is defined by the rational zero divisor, the pairing is alternating and the sum is well defined modulo $\langle\alpha\rangle$. This proves the formula
$$
 B_{\rm loc,1}(C)=\ker\!\left(\operatorname{Br}(C)\to
       \prod_v\operatorname{Br}(C_{\mathbb Q_v})\right)
 \simeq\alpha^\perp/\langle\alpha\rangle.
$$
[Colliot-Thélène–Poonen, §2.6](https://math.mit.edu/~poonen/papers/shafamily.pdf#page=7), [Harari–Szamuely, equation (10)](https://www.imo.universite-paris-saclay.fr/~david.harari/articles/dhts2.pdf), [Poonen–Stoll, §§3–4](https://arxiv.org/abs/math/9911267), [Milne, *Class Field Theory*](https://www.jmilne.org/math/CourseNotes/CFT.pdf).

## 2. The product formula, including complex multiplication

Put $A=E^r$, $X=X_{\boldsymbol\alpha}$, and identify $A$ with $A^\vee$ by the product polarization. Translations of $A_{\overline{\mathbb Q}}$ act trivially on its Picard variety and on its Néron–Severi group, so these groups identify with the corresponding groups of $\bar X$ as Galois modules. For a line bundle $L$, the map $\phi_L:a\mapsto t_a^*L\otimes L^{-1}$ identifies the geometric Néron–Severi lattice with symmetric homomorphisms from $A$ to $A^\vee$. With the product polarization these are Rosati-self-adjoint matrices of endomorphisms of $E$. Since $\operatorname{End}_{\mathbb Q}E=\mathbb Z$ for every elliptic curve over $\mathbb Q$, the global invariant group is $\operatorname{Sym}_r(\mathbb Z)$.

We need the following splitting property on the untwisted product over a field $F$ of characteristic zero. Every $F$-invariant geometric Néron–Severi class on $E_F^r$ lifts to an actual $F$-line bundle. The diagonal entries of an invariant self-adjoint matrix are integers, including in the CM case, because Rosati acts as complex conjugation on the CM order. Pullbacks of $\mathcal O_E(O)$ on the individual factors realize them. The off-diagonal entries of an invariant matrix are endomorphisms defined over $F$ and their Rosati adjoints. Pulling back the Poincaré bundle on $E_F\times E_F^\vee$ using the two corresponding projections and the indicated endomorphism realizes this pair of entries, up to the choice of sign for the Poincaré class. Tensor products give the assertion. In particular it holds over $\mathbb Q$ and over every $\mathbb Q_v$. [Poonen–Stoll, §4 on the Néron–Severi connecting map](https://arxiv.org/abs/math/9911267), [Skorobogatov, *Abelian varieties over local and global fields*, §2.4](https://www.ma.imperial.ac.uk/~anskor/abel%20var%20notes.pdf#page=27).

Consider
$$
 0\longrightarrow E(\overline{\mathbb Q})^r
 \longrightarrow\operatorname{Pic}(\bar X)
 \longrightarrow\operatorname{NS}(\bar X)\longrightarrow0.
$$
For a global invariant Néron–Severi class $S$, take a rational line bundle $L$ on $A$ as above and identify $A_{\overline{\mathbb Q}}$ with $\bar X$ by choosing a geometric point on $X$. Galois acts in those coordinates by its linear action followed by the translation cocycle of $\boldsymbol\alpha$. The boundary of $S$ in $H^1(\mathbb Q,E^r)$ is consequently $\pm S\boldsymbol\alpha$: on a cocycle representative $c_g$ of $\boldsymbol\alpha$, twisting $L$ introduces $t_{\pm c_g}^*L\otimes L^{-1}$. The sign does not affect the image. This proves that the kernel of $H^1(\mathbb Q,E^r)\to H^1(\mathbb Q,\operatorname{Pic}\bar X)$ is precisely $\operatorname{Sym}_r(\mathbb Z)\boldsymbol\alpha$.

It remains to check that all locally constant algebraic Brauer classes lift from $\Sha^r$. The Galois action on the geometric Néron–Severi lattice is trivial or factors through the imaginary CM field of $E$. For example, use the differential of an endomorphism on a rational invariant differential to identify its Galois action with that on its scalar in the CM order. For a torsion-free discrete lattice on which a normal subgroup acts trivially, the continuous $H^1$ of that subgroup is zero. Inflation–restriction therefore computes $H^1(\mathbb Q,\operatorname{NS}\bar X)$ on the finite image of Galois. The action of complex conjugation has the same image when that image is nontrivial, so restriction to the real place is injective on this $H^1$. In the trivial action case the group itself is zero. A locally constant algebraic Brauer class maps to zero in $H^1(\mathbb Q_v,\operatorname{Pic}\bar X)$ for each $v$, and hence to zero globally in $H^1(\mathbb Q,\operatorname{NS}\bar X)$. It therefore lifts to $H^1(\mathbb Q,E^r)$. Over each $\mathbb Q_v$ the torsor $X_v$ is trivial, and the line bundle construction above makes the local Néron–Severi boundary zero. The local lift is thus zero in $H^1(\mathbb Q_v,E^r)$. In particular the global lift lies in $\Sha^r$.

This proves that the locally constant algebraic Brauer group modulo constants is $\Sha^r/(\operatorname{Sym}_r(\mathbb Z)\boldsymbol\alpha)$. The sum of its local invariants is the product Cassels–Tate pairing. Alternation gives $\langle\boldsymbol\alpha,S\boldsymbol\alpha\rangle=0$ for symmetric $S$. Subtracting global constants by Brauer reciprocity, as in §1, selects exactly $\boldsymbol\alpha^\perp$ and identifies the representatives with the desired group of locally zero classes. For products of dimension greater than one, the result concerns the algebraic subgroup. [Manin's pairing in Harari–Szamuely](https://www.imo.universite-paris-saclay.fr/~david.harari/articles/dhts2.pdf), [Skorobogatov–Zarhin on Brauer groups and adelic sets of products](https://arxiv.org/abs/1112.3089).

## 3. Exact finite primary quotient

Fix a prime $p$. Write $D_p$ for the maximal divisible subgroup of $\Sha[p^\infty]$ and $B_p=\Sha[p^\infty]/D_p$. Finiteness of $\Sha[p]$ implies that the compact Pontryagin dual of $\Sha[p^\infty]$ has finite quotient modulo $p$, so it is a finitely generated $\mathbb Z_p$-module by compact Nakayama. Its finite torsion part dualizes to $B_p$. The Cassels–Tate pairing on $B_p$ is perfect alternating. Let $\overline{\boldsymbol\alpha}$ denote the image of the $p$-primary part of $\boldsymbol\alpha$ in $B_p^r$. The nondivisible $p$-primary quotient of $B_{\rm loc,1}(X_{\boldsymbol\alpha})$ is
$$
 \overline{\boldsymbol\alpha}^{\,\perp}
 \big/
 \operatorname{Sym}_r(\mathbb Z)\overline{\boldsymbol\alpha}
 \qquad\text{inside }B_p^r .
$$
Indeed the image of $D_p^r$ in the first product formula is divisible. The remaining quotient is finite, so this image is exactly the maximal divisible subgroup of the $p$-primary group. Passing to $p$-primary parts of the symmetric matrix image gives the image of the $p$-primary tuple because this image is finite and the projection onto its $p$-primary part is multiplication by a suitable integer. For $r=1$, this quotient has order $|B_p|/\operatorname{ord}(\bar\alpha)^2$. In particular the order in the formula is the order of the image modulo the divisible subgroup, which can be smaller than the period of $C_\alpha$. [Poonen–Stoll, §3](https://arxiv.org/abs/math/9911267), [Milne, *Arithmetic Duality Theorems*, I.6](https://jmilne.org/math/Books/adt.html).

Here is a lattice presentation that determines the full quotient for arbitrary tuples. Choose generators $g_1,\ldots,g_d$ of the cyclic factors of $B_p$, of orders $p^{e_1},\ldots,p^{e_d}$, and put $e=\max e_i$ if $B_p\ne0$. Represent the values $\langle\bar\alpha_i,g_j\rangle$ by $w_{ij}/p^e$ in $\mathbb Q/\mathbb Z$. In coordinates on $\mathbb Z^{rd}$ with basis $u_{ij}$,
$$
 L=\Big\{x\in\mathbb Z^{rd}: \sum_{i,j}w_{ij}x_{ij}\equiv0\pmod{p^e}\Big\}
$$
is the preimage of the orthogonal group. Let $c=\min(e,\min_{i,j}v_p(w_{ij}))$, where the valuation of zero is infinite. If $c=e$, $L$ has the standard basis. Otherwise set $\mu=p^{e-c}$ and choose a coordinate $z$ with $w_z/p^c$ a unit modulo $\mu$. A basis is $\mu u_z$ and $u_t-h_tu_z$ for $t\ne z$, with $h_t\equiv (w_z/p^c)^{-1}(w_t/p^c)\pmod{\mu}$. Take the quotient of $L$ by the subgroup generated by $p^{e_j}u_{ij}$ and any lifts of $S\overline{\boldsymbol\alpha}$ for the diagonal and symmetric off-diagonal basis matrices $S$. These lifts are in $L$ by alternation. The quotient is independent of the chosen lifts because all the coordinate torsion relations are already imposed. Thus its elementary divisors are those of this explicit inclusion matrix over $\mathbb Z$. The zero case gives the trivial group directly.

There is a closed order formula when $\bar\alpha_1,\ldots,\bar\alpha_r$ generate an internal direct sum of cyclic groups of orders $d_1,\ldots,d_r$ in $B_p$. The diagonal matrix generator contributes an independent cyclic group of order $d_i$. Each off-diagonal generator contributes the entries $\bar\alpha_j$ in row $i$ and $\bar\alpha_i$ in row $j$, of joint order $\operatorname{lcm}(d_i,d_j)$. These cyclic subgroups are independent because they occupy disjoint pairs of row-and-generator coordinates. By perfectness, the product pairing with $\overline{\boldsymbol\alpha}$ has image of order $\operatorname{lcm}_i d_i$. The quotient therefore has order
$$
 \frac{|B_p|^r}
 {\operatorname{lcm}_i(d_i)
       \prod_i d_i
       \prod_{i<j}\operatorname{lcm}(d_i,d_j)}.
$$
For example, algebraically, if $B_p$ consists of a single symplectic pair of cyclic factors of order $p^e$ and the tuple projects to a generating pair, the quotient for this product fibre is zero. This implication is uniform in $p,e$ and the curve.

## 4. Full arithmetic zeta functions and periods of single fibres

Let $\mathcal C_\alpha$ and $\mathcal E$ be the minimal regular proper models over $\mathbb Z$. At every finite place $v$, a local point trivializes the torsor $C_\alpha$ over $\mathbb Q_v$. The induced generic fibre isomorphism extends to an isomorphism of the unique minimal regular proper models over $\mathbb Z_v$. Formation of the minimal model commutes with that completion. Thus the $\mathbb F_p$-fibres are isomorphic as schemes at every prime $p$, not only after passing to the semisimplification of cohomology. It follows from the Euler products that $\zeta(\mathcal C_\alpha,s)=\zeta(\mathcal E,s)$ wherever the products converge and after meromorphic continuation. Likewise the generic genus-one $L$-function is $L(E,s)$: translation acts trivially on its degree-one geometric étale cohomology. For products one can take products of these proper models, which retain equal local scheme fibres without any claim of regularity for the product model. [Liu–Tong, Proposition 7.3 and its proof, citing Liu 9.3.28](https://arxiv.org/pdf/1312.4822#page=27).

The class of $\operatorname{Pic}^d_{C_\alpha/\mathbb Q}$ is $d\alpha$, so its least positive degree with a rational divisor class is $\operatorname{ord}(\alpha)$. Every rational divisor class is represented by a rational line bundle: the Brauer descent obstruction vanishes at all completions because of the local points, and then globally by Brauer reciprocity. By Riemann–Roch in genus one, a rational line bundle of positive degree $d$ has a nonzero rational section, hence a rational effective divisor of degree $d$. Thus the index and period both equal $\operatorname{ord}(\alpha)$. In particular the finite primary order formula of §3 can vary with the period class while the actual local arithmetic models and their zeta functions stay isomorphic at every place. The formula for the Brauer kernel here is a statement on the generic fibre. Identifying selected subgroups with Brauer groups of arithmetic compactifications requires further comparison hypotheses or results. The construction provides no order-of-vanishing identity relating abstract primary Brauer data to the primitive complex analytic rank. [Flach–Siebel on arithmetic-surface special values](https://arxiv.org/abs/1909.07465), [Liu–Lorenzini–Raynaud, their comparison results and corrigendum](https://arxiv.org/abs/1804.11158).

## 5. Exact finite étale sections and their adelic limit

For a single fibre $C=C_\alpha$, quotient the étale fundamental extension by $n\pi_1(\bar C)$ in its geometric kernel. Write the resulting extension as
$$
 1\longrightarrow E[n]\longrightarrow \Pi_n(C)
 \longrightarrow G_{\mathbb Q}\longrightarrow1 .
$$
A section is called locally point-induced at level $n$ if at every completion its restriction is conjugate by $E[n]$ to the image of the section of a point of $C(\mathbb Q_v)$. Existence of such a section is equivalent to $\alpha\in n\Sha$, and its set of conjugacy classes, when nonempty, is a principal homogeneous space for $\operatorname{Sel}_n(E/\mathbb Q)$. Consequently the level-$n$ Brauer test of the stable-map fibre passes precisely when this finite geometric quotient has a locally point-induced splitting. There are then exactly $|\operatorname{Sel}_n(E/\mathbb Q)|$ conjugacy classes of these splittings.

To prove the classification, choose $x\in C(\overline{\mathbb Q})$ and write $c_g=gx-x$. The geometric cover $z\mapsto x+[n]z$ of $\bar C$ is the cover corresponding to $n\pi_1(\bar C)$. A lift of $g\in G_{\mathbb Q}$ to this cover has the semilinear formula $z\mapsto gz+a_g$, with $[n]a_g=c_g$. The group of semilinear lifts gives the displayed extension, with multiplication $(g,a)(h,b)=(gh,a+gb)$. This is the usual lift description of the arithmetic fundamental quotient, and follows from the fibre-functor description of the fundamental group applied to this geometrically Galois cover. A section chooses a continuous cocycle $a_g$ with $[n]a_g=c_g$. Thus sections, modulo $E[n]$-conjugacy, classify descents of the geometric cover to $E$-torsors $C'\to C$ equivariant for $[n]$. If an underlying torsor class $\gamma$ satisfies $n\gamma=\alpha$, a cocycle representing $\gamma$ is corrected to satisfy the exact equality by dividing the correcting coboundary by $n$ over $\overline{\mathbb Q}$.

Over a local field, a point-induced section at a point $P$ of $C$ agrees with the cover section up to conjugacy exactly when the fibre over $P$ has a rational point. Indeed in the cover's geometric fibre, equality up to conjugacy is precisely the condition that the point's decomposition action fixes one lift. Hence local point-inducement at all places is equivalent to $C'$ being locally soluble and to the existence of a class $\gamma\in\Sha$ with $n\gamma=\alpha$. Differences of finite-quotient sections are $E[n]$-cocycles, and $E[n]$-conjugacy takes their classes modulo coboundaries. Two locally point-induced sections differ locally by a class in $E(\mathbb Q_v)/nE(\mathbb Q_v)$, because both corresponding covers are trivial as local $E$-torsors. Conversely twisting one such section by a local Kummer class keeps the covering torsor locally soluble. This gives the precise Selmer action.

For the full fundamental extension, call a global section adelic here when every localization comes from an actual local point. Such a section exists exactly when $\alpha$ lies in the maximal divisible subgroup of $\Sha$. In fact, the finite-section sets along a cofinal factorial sequence have bonding maps. They are finite since their conjugacy classes are finite Selmer torsors and each conjugacy orbit is finite. If every test passes, compactness gives compatible actual sections. Their inverse limit gives a continuous global section. For each $v$, the local points inducing each compatible finite section class form nonempty nested closed subsets of the compact space $C(\mathbb Q_v)$. Closedness follows from continuity of the local point-section map modulo $n$, which is the finite Kummer map after choosing a local origin. Choose a point in the intersection. Its full point-section agrees up to conjugacy with the localization of the global section, since the finite conjugating sets lift to nested nonempty closed subsets of $\pi_1(\bar C)$. Conversely an adelic section passes every finite test. Thus existence means $\alpha\in\bigcap_n n\Sha$. The finite nondivisible quotient of each primary part identifies this intersection with the maximal divisible subgroup. The inverse limit of the finite Selmer actions is free and transitive on the adelic conjugacy classes when they exist. The inverse-limit Kummer sequence identifies this group as an extension of $T\Sha=\varprojlim_n\Sha[n]$ by $\widehat{E(\mathbb Q)}$.

The local point condition matters: splitting the full fundamental extension with no local point requirement instead uses divisibility of $\alpha$ in $H^1(\mathbb Q,E)$. The finite lift description is the genus-one case of Harari–Szamuely's extension computation. Harari–Stix relate adelic sections to finite étale descent more generally. Here the finite count and exact correspondence with the Brauer lift tests apply on the reduced degree-four stable-map evaluation fibre itself. [Harari–Szamuely, Proposition 2.2 and Lemma 2.3](https://www.imo.universite-paris-saclay.fr/~david.harari/articles/bash5.pdf#page=5), [Harari–Stix, Theorem 2.1](https://arxiv.org/abs/1005.1302), [Stable-map Brauer lift test](../SelmerDivisionFibres/Geometry.md).

## Comparison with prior work

Manin's evaluation formula, the Picard exact sequence of a torsor and the general Cassels–Tate nondegeneracy theorem supply the arithmetic inputs. Poonen–Stoll and Skorobogatov describe the Néron–Severi boundary and polarization behavior. Skorobogatov–Zarhin describe Brauer groups and Brauer–Manin sets of products. The formulas here isolate the everywhere locally **zero algebraic** group on products of elliptic torsors, give its explicit symmetric-matrix relations and compute the resulting finite primary presentation on the literal stable-map fibres. The local zeta equality is a separate consequence of the standard uniqueness of minimal regular proper models and the local triviality of the torsors.
