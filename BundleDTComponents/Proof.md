# Donaldson–Thomas contributions from components of vector bundles on the same threefold

*Written research argument pending independent verification. The stability input is the complete-kernel theorem of [1–3].*

Let $X$ be a connected smooth projective complex threefold with $K_X\simeq\mathcal O_X$ and $H^1(X,\mathcal O_X)=0$. Fix any very ample polarization. Stability of sheaves means Gieseker stability for this polarization unless slope stability is specified.

## 1. Statement and scope

**Theorem.** Given any finite list of Hilbert polynomials, there is one Fourier–Mukai autoequivalence $\Phi$ of $X$ with the following properties.

* For every listed polynomial $P$, the **entire** stack of pure semistable sheaves of polynomial $P$ is identified with a saturated open and closed substack of a semistable sheaf stack on the same $X$. Every target object in that image is a vector bundle. Stable objects correspond exactly to slope-stable bundles in the image. The corresponding projective moduli schemes are isomorphic to unions of connected components.
* These identifications lift to equivalences between the corresponding derived open substacks of the stack of perfect complexes. They preserve the complexes of morphisms between any two objects, with their compositions. One can prescribe any lower bound for the ranks of the nonzero outputs.
* For a numerical class in the given range, its generalized Donaldson–Thomas invariant is the Joyce–Song contribution of the indicated union of components at the transformed class. If there are no strictly semistable objects in the source class, this is the ordinary weighted Euler characteristic of a projective union of components consisting entirely of slope-stable bundles.

One can require the same equivalence to work also on **all** zero-dimensional sheaves of arbitrary length. There is then a single primitive numerical class $b$ of positive rank and a specified union of components $\mathcal B_r$ of bundles of class $rb$ for each $r\ge1$, giving
$$
\overline{\mathrm{DT}}(\mathcal B_r)
=-\chi_{\rm top}(X)\sum_{d\mid r}d^{-2}.
$$
In particular the multiple-cover transform of these contributions is constant in every positive degree. In length one the stable moduli component is $X$ itself. In higher lengths the stack remembers all extensions of the corresponding stable bundles.

Joyce and Song already used iterated spherical twists to pass from bounded families of sheaves to bundles and open substacks of bundles [4, Corollary 8.5 and proof of Theorem 5.3]. The extra ingredient here is control of **stability and all semistable filtrations**. This gives entire projective components, allows the use of the ordinary Gieseker counting problem at the target, and permits uniformity in the length in the point case. Other components at the target class could contribute as well.

## 2. A single derived operation

Write $T_{\mathcal O_X}$ for the Seidel–Thomas spherical twist [5]. Serre duality and the hypotheses give the spherical property of $\mathcal O_X$. Use the autoequivalence
$$
A_m(F)= T_{\mathcal O_X}(F(m))[-1]
 =\operatorname{Cone}\big(R\Gamma(F(m))\otimes\mathcal O_X\longrightarrow F(m)\big)[-1].
$$
Its integral kernel is $\mathcal I_\Delta\otimes p_1^*\mathcal O_X(m)$ with first projection the source. For globally generated $F(m)$ with vanishing higher cohomology this is the ordinary complete evaluation kernel $K_m(F)$. Its numerical action and action on Hilbert polynomials are
$$
a_m(v)=\chi(v(m))[\mathcal O_X]-v(m),\qquad
P\longmapsto P(m)P_{\mathcal O_X}(t)-P(t+m).
$$
In particular $a_m$ is an integral automorphism of the numerical group preserving the Euler form.

For each given polynomial include the finitely many smaller polynomials proportional to it that can occur in semistable filtrations. Finiteness follows by bounding the positive integral multiplicity. Include also the polynomial of one point. Take $m$ sufficiently large for the bounded semistable families in this list. The facts used at a single step are as follows.

