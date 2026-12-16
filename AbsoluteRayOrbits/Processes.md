# Joint limits at all embeddings, including concentration of moments

We use the notation of [Deforming every embedding](Absolute.md). Fix $r\ge1$ and take the sequence of tuples $x_j$ in [The exact number of marks](Optimal.md), Theorem 1. The only approximation property we need is that every continuous compatible $f:X\to\mathbf C^r$ of mean $\mathbf1=(1,\ldots,1)$ on each fiber can be approximated uniformly at arbitrarily late stages. Every tuple in the sequence has these same means.

Choose a lift $\sigma_v\in X$ for each embedding $v$ of $K$, with $\sigma_{\bar v}=J\sigma_v$ on nonreal pairs. Write $J\sigma_v=\sigma_{\bar v} c_v$, so $c_v=1$ for nonreal $v$ and $c_v$ is an involution for real $v$. Put $E=\prod_v\mathbf C^r$ with its Euclidean norm viewed over the reals. Let $e\in E$ have all entries one. Use the **same** Haar sample $g\in G$ for all embeddings. With $\mu$ denoting Haar probability and $\Gamma\subset G$ any countable subgroup containing every $c_v$, set
$$
Y_j(g)=(\sigma_v(g x_j))_v,\qquad
Z_j(g)_\gamma=Y_j(g\gamma)\quad(\gamma\in\Gamma).
$$
One can include any other choice of countably many lifts by adjoining the corresponding shifts to $\Gamma$.

## 1. Exact weak limits and the cost of a change of mean

The weak subsequential limits of the laws of $(g,Z_j)$ are precisely the probability measures $\nu$ on $G\times E^\Gamma$ satisfying the following three conditions.

* The first marginal is $\mu$.
* The measure is invariant under $(g,z)\mapsto(g\beta,(z_{\beta\gamma})_\gamma)$ for every $\beta\in\Gamma$.
* Almost surely
$$
z_{\gamma c_v,\bar v}=\overline{z_{\gamma,v}}
\qquad(\gamma\in\Gamma,\ v:K\hookrightarrow\mathbf C).
\tag{1}
$$

In particular one can take the product of Haar measure with **any** stationary law satisfying (1). More generally one can retain all correlations with the original Haar sample allowed by these conditions. There is no moment requirement.

Here are two sharper conclusions. Use $z_D=(z_\gamma)_{\gamma\in D}$ for any nonempty finite window $D\subset\Gamma$.

1. If $\int|z_1|^p\,d\nu<\infty$ for $p>0$, one can obtain weak convergence together with convergence of the $p$-th moments in every finite window precisely when $p<1$ or $\int z_1\,d\nu=e$.
2. For any law with finite first moment put $b=e-\int z_1\,d\nu$. There is a **single subsequence** converging weakly to $\nu$ such that for every finite window and every real seminorm $N$ on $E^D$,
$$
\lim_j\int N(Z_j(g)_D)\,d\mu(g)
=\int N(z_D)\,d\nu + N((b)_{\gamma\in D}).
\tag{2}
$$
This is the smallest possible limit, even allowing a lower limit and choosing the subsequence separately for each seminorm. In particular the full defect in the mean can escape while **every finite difference** $Y_j(g\beta)-Y_j(g)$ retains convergence of its first absolute moment.

We prove a classification that also describes the directions in which moments can escape.

## 2. A classification for prescribed concentrations

Fix $p>0$. Give $E^D$ the Euclidean norm and write $S_D$ for its unit sphere. Test a window with continuous real functions $F(g,y)$ on $G\times E^D$ for which
$$
F^\infty(g,u)=\lim_{t\to\infty}t^{-p}F(g,tu)
$$
exists uniformly on $G\times S_D$. In particular $|F(g,y)|\le C(1+|y|^p)$. For a weak limit $\nu$ as in §1 with finite $p$-th moment, prescribe a finite nonnegative measure $\lambda_D$ on $G\times S_D$ for each window. We ask for a subsequence satisfying simultaneously
$$
\lim_j\int F(g,Z_j(g)_D)\,d\mu
=\int F(g,z_D)\,d\nu+\int F^\infty(g,u)\,d\lambda_D.
\tag{3}
$$
The classification uses exactly the following conditions.

**Restriction.** For $D\subset B$, project $(g,u)\in G\times S_B$ to $(g,u_D/|u_D|)$ with weight $|u_D|^p$, discarding zero projections. The image of $\lambda_B$ with these weights must equal $\lambda_D$.

**Translation.** Under $(g,u)\mapsto(g\beta,(u_{\beta\gamma})_{\gamma\in D})$, the image of $\lambda_{\beta D}$ must equal $\lambda_D$.

**Conjugation.** The directions obey (1) whenever both indices lie in the window.

**Mean.** Write $\lambda_{\{1\}}=\lambda_*$. The required identities are
$$
\begin{aligned}
\int z_1\,d\nu+\int u\,d\lambda_* &= e &&(p=1),\\
\int z_1\,d\nu &= e &&(p>1).
\end{aligned}
$$
There is no mean condition for $0<p<1$.

