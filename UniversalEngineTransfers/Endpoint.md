# A finite criterion including equality at the rounding threshold

Use the finite tests, sites and alphabets of [Variational.md](Variational.md). The following refines that formula to decide the endpoint too, even when every optimal family has some center on a proper subface.

**Theorem.** Support-preserving deterministic rules that avoid every forbidden output whenever $F_e\le t$ exist exactly when the following finite data exist.

Choose for every site $i$ and every nonempty $U\subseteq A_i$ a law $z_{i,U}\in\Delta(U)$ and a letter $a_{i,U}$ of positive probability under it. For each test $e$ and tuple of sets $U_i$ in its scope impose both conditions

$$
\begin{aligned}
(\prod_i U_i)\cap B_e\ne\varnothing
&\quad\Longrightarrow\quad F_e((z_{i,U_i})_i)\ge t,\\
(a_{i,U_i})_i\in B_e
&\quad\Longrightarrow\quad F_e((z_{i,U_i})_i)>t.
\end{aligned}
$$

For the convention of requiring avoidance only when $F_e<t$, the first condition alone suffices and is necessary. Thus the strict input convention always admits its supremal threshold. For rational tables and algebraic thresholds either criterion is decidable by real quantifier elimination, treating the letter choices by finite disjunctions.

## Necessity

Suppose the rules $f_i$ exist. On each face $U$ take subdivisions of mesh tending to zero and use $f_i$ as the coloring of their vertices. Support preservation gives a Sperner coloring. By [Sperner's lemma as used in the variational argument](Variational.md) there is a small simplex displaying every color in $U$. Pass to a convergent subsequence of these shrinking simplices. Their vertices of each prescribed color converge to one common point $z_{i,U}$. Choose $a_{i,U}=f_i(z_{i,U})$.

For any forbidden output belonging to a product of the indicated sets, approximate each center by inputs of the prescribed color. Since the sites are distinct, these approximations can be chosen simultaneously. Each approximating tuple has cost greater than $t$ under the non-strict input convention, or at least $t$ under the strict convention. Continuity gives the first condition. Applying the rules to the centers themselves gives the second condition when required.

## Sufficiency

Every law $p$ at site $i$ is a convex combination with positive coefficients of centers indexed by a chain of nonempty subsets

$$
U_1\subsetneq\cdots\subsetneq U_l.
$$

Indeed start with $U=\mathrm{supp}(p)$ and subtract the largest multiple $\lambda z_{i,U}$ that keeps every coordinate nonnegative. The number $\lambda$ is positive and at most one. If it equals one we are done. Otherwise normalize the residual and repeat. Each residual has strictly smaller support. Reversing the resulting list gives the chain. This deterministic procedure works even for centers with zero entries inside their indexing sets.

Output $a_{i,U_1}$. This letter is in the support of $p$ and belongs to every indexing set in its chain. Suppose a forbidden tuple is obtained. Expand $F_e$ by separate affinity over the center combinations at its sites. Every term is at least $t$ by the first condition, since the product of its indexing sets contains that forbidden tuple. The term from the smallest set at every site has positive weight and, when the second condition is imposed, is strictly greater than $t$. The expectation therefore exceeds $t$ in that case, and is at least $t$ otherwise. This proves both assertions.
