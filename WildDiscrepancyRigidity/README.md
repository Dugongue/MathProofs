# Stable equality in the divisorial Brascamp–Lieb inequality in positive characteristic

Let $X$ be smooth irreducible of dimension $n\ge2$ over an algebraically closed field $k$ of characteristic $p>0$. Let $\pi_j:X\to Y_j$ be smooth dominant maps to smooth irreducible varieties of positive dimensions $d_j$. At a closed point $x$, write $W_j$ for the images of the target cotangent spaces in $V=T_x^*X$. Suppose positive weights $a_j$ satisfy
$$
 \sum_j a_j d_j=n,\qquad
 \sum_j a_j\dim(W_j\cap U)<\dim U\quad(0\ne U\subsetneq V).
$$

**Theorem.** Among normalized divisorial valuations $v$ with center containing $x$, equality
$$
 \sum_j a_j A_{Y_j}(v|_{k(Y_j)})=A_X(v)
$$
holds precisely for the ordinary blowup at $x$. We use log discrepancy extended by homogeneity and by zero on trivial restrictions.

This removes the characteristic restriction in the rigidity statement of the [divisorial inequality](../DivisorialBrascampLieb/README.md). The difficulty is that vanishing of differentials in residue fields need not imply constancy, and the order of an ordinary differential in the logarithmic lattice may exceed the order of its function. We use a common Frobenius root of the first nontrivial data and a semilinear rigidity argument.

## Equality of logarithmic lattices

Assume equality. Let $C$ be the center, $K$ the residue field of $v$ and $t$ a uniformizer. The quantitative inequality and its proof in the linked theorem imply the following.

* Every elementary divisor order of the map from ordinary differentials on $X$ to the logarithmic lattice at $v$ equals the same positive integer $\lambda=A_X(v)/n$.
* For every target, the order of the wedge of the $d_j$ pulled-back regular basis forms equals $A_{Y_j}(v_j)$, where $v_j$ is the restriction. This order is $d_j\lambda$ since a smooth map gives a direct summand. In particular no restriction is trivial.

Put $V_C=\Omega^1_{X/k}\otimes K$ at the generic point of $C$, and denote the corresponding cotangent images by $W_{j,C}$. The strict dimension conditions persist there and after any field extension, by specialization of the closed intersection conditions on the relative Grassmannians. Dividing the differential map by $t^\lambda$ and reducing gives an isomorphism
$$
 \psi:V_C\longrightarrow E=K\,d\log T\oplus\Omega^1_{K/k},
$$
where $T$ denotes the initial symbol of $t$. We identify this space with the residue of the logarithmic lattice, splitting by $d\log t$.

For each $j$, write $K_j$ for the residue field of $v_j$ and $z$ for a uniformizer for its normalized valuation. Put $e=v(z)$ and $b=\overline{z/t^e}$. Consider the inclusion of graded fraction fields
$$
 K_j(Z)\hookrightarrow K(T),\qquad Z\mapsto b T^e .
$$
The image of the reduced target logarithmic lattice is the $K$-span $E_j$ of the images of $\Omega^1_{K_j/k}$ and $d\log Z=e\,d\log T+db/b$.

This map of logarithmic lattices is injective after reduction and extension to $K$. Indeed the wedge of a regular target basis equals a scalar of normalized order $A_{Y_j}(\operatorname{ord}_z)$ times the wedge of a logarithmic basis downstairs. The scalar alone accounts for the full upstairs order $d_j\lambda$. Hence the latter wedge stays primitive. Also
$$
 E_j=\psi(W_{j,C}).
$$
To see this, the logarithmic basis images span a saturated summand upstairs since their wedge is primitive. Consequently division of the regular target forms by $t^\lambda$ keeps them in that summand. Their reductions have full rank $d_j$ there.

In particular the map on ordinary field differentials for $K_j(Z)\subset K(T)$ is injective after scalar extension, since its basis images are precisely those just tested. Thus if an element of $K_j(Z)$ has a $p$th root in $K(T)$, this root lies in $K_j(Z)$. Indeed zero differential descends by injectivity, and the kernel of the differential of a finitely generated field over the perfect base is its subfield of $p$th powers, as seen from a $p$-basis. Iterate for higher roots. This argument does not require $e$ to be prime to $p$.