**Theorem.** These conditions are necessary and sufficient for (3). They exhaust all subsequential behavior with bounded $p$-th moments in the sense that every subsequence with $\sup_j\int |Y_j|^p\,d\mu<\infty$ has a further subsequence of the form (3).

**Necessity and compactness.** Compactify each window by $y\mapsto y/(1+|y|)$ in the closed unit ball. The tests divided by $1+|y|^p$ are exactly the continuous functions on this compactification with $g$ retained, with boundary values $F^\infty$. The laws weighted by $1+|y|^p$ have bounded mass in each window by translation and finite dimensionality. Take a diagonal weak limit of these finite measures. The unweighted process laws are tight by the coordinate moment bound and a choice of compact coordinate balls with summably small tail probabilities. Taking a further limit gives $\nu$ with finite $p$-th moment. By tests of compact support the interior weighted measures are precisely the corresponding marginals of $\nu$ weighted by $1+|y|^p$. The boundary parts give $\lambda_D$.

The weak conditions of §1 hold by closedness and invariance. Restricting tests to smaller windows gives the stated weight because the recession term is homogeneous of degree $p$ upon radial extension. At zero projection this extension is continuous with value zero. Equivalently the projection of the compactifications with weight $(1+|y_D|^p)/(1+|y_B|^p)$ acts continuously on tests even at such directions. Translation and the closed linear constraints (1) pass to the boundary as well. At $p\ge1$ apply (3) to linear coordinate tests, whose recession terms are linear for $p=1$ and zero for $p>1$. This proves necessity.

## 3. Packing finite quotients

We give the construction for sufficiency. For a finite set $D$ of shifts let $\Lambda$ be generated by $D$ and all $c_v$. Write $\Lambda=\mathbf Z^a\times T$ additively in this paragraph, with $T$ finite. For any $\eta>0$, in all sufficiently fine ray quotients $A$ of $G$ one can place disjoint translates of boxes $B_h=\{0,\ldots,h-1\}^a\times T$ with finitely many fixed lengths, so that more than $1-\eta$ of all positions belong to boxes and have $b+D$ inside their box in box coordinates. Every box is stable under all $c_v$. For $a=0$ take cosets of $T$. Otherwise choose $0<\epsilon<\eta/3$ and lengths $h_1>\cdots>h_s$ with $(1-2^{-a})^s<\epsilon$. Take the shortest large enough for interior loss below $\epsilon$ and successive ratios small enough that $(1+h_{i+1}/h_i)^a-1<\epsilon$. Take the quotient fine enough to separate all box elements, required translates and differences, possible by residual finiteness in $G$. At each length pack greedily to maximality avoiding earlier boxes. If the uncovered fraction is $q$, at least $q-\epsilon$ of all centers avoid earlier boxes, since thickening each earlier box by the negative of the present box adds at most $\epsilon$ times its size. By maximality the translates of $B_h-B_h$ about the chosen centers at this step cover the available centers. As $|B_h-B_h|\le2^a|B_h|$, the next uncovered fraction is at most $(1-2^{-a})q+2^{-a}\epsilon$. At the end it is below $2\epsilon$, proving the claim.

## 4. Constructing both parts of the limit

Fix finitely many tests, viewed on one window $D$ containing $1$ by restriction. Include $|y_1|^p$ and, for $p\ge1$, real components of $y_1$. In the weak-only problem use bounded continuous cylinder tests instead and omit all moment and linear tests. We first treat tests for which the $g$ dependence factors through one finite quotient $A_0$ of $G$. Choose a packing as above in a finer quotient $A$, whose size may be made arbitrarily large after the lengths have been fixed.

Use multiplicative notation again. For a box with center projecting to $a\in A_0$ and index set $B$, let $P_{a,B}$ be the law of $z_B$ under $\nu$ conditional on $g$ projecting to $a$. Let $Q_{a,B}$ be the measure on $S_B$ obtained by restricting $\lambda_B$ to this same cell, projecting away $g$ and multiplying by $|A_0|$. The latter normalization uses the Haar mass of the cell, even when the concentration has singular first marginal.

For a large real $R$ choose the entire array of labels in the box according to the probability measure
$$
(1-R^{-p}\|Q_{a,B}\|)P_{a,B}
+R^{-p}(u\mapsto Ru)_*Q_{a,B},
$$
where $\|Q\|$ denotes mass. For weak-only approximation simply use $P_{a,B}$. Put zero outside the boxes. Make the choices independently across boxes. The labels give a locally constant function $Y:G\to E$ by pullback. By stability under every $c_v$, the sampled labels obey (1), so they define a compatible function on $X$ by $f(\sigma_v g)=Y(g)_v$.

At an interior position $b\in B$ the test sees the coordinates $bD$. Translation of $P_{a,B}$ gives the conditional law of $z_D$ at cell $ab$ in $A_0$. As $R\to\infty$, the other contribution to the expectation tends to
$$
\int |u_{bD}|^p F^\infty\left(ab,
\frac{(u_{b\gamma})_{\gamma\in D}}{|u_{bD}|}\right)dQ_{a,B}(u),
$$
with zero integrand at zero projection. This follows by dominated convergence using the growth bound. By restriction and translation the result is exactly the boundary integral for $\lambda_D$ on cell $ab$ multiplied by $|A_0|$. The finitely many box types make convergence uniform over all such positions for fixed packing lengths.

