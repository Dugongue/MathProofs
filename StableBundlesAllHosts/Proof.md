# Murphy's Law on every smooth projective variety of dimension at least five

*Addendum to [1]. Research argument, pending independent review. No priority claim is made.*

**Theorem.** Let $X$ be any fixed smooth connected projective complex variety of dimension at least five. Each of the following contains every singularity type obtained from finite-type singularities over $\mathbb Z$ by base change to $\mathbb C$, up to smooth equivalence in the sense of Vakil.

1. The Hilbert schemes of smooth connected surfaces in $X$.
2. The moduli schemes of slope-stable vector bundles on $X$, for any chosen ample polarization.

All Hilbert polynomials are allowed, and the ranks of the bundles may vary. In particular this applies to abelian varieties as well as to smooth hypersurfaces. This addendum removes the assumption $H^1(X,\mathcal O_X)=0$ in [1]. We keep the notation and results of that paper. Two additional freedoms are useful. We vary the line bundle defining the finite projection, and we vary the middle bundle of each evaluation sequence.

## 1. The projection

Use the surface $Z\subset\mathbf P^n$ of [1, §4], where $n=\dim X$. It is connected, with ample canonical bundle and $H^0(T_Z)=0$ by finiteness of automorphisms of canonically polarized varieties. Use a high enough pluricanonical embedding followed by general projection as there. In particular $L=\mathcal O_Z(1)$ satisfies
$$
H^1(T_Z\otimes L^{-1})=0,\qquad H^1(L^{-1})=0,
$$
and the $n+1$ sections giving the embedding are linearly independent.

For a sufficiently high very ample power $A$ of the polarization, choose $\pi:X\to\mathbf P^n$ as in [1]. The decomposition of $\pi_*\mathcal O_X$ in (5) of [1] now has the additional summand
$$
(\Omega^1_{\mathbf P^n})^{\oplus q},\qquad q=h^1(X,\mathcal O_X).
$$
The proof is unchanged, including the connecting-map construction for $i=1$. Its contribution to sections over $Z$ is zero by the Euler sequence. Thus $Y=\pi^{-1}Z$ is again smooth and connected for general choices.

Use as parameters the generating tuples of $n+1$ sections of line bundles near $A$ in $\operatorname{Pic}(X)$. This is smooth near the chosen tuple, since the Picard scheme is smooth in characteristic zero, $H^1(A)=0$, and generating is open. One can use a Poincaré bundle normalized at a point of $X$. This parameter space covers all infinitesimal variations in $H^0(X,\pi^*T_{\mathbf P^n})$. Indeed every first-order deformation of $\pi$ gives such a line bundle by pulling back $\mathcal O(1)$ and the tuple by pulling back coordinates, with a free choice of scalar normalization.

The only new tangent summands in (6) of [1] are copies of
$$
H^0(Z,N_Z\otimes\Omega^1_{\mathbf P^n}|_Z).
$$
Each is spanned by the image of the identity of $T_{\mathbf P^n}$. To see this write $U=\Omega^1_{\mathbf P^n}|_Z$. The Euler sequence tensored by $T_Z$ gives $H^1(T_Z\otimes U)=0$, using $H^0(T_Z)=0$ and the first vanishing above. The normal sequence then gives a surjection
$$
H^0(T_{\mathbf P^n}|_Z\otimes U)\longrightarrow H^0(N_Z\otimes U).
$$
Here $H^0(U\otimes L)=0$ by linear independence of the chosen sections, and $H^1(U)=\mathbb C$ by the Euler sequence. The dual Euler sequence tensored by $U$ therefore bounds the dimension of the source by one. The identity attains it. By projection formula the global identity supplies one element of $H^0(X,\pi^*T_{\mathbf P^n})$ per copy of $\Omega^1_{\mathbf P^n}$ in $\pi_*\mathcal O_X$. The normal variation is restriction followed by the normal map, so it gives exactly the required tangent directions.

