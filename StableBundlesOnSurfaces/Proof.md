# Arbitrary projective schemes in stable bundle moduli on simply connected surfaces with ample cotangent bundle

*Research argument. The comparison on the starting hypersurface uses the companion results [1, 2], which require independent review.*

## 1. Statement

**Theorem.** For every complex projective scheme $W$ there is a smooth complete intersection surface $S$ in projective space, simply connected with ample cotangent bundle and $\operatorname{Pic}(S)=\mathbb Z[\mathcal O_S(1)]$, and a Hilbert polynomial $Q$ such that
$$
W\ \hookrightarrow\ M_S(Q)
$$
is an open and closed immersion into the projective moduli scheme of Gieseker-semistable sheaves. Every object on these components is a slope-stable vector bundle. They have fixed determinant, the same numerical Chern classes and a universal family. For connected $W$ this realizes precisely a connected component, including its nilpotents.

More generally, for a projective scheme $W$ with a very ample polarization and **any finite list** of polynomials $P$, one can choose one such surface so that every full Simpson stack $\mathcal M_W(P)$ and projective Simpson scheme $M_W(P)$ in the list occurs as an open and closed substack and subscheme
$$
\mathcal M_W(P)\ \hookrightarrow\ \mathcal M_S(Q_P),
\qquad
M_W(P)\ \hookrightarrow\ M_S(Q_P).
$$
The image consists of vector bundles, and stability on $W$ corresponds exactly to slope stability on the image. Strictly semistable objects and their automorphisms are retained. The surface and the numerical invariants are allowed to depend on the input list.

Coskun, Huizenga and Kopper [3] constructed examples with arbitrarily many connected components of moduli of rank-two stable bundles on surfaces of Picard rank one. The assertions here prescribe the scheme structure of components. They impose no rank bound.

The dimension of the host in this theorem is optimal for unrestricted singularities. Deformations of a stable bundle on a smooth projective curve are unobstructed since $\operatorname{Ext}^2$ vanishes. On the surfaces here even the orders of nilpotence on single-point components can be prescribed arbitrarily, by taking $W=\operatorname{Spec}\mathbb C[t]/(t^k)$.

## 2. Restriction of components

Let $X$ be smooth projective of dimension $n\ge3$ with very ample polarization $A$. Suppose we have a bounded, finite-type, saturated open and closed substack $\mathcal U\subset\mathcal M_X(P)$, consisting of vector bundles. Saturation means that the whole S-equivalence class of each object belongs to the substack. Assume all stable factors in Jordan–Hölder filtrations are themselves **slope-stable bundles**. These factors range over a bounded family, since they have the same reduced polynomial and bounded ranks. Subquotients in these filtrations are bundles as extensions of bundles.

**Restriction lemma.** For all sufficiently large $d$, restriction to any smooth connected divisor $D\in |A^d|$ gives an open and closed immersion
$$
\mathcal U\to\mathcal M_D\big(P(t)-P(t-d)\big)
$$
with saturated image. It also induces an open and closed immersion on the projective moduli schemes. Stable factors stay slope-stable.

**Proof.** First take $d$ large enough to apply Langer's effective restriction theorem [4, Theorem 5.2] to all stable factors of rank at least two. Its bound is uniform since the ranks and numerical discriminant intersections are bounded, the polarization is fixed, and the restrictions of vector bundles are torsion-free. Line bundles restrict to line bundles. The restricted filtrations remain exact. Every factor has polynomial transformed by the same difference operator, so all reduced polynomials still agree. The restricted filtrations are therefore Jordan–Hölder filtrations.

For any two bundles $E,F$ in our bounded families, including factors and the terms of these filtrations, require
$$
H^i(X,E^\vee\otimes F\otimes A^{-d})=0,\qquad i=0,1,2.
\tag{1}
$$
This follows by duality and uniform Serre vanishing since $n-i>0$. Thus
$$
\operatorname{Ext}^i_X(E,F)\longrightarrow
\operatorname{Ext}^i_D(E|_D,F|_D)
\tag{2}
$$
is an isomorphism for $i=0,1$ and injective for $i=2$. Only injectivity is needed in degree two. This is what permits the last cut from a threefold to a surface.

The Hom isomorphism holds on arbitrary flat families in the range. Indeed on Noetherian charts the derived relative pushforward of the negative twist in (1) is perfect and has derived base change. The vanishing on fibres in degrees zero and one, with no negative cohomology, gives local representatives with no terms in those degrees or below, by splitting unit entries. Therefore the relative spaces of maps agree after arbitrary base change by the restriction triangle. In particular isomorphisms and their inverses extend uniquely. Restriction is a monomorphism of stacks.

To see formal étaleness, take a small extension of local Artinian algebras and a lift on $D$ of the restriction of a given bundle on $X$. Deformations of a bundle $E$ have obstruction in $\operatorname{Ext}^2(E,E)$ tensored with the small-extension kernel, with lifts when they exist forming a torsor under $\operatorname{Ext}^1$ after fixing the reduction. These facts and compatibility with restriction follow by lifting transition matrices on an affine trivializing cover. Failure of the cocycle identity on triple intersections gives the obstruction, and differences of lifts give the degree-one classes. On $D$ the obstruction vanishes, hence by (2) it vanishes on $X$. Adjust the lift on $X$ by the degree-one isomorphism to obtain the specified lift on $D$. The open source conditions persist under small extensions. The monomorphism is therefore an open immersion by the infinitesimal criterion for étaleness on finite-type charts.

