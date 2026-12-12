# Extension to a sphere from a fixed spin six-manifold

There is a fixed smooth closed simply connected spin six-manifold $M$ and a fixed pair of disjoint embedded oriented two-spheres $A_0,A_1$ in it with the following property. On their union prescribe a map $f_t$ to $S^2$ of degrees $1,t$ respectively, for $t\ge0$ an integer.

* The parameters for which $f_t$ extends over $M$ form a computably enumerable complete set under many-one reductions.
* For **every** parameter it extends after localizing the target at **any** coefficient ring $\mathbb Z[S^{-1}]\supsetneq\mathbb Z$. It also extends integrally after postcomposition by any sphere map of degree other than $1$ or $-1$.
* For **every** parameter and **every** map $j:S^2\to Y$ for which the Whitehead square of its class has finite order, the composite $j f_t$ extends over $M$. This includes all targets with finite $\pi_3$, in particular every homotopy type with finite homotopy groups.

In all statements extension means continuous extension of the given boundary data. Homotopy extension for the embedded spheres allows replacement by homotopic maps. The prime-local extensions need not agree as rational extensions.

This is an informal construction in the setting of [Čadek, Krčál, Matoušek, Vokřínek and Wagner, Theorem 1.1](https://arxiv.org/pdf/1302.2370) and [Manin, §§7–8](https://arxiv.org/pdf/2007.10632). It takes the fixed-pair approach of the [project on decision problems](https://github.com/Dugongue/MathProofs/tree/main/FixedObjectUniversalityForDecisionProblems) and retains a closed manifold source and the local extension statements together. For related local extension tests see [Ganz, Theorem 4.19](https://arxiv.org/abs/2007.10632) and the project's [eight-dimensional construction](https://github.com/Dugongue/MathProofs/blob/6a758fa9f9389ffe5db3fc5de12063bfc14611ef/ComplexityLensIntegralLocalGlobal/Topology.md). The argument uses no December manuscript assumption. No priority claim is made.

## From the equations to a four-complex

Start with a fixed polynomial $P(T,Z)$ representing a computably enumerable complete set over the integers by [Diophantine representation](https://math.mit.edu/~poonen/slides/h10.pdf). Compute it with a fixed integral circuit having linear and quadratic gate equations, retaining $T=x_1$ as an input. Write $v$ for the output. Homogenize each equation to degree two using $x_0$. Add new coordinates $d,u_i,w_i$ with
$$
 x_0d=2\sum_{i=1}^4 u_i^2+3\sum_{i=1}^4 w_i^2-x_0^2,\qquad dv=0.
$$
Write all resulting nonzero forms as $Q_j(x_0,\ldots,x_n)$, $1\le j\le m$.

At $(x_0,x_1)=(1,t)$ one cannot have $d=0$ since one is not twice a nonnegative integer plus three times another. Thus $P(t,Z)=0$, and conversely every such solution lifts with $u_i=w_i=0$ and $d=-1$. At $(h,ht)$ for **every integer $|h|\ge2$** take arbitrary integral original witnesses, evaluate the original circuit at $t$ and multiply all circuit coordinates including inputs by $h$. Write $h^2=2a+3b$ with $a,b\ge0$ integers, represent each by four squares in $u,w$ and take $d=0$. This solves all equations. At $h=0$ use zero coordinates.

Consequently at $(1,t)$ there are solutions over every proper localization by dividing a solution at $(p,pt)$ by an inverted prime $p$. There are also solutions modulo every positive integer by choosing $h\ge2$ congruent to one modulo that integer.

Begin with a wedge of $n+1$ two-spheres with inclusions $\iota_i$. For each $Q_j$, write it as a list of signed monomials $\epsilon x_i x_k$, repeating entries to handle coefficients. Attach one four-cell along the sum over that list of
$$
 \epsilon[\iota_i,\iota_k]\in\pi_3\left(\bigvee S^2\right).
$$
Allow $i=k$. Use the same sign convention as in the attaching map for the top cell of the oriented product of two spheres. Call the result $X$. Denote its degree-two integral cohomology basis by $a_i$ and the cellular degree-four homology basis by $e_j$.

Given $\alpha\in\pi_2(Y)$, assign the class $x_i\alpha$ on sphere $i$ for integral $x_i$. Naturality and bilinearity of Whitehead products make the obstruction at cell $j$ exactly
$$
 Q_j(x)[\alpha,\alpha].
$$
If all these classes vanish the map extends over $X$, since there are no further cells. This also works with coefficients in a localization of the integers when $\pi_2(Y)$ and $\pi_3(Y)$ are modules over it. Ordinary bilinearity extends by clearing invertible denominators.

We need the corresponding cup-square identities. For each $j$ take the oriented connected sum $Z_j$ of one $S^2\times S^2$ for every signed monomial in its list. A cell structure up to homotopy has two two-spheres per summand and one four-cell attached by the sum of the Whitehead products of the paired inclusions. Indeed the product cell has this attaching map by definition, and forming a connected sum away from the lower skeleton joins the top disks and adds their attaching maps by pinching. Map the two spheres of a summand to spheres $i,k$ with degrees $\epsilon,1$. The attaching map now agrees up to homotopy with that of cell $j$ of $X$, so use that characteristic disk once and the homotopy on a collar. This gives $q_j:Z_j\to X$ sending the fundamental class to $e_j$. The hyperbolic intersection pairing on each summand gives
$$
 \left\langle\left(\sum_i x_i a_i\right)^2,e_j\right\rangle
 =2Q_j(x).
$$
This calculation includes the square monomials without a separate divisibility assumption.

## A closed six-dimensional source

Let $B=X\times(\mathbb{CP}^{\infty})^m$. Use $y_j$ for the extra degree-two generators. Start from the connected sum $M_0$ of all $Z_j\times S^2$. On summand $j$ use $q_j$ in the first factor of $B$ and map the last sphere by $\mathbb{CP}^1\hookrightarrow\mathbb{CP}^{\infty}$ in slot $j$, with all other slots constant. Include another $n+1$ summands $S^2\times S^4$, each mapping by its first projection to one of the original spheres in $X$. Use the collapse to the wedge of the summands to get the combined map $F_0:M_0\to B$.

The map surjects on integral $H_2$, a free abelian group on both sides. The manifold is simply connected and spin by construction. Here are details of the surgery used to turn the surjection into an isomorphism. For general background see [Powell, surgery theory notes](https://www.maths.gla.ac.uk/~mpowell/surgery-notes.pdf).

Choose a basis of the kernel on $H_2$. Hurewicz represents these elements by sphere maps and general position makes them disjoint smooth embeddings, since $2+2<6$. Each composite into $B$ is nullhomotopic by Hurewicz again. Each oriented normal bundle of rank four is trivial. Indeed its second Stiefel–Whitney class vanishes by the Whitney sum formula and the spin condition, and this class detects the clutching element in $\pi_1(\mathrm{SO}(4))=\mathbb Z/2$.

Perform framed surgery on all these spheres. The seven-dimensional trace $W$ is formed from the incoming cylinder by three-handles, and the map to $B$ extends since the attaching spheres map trivially. The spin structure extends because $H^2(W,M_0;\mathbb Z/2)=0$. From the outgoing manifold $M$ the dual handles have index four. Thus $H_2(M)\to H_2(W)$ is an isomorphism and $H_2(W)$ is the quotient of $H_2(M_0)$ by the chosen kernel. Neither handle description changes the fundamental group. It follows that $M$ is closed, simply connected and spin, with an induced map $F:M\to B$ giving an isomorphism on $H_2$ and therefore on $H^2$. Bordism over $B$ gives $F_*[M]=(F_0)_*[M_0]$.

One can also keep stable parallelizability and $H_3(M)=0$. Products of spheres have stably trivial tangent bundle. Connected sums here admit stable framings by extending the framings across the connecting one-handles of the trace, with orientations chosen compatibly. Across the three-handles the obstruction lies in $\pi_2(\mathrm{SO})=0$. For the homology assertion, if $k$ kernel generators are killed, $b_2$ drops by $k$ and the Euler characteristic drops by $2k$ because $S^2\times D^4$ is replaced by $D^3\times S^3$. Duality gives unchanged $b_3=0$. Integral $H_3$ is torsion-free by duality and the universal coefficient theorem since $H_2$ is free.

## Checking necessity and sufficiency

Use the isomorphism to suppress $F^*$ on cohomology. For every class $u=\sum_i x_i a_i+\sum_l z_l y_l$ one has
$$
 \langle u^2y_j,[M]\rangle=2Q_j(x).
$$
Indeed compute on $M_0$ by bordism. Only $Z_j\times S^2$ contributes since the factor $y_j$ vanishes on every other summand. Within it the terms involving a further $y_l$ vanish and the remaining integral is the computed square on $Z_j$.

Realize the two homology basis elements dual to $a_0,a_1$ by disjoint embedded spheres $A_0,A_1$ using Hurewicz and general position again. Their composites with $M\to B\to X$ are homotopic to $\iota_0,\iota_1$ by Hurewicz for $X$. For an integral extension the pullback $u$ of the generator on $S^2$ has $x_0=1,x_1=t$ and $u^2=0$. The displayed identity forces every $Q_j(x)=0$. Conversely such an integral solution gives a map $X\to S^2$ by the attaching calculation, hence the required map from $M$ after composition. This proves completeness. The solutions at $(h,ht)$ prove the postcomposition assertion for degrees $h$ other than $\pm1$. A degree $-1$ self-map is a homotopy equivalence.

For any proper localization use its solution of the quadratics and the localized identity class in $\pi_2$ to build the corresponding map from $X$. For a map $j:S^2\to Y$ with $[\alpha,\alpha]$ of finite order $N$, where $\alpha=[j]$, take a solution modulo $N$ and lift its entries arbitrarily to integers keeping $x_0=1,x_1=t$. The attaching calculation again gives an extension because $N$ annihilates the square. This includes $N=1$.


Finally take any nonempty family of such localizations whose intersection in $\mathbb Q$ is $\mathbb Z$. There exist extensions with one common rational homotopy class if and only if there is an integral extension. In the forward direction the common rational pullback class has coefficients in every localization, so all its coordinates in the displayed integral basis are integers. Its square vanishes, giving an integral solution by the necessity argument. The reverse direction follows by localizing an integral map.