1. Evaluation is surjective and the higher cohomology vanishes on all these twists. Thus $A_m$ is exact on short exact sequences in the range.
2. For a stable sheaf of positive rank the resulting kernel is slope-stable by [1]. For a stable sheaf on a divisor the same conclusion follows from [2]. For a stable sheaf of dimension at most one the kernel is Gieseker-stable by [3, §2]. All kernels have positive rank.
3. Proportional Hilbert polynomials remain proportional. Thus a Jordan–Hölder filtration maps to a Jordan–Hölder filtration and the functor preserves semistability and detects stability within these semistable categories.

At the next step repeat for the new finite list, increasing the twist as needed. After three steps all outputs are locally free, since each kernel lowers the stalkwise projective dimension by one until it is zero. The final simple factors are slope-stable of the same slope within each reduced polynomial. Hence the final objects are slope-semistable, with slope stability exactly for the original stable objects. The final rank is the value of the preceding positive-rank polynomial at the last twist minus its rank. It can exceed any prescribed bound simultaneously on this list.

All these steps also work for arbitrary successive extensions of point sheaves, with **no** bound on length. Indeed the family of simple factors at each stage is bounded, being parametrized by $X$. The two cohomological conditions in step 1 propagate through extensions by the long exact sequence and lifting of sections. Exactness and the filtration argument then give the required conclusions for these extensions. Put $\Phi=A_{m_3}A_{m_2}A_{m_1}$ and denote its numerical action by $a$.

## 3. Components, derived families and flags

Recall the derived moduli stack of perfect complexes [6]. A semistable sheaf locus means the derived open defined by the condition on geometric fibres of being a sheaf in degree zero, pure and semistable with fixed polynomial. This is open by openness of relative Tor amplitude zero on the proper family and openness of purity and semistability for flat sheaves. Its classical truncation is the usual stack of flat families. The Fourier–Mukai kernels above, and the kernels of their inverses, operate relatively over any derived base by derived pullback, tensor and proper pushforward. The convolution identities pull back from $X\times X$, so these operations are mutually inverse and compatible with base change. In particular the image is derived open. The same reasoning works on the subloci of fixed numerical class, which is locally constant in flat families.

For closedness, work first with the classical truncations. If two ends of a short exact sequence are in the image, apply the inverse equivalence to its triangle. Its outer terms are sheaves in degree zero, so the middle term is a sheaf in degree zero and is an extension of the original ends. For ends coming from a common reduced polynomial and with total polynomial in our range, this is a semistable sheaf in the required stack. This also proves extension closure for the point category in all lengths. Consequently every sheaf S-equivalent to an image object lies in the image, by successively lifting its stable factors. Likewise every subobject and quotient in the semistable category of that object comes from a subobject and quotient in the original category. Here we use the included smaller polynomials. For families, the fibrewise statements suffice by openness and the inverse integral transform. A triangle of flat families of sheaves with the indicated terms is a short exact sequence on a classical base. Equivalently one can work with flags of triangles on derived bases, restricting by the stated open conditions on their terms.

The induced morphism of projective moduli schemes has closed image by properness, and its inverse image on the target stack is exactly the given open by S-equivalence saturation. Hence the stack image is open and closed. Restriction of a good quotient to a saturated open and closed locus is a good quotient. Uniqueness identifies the source moduli scheme with that open and closed subscheme, including nilpotents. These arguments also apply after fixing numerical classes. Derived openness and closedness depend on the underlying topological space, so the derived image is open and closed in the indicated semistable locus. This conclusion concerns closedness relative to that locus.

## 4. Counting on the specified components

Here is the precise meaning of the contribution in the theorem. In the notation of the Hall-algebra construction of Joyce and Song [4, §§3 and 5], restrict the logarithm stack function of the target class $a(v)$ by its **middle object** to the indicated open and closed union. Then integrate in the usual Joyce–Song convention. The restriction commutes with the virtual-rank projectors on stack functions, since taking stabilizer subtori leaves the base object unchanged. In particular this is a summand of the generalized invariant.

More explicitly, the logarithm in class $v$ sums over ordered decompositions into $\ell$ nonzero classes of the same reduced polynomial with coefficient $(-1)^{\ell-1}/\ell$. A term parametrizes filtrations with these successive semistable quotients, mapped to their total object. In the target, once the total object is in the specified components, **every** such filtration is in the image by §3. Conversely every source filtration gives a target filtration. The classes match individually by $a$, including when the same Hilbert polynomial supports several distinct numerical classes. Consequently the restricted logarithm is the transport of the source logarithm, as a stack function with all stabilizer actions. All lengths are finite in each class by the bound on multiplicities.

