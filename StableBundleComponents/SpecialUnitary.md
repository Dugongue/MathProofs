# Trivial determinant, prescribed Brauer obstruction and special unitary instantons

*Written proof pending independent review, conditional on the hypersurface input in §1.*

**Theorem.** Fix a nontrivial finite group $G$, a finite list of connected nonempty complex projective schemes $W_i$ and classes $\alpha_i\in H^2_{\mathrm{\acute et}}(W_i,\mathbb{G}_m)_{\mathrm{tors}}$. There is a smooth connected projective surface $S$ with ample cotangent and $\pi_1(S)=G$, and common integers $N,c_2$, with the following properties.

* Each $W_i$ occurs as a distinct entire connected component of the projective Gieseker moduli for the canonical polarization with rank $N$, trivial determinant and second Chern number $c_2$, including all nilpotents. These remain components without the determinant condition. Every point represents a slope-stable bundle.
* The scalar gerbe over $W_i$ has class $\alpha_i$. This fixes the isomorphism class of the determinant. With a chosen trivialization one gets a $\mu_N$-gerbe whose extension of band to $\mathbb{G}_m$ has class $\alpha_i$.
* For every bundle $B$ on these components $H^0(S,\operatorname{End} B\otimes\Omega_S^1)=0$. The components persist with zero field in semistable Higgs moduli.
* The expected complex dimension with determinant fixed can be made arbitrarily negative.

Thus for a negative Kähler–Einstein metric on $S$ the spaces $W_i(\mathbb C)$ occur as compact components of the **same** moduli space of irreducible anti-self-dual $\mathrm{SU}(N)$ connections. This topological assertion forgets nilpotents. Rank and surface vary with the data.

Pairing a moving bundle with the dual of a rigid one of the same determinant cancels their degrees. On different factors it leaves a nontrivial line bundle. We permute the factors and take an étale direct image to cancel the line bundle itself. A second rigid pair removes mixed first extensions between translates.

## 1. The input

Use the hypersurface stage of the [Brauer construction](Brauer.md) for the list enlarged by a reduced point with zero class, choosing a common even rank for the initial twisted bundles. We use the following conclusions.

There is a simply connected smooth hypersurface $X$ of dimension at least three, with $K_X$ ample and $\operatorname{Pic}(X)=\mathbb Z[H]$ for the hyperplane class. There are components $W_i$ with the specified scalar gerbes, together with a separate reduced point, all consisting of slope-stable bundles of the same polynomial. Write $E$ for the variable bundle and $F$ for the bundle at the extra point. They have common even rank $r$ and common determinant $D=\mathcal O_X(cH)$ with $c\ne0$. In particular $\operatorname{Ext}^1_X(F,F)=0$, since the tangent space at a stable bundle is its first self-extension group.

We can require
$$
H^0(X,\operatorname{End} E\otimes\Omega_X^1)
=H^0(X,\operatorname{End} F\otimes\Omega_X^1)=0. \tag{1}
$$
In the last evaluation sequence $0\to E\to V\otimes\mathcal O_X\to U(m)\to0$, choose $m$ so large that $\operatorname{Ext}^1_X(U(m),\Omega_X^1)=0$ by duality and uniform Serre vanishing. Then $\operatorname{Hom}(E,\Omega_X^1)=0$ since $H^0(X,\Omega_X^1)=0$. Tensor the inclusion of $E$ with $\Omega_X^1$ to obtain (1). This applies equally to $F$ and gives the same vanishing for endomorphisms of its dual. The last twist makes $c$ strictly negative. Any input satisfying these conditions suffices.

## 2. A bundle on a free cover

Choose a simply connected smooth surface $Y$ with $K_Y$ ample and free $G$-action. In the projective space of sufficiently many copies of the regular representation each nonidentity element fixes a union of eigenspaces of codimension greater than two. Take general invariant equations of sufficiently large degrees divisible by $|G|$ down to dimension two. The systems are base point free by products of translates of linear forms. Bertini and the dimension count on each fixed locus give a smooth free complete intersection. Lefschetz and adjunction give the remaining assertions.

Write $s=|G|$, choose $h\ne1$ in $G$, and put
$$
Z=Y\times X^G\times X^G,\qquad T=Z/G,\qquad p:Z\to T.
$$
Here each $X^G$ is a product indexed by $G$, acted on by left translation of indices. The action on $Y$ makes $p$ finite étale. Thus $Z$ is simply connected, $\pi_1(T)=G$ and $K_T$ is ample since its pullback is $K_Z$. Use the canonical polarizations throughout. Write $p_{j,g}$ for projection to position $g$ of block $j$.

Form
$$
A(E)=p_{1,1}^*E\otimes p_{1,h}^*F^\vee
      \otimes p_{2,1}^*F\otimes p_{2,h}^*F^\vee,
