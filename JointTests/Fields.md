# One finite Galois interval controls the Tate assertion under base change

Let $A/K$ be a positive-dimensional abelian variety over a number field. Work inside a fixed algebraic closure. Say that $L$ is good at $\ell$ if on **every power** of $A$ all Galois-fixed classes in every $H^{2r}(r)$ are in the $\mathbb Q_\ell$-span of cycle classes defined over $L$. This is a fixed-field assertion.

Let $E/K$ be the connectedness field of $A$, the smallest extension making algebraic monodromy connected. It is finite Galois and independent of $\ell$ by Serre, as recalled by [Silverberg and Zarhin](https://arxiv.org/abs/alg-geom/9603002). Put $\Gamma=\operatorname{Gal}(E/K)$ and $c=|\Gamma|$.

**Theorem.** Either no finite extension is good at any prime, or there is a unique intermediate field $K\subseteq F\subseteq E$, Galois over $K$, such that for every finite extension $L/K$ and every prime $\ell$,
$$
 L\text{ is good at }\ell\quad\Longleftrightarrow\quad L\cap E\subseteq F .
$$
In the second case the Mumford–Tate equality holds at every prime. More precisely, in every potential Tate space the subspace of geometric algebraic classes is exactly the fixed space of $\operatorname{Gal}(E/F)$. The same holds for rational Hodge classes with their absolute Hodge action.

Inside $E$ the good fields thus form a whole interval, closed under compositum. Over arbitrary fields the test is by intersection, without a claim that intersection distributes over compositum. A single successful [fixed-field class test](Tori.md) at one prime puts us in the second case. Neither a nontrivial obstruction subgroup nor the algebraicity of the test class is asserted.

## Reducing to the base and comparing primes

An invariant geometric algebraic class descends in the span sense. Write it with finitely many cycles, take a common finite Galois extension over its field of invariance, and use normalized pushforward. This also shows that goodness anywhere implies goodness over $K$ at that prime.

Write $G$ for full algebraic monodromy at this prime and $M$ for the Mumford–Tate group. Under comparison, $G^\circ\subseteq M_{\mathbb Q_\ell}$ by Deligne. Every $G$-invariant balanced mixed tensor is a fixed class on some power by polarization. Goodness over $K$ makes it algebraic, hence fixed by $M_{\mathbb Q_\ell}$ since cycle classes are Hodge. But the pointwise stabilizer of the invariant tensors is $G$ by [the tensor bound](Tori.md). Connectedness of $M$ gives
$$
 M_{\mathbb Q_\ell}\subseteq G^\circ,\qquad M_{\mathbb Q_\ell}=G^\circ .
$$
The equality then holds at every prime by the classical independence theorem for abelian varieties. For the inclusion, absolute Hodge theorem and independence argument see [Moonen, pp. 26–29](https://www.math.ru.nl/~bmoonen/Papers/FMMTC.pdf).

For clarity, rational Hodge classes on powers of $A$ are absolute by Deligne. Choose the complex embedding once. Transport under an extension of a Galois automorphism to the complex numbers gives rational Hodge classes on the same variety, and the action on their étale realizations agrees with the Galois action at every prime. It is independent of the extension by injectivity of comparison at one prime. The action factors through $\Gamma$ because connected monodromy fixes the classes. By the equality just proved, these rational spaces after scalar extension are exactly the potential Tate spaces at every prime. The subspaces spanned by geometric cycles over $\overline K$ likewise have a common rational form by cycle comparison. Taking $\Gamma$-invariants commutes with scalar extension. Thus the fixed-field assertion over $K$ now holds at every prime.

## A copy of the regular representation on one power

Fix any prime, write $k=\mathbb Q_\ell$, $V=H^1(A_{\overline K},k)$ and
$$
 W_j=\operatorname{End}(V^{\otimes j}),\qquad P_j=W_j^{G^\circ}.
$$
Let $D$ be the connected bound of [the torus argument](Tori.md). The action of $\Gamma$ on $P_D$ is faithful because its pointwise stabilizer in the general linear group is exactly $G^\circ$. We identify the component quotient with $\Gamma$ using density of the Galois image.

Choose $v\in P_D$ with trivial stabilizer in $\Gamma$ by avoiding finitely many proper subspaces. Arrange also an invariant linear functional taking value one on $v$, for example by choosing $v$ of nonzero trace and normalizing. Then for $a=\max(1,c-1)$ the tensors
$$
 (hv)^{\otimes a}\in P_{aD}\qquad(h\in\Gamma)
$$
are independent. Indeed on this affine hyperplane the orbit consists of distinct points. For each point multiply linear forms vanishing respectively on the other points and nonzero at it, padding with the invariant functional if needed. These give the dual tests. Consequently the span $R$ is the permutation module $k^\Gamma$ under left translation, identifying the displayed vectors with delta functions.

## The algebra of geometric classes in that copy

Every $\Gamma$-equivariant linear map between potential tensor spaces $P_i,P_j$ preserves geometric algebraicity. So does every equivariant multilinear map on them, and the same holds on equivariant summands such as $R$. Indeed the spaces and summands are $G$-modules through the component quotient. Extend the map to ambient tensor spaces by equivariant projections using reductivity. The resulting map is a $G$-fixed tensor after trace duality. By goodness over $K$ it is algebraic. Contracting with algebraic inputs is realized by cycles using the polarization, as in [the single-class proof](../SingleTests/PowerTest.md). No algebraicity of the projections was needed in making the extension.

Let $B\subseteq k^\Gamma$ be the subspace corresponding to geometric algebraic classes in $R$. It contains constants by goodness over $K$. Pointwise multiplication is equivariant, so $B$ is a unital subalgebra. It is stable under left translations by Galois action on cycles and under right translations by the equivariant-map observation.

Every unital subalgebra of functions on a finite set over an infinite field consists of all functions constant on its indistinguishability classes. Indeed choose a linear combination separating the finitely many distinct classes, then interpolate their indicators. Here the equivalence is invariant under both translations. The class $N$ of the identity is therefore a normal subgroup and
$$
 B=k^{\Gamma/N}=R^N .
$$

In any $P_j$ the geometric algebraic subspace is now precisely $P_j^N$. For one direction each linear functional $\lambda$ on $P_j$ gives the equivariant map
$$
 x\longmapsto (h\mapsto\lambda(h^{-1}x)).
$$
For algebraic $x$ its image lies in $B$, so $N$ fixes $x$ by separation. Conversely the equivariant map sending $\delta_h$ to $hx$ takes the algebraic indicator of $N$ to $|N|x$ for $N$-fixed $x$. This proves the assertion. The same argument applies to the even cohomology spaces with their twists, either by exterior powers or directly by Poincaré duality on products. All maps used as tensors are on powers of the same variety.

The subgroup $N$ is intrinsically the kernel of the action on **all** geometric cycle classes, since the algebraic classes in $R$ already detect $\Gamma/N$. This description and rational comparison show independence of the prime. They also give the rational Hodge-space assertion. If using complex algebraic cycles, their classes are already realized over $\overline K$ by spreading a cycle in a connected family over $\overline K$ and specializing to a closed point, using constancy of the class in the fixed ambient variety.

## Reading the interval

For any finite $L/K$ the Galois image on the potential spaces is the action of $H=\operatorname{Gal}(E/(L\cap E))$. Indeed its fixed field in $E$ is $L\cap E$, whether or not $L/K$ is Galois. If $N\subseteq H$, every $H$-fixed class is geometric algebraic and descends in the span sense. Otherwise the indicator of $H$ in $R$ is $H$-fixed and fails to be $N$-fixed. It supplies a witness to failure already on $A^{2aD}$ in codimension $aD$. This proves the equivalence with $F=E^N$ and also uniqueness.

In particular, once the base test succeeds, all decisions concerning finite extensions reduce to the algebraic subspace of a single $c$-dimensional space. Merely knowing its dimension need not identify the subgroup.

**Corollary.** Algebraicity over $\overline K$ of the single potential Tate test class of [the torus bound](Tori.md) at one prime is equivalent to goodness over every finite extension at every prime. Indeed the test is equivalent to algebraicity of all potential classes at that prime, hence to goodness over $E$ there by descent. The interval theorem now forces $F=E$. In this case the rational Hodge conjecture holds on all powers as well, by the rational comparison above. Conversely goodness over $E$ supplies that class. This does not assume the Mumford–Tate conjecture.

## Simultaneous integral models

Use also the marked boundary data of [the degree theorem](Degrees.md) over $K$, with common root distances as there. For any intermediate field $K\subseteq J\subseteq E$, form the degree spectrum over $J$ with the **original** marks. The degrees over $K$ admitting a successful model and satisfying $L\cap E=J$ are exactly $[J:K]$ times that spectrum. Necessity is the tower law. For sufficiency apply the disjoint symmetric realization over $J$ avoiding $E$. The extension over $J$ then creates no additional intersection.

Thus in the second case the simultaneous spectrum for integral models and goodness is the union over $J\subseteq F$ of these scaled spectra. In fact this union equals the entire original model spectrum, since one can already take $J=K$. The finer description prescribes the precise component image as well. Its eventual period on each stratum is given by the divisor and ideal-class formula over $J$.