For the integration step, on these open loci the ambient sheaf-stack Behrend functions correspond, by locality under open immersions and invariance under isomorphisms [4,7]. The stabilizer groups, their actions and the identifications of endomorphism algebras agree by full faithfulness on families. Thus passage to virtual indecomposables and weighted integration give the same coefficient, with basis element relabelled from $v$ to $a(v)$. In the absence of strictly semistables the assertion also follows directly by the isomorphism of the stable moduli schemes and intrinsicness of the Behrend function. We use numerical invariants, without any compatibility assertion for chosen orientations.

For the point class $p$, put $b=a(p)$. The class $p$ pairs to one with $\mathcal O_X$, proving primitivity of both classes. The uniformity established in §2 allows a single $a$ in every length. Now [4, equations (6.19)–(6.20)] gives the formula of §1 and its multiple-cover transform. Moreover the convolution kernel of $\Phi$ is itself a vector bundle on $X\times X$. Its derived fibres over the first factor are the bundles $\Phi(k(x))$, so the assertion follows from the fibre criterion for flatness and local freeness. It is a universal family over the component identified with $X$.

## 5. The ideal-sheaf series as bundle counts

Every ideal sheaf of a subscheme of dimension at most one is rank-one torsion-free and stable. The corresponding Hilbert schemes for a fixed Hilbert polynomial of the subscheme are exactly the rank-one torsion-free moduli with trivial determinant and the corresponding polynomial. To recall the family identification, the canonical map to the determinant is the usual rank-one inclusion on fibres. Relatively, off the non-locally-free locus it is the determinant identification. The complement has fibrewise codimension at least two, so this map extends uniquely by relative depth at least two in the target line bundle, and agrees on every fibre by uniqueness there. The cokernel is flat by fibrewise injectivity. A fibrewise trivial determinant comes from the base, so untwisting gives an ideal on the product, independently of any choice of trivialization. Conversely the ideal recovers the original family up to such a line bundle twist. Trivial determinant is an open and closed condition here since $H^1(\mathcal O_X)=0$.

Consequently, for any finite list of these Hilbert schemes their ideal-sheaf counts can be read on projective unions of components consisting entirely of slope-stable bundles, with a common autoequivalence for the list. In particular for each $r$ take the union $Z_r$ corresponding to the ideals of $r$ points, allowing the equivalence to vary with $r$. Writing $\nu$ for the scheme Behrend function, [8] gives
$$
\sum_{r\ge0}\chi(Z_r,\nu_{Z_r})q^r
=\prod_{j\ge1}(1-(-q)^j)^{-j\chi_{\rm top}(X)}.
$$
Here $Z_0$ is a point. The uniform statement for all lengths in §1 concerns the **quotient sheaves** of dimension zero. Their ideals in this last formula can require different twists.

## References

1. *Gieseker stability detected by slope stability of one complete evaluation kernel*, companion argument.
2. *Complete evaluation kernels of pure sheaves in codimension one*, companion argument.
3. *All Simpson moduli of a projective scheme on one smooth hypersurface, using only vector bundles*, companion argument.
4. D. Joyce and Y. Song, [A theory of generalized Donaldson–Thomas invariants](https://arxiv.org/abs/0810.5645).
5. P. Seidel and R. Thomas, [Braid group actions on derived categories of coherent sheaves](https://arxiv.org/abs/math/0001043).
6. B. Toën and M. Vaquié, [Moduli of objects in dg-categories](https://arxiv.org/abs/math/0503269).
7. K. Behrend, [Donaldson–Thomas invariants via microlocal geometry](https://arxiv.org/abs/math/0507523).
8. K. Behrend and B. Fantechi, [Symmetric obstruction theories and Hilbert schemes of points on threefolds](https://arxiv.org/abs/math/0512556).