\qquad B(E)=p_* A(E).
$$
The ranks are $R=r^4$ and $N=sR$. This commutes with base change and has scalar weight one in $E$.

Each $A(E)$ is slope-stable. Take Hermite–Einstein connections on the stable factors for their canonical classes. The product Kähler form represents the canonical class of $Z$ and the external tensor connection is Hermite–Einstein by addition of the contracted curvatures. Its holonomy representation is irreducible since loops in the individual factors give independent holonomy actions and the external tensor product of irreducible unitary representations is irreducible. Apply the Kobayashi–Hitchin correspondence [1].

In each block the list of slopes on $X$ has a unique positive entry and a unique negative entry, with zero elsewhere. No nonidentity translation preserves this list. For any $E,E'$ and $g\ne1$, each block has a position with source slope strictly larger than target slope in comparing $A(E)$ with $g^*A(E')$. The Hom group on that factor vanishes by semistability. Künneth, with two such factors, gives
$$
\operatorname{Ext}^j_Z(A(E),g^* A(E'))=0\qquad(j=0,1). \tag{2}
$$
It also gives $\operatorname{Hom}_Z(A(E),g^* A(E')\otimes\Omega_Z^1)=0$, since each summand of $\Omega_Z^1$ modifies only one factor. For $g=1$ and $E'=E$ the latter vanishing follows from (1) and the absence of one-forms on the simply connected factors.

Now $p^*B(E)$ is the direct sum of the translates. They are stable, of equal slope and pairwise nonisomorphic. Summing the translates of a Hermite–Einstein connection for an invariant product form gives an equivariant Hermite–Einstein connection, so $B(E)$ is polystable. Adjunction and (2) give simplicity, hence stability. The same calculation with $\Omega_T^1$ gives absence of fields on $T$. For $E\not\simeq E'$ the identity summand of Hom vanishes too, so distinct points stay distinct.

The determinant formula for a finite étale direct image gives
$$
\det B(E)=\operatorname{Nm}_p(\det A(E))\otimes(\det p_*\mathcal O_Z)^R .
$$
Indeed, in local sheets the determinant multiplies the determinants and picks up the sign of the permutation raised to $R$. This sign disappears since $R$ is even. In each block the determinant upstairs contributes a pullback of $D^{r^3}$ and a pullback of $D^{-r^3}$ at a translated position. Their norms cancel since norm is unchanged by a deck transformation. Thus $\det B(E)\simeq\mathcal O_T$. The polynomial is common to the whole list by the projection formula for $p$, the product expression for $K_Z$ and Künneth.

## 3. Comparing deformations

The exact functor $E\mapsto B(E)$ induces isomorphisms on self-Ext in degrees zero and one and an injection in degree two. In fact its map on Ext, projected by adjunction onto the identity summand of
$$
\operatorname{Ext}^j_T(B(E),B(E))
=\bigoplus_{g\in G}\operatorname{Ext}^j_Z(A(E),g^*A(E)),
$$
is exterior product with identities. This follows by pulling an extension back to the sheets and projecting onto the original sheet. Künneth gives a split injection in every degree on this summand. In degrees zero and one it is onto that summand by simplicity and rigidity of $F,F^\vee$ and vanishing of $H^1(\mathcal O)$ on the remaining factors. Equation (2) handles the others.

Here are details of how we use this test, also for the cuts below. For a small extension of local Artin rings with residue field $\mathbb C$ and kernel $I$, lifting the transition matrices of a bundle gives an obstruction in self-$\operatorname{Ext}^2\otimes I$ by the triple-overlap errors. It is compatible with our operations. Pullback restricts errors, tensoring with the fixed factors tensors errors with identities, and étale direct image takes the block sum on étale charts splitting the cover. One can use Čech refinements since coherent cohomology agrees in the étale and Zariski topologies. If the output lifts, injectivity kills the input obstruction. Lifts with fixed reduction up to isomorphism form a torsor for self-$\operatorname{Ext}^1\otimes I$. Adjusting by the isomorphism in degree one gives a lift matching any specified output lift uniquely up to isomorphism. Infinitesimal automorphisms agree by degree zero.

Stable stacks are scalar gerbes over the stable loci. Over local Artin bases as above these gerbes split étale locally and hence globally by strict henselianity, and line bundles on the base are trivial. Scalars lift over small extensions. Thus the induced map of stable moduli schemes is formally étale at closed points, hence étale by the finite-type criterion. Injectivity on geometric points makes it an open immersion (equivalently check the diagonal on closed points). Its image is closed in the projective semistable scheme by properness of each $W_i$. The map between the scalar gerbes on the identified loci is an equivalence since it preserves the band isomorphically, as is seen after local trivialization. This proves the assertion about $\alpha_i$ on $T$.

## 4. Cutting down while retaining the canonical polarization

Set $m=\dim T$ and take a very ample power $L$ of $K_T$. Cut successively by $m-2$ general divisors from $|L^{d_j}|$ with degrees sufficiently large in order. On each smooth intermediate variety $V$, adjunction makes $K_V$ a positive power of $K_T|_V$. Stability for the restricted polarization therefore means canonical stability.

For a cut $J\subset V$ with $\dim V\ge3$, Langer's restriction theorem [2, Theorem 5.2] ensures stability of all restrictions for sufficiently high degree, uniformly by bounded ranks and discriminants. For every pair $B,B'$ in the current families,
$$
H^i(V,B^\vee\otimes B'(-J))=0\quad(0\le i\le2)
$$
by duality and uniform Serre vanishing. This gives the Ext comparison in §3 and ensures that isomorphisms of restrictions lift along with their inverses. The same argument now gives entire components with the same scalar gerbes.

For $M=\operatorname{End}B$ also require $H^1(V,M\otimes\Omega_V^1(-J))=0$ and $H^2(V,M(-2J))=0$. The restriction sequence first gives $H^0(J,(M\otimes\Omega_V^1)|_J)=0$ and the sequence for $M(-J)$ gives $H^1(J,M|_J(-J))=0$. The conormal sequence then proves absence of fields on $J$. These vanishings also apply uniformly. In the open substack where the underlying bundle belongs to our components every relative field is zero, even on nonreduced bases. Indeed the perfect relative section complex has no negative or degree-zero fibre cohomology, so locally it can be represented in strictly positive degrees by splitting unit entries. The underlying bundles are stable, so this identifies the open substack with our scalar gerbes. For the coarse semistable Higgs moduli the open is saturated since all these objects are stable, and the image is closed by projectivity of $W_i$ and separatedness. This proves the Higgs assertion.

Degrees can be chosen before taking the general tuple. At each step use the finite-type family of smooth previous intersections of the degrees already chosen. The bundles come from bounded families on $T$, the numerical intersections are fixed within each family of cuts, and relative Serre vanishing after finite stratification gives uniform bounds. Xie's theorem [3, Theorem 1.2] applies to the common very ample $L$ since $m-2>m/2$. It gives ample cotangent on the resulting surface $S$. Lefschetz gives $\pi_1(S)=G$. In particular $H^1(S,\mathcal O_S)=0$ and the determinant has no infinitesimal variation. In families it is pulled back from the base, hence trivializable locally there. Two trivializations become isomorphic after adjoining an $N$th root of a unit. This gives the assertion on extending the band. Riemann–Roch with the common polynomial and trivial determinant fixes $c_2$.

## 5. Instantons

On the penultimate threefold $V$ write $\ell=c_1(L|_V)$ and let $d$ be the last degree. With $B$ now denoting the bundle on $V$, Riemann–Roch gives
$$
-\chi(S,\operatorname{End}_0(B|_S))
=2Nd\int_V c_2(B)\ell
 -(N^2-1)\left(\frac{d^3}{6}\int_V\ell^3+O(d^2)\right).
$$
Indeed the parentheses give $\chi(\mathcal O_S)$ by the divisor sequence. The earlier degrees are fixed, so the cubic term proves the assertion on expected dimension.

By Aubin–Yau there is a negative Kähler–Einstein metric in a positive multiple of the canonical class. Fix the trivial determinant connection. The fixed-determinant Kobayashi–Hitchin correspondence [1, 4] identifies stable bundles with irreducible unitary connections of this determinant satisfying the Hermite–Einstein equation. In degree zero the curvature has type $(1,1)$ and is primitive, precisely anti-self-duality on a Kähler surface. The fixed determinant gives structure group $\mathrm{SU}(N)$. There is only one underlying smooth principal bundle up to isomorphism for the indicated invariants, since $B\mathrm{SU}(N)$ is 3-connected with $\pi_4=\mathbb Z$ detected by $c_2$ and $S$ has real dimension four. The moduli correspondence is a homeomorphism, so the compact connected components remain such on the gauge side. This uses the given metric and makes no transversality claim.

## References

1. M. Lübke and A. Teleman, *The Kobayashi–Hitchin correspondence*, World Scientific, 1995, Chapter 4.
2. A. Langer, [Semistable sheaves in positive characteristic](https://annals.math.princeton.edu/wp-content/uploads/annals-v159-n1-p04.pdf), Annals of Mathematics **159** (2004), 251–276.
3. S.-Y. Xie, [Generalized Brotbek's symmetric differential forms and applications](https://arxiv.org/abs/1601.05133).
4. M. Toma, [Compact moduli spaces of stable sheaves over non-algebraic surfaces](https://iecl.univ-lorraine.fr/wp-content/uploads/2020/12/Toma-documenta.pdf), Documenta Mathematica **6** (2001), 11–29, Theorem 4.1.