There is a bound independent of the lengths for the expected $p$-th power of every individual label,
$$
|A_0|\left(\int|z_1|^p\,d\nu+\|\lambda_*\|\right).
$$
Indeed apply restriction and translation to one coordinate and use the definition of the two cell measures. Hence tests at positions crossing box boundaries also have uniformly bounded expected absolute value, with a bound depending only on the tests, the cell quotient and the one-coordinate data. The same applies to the desired cell integrals. In the weak-only case boundedness suffices. Thus the difference due to omitted positions is $O(\eta)$ independently of the lengths. Averaging the full desired cell integrals gives the right side of (3) because the positions of $A$ are equidistributed in $A_0$.

For precision about deterministic realization, after choosing $\eta$, the lengths and $R$, truncate sampled box arrays by replacing the **whole box** by zero whenever its largest label exceeds $M$. The change in expected interior tests tends to zero uniformly as $M\to\infty$ by integrability and the finite number of box types. The bound at boundary points remains valid. At fixed $M$, all tests in play are bounded on the resulting labels. Each interior average is a sum of independent box contributions with variance in total at most a constant times $\max_B |B|/|A|$. Chebyshev's inequality gives simultaneous approximation of the expectations with probability tending to one as $|A|$ grows. The sum over the tests of the absolute boundary contributions has expectation $O(\eta)$, hence with probability at least one half is at most twice that bound. Taking $\eta$ sufficiently small and then $|A|$ sufficiently large gives a deterministic choice with all errors arbitrarily small.

## 5. Means and passage to the algebraic tuples

Diagonalize over a countable dense family of tests on the weighted compactifications for each finite window. Tests depending on $g$ through finite quotients are dense by uniform continuity. The one-coordinate moment test ensures uniformly bounded masses on each compactification, so convergence extends to every test. In the weak-only problem take compactly supported continuous tests in the value coordinates, dense on compact sets with support in successive balls, together with the constant one. Finite-dimensional weak convergence to probability marginals implies weak convergence on the countable product by tightness, using coordinate compact sets with summable error budgets.

For $p\ge1$ the constructed means converge to $e$ by the linear tests and the mean condition. Translate the labels by the constant vector $e-\int Y\,d\mu$. This respects (1) because their means already obey the induced conjugation relations. These translations tend to zero, so they preserve (3). Indeed for vectors $h\to0$ in a fixed window,
$$
\sup_{g,y}\frac{|F(g,y+h)-F(g,y)|}{1+|y|^p}\longrightarrow0
$$
by uniform continuity on the compactification and uniform convergence of $(1+|y+h|^p)/(1+|y|^p)$ to one. The moment bounds now apply.

For $p<1$ or the weak-only problem, take a clopen set $U\subset G$ of arbitrarily small positive Haar measure $\delta$, stable under the finite subgroup generated by all $c_v$. Such sets are obtained by taking the inverse image of that subgroup's image in arbitrarily large finite quotients. Add $(e-\int Y\,d\mu)/\delta$ on $U$ to achieve the exact means compatibly. A window $D$ changes on a set of measure at most $|D|\delta$. For fixed bounded labels the integral error tends to zero as $\delta\to0$, by boundedness of the weak tests or by the bound $O_Y(\delta+\delta^{1-p})$ for each growth test. Choose $\delta$ separately at each step for its finite test list.

The corrected functions are continuous compatible functions with the required means. By [The exact number of marks](Optimal.md), Theorem 1, approximate each uniformly by a tuple at a later stage, as accurately as needed for its finite list of integrals by continuity on the relevant compact range. This proves sufficiency for (3) and for weak convergence alone.

## 6. Sharpness and simultaneous attainment

For convergence with $p$-th moments take every $\lambda_D=0$. Conversely, convergence of those moments forces the boundary masses to vanish on every further convergent subsequence by testing with $|y|^p$. This proves the first sharpening in §1.

For (2) take $p=1$. If $b\ne0$, for each $D$ put $b_D=(b)_{\gamma\in D}$ and set
$$
\lambda_D=|b_D|\,\mu\otimes\delta_{b_D/|b_D|}.
$$
If $b=0$ use zero measures. The vector $b$ obeys the conjugation relations for constant configurations by stationarity and (1). The weighted restrictions are consistent, translation holds, and the mean equation is exact. Formula (3) applied to seminorms gives (2). For the lower bound choose a real linear functional $L\le N$ with $L(b_D)=N(b_D)$ by Hahn–Banach. Apply lower semicontinuity under weak convergence to the nonnegative continuous function $N-L$. The integral of $L$ at each stage is $L((e)_{\gamma\in D})$ by the exact means. Rearrangement gives the lower bound claimed, even without a uniform first-moment bound. $\square$