The previously used tuple variations still cover the degree-one negative line summands. The obstruction map is still split injective by the unit summand in $\pi_*\mathcal O_X$, and the new parameter space is smooth. The small-extension argument of [1, §4] therefore proves smoothness of the inverse-image construction. This proves assertion 1.

## 2. Rank one with variable determinant

The ideal $I_Y$ has the same singularity type in the stable sheaf moduli as $[Y]$ does on the Hilbert scheme. We explain the modification needed for irregular $X$. Allow tensoring the universal ideal by the line bundles in $\operatorname{Pic}^0(X)$, a smooth parameter space. The resulting map from the product of the Hilbert scheme and the Picard variety to the stable sheaf moduli is étale at $([Y],\mathcal O_X)$.

Indeed over a local Artinian complex algebra $D$ with residue field $\mathbb C$, a flat deformation $E$ of $I_Y$ is perfect on $X_D$ by smoothness of $X$ and flatness over $D$. Its determinant line bundle $M$ specializes to $\mathcal O_X$. Over the complement of $Y$, the sheaf $E$ is invertible by flatness and Nakayama, so $E\otimes M^{-1}$ is canonically trivial there. This gives a map $E\otimes M^{-1}\to\mathcal O_{X_D}$ on all of $X_D$ by adjunction, since the pushforward of the structure sheaf of the complement is $\mathcal O_{X_D}$. The latter equality is Hartogs extension on $X$ tensored over $\mathbb C$ with $D$, using codimension at least two. The map specializes to the ideal inclusion up to scalar, so it is injective with flat cokernel by the local criterion of flatness. Conversely an ideal deformation has canonically trivial determinant by the same extension of its trivialization off $Y$ and of the inverse trivialization. These constructions invert each other and commute with base change. They identify the Artinian deformation functors modulo scalar automorphisms, as required for stable moduli. Equivalently one may work étale locally with universal families. This proves the asserted étaleness and hence the singularity comparison.

## 3. Moving the middle bundle

Let $F$ be slope-stable torsion-free and $C$ a smooth test curve as in [1, §2]. Use the construction there up to and including stability on the curve and on $X$. Those arguments use no irregularity assumption. Put $G=F(m)$. We obtain a sequence with middle bundle $\mathcal O_X^v$, with $H^1(G)=0$ and $\operatorname{Ext}^2(G,\mathcal O_X)=0$.

We shall use a sequence
$$
0\longrightarrow K\xrightarrow{\iota} B\longrightarrow G\longrightarrow0
\tag{1}
$$
whose middle bundle belongs to a smooth parameter family $B_t$ over a scheme $T$ with surjective Kodaira–Spencer map
$$
T_tT\longrightarrow\operatorname{Ext}^1(B,B).
\tag{2}
$$
We require $\operatorname{Ext}^1(B,G)=\operatorname{Ext}^2(G,B)=0$ and that $K$ be slope-stable on $X$ and locally free with stable restriction along $C$.

If the Albanese image has dimension one, let $f:X\to D$ be the connected-fibre part of the Stein factorization of the Albanese map. The curve $D$ is smooth. Pullback gives an isomorphism $H^1(\mathcal O_D)\to H^1(\mathcal O_X)$. It is injective by connected fibres and surjective because the Albanese map already induces an isomorphism in degree one on structure sheaf cohomology. Keep $B=\mathcal O_X^v$ and pull back a smooth parameter family of bundles on $D$ passing through $\mathcal O_D^v$ and covering all its first-order deformations. Such a family is given by a smooth atlas of the bundle stack on the curve, smooth by vanishing of $\operatorname{Ext}^2$. Since the tangent map is pullback on $H^1(\mathcal O)$ tensored with matrices, (2) follows. If the Albanese image has dimension zero, a point suffices.

