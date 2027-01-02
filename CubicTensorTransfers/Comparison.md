# One affine scheme seen by four kinds of geometry

Fix a prime power $q$ and put $k=\mathbb F_{q^3}$. The resulting comparison works on arbitrary commutative $k$-algebras. It includes tests that vanish on every field point but change the infinitesimal solution space.

## 1. Simultaneous realization

For any affine $k$-scheme $X$ of finite type, all of the following can be required at once.

1. A diagram of minuscule lattice modifications with incidence given by inclusion under fixed homomorphisms, whose solution scheme on prescribed opens is $X$. **One finite library** of ambient local shtukas, their symmetries, opens and homomorphisms suffices for every input over $k$. Only the number of copies, their incidence pattern and the selection of constraints vary. The same holds for two-leg global modifications with inclusions into the specified bundles.
2. An order-three tensor whose full subrank certificates modulo target symmetries are $X$. No open restriction on this quotient is needed.
3. A size for one fixed integral pencil and the corresponding multiple of one fixed logarithmic module. In both, an open and closed part of the indicated parameter scheme is $\operatorname{PGL}_n\times X$. The same component convention works for the matrix-substituted Hessian of one smooth cubic after a fixed finite extension of $k$ if necessary.
4. On passing to a fixed sufficiently large finite extension, one fixed smooth cubic on which $X$ is the scheme of configurations of largest planes specified by labelled intersection tests and affine chart conditions. The extension and cubic are independent of $X$.

The observations for (1), (2) and (4) can represent any finite family of morphisms, with the same normalized parameters whenever a variable is reused. For (2) one uses normalized certificates and coordinate deletions on a poset of objects and graphs of arrows. In (3) the whole simultaneous system can be encoded as one presented scheme. We do not require that arrows be linear maps on unrestricted matrix tuples of different orders.

### A finite supply of modifications

Use [Shtuka, Theorem 1](Shtuka.md) once on the following finite diagram. It includes $\mathbf P^1$, the two projective graph closures in $(\mathbf P^1)^3$ of addition and multiplication on the affine line, and all their projections to the three factors. Include a point mapping to each of the finitely many scalars of $k$. If there are several arrows to the same object the theorem gives a separate ambient map for each.

Retain the affine chart on each line. Then for every pair of inputs each operation has one output, and the auxiliary graph variable is uniquely determined scheme-theoretically. Indeed restriction of the projective graph closure to the affine triple is exactly the original closed graph there. A finite presentation of $X$ can be written with these operations, constants and repeated use of the same variables. Equating two expressions uses one shared output. Adding gate and graph variables thus gives an isomorphism of schemes by elimination, including for nonreduced test rings. At each arrow the only imposed relation is inclusion under the corresponding map, in addition to the fixed conditions at each node. The same procedure computes any regular map to another affine scheme by polynomial representatives of its coordinates.

The [tensor theorem](Tensor.md) applies directly to the presentation, or to the poset consisting of the affine objects and their separate arrow graphs with projections. In the case of an endomorphism use a duplicate of the target with an equality graph to distinguish its two occurrences. Equivalently prescribe its coordinate polynomials with the arithmetic operations above. In either description the normalized solution schemes agree. For the cubic version use [Hypersurface, §§1–2 and 6–7](Hypersurface.md). The four-line construction there uses only integral equality, addition, multiplication and constant tests. To include every scalar of $k$ use one more distinct pair of fresh labels per scalar, equalities transporting the two arguments to copies of the main line, and the closed test fixing the first argument to that scalar. Unused arguments can be required equal to the same input. No free projective witness need be introduced. A sufficiently large finite extension then supplies the smooth member once for this finite list. These are labelled tests, with the same families reusable on products.

### The integral models

Write $k=\mathbb F_p[\gamma]$ with minimal polynomial $f$. Present $X$ over $\mathbb Z$ by adjoining $p=0$, a scalar $a$ with $f(a)=0$ using integral lifts, and all equations with the coefficients expressed through $a$. Apply [Integral](Integral.md) and [Adams](Adams.md). Upon base change to $k$ the scalar algebra splits by the distinct roots of $f$. Select the open and closed summand $a=\gamma$. This selects $X$ itself, including its scheme structure. Over disconnected test rings the condition selects this summand everywhere. The factor $\operatorname{PGL}_n$ comes from the frame, independently of the summand. [Polar](Polar.md) gives the Hessian assertion using a smooth completion over a finite extension, with the rank threshold for the actual characteristic. A common further extension works for both cubics. Their roles differ, one using a matrix size and the other using a configuration of planes.

## 2. Counting and lifting laws

Let $K$ be a finite extension of the common field of definition, $Q=|K|$, $R_l=K[\epsilon]/(\epsilon^l)$ for $l\ge1$, and $a_l=|X(R_l)|$. On the chosen configurations of planes and of modifications the count is exactly $a_l$. For a tensor of width $w$ in (2), the count of **unquotiented** full certificates is
$$
 w!\big((Q-1)Q^{l-1}\big)^{2w}a_l .
$$
For its $h$th grouped power replace $w$ in the factor by $w^h$ and replace $a_l$ by $a_l^{\,hw^{h-1}}$. These formulas use [Tensor, (1)](Tensor.md) and connectedness of the local test ring for the permutation group. In each selected component in (3) the count is
$$
 Q^{(n^2-1)(l-1)}
 \frac{\prod_{i=0}^{n-1}(Q^n-Q^i)}{Q-1}\ a_l .
$$
Indeed over a local ring all lines are free, so projective changes of basis lift to matrices and the scalar units act freely. Invertibility is detected modulo the maximal ideal. The same formulas with the actual number of lifts of units and matrices hold over any finite local $k$-algebra. At $l=1$ these identities recover the point counts over all extensions, hence the zeta series after removal of the indicated factors.

More generally, along a surjection of local Artin $K$-algebras the frame and target symmetry coordinates always lift, by lifting units and invertible matrices and retaining the permutation. It follows that the obstruction to lifting a given point in any of these descriptions is **exactly** the obstruction for its normalized point of $X$. This statement holds for a diagram with all incidences imposed, since one applies the comparison to the whole simultaneous solution scheme. Merely matching counts of field points would not imply this assertion.

## 3. A test invisible to all fields and to arbitrarily many jet orders

Let $d=q^j$ with $j>0$. Compare the schemes $x^d=0$ and $x^{d+1}=0$ on the affine line. The first uses the $j$th iterated $q$-power map on the line defined over $\mathbb F_q$, and the second one additional multiplication. In the finite library these relations require $O(j\log q)$ operation nodes. Both normalized schemes have one point over every field extension. In fact for every local Artin algebra with maximal ideal $\mathfrak m$ satisfying $\mathfrak m^d=0$, the two solution functors agree, both giving $\mathfrak m$.

For $x^D=0$ the count on $R_l$ is
$$
 Q^{l-\lceil l/D\rceil},
$$
since the order of a nonzero element multiplies by $D$ until it reaches $l$. Thus the first differing jet length is exactly $d+1$. The element $\epsilon$ at length $d$ lifts to that length plus one for $D=d+1$, while every lift for $D=d$ would have nonzero $d$th power. All four descriptions exhibit this exact discrepancy after normalization. The ambient shtuka library, the chosen smooth cubics and the integral pencil do not grow with the delay.