To prove saturation, take any object on $D$ S-equivalent to a restriction. Its stable factors are the restricted stable factors of the original bundle. Since all are bundles, every successive extension is again a bundle. Reconstruct the filtration upstairs in its chosen order. At each step the isomorphism of $\operatorname{Ext}^1$ in (2) provides the extension. In making the uniform choice in (1) one includes all semistable bundles with this reduced polynomial and bounded ranks, a bounded family, so the intermediate extensions are covered even when the filtration order changes. The reconstructed object is S-equivalent to the given object upstairs and belongs to $\mathcal U$ by its saturation. This proves saturation of the image.

Finally the source moduli scheme is proper as an open and closed part of the projective Simpson scheme. Its image in the target moduli scheme is closed, and its inverse image on the target stack equals the open image on underlying points by saturation. The good quotient topology gives openness on the moduli scheme. Restriction of a good quotient to a saturated open and closed subset is a good quotient there. Hence uniqueness identifies the source moduli scheme with this whole open and closed subscheme. This proves the lemma.

## 3. Choosing the surface

For the first assertion start with the hypersurface and vector bundle components of [1], using $\operatorname{Hilb}^1(W)=W$. For the second start with [2]. In both cases the starting smooth hypersurface $H\subset\mathbf P^N$ may be taken with $N\ge6$, ample canonical bundle, trivial fundamental group and Picard group generated by the hyperplane bundle. In [2] every Jordan–Hölder factor in the image is a slope-stable vector bundle. The construction uses common twists for all factors of each prescribed polynomial. Thus the restriction lemma applies to each substack. In the first case the universal family restricts to a universal family on the image at each cut by the stack identification.

Cut successively by $N-3$ general ambient hypersurfaces of degrees $d_1,\ldots,d_{N-3}$ chosen sufficiently large at each step. The last dimension is two. The restriction lemma preserves all the indicated components at every step, and its bounds may be imposed for the finite list simultaneously. For clarity concerning the general choices, the bounds at each step can also be imposed over the family of previous smooth partial intersections of the already fixed degrees. The bundles to be restricted and their stable factors come by restriction of bounded families on $H$, so their restrictions and all pairs of them form bounded families over the finite-type parameter space of previous cuts. Their numerical intersections are bounded and relative Serre vanishing gives uniform bounds for (1). For lifting reordered extensions it suffices to include upstairs all orders of successive extensions of the original bounded family of factors, with length bounded by rank. These form bounded families, either by the semistable polynomial bound or by successive extension stacks. Each such extension on $H$ restricts to the corresponding intermediate terms wherever needed, by the same degree-one comparison at the preceding cuts. Equivalently one can include at each stage all semistable bundles of the finitely many intermediate polynomials in the relative moduli over the previous cuts. Thus degrees can be fixed before taking the general tuple of hypersurfaces.

By Xie's theorem on ample cotangent bundles [5], the intersection $B$ of the $N-3$ **additional** general hypersurfaces in $\mathbf P^N$ has ample cotangent bundle once all the degrees are sufficiently high, since $N-3\ge N/2$. The degrees may grow successively. The starting equation of $H$ is allowed to be special. The surface $S=H\cap B$ is smooth by Bertini and its cotangent bundle is a quotient of $\Omega_B^1|_S$, hence ample.

The Lefschetz theorems preserve trivial fundamental group through the last cut and preserve the Picard group through the threefold stage. On the last smooth threefold the canonical bundle is ample by adjunction. For large final degree the cutting line bundle is the product of two very ample line bundles and its tensor product with the canonical bundle has a nonzero section. The Noether–Lefschetz theorem of Brevik and Nollet [6, Theorem 1] makes restriction of the Picard group an isomorphism for a very general last divisor. Ambient equations give the complete system there by the complete intersection resolution, or by increasing the last degree and applying Serre vanishing. This very general choice is compatible with the open conditions on the tuple by taking the earlier equations general first. We obtain $\operatorname{Pic}(S)=\mathbb Z[\mathcal O_S(1)]$. Numerical Chern invariants and the determinant are fixed by the common Hilbert polynomial on this surface by Riemann–Roch. This finishes the construction.

## References

1. *Every projective scheme as a union of components of a moduli space of slope-stable vector bundles*, companion manuscript.
2. *All Simpson moduli of a projective scheme on one smooth hypersurface, using only vector bundles*, companion manuscript.
3. I. Coskun, J. Huizenga and J. Kopper, [Disconnected moduli spaces of stable bundles on surfaces](https://bpb-us-e1.wpmucdn.com/sites.psu.edu/dist/1/167257/files/2023/06/manycomponents.pdf).
4. A. Langer, [Semistable sheaves in positive characteristic](https://annals.math.princeton.edu/wp-content/uploads/annals-v159-n1-p04.pdf), Annals of Mathematics **159** (2004), 251–276, Theorem 5.2.
5. S.-Y. Xie, [On the ampleness of the cotangent bundles of complete intersections](https://arxiv.org/abs/1510.06323), Inventiones Mathematicae **212** (2018), 941–996.
6. J. Brevik and S. Nollet, [Moishezon’s theorem and degeneration](https://doi.org/10.1016/j.jalgebra.2019.10.028), Journal of Algebra **544** (2020), 463–482, Theorem 1.
