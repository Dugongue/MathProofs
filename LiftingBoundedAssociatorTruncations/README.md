# Lifting every bounded truncation of a rational Drinfeld associator

Alekseev, Podkopaeva and Ševera (APS) proved that every truncation satisfying their natural denominator bounds lifts to an infinite rational associator satisfying the same bounds. [Their Remark 4.2](https://arxiv.org/pdf/1002.2331#page=11) leaves the surjectivity question for a sharper sequence. We establish surjectivity for that sequence by exponentiating one homogeneous correction at a time.

For each prime $p$ and degree $m$ put
$$
q_p(m)=\left\lfloor\frac{m}{p-1}\right\rfloor,\qquad
a_p(m)=q_p(m)+v_p(q_p(m)!),\qquad
D(m)=\prod_p p^{a_p(m)}.
$$
Call a series bounded if its word coefficients in every degree $m$ belong to $D(m)^{-1}\mathbb Z$. Over $\mathbb Q_p$ the condition is valuation at least $-a_p(m)$.

**Written theorem.** Every bounded rational parameter-one associator through any degree $k$ extends to a bounded rational associator. The same holds locally at each prime. An even truncation can be extended evenly. There is a deterministic algorithm producing the rational extension to any specified finite degree. The extensions of a fixed rational truncation satisfy weak approximation at every finite set of primes within these local bounds.

This result uses the classical associator theorems in APS. It requires no assumption on numerical period relations. For the relation to numerical multiple zeta values and sharpness in even degrees see [Optimal associator denominators](../OptimalAssociatorDenominators/README.md).

## The factorial inequality

The functions $a_p$ are superadditive by superadditivity of the floor and of $v_p(n!)$. The key extra fact is
$$
a_p(jm)\ \ge\ j a_p(m)+v_p(j!)
\qquad(j,m\ge1).
$$
Indeed put $q=q_p(m)$. If $q>0$ then $q_p(jm)\ge jq$ and
$$
\frac{(jq)!}{(q!)^j j!}
$$
counts partitions into $j$ unlabelled blocks of size $q$. If $q=0$ then $a_p(jm)\ge\lfloor j/(p-1)\rfloor\ge v_p(j!)$, by Legendre's formula. This proves the inequality in both cases.

## Homogeneous corrections

Use the parameter-one associator torsor and the prounipotent graded Grothendieck–Teichmüller group $\mathrm{GRT}_1$ in [APS, Section 3.1](https://arxiv.org/pdf/1002.2331#page=5). In their convention the action is
$$
g\cdot \Phi=\Phi(gxg^{-1},y)g.
$$
Here $g^{-1}$ within the substitution is ordinary series inversion. Superadditivity implies that this action preserves boundedness when both inputs are bounded. Indeed all coefficients are sums of integral products of input coefficients with total weight the output degree, including the geometric expansion of ordinary inversion.

Let $\psi$ be a homogeneous element of the Lie algebra $\mathfrak{grt}_1$ in positive degree $m$, with coefficients satisfying the degree-$m$ bound. Then
$$
g=\exp_{\rm GRT}(\psi)
$$
is bounded in every degree. In the [exponential recursion of APS, Proposition 4.1](https://arxiv.org/pdf/1002.2331#page=9) the term before division by $j!$ is of degree $jm$ and has coefficients given by integral homogeneous polynomials of degree $j$ in the coefficients of $\psi$. Indeed each recursive step applies the infinitesimal substitution derivation and adds a multiplication term, both linear in $\psi$ with integer operations on words. Hence the valuation in degree $jm$ is at least $-j a_p(m)-v_p(j!)$, sufficient by the factorial inequality. In particular $g$ begins with $1+\psi$ and acts by adding $\psi$ in degree $m$ while preserving every earlier degree.

Now suppose two parameter-one associators through degree $m$ agree through degree $m-1$. Their degree-$m$ difference belongs to $\mathfrak{grt}_{1,m}$. To see this, lift both without denominator conditions by [Drinfeld's truncation theorem as recalled in APS](https://arxiv.org/pdf/1002.2331#page=5) and use simple transitivity. The first nonconstant homogeneous part of a group element acts by addition in its degree, by the displayed action. Thus the transporting element is trivial below $m$. The degree-$m$ part of its group logarithm is the stated difference, since all nonlinear corrections have higher degree. The graded Lie algebra contains this homogeneous component separately. The zero difference is included.

## Local and rational lifting

Over $\mathbb Q_p$ start from a bounded full associator given by [APS, Theorems 2.1 and 3.4](https://arxiv.org/pdf/1002.2331#page=6). To match a prescribed bounded truncation, proceed from degree one to $k$. At each step subtract the current degree from the prescribed one and exponentiate that homogeneous difference. It belongs to the Lie algebra by the preceding argument and obeys the bound by subtraction. Acting with the resulting group element preserves all bounds and corrects the required degree. The final full associator extends the given truncation. The identical proof over $\mathbb Q$ works starting from the bounded rational existence assertion of APS Remark 4.2.

For an effective rational construction one can also dispense with a rational starting point. Having fixed degrees below $m$, write the unknown coefficients of degree $m$ as $z_w/D(m)$. The group-like, duality, hexagon and pentagon equations in that degree are affine linear in the $z_w$. They are computable over $\mathbb Q$ because the homogeneous part of the braid algebra in the pentagon has a finite presentation obtained by multiplying the defining homogeneous relations on both sides by all words of the remaining degree. Thus reducing in that space needs only finite linear algebra. Clear denominators to form an integer linear system.

The local argument gives a solution in $\mathbb Z_p$ at every prime. Therefore there is a solution in $\mathbb Z$ by Smith normal form. Indeed each nonzero diagonal divisibility holds at every prime and every zero row has zero right-hand side. Choose any deterministic Smith solution and repeat. All choices extend because the same argument applies to every bounded prefix.

For even extensions set each new odd degree equal to zero. To verify admissibility in an odd degree, take any one-step extension and its image under simultaneous negation of the variables. They agree on the earlier even prefix, and both satisfy the equations since the hexagon with opposite parameter follows by inversion, exchanging two variables and cyclic permutation. The degree-$m$ solution set is affine, so the midpoint still solves the equations. Its new degree is zero, hence satisfies the bound even at two. At the even steps use arbitrary bounded lifts as above.

## Coordinates and weak approximation

Fix one bounded rational extension $\Phi_0$ of the prefix. Set
$$
\Lambda_m=\mathfrak{grt}_{1,m}(\mathbb Q)\cap\mathbb Z\langle x,y\rangle_m .
$$
Act successively on $\Phi_0$ by $\exp_{\rm GRT}(\psi_m)$ for $m=k+1,k+2,\ldots$ in increasing order. This gives a bijection from
$$
\prod_{m>k}D(m)^{-1}\Lambda_m
$$
to the bounded rational extensions. Indeed it is well defined degreewise, and any target determines the unique successive corrections by taking differences in each new degree. The corresponding local description uses $D(m)^{-1}\Lambda_m\otimes\mathbb Z_p$, since the integral lattice of a rational linear subspace is saturated and a basis extends to an integral basis of the ambient word module. For even extensions take an even $\Phi_0$ and omit the odd coordinates.

Fix finitely many primes and local bounded extensions of the same prefix. To approximate them in finitely many degrees, only finitely many of these coordinates matter. In each lattice basis simultaneous approximation of the local integral coefficients by rational integers follows from the Chinese remainder theorem. Action and exponentiation through a fixed degree are polynomial functions of the correction coefficients, hence continuous at every selected prime. Taking sufficiently close lattice approximations gives the desired rational extension, with all denominator bounds retained in every degree.