For Albanese image of dimension at least two, use instead
$$
B=P_1\oplus\cdots\oplus P_v
$$
for a general tuple of topologically trivial line bundles. By Green–Lazarsfeld generic vanishing [2, Theorem 1], $H^1(P_i^{-1}P_j)=0$ for every $i\ne j$. The exceptional subsets are proper since each difference map to $\operatorname{Pic}^0(X)$ is surjective. Thus variation in the product of Picard varieties covers all of $\operatorname{Ext}^1(B,B)$. The required evaluation sequence exists for a general tuple. Near the trivial tuple the spaces $\operatorname{Hom}(B,G)$ form a vector bundle by $H^1(G)=0$ and base change, and both required Ext vanishings persist. In this total space the conditions of surjectivity, slope stability of the kernel, local freeness along $C$ and stability of the restriction are open. They hold at our starting sequence, so their image in the parameter space contains a nonempty open. Intersect it with the generic vanishing open.

## 4. Smooth comparison in both directions

Consider the stack of sequences (1) with moving $t\in T$ and moving slope-stable torsion-free end terms, using the specified middle bundle $B_t$. The map forgetting all but $G$ is smooth at our sequence. Locally one chooses $t$ smoothly, then a homomorphism $B_t\to G$ in a vector bundle by the vanishing of $\operatorname{Ext}^1(B,G)$, subject to open conditions. The map remembering only $K$ is smooth there as well, by the following lifting argument.

Take a small extension $D'\twoheadrightarrow D$ of local Artinian complex algebras with residue field $\mathbb C$ and kernel $J$ annihilated by the maximal ideal. Given a sequence over $D$ and a flat lift $K'$ of its kernel, choose any lift of $t$ and hence a lift $B'$ of its middle bundle. The obstruction to lifting the inclusion into $B'$ is the class of the extension obtained by pulling back
$$
0\to B\otimes J\to B'\to B_D\to0
$$
along $K'\to K_D\to B_D$. This class belongs to
$$
\operatorname{Ext}^1_{X_{D'}}(K',B\otimes J)
  =\operatorname{Ext}^1_X(K,B)\otimes J
$$
by derived restriction to the closed fibre and flatness of $K'$. Changing the lifted parameter by a tangent vector with coefficients in $J$ changes the obstruction by its Kodaira–Spencer class pulled back along $\iota$. Indeed the difference of the two middle extensions is given by the first-order change of their transition matrices, pulled back from the closed fibre, and the obstruction is their pullback along the given inclusion. From (1) and $\operatorname{Ext}^2(G,B)=0$ we have a surjection
$$
\operatorname{Ext}^1(B,B)\twoheadrightarrow\operatorname{Ext}^1(K,B).
$$
Together with (2) this lets us cancel the obstruction. The resulting lifted map is injective with flat cokernel by the local flatness criterion. This supplies the required sequence and proves smoothness by the infinitesimal criterion.

The sequence stack here can equally be constructed over the stack of $G$ and $T$ as the indicated open in a Hom bundle. All maps are locally of finite type. Passing to smooth charts and then to the stable moduli schemes preserves smooth equivalence, since the stable stacks are scalar gerbes. Twisting identifies the moduli near $G$ with those near $F$. Thus $K$ and $F$ have the same singularity type in their respective moduli schemes. We need only this smooth equivalence, without any assertion that the two moduli spaces are isomorphic.

Starting from $I_Y$, apply the procedure along the same curve at every step. The stalkwise projective dimension drops whenever positive since $B$ is locally free. The resulting slope-stable vector bundle has the required singularity type, proving assertion 2.

## References

1. *Murphy's Law for slope-stable vector bundles on varieties of irregularity zero*, companion manuscript.
2. M. Green and R. Lazarsfeld, [Deformation theory, generic vanishing theorems, and some conjectures of Enriques, Catanese and Beauville](https://www.math.stonybrook.edu/~cschnell/pdf/references/GreenLazarsfeld1.pdf), Inventiones Mathematicae **90** (1987), 389–407.
