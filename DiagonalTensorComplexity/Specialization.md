# Symmetric subrank, quadratic feasibility and specialization

*Written proof for review. No formal verification or priority claim.*

Let $k$ have characteristic zero. The symmetric subrank of a degree-$d$ form is the largest $n$ for which a linear substitution gives the Fermat form $\sum_{i=0}^{n-1} y_i^d$. In the border version use the closure of these substitutions. See [Biaggi, Draisma, de Nooij and van Santen](https://arxiv.org/abs/2604.12801) for the definitions and geometric context. We use Zariski closure over algebraically closed fields, Euclidean limits when specified over the reals, and substitutions over $k((t))$ with integral output and prescribed reduction when discussing Laurent degeneration.

**Theorem.** For each fixed $d\ge7$, deciding symmetric subrank at least $n$ for integer forms is polynomial-time equivalent to deciding the existential theory of $k$ in the ring language. The construction gives further hardness results even when exact success is promised on all positive instances.

* Over algebraically closed fields of characteristic zero it is NP-hard to distinguish exact symmetric subrank $n$ from symmetric border subrank less than $n$ on the constructed family.
* For real forms the analogous distinction is hard for the existential theory of the reals under either Euclidean or Laurent degeneration.
* For rational Laurent degeneration the analogous distinction is at least as hard as Hilbert's tenth problem over $\mathbb Q$ under computable reductions.

## The construction

Take homogeneous quadratic forms $Q_j(s,x)$ for $1\le j\le m$, where $x$ is a vector of variables. The affine feasibility problem asks whether $Q_j(1,x)=0$ for every $j$. Set $n=2m+1$ and define

$$
F(z,x)=\sum_{i=0}^{2m}z_i^d+
\sum_{j=1}^m (z_{2j-1}^{d-2}+z_{2j}^{d-2})Q_j(z_0,x).
$$

An affine solution $u$ gives the diagonal restriction by $z_i=y_i$, $x=u y_0$. The construction has polynomial size even in dense encoding for fixed $d$ and explicitly listed variables.

**Specialization claim.** Let $R$ be a valuation ring containing $k$ with fraction field $K$ and residue field $L$ containing $k$. Suppose a substitution $z=Zy,x=Xy$ over $K$ gives an integral form reducing to $\sum_i y_i^d$. Then some $u$ over $K$ has $Q_j(1,u)$ in the maximal ideal for every $j$. In particular this gives an actual solution over $k$ for an exact restriction, by using the trivial valuation.

**Proof.** Denote the substituted polynomial by $G$. Write $D_w$ for differentiation in direction $w$. If $Zw=0$ for a nonzero $w$, scale $w$ to be integral with at least one unit entry. Then $D_w^3G=0$ because the form is at most quadratic in $x$. Reduction gives a nonzero constant times $\sum_i\bar w_i^3 y_i^{d-3}=0$, impossible. Thus $Z$ is invertible. The same argument rules out larger exact restrictions by taking more than $n$ input coordinates.

For each $i$ choose a primitive integral multiple $w_i$ of $Z^{-1}e_i$. For $i\ne j$ we have

$$
D_{w_i}^3 D_{w_j}^3 G=0 .
$$

Indeed the first sum defining $F$ consists of single powers, and for each remaining term at least one of the two directions only differentiates the quadratic part. Reduction gives

$$
\sum_\ell (\bar w_{i\ell}\bar w_{j\ell})^3 y_\ell^{d-6}=0.
$$

Since $d\ge7$ these monomials are independent. The $n$ nonempty supports of the reduced vectors are pairwise disjoint. They are singletons and exhaust the coordinates. Rescale each vector by a unit so that their reductions form a permutation matrix. Substituting the matrix of these columns into $G$ preserves the Fermat reduction and makes $Z$ diagonal, say $z_i=r_i y_i$. Write $X$ for the updated substitution on the other variables.

The coefficient of $y_0^d$ gives $r_0^d\equiv1$, so $r_0$ is a unit. For a pair $i=2j-1,\ell=2j$, set $H=Q_j(r_0 y_0,Xy)$. Monomials divisible by each $y_i^{d-2}$ form separate blocks, since $2(d-2)>d$. After removing that factor, the block

$$
r_i^d y_i^2+r_i^{d-2}H
$$

is integral and reduces to $y_i^2$, and the same holds for $\ell$ with the very same $H$.

If $v(r_i)<0$, division by $r_i^d$ yields $H/r_i^2\equiv-y_i^2$. In the $\ell$ block the coefficient of $y_i^2$ must reduce to zero. Hence $v(r_\ell^{d-2}r_i^2)>0$, forcing $v(r_\ell)>0$. Both terms in the $\ell$ block then reduce to zero, a contradiction. Neither valuation is negative. If $v(r_i)>0$, the first block implies that $r_i^{d-2}H$ reduces to $y_i^2$. By the cross coefficient in the other block this forces $v(r_\ell)>v(r_i)$, so its entire block reduces to zero, again impossible. Both scalars are units. Reduction now forces $H$ to be simultaneously a multiple of $y_i^2$ and of $y_\ell^2$, so its reduction is zero. Evaluating at $e_0$ and dividing by $r_0^2$ proves the claim with $u=Xe_0/r_0$. $\square$

## Applying the claim to closures

For Laurent degeneration use $R=k[[t]]$. For a Zariski specialization over algebraically closed $k$, use independent indeterminates for the entries of the substitution. The coordinate ring of the image closure embeds in the field of rational functions in these indeterminates. A valuation ring of that field dominating the local ring at the Fermat target exists by [Stacks Project, Lemma 10.50.2](https://stacks.math.columbia.edu/tag/00IA). The generic output then satisfies the required congruences. Conversely, a vector $u$ over such a valued extension with $Q_j(1,u)$ reducing to zero gives a substitution by $x=u y_0$, $z=y$. Every polynomial over $k$ vanishing on the image is an identity in the substitution parameters and therefore vanishes on the reduction. Thus the Fermat target is in the closure.

For a sequence of real substitutions tending to the target, first observe that $Z$ must be eventually invertible. Otherwise take a convergent subsequence of unit kernel vectors, contradicting the third derivative argument. Normalize the columns of $Z^{-1}$ to have unit length and pass to a convergent subsequence of these columns. The mixed derivatives show that the limits are signed coordinate vectors in distinct positions. Adjust the signs to get a permutation in the limit and make the same diagonal substitution as before. The transformed forms still converge to the Fermat form.

For completeness, the two-block comparison in the real case uses actual limits. If $|r_i|$ tends to infinity on a subsequence then $H/r_i^2$ tends to $-y_i^2$. The cross coefficient in the other block forces $r_\ell^{d-2} r_i^2\to0$, so $r_\ell\to0$ and its entire block tends to zero, impossible. If $r_i\to0$ then $r_i^{d-2}H\to y_i^2$. The cross coefficient forces $r_\ell/r_i\to0$, with the same contradiction. The scales in each pair therefore stay bounded and bounded away from zero. Passing to limits of the scales forces $H\to0$ by comparison of the two blocks. Since $r_0^d\to1$, the vectors $u=X e_0/r_0$ give $Q_j(1,u)\to0$ simultaneously.

## Complexity consequences

**Exact restrictions.** The coefficients of the substitution identity give polynomial equations in the map entries. For fixed $d$ these equations have polynomial size on forms with explicitly listed variables. Thresholds larger than the number of variables are impossible since the Fermat form has independent first partials. In the other direction, any existential ring formula has an equivalent system of affine quadratic equations with auxiliary variables and polynomial description length. To see this, evaluate each arithmetic operation using a fresh variable. An atomic equality $f=0$ with calculated value $f$ can be represented by a truth value $b$ and a fresh $h$ with $b^2=b$, $b f=0$, $f h=1-b$. Use products for conjunctions and $1-b$ for negations, and require the final value to be one. Homogenize each equation to degree two with $s$. Apply the construction and the specialization claim with the trivial valuation. This proves the stated equivalence.

**Algebraically closed fields.** For [graph three-colorability](https://www.sciencedirect.com/science/article/pii/0304397576900591), take one variable per vertex and color. Require $x_i^2=x_i$ for each variable, sum one over the colors of each vertex, zero products for distinct colors at the same vertex and zero products for equal colors on adjacent vertices. A solution is a proper coloring. In an approximating solution given by the claim each variable is integral. Indeed if $v(u_i)<0$, then $v(u_i^2-u_i)=2v(u_i)<0$. Reduction therefore gives a coloring, since idempotents in a field are zero or one. The same binary values define a solution over the ground field. This proves hardness even for the promise in the theorem.

**Real and rational fields.** Begin with a system of homogeneous quadratic equations $q_j(x)=0$ asking for a nonzero solution. Include the affine equations

$$
\sum_i x_i^2=1+\sum_{a=1}^4 h_a^2,\qquad
\sum_i x_i^2+\sum_{a=1}^4 g_a^2=4 .
$$

A nonzero solution can be rescaled by a rational factor so its squared norm lies strictly between one and four. Both required slack values are sums of four squares in the ground field. Over $\mathbb Q$ this follows from Lagrange's theorem applied to the product of numerator and denominator, followed by division of each square root by the denominator.

Conversely an approximating real solution is bounded by the two displayed equations and has a convergent subsequence giving a nonzero real solution. For a Laurent approximation over either field the second equation precludes a pole of any $x_i$ or $g_a$, since lowest terms of squares cannot cancel over a real subfield. The first equation then precludes poles of the $h_a$. Reduction gives a genuine nonzero solution. These arguments require no bounds on the input substitution maps.

Real homogeneous quadratic feasibility with a nonzero solution is complete for the existential theory of the reals by [Schaefer, Cardinal and Miltzow, entry A6](https://arxiv.org/pdf/2407.18006). Over $\mathbb Q$ use Robinson's reduction to a nontrivial homogeneous zero, discussed in [Poonen, Remark 1.2(c)](https://arxiv.org/pdf/0712.1782). To reduce a homogeneous form of degree $D\ge1$ to quadratics, introduce variables $z_\alpha$ for monomials of degree $D$. Impose $z_\alpha z_\beta=z_\gamma z_\eta$ for equal sums of the multi-indices, and multiply the linearized form by each coordinate to make homogeneous quadratics. Every nonzero solution has some $z_{D e_i}\ne0$ since $z_\alpha^D=\prod_j z_{D e_j}^{\alpha_j}$. This follows by exchanging labels between pairs of monomials to group identical labels. Normalize $z_{D e_i}=1$. Exchanging labels with copies of the pure $i$ monomial yields $z_\alpha=\prod_j z_{(D-1)e_i+e_j}^{\alpha_j}$. The coordinates thus come from an actual rational projective point, and the converse follows by evaluating the monomials. Constant cases can be decided directly. This last reduction need only be computable.

The border assertions concern simultaneous approximation of the equations. For a general affine system that is weaker than exact solvability. For example $x=0$, $xy=1$ admit approximations $x=t,y=t^{-1}$ but no exact solution. The integrality and boundedness arguments are therefore essential. $\square$