## A rigidity observation

Extend $V_C,E$ to a perfect closure $L$ of $K$, always tensoring the differential spaces already formed. Suppose a nonzero additive map $D:V_C\otimes L\to E\otimes L$ is semilinear for an automorphism of $L$ and carries every $W_{j,C}$ into $E_j$ after extension. Then $D$ is invertible. Indeed let $N$ and $P$ be the kernel and image of $\psi^{-1}D$. Then
$$
 d_j\le\dim(W_{j,C}\cap N)+\dim(W_{j,C}\cap P).
$$
If both $N$ and $P$ are nonzero proper, summing with the given weights gives $n<\dim N+\dim P=n$, impossible.

## The center is a point

Suppose $C$ has positive dimension. Choose the largest power $q=p^h$ such that $k(C)\subset K^q$. It exists since a nonconstant element has finite root depth in the finitely generated field $K$, for instance by taking a divisorial order where it has a zero or pole. The map on local functions regular at the generic point of $C$ given by
$$
 f\longmapsto d_K\big(\bar f^{1/q}\big)
$$
obeys the Leibniz rule with scalars acting through reduction and inverse Frobenius power. Thus it induces a semilinear map on the extended cotangent space, for the automorphism $a\mapsto a^{1/q}$ of $L$. It is nonzero by maximality, and has image in the proper summand $\Omega^1_{K/k}\otimes L$.

For a target function regular at the image center the residue belongs to $K_j$. Its root lies in $K_j(Z)$ by the descent just proved, hence in $K_j$ since the extension by $Z$ is purely transcendental. The map therefore carries every target space into $E_j$, contradicting rigidity. So $C=\{x\}$.

## The leading homogeneous symbols

Take regular parameters $x_1,\ldots,x_n$ at $x$. Set $r=\min_i v(x_i)>0$, $b_i=\overline{x_i/t^r}$, allowing zero. Choose the largest $q=p^h$ for which all $b_iT^r$ are $q$th powers in $K(T)$. Then $q\mid r$ and $b_i\in K^q$, by the order at $T=0$ and comparison of leading coefficients. Write $s=r/q$.

Define a semilinear map on the extended cotangent space for $a\mapsto a^{1/q}$ by
$$
 D(dx_i)=T^{-s}d\big(b_i^{1/q}T^s\big)
 =d_K(b_i^{1/q})+s b_i^{1/q}\,d\log T .
$$
It is nonzero by maximality of $q$. A target function vanishing at the image point has degree-$r$ symbol equal to the linear combination of the $b_i T^r$ given by its differential, with zero symbol if its value exceeds $r$. This holds since terms in $\mathfrak m_x^2$ have value at least $2r$. The symbol belongs to $K_j(Z)$ since it is zero or an initial form of a target function. Its $q$th root thus belongs there as well. Differentiating that root and dividing by $T^s$ yields an element of the $K(T)$-span of $E_j$ which lies in $E$, hence in $E_j$ by scalar extension. This is precisely $D$ on the pulled-back differential, by semilinearity. The rigidity observation now forces $D$ to be invertible.

It follows that the differentials of the $n$ functions $b_i^{1/q}T^s$ are independent over $K(T)$. Thus those functions are algebraically independent, since over a perfect base the dimension of field differentials is the transcendence degree. Their $q$th powers $b_i T^r$ are algebraically independent as well. In particular all $b_i$ are nonzero and the $n-1$ ratios $b_i/b_1$ for $i>1$ are algebraically independent over $k$.

On the blowup of $x$ this says the center is generic on the exceptional divisor, since these ratios are the residues of its affine chart coordinates. A normalized divisorial valuation dominating that discrete valuation ring equals its order. Conversely the ordinary blowup restricts to ordinary order at each image by smoothness, giving equality by the dimension identity. $\square$
