# Arithmetic circuits and products over all Boolean witnesses as affine linear sections

The local branch argument in [the permanent transfer](DetCircuits.md) gives global statements about scheme structure. All schemes are over $\mathbb C$. Sections use the ideal of the **reduced** orbit closure, with its restriction to the affine linear space taken before any radical operation.

**Theorem.** Let a division-free arithmetic circuit with binary gates, constants and reuse compute a list $f_1,\ldots,f_l$ in $n$ variables $x$. Count inputs, gates and outputs together as $s$. The affine scheme defined by these equations, including all nilpotents, is isomorphic to an affine linear section of the determinant orbit closure $X_d$ for $d=O(s)$ and any larger size. In fact one obtains the same conclusion using the locus of polynomials of degree at most four in $2d+1$ variables of border determinantal complexity at most $d$.

There is also a version with hidden choices. Let $g(x,b)$ be a single circuit output with $q$ additional input bits, counted in $s$. Suppose the polynomials $g(x,b)$ for $b\in\{0,1\}^q$ are distinct. The hypersurface
$$
                \prod_{b\in\{0,1\}^q}(T-g(x,b))=0
$$
is such an affine linear section, with the displayed principal ideal globally, including at collisions of arbitrarily many branches. This also applies with arbitrary affine specializations of $T$ and the inputs that retain the independent input coordinates. In particular repeated factors after specialization retain their multiplicities.

Both constructions use only rational arithmetic from the original circuit data. The section assertion concerns intersection with an affine linear space. It makes no assertion that the resulting singularities are also singularities of the ambient orbit closure.

## Constructing the coefficient map

First give each output its own new variable $T_i$ and require the graph equations $T_i=f_i(x)$, or the single output test $T=g(x,b)$ with hidden bits. Use the trilinear tests, reference colors, dual labels and prescribed lines of [the permanent transfer, Section 1](DetCircuits.md). Each scalar wire is represented on the first side by a projective line $[u_0:u_1]$ storing $u=u_1/u_0$, with the other side fixed at infinity. Prescribe inputs by $u_1=x_i u_0$ for input $i$ and likewise for scalar constants. Supply one input label even for any unused variable. Hidden bits use the two bilinear tests of the permanent transfer. Equality between two scalar wires is a single bilinear test. Use copies so that each gate has distinct input and output labels, and no two gates reuse the same triple.

Use multiplication as before, and for $w=u\pm v$ impose
$$
                (u_1v_0\pm u_0v_1)w_0-u_0v_0w_1=0 .
$$
This also vanishes at the triple of infinity lines. In order along the circuit each new variable is forced finite, with its intended value. The final tests prescribe $u_1=T_i u_0$ at the respective outputs. All scalar input and output tests use distinct auxiliary singletons on the first side.

The construction in [the degree theorem](DetDegrees.md) is affine linear on the input parameters $x,T$ and is injective. Indeed the coefficient recording each input or output test belongs to a distinct triple, and the marker tensor for that triple has a nonzero constant entry. Hence each parameter can be read from a separate coefficient. Size is linear in $s$ since a bounded number of labels of bounded dimensions are needed per input, output, gate and wire use.

## Global ideal equality

Let $J$ be the pullback of the relevant defining ideal to the coefficient parameters $x,T$. In the deterministic case write $I=(T_i-f_i(x):1\le i\le l)$. In the bit case take $I$ to be the principal ideal of the product. Before imposing the final tests every solution is complementary. Therefore the representation and limit statements in the degree theorem give the same zero set for $I,J$ in either case. Since $I$ is radical, by the graph presentation in the first case and distinct factors in the second, $J\subseteq I$.

Fix any point on this zero set. The incidence argument of [the permanent transfer, Sections 2–4](DetCircuits.md) applies at this point. Indeed the tangent quadratic, the two marker derivatives and the spectral projector along the slice are independent of the values of the tests. The fiber before final tests consists of exactly one oriented choice in the deterministic case, and one for each bit vector in the bit case. It has zero tangent kernel. At a fixed input the bit equations are reduced, and all other constraints determine the scalar lines successively with unit linear coefficient in affine charts. This also covers copy gates, sum gates and inputs. For residuals omit the output tests on the first side only, retaining all invariant plane equations. The graph-chart argument there then determines unique analytic solutions of a subsystem near each incident pair, rejecting any nearby point that does not meet all the remaining tests in that chart.

In the deterministic case there is only one pair up to swap at the chosen point. Evaluate a nonzero marker coordinate for **each** output separately on the implicit solution. All the resulting analytic germs vanish along the nearby determinant closure, by compactness and swap symmetry. They pull back to units times $T_i-f_i(x)$ individually. In the bit case take the product of the germs for just the choices $b$ with $T=g(x,b)$ at the chosen point. These choices cover all incident pairs up to swap. The omitted branches give unit factors in the local ring.

Thus by the analytic ideal argument in that proof the completions of $I,J$ agree at every closed point of their zero set. This is automatic at all other closed points. Faithful flatness of completion gives equality at every maximal localization, hence equality of the two polynomial ideals. In the deterministic case setting $T_i=0$ now gives exactly the ideal of the original equations. All further affine specializations follow by substitution. The coefficient map stays injective on each affine subspace.

## Ordinary multiple points and their specialization

For example one can encode $\prod_{j=0}^{2^q-1}(T-jx)$ with $O(q)$ gates and labels by writing $j$ in bits. The resulting affine plane section has an ordinary $2^q$-fold point at the origin, with pairwise distinct tangent lines. Setting $x=0$ gives the local algebra $\mathbb C[T]/(T^{2^q})$ as the entire affine line section. These examples concern the intersection ideal, including nilpotents, even though the orbit closure itself is reduced.
