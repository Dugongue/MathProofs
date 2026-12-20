# Whole-group factors of random forward recursions are endogenous

On the free group $F_d$ with generators $s_1,\ldots,s_d$, $d\ge1$, give every vertex an independent mark $\xi_g$ of finite law $\mu$ and an independent auxiliary uniform label. Let $A$ be finite. Consider the equations

$$
X_g=F_{\xi_g}(X_{gs_1},\ldots,X_{gs_d}),\qquad X_g\in A.
$$

An equivariant measurable solution may inspect **all** marks and auxiliary labels anywhere in the group. A forward solution uses just the marks at $g$ and its positive descendants.

**Theorem.** Every equivariant measurable solution is almost surely a forward solution. For a specified marginal $p$ there is at most one such solution up to null sets. Existence is decidable for rational input data, even if the marginal is left unspecified.

Here is the exact test. The result of applying a fresh random rule to $d$ independent $p$-samples must have law $p$. For a coupling $P$ of $p$ with itself let $R(P)$ be the output coupling obtained by using $d$ independent pairs of law $P$ and the **same** fresh mark on both sides. With $J=pp^\top$ and $D=\operatorname{diag}(p)$ the second requirement is

$$
R^n(J)\longrightarrow D.
$$

The connection between this iteration and recovery from the marks of a recursive tree process is classical. See [Aldous and Bandyopadhyay](https://arxiv.org/abs/math/0401388) and [Mach, Sturm and Swart](https://arxiv.org/abs/1801.05253). The issue here is exclusion of solutions using backward branches and extra randomness, without imposing any tree independence on the solution itself.

## Entropy at a marked star

For any finite-valued factor $Y$ of independent labels containing an independent mark field $\xi$, one has

$$
H(\xi_e,Y_e,Y_{s_1},\ldots,Y_{s_d})\ge H(\mu)+dH(Y_e).
$$

Indeed take independent uniform permutations on $N$ points as generators, with independent marks. For a candidate empirical marked star type $\nu$ write $q$ for its state marginal (the root and each child column must have the same counts) and $a$ for its mark marginal. The expected number of state assignments of that type equals

$$
\frac{N!}{\prod_z(N\nu_z)!}
\prod_j\mu_j^{Na_j}
\left(\frac{\prod_i(Nq_i)!}{N!}\right)^d.
$$

Assign stars to vertices, require their marks, then match each prescribed child column by its permutation. The logarithm divided by $N$ is at most $H(\nu)-H(a)-dH(q)+o(1)$ by Stirling and nonnegativity of relative entropy. Polynomially many types are possible, so a fixed negative gap is excluded with probability tending to one.

Conversely any neighbourhood of the factor star law occurs with probability tending to one. Approximate the state function in probability by a finite-radius function, using a union bound over the star. Apply this function to independent labels in the permutation model. The expected fraction of non-tree neighbourhoods at any fixed radius tends to zero by exposing a bounded number of permutation values and inverses, each unforced collision having probability $O(1/N)$. On good neighbourhoods large enough for the star the means are correct, and conditional on the graph the empirical frequencies have variance $O(1/N)$ by bounded overlap of label sets. Continuity now proves the inequality.

For a solution the root is determined by the marks at the root and the children states. Equality in entropy subadditivity forces independence of the mark and all child states jointly, proving the first test. The same conclusion holds for paired solutions with any i.i.d. coupling of their input labels across vertices, treating the mark pair as the mark and the state pair as the state.

## The minimal coupling and the noise comparison

Restrict to the support of $p$. Compare symmetric matrices in positive semidefinite order. On positive semidefinite couplings $R$ is order preserving and convex in this order along ordered segments. Indeed, for any test $h$ on the states,

$$
h^\top R(P)h=\mathbb E_\xi\, v_\xi^\top P^{\otimes d}v_\xi,\qquad v_\xi=h\circ F_\xi .
$$

Expanding at $P$ along a positive semidefinite increment gives positive semidefinite tensor coefficients. The iteration from $J$ increases since $R(J)-J$ is a covariance matrix, and is bounded above by $D$ since $R(D)=D$. Its limit $Q$ is fixed. In particular the second test is equivalent to the absence of a fixed coupling $J\le Q<D$ where the last inequality means $\le$ and unequal. This is a finite real quantifier elimination test, also with $p$ quantified.

Now suppose a whole-group solution exists. Couple its two input fields by retaining each entire vertex label with probability $t\in(0,1)$ and refreshing it independently otherwise. Let $P$ be the resulting root coupling. For every nonconstant real state test $h$,

$$
h^\top J h<h^\top P h<h^\top D h .
$$

Indeed the centered pullback to the product space has an orthogonal decomposition indexed by nonempty finite sets of coordinates, with each component centered in every one of its coordinates. This follows by expanding cylinder functions using the constant and centered subspaces in each variable and then taking closure. Noise multiplies the squared norm contribution of a component on $S$ by $t^{|S|}$ in the covariance. This also gives $P\to D$ as $t\uparrow1$. In particular $P$ is positive definite.

Paired star independence gives $P\le R(P)$. In fact the difference tested on $h$ equals

$$
(1-t)\mathbb E_\xi (v_\xi-\bar v)^\top P^{\otimes d}(v_\xi-\bar v),\qquad
\bar v=\mathbb E_\xi v_\xi,
$$

because the two root marks are identical with the retention mechanism and independent on refreshing.

## Contact with the segment of fixed endpoints

We prove $P\le Q$. Otherwise let $\alpha$ be least in $[0,1]$ such that

$$
P\le B=Q+\alpha(D-Q).
$$

Then $0<\alpha<1$, since $D-P$ kills constants and is positive definite on their orthogonal complement. By minimality $E=\ker(B-P)$ contains a nonconstant function. The form $D-Q$ restricted to $E$ has kernel exactly the constants, since on $E$ the form $D-P$ equals $(1-\alpha)(D-Q)$.

By the preceding comparisons,

$$
P\le R(P)\le R(B)\le (1-\alpha)R(Q)+\alpha R(D)=B.
$$

For each $h\in E$ equality holds throughout on testing against $h$. First, positive definiteness of $P$ and the noise difference formula show that $v_\xi$ is a single vector $v$ independent of the mark on its support. Next expand $B^{\otimes d}-P^{\otimes d}$ in $P$ and $B-P$. Vanishing of each term with one $B-P$, using invertibility of $P$ elsewhere, puts $v$ in $E^{\otimes d}$.

Finally the polynomial

$$
v^\top(Q+x(D-Q))^{\otimes d}v
$$

has nonnegative coefficients. Equality to its chord at the interior point $\alpha$ forces every coefficient of degree at least two to vanish. Thus each tensor form with $D-Q$ in two specified positions and $D$ in all others vanishes on $v$ by expanding those other factors as $Q+(D-Q)$. On $E$ the first form is positive definite modulo constants and $D$ is positive definite. Splitting $E$ into constants and centered functions therefore shows that $v$ is a sum of single-coordinate functions from $E$ and a constant. For centered $h$ this gives

$$
h(X_e)=\sum_i h_i(X_{s_i}),\qquad h_i\in E,\qquad \mathbb E h_i(X_e)=0 .
$$

Choose a centered nonzero $h\in E$ with the fewest distinct values on the state support. Only one summand can be nonzero. Indeed the children are independent, and the sum of two finite nonempty subsets of the reals has cardinality at least the sum of the cardinalities minus one, by following increasing sums. Each nonconstant summand has at least as many values as $h$. The single surviving function is again a minimizer with the same norm. Iterate at its child to obtain $h(X_e)=h_n(X_{w_n})$ for positive words of length $n$, with the $h_n$ centered of fixed norm. This contradicts mixing of the independent label shift, since correlations against translates tend to zero uniformly over a bounded set of a fixed finite-dimensional space. For each member of a basis this follows by cylinder approximation and eventual disjointness of coordinate sets.

Thus $P\le Q$ for all $t<1$. Passing to the limit gives $Q=D$.

## Recovery and uniqueness

For each vertex evaluate the forward tree to depth $n$ with independent boundary samples of law $p$ and the actual marks above the boundary. The result has law $p$. Two evaluations with independent boundaries and shared marks have joint law $R^n(J)$. Consequently their disagreement tends to zero. More generally depths $n$ and $m>n$ with independent auxiliary boundaries have exactly the same comparison law, since the deeper disjoint subtrees supply independent boundary values at level $n$. Using independent auxiliary samples at each depth gives a Cauchy sequence in probability. Its limit is measurable in forward marks alone, since replacing all auxiliary samples by independent copies gives the same limit almost surely (conditional independence forces a point mass). Use the same construction equivariantly everywhere. Passing to the limit in the depth recursion proves existence.

If another solution of marginal $p$ exists, pair it with this one using the same marks. Their root coupling $K$ satisfies $R(K)=K$ by marked star independence, without any symmetry requirement. On a tree of depth $n$ take independent leaf pairs of law $K$ and add a third independent boundary of law $p$. Use the same marks throughout. The first two outputs have coupling $K$, and each with the third has coupling $R^n(J)$. The union bound forces zero disagreement in $K$. This proves uniqueness and the forward measurability assertion. In particular when the rule ignores the mark every solution is constant, since $R(J)=J$ in that case.
