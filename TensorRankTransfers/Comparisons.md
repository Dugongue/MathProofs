# Two sharp comparison problems

These informal arguments refine numerical steps in [Alman, Conner, Michałek and Vassilevska Williams, *The sharp universal exponent for asymptotic tensor rank*, v1](https://hexagonmath.org/2612.05793v1). The first treats simultaneous bounds on spectral values. The second identifies the best possible curvature estimate given a moment constraint.

## Direct sums with different pairwise losses

Let $G=(V,E)$ be a finite simple graph. For $w_i\ge0$ and $0<q_{ij}\le1$, maximize

$$
\sum_i w_i x_i,\qquad 0\le x_i\le1,\qquad x_ix_j\le q_{ij}\quad(ij\in E).
$$

**Theorem.** There is an optimizer with positive coordinates in which every connected component of the tight edges contains either a vertex with value one or an odd cycle. Thus the optimum is determined by finitely many explicit candidates. Propagate values along tight edges by $x_j=q_{ij}/x_i$. On an odd cycle of length $2h+1$ with successive edge bounds $q_1,\ldots,q_{2h+1}$ the starting value is

$$
\sqrt{\frac{q_1 q_3\cdots q_{2h+1}}{q_2 q_4\cdots q_{2h}}}.
$$

Take spanning trees from such roots or from roots of value one, retaining only feasible assignments.

**Proof.** Write $b_{ij}=-\log q_{ij}$ and $B=\max(\{0\}\cup\{b_{ij}\})$. Raising every coordinate below $e^{-B}$ to that level preserves feasibility since every other coordinate is at most one. In variables $z_i=-\log x_i$ the feasible set becomes the bounded polytope $0\le z_i\le B$, $z_i+z_j\ge b_{ij}$. The objective $\sum_i w_i e^{-z_i}$ is convex. Choose a maximizer with minimum $\sum_i z_i$. It can be taken to be a vertex, since in any convex decomposition of a maximizer into vertices every positively weighted vertex must also maximize, and minimality then forces the same coordinate sum.

Every positive $z_i$ touches a tight edge, since otherwise it could be decreased. Thus a vertex at the upper bound $B>0$ has a tight neighbor at zero. A tight component without a zero coordinate therefore avoids both bounds. If bipartite, it permits small opposite shifts on the two color classes in either direction. All tight equalities survive and the finitely many slack inequalities stay feasible. This contradicts extremality. The propagation formula proves the claim. $\square$

**Uniform bounds.** For $q_{ij}=d^2$ with $0<d<1$, each odd cycle forces value $d$ throughout its component. A component rooted at one alternates between $1$ and $d^2$. Write $W(S)=\sum_{i\in S}w_i$ and let $N(I)$ be the external neighborhood of an independent set $I$. The exact optimum is

$$
d W(V)+(1-d)\max_{I\ \mathrm{independent}}\big[W(I)-dW(N(I))\big].
$$

Indeed the vertices of value one form $I$, their neighbors must have value $d^2$ in the three-level solution, and all remaining vertices can be raised to $d$. Each such assignment is feasible. At $d=1$ the same formula holds directly. In a complete graph on $p\ge1$ vertices with unit weights this gives $\max(pd,1+(p-1)d^2)$. Both branches are achieved by explicit numerical assignments.

**Tensor application.** For nonzero tensors $T_i$ put $w_i=\widetilde R(T_i)$ and take $q_{ij}$ to be any upper bound at most one for $\widetilde R(T_i\boxtimes T_j)/(w_iw_j)$. By the spectral characterization used in the linked paper, asymptotic rank is the maximum of additive, multiplicative spectral values $\phi$. At any one point set $x_i=\phi(T_i)/w_i$. These numbers satisfy all the graph constraints. The optimum therefore bounds $\widetilde R(\bigoplus_i T_i)$ from above. In particular for common weight $w$ and pair bounds $w^2d^2$, if $p\ge2$ and $d\le1/(p-1)$ then

$$
w\le\widetilde R\left(\bigoplus_i T_i\right)\le w(1+(p-1)d^2).
$$

The lower bound is restriction to a summand. The excess in this regime is linear in the normalized product bound $d^2$. Sharpness of the numerical relaxation does not establish tensor realizability.

## Optimal curvature from a radial moment budget

Use the tangent calculation of Section 5 of the linked paper. Fix $T>0$, $0<r\le1$, $rT^2\le1$ and $0<m<T^2$. Let $t$ have any probability law on $[0,T]$ with $\mathbb E t^2=m$. Let $M=M(t)\ge0$ be integrable. Assume $(M-C)(m-t^2)\ge0$ almost surely for some constant $C$ and set

$$
D=T^2-m,\quad A=m(1+r^2m),\quad
g(t)=\frac{1-r^2t^4}{(1+t^2)(1+r^2t^2)},\quad
B(t)=M(t)g(t)(T-t)^2.
$$

Here $g$ excludes the factor $M$. Assume $\mathbb E B\le D$ and write

$$
L=\mathbb E\frac{M r^2(m-t^2)^2}{1+r^2t^2}.
$$

The paper obtains the budget by integration by parts. Its normalized tangent curvature is $A-L$.

**Theorem.** The exact maximum of $L/A$ under these assumptions is

$$
K=\max_{0\le u\le\sqrt m}
\frac{r^2D(m-u^2)(T+u)(1+u^2)}
{m(1+r^2T^2)(T-u)(1-r^2u^4)}.
$$

Two atoms suffice. In fact the upper bound only requires $\mathbb E[M(m-t^2)]\ge0$ in place of the crossing hypothesis.

**Proof.** Put $c=r^2D/(1+r^2T^2)$. The crossing condition gives $\mathbb E[M(m-t^2)]\ge C\mathbb E(m-t^2)=0$. The identity

$$
\frac{M r^2(m-t^2)^2}{1+r^2t^2}+cM(m-t^2)
=\frac{M r^2(1+r^2m)(m-t^2)(T^2-t^2)}
{(1+r^2t^2)(1+r^2T^2)}
$$

makes the right side nonpositive for $t\ge\sqrt m$. Below that threshold the ratio of its coefficient of $M$ to $g(t)(T-t)^2$ is at most $AK/D$ by definition. Taking expectations gives $L\le AK$.

The maximand is continuous, positive at zero and zero at $\sqrt m$. Choose a maximizing $u<\sqrt m$. Put mass $p=D/(T^2-u^2)$ at $u$ and the rest at $T$. This gives the correct second moment. Set $M=C=D/[p g(u)(T-u)^2]$ everywhere. The budget is tight, the correction integrates to zero, and the pointwise inequality is an equality at both atoms. $\square$

**Uniform consequence.** Put $a=T^2$. The exact supremum over $m$ is

$$
\sup_{0\le x<a}F(x),\qquad
F(x)=\frac{r^2(a-x)(1+x)}{(1+r^2a)(1-r^2x^2)}.
$$

Indeed $(a-m)(m-u^2)/m=(T-u)^2-(m-Tu)^2/m$. Dropping the square gives $F(u^2)$ and choosing $m=Tu$ gives equality for each $0<u<T$. Endpoint values follow by limits. Furthermore,

$$
F(x)\le\frac{r(1+x)}{(1+r)(1+rx)}\le\frac12.
$$

After clearing denominators the first inequality follows from $(1-ra)(1+r^2x)\ge0$, and the second from $(1-r)(1-rx)\ge0$. When $ra<1$, continuity on the closed interval with $F(a)=0$ gives a strict uniform improvement over one half. When $ra=1$, the limit as $x$ increases to $a$ is one half. At $r=0$ the loss is zero directly.

Thus the radial laws in the paper retain at least half the baseline curvature wherever these hypotheses apply. The two-atom examples certify optimality for the stated moment problem. They need not arise from the radial densities in the paper.
