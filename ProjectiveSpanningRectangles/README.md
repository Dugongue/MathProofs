# Spanning rectangles in finite projective spaces

Let $X$ consist of the points of $\operatorname{PG}(k-1,q)$ with uniform probability measure. Let $Y$ be any finite matroid, and let $S_y\subseteq X$ be a set of neighbors for each $y\in Y$. We call a rectangle successful if it is entirely present, its points in $X$ span the ambient projective space and its vertices in $Y$ have rank at least $r$.

**Theorem 1.** Fix the prime power $q$, a positive integer $r$ and $\epsilon>0$. If there is no successful rectangle, then
$$
 \operatorname{rank}_Y\{y: |S_y|>(1/q+\epsilon)|X|\}
 \ \le\ C(q,r,\epsilon).
$$
The constant is independent of both ground ranks. The conclusion holds already for this one orientation of the target.

**Theorem 2.** For the two point sets of $\operatorname{PG}(k-1,q)$, the maximum density of a relation containing no successful rectangle tends to $1/q$ as $k\to\infty$. This remains true when success in the reverse orientation, with any fixed positive target, is forbidden as well. If the densities tend to $1/q$ under both prohibitions, the degrees on each side, normalized by the opposite size, converge to $1/q$ in mean absolute deviation.

For a comparison with [the general matroid limit](../MatroidBlockerLimit/MatroidLimit56.md), a common-neighbor moment estimate from a single orientation would only give the density bound $q^{-1/r}+o(1)$. Here the finite projective structure forces the full improvement to $1/q$. In particular the density threshold stays fixed as the prescribed opposite rank ranges over arbitrary fixed integers.

## 1. A principle for sets with a bounded list of exceptional witnesses

Work on a finite probability space $(X,\mu)$ and let $\mathcal H$ be a collection of subsets called witnesses. Fix $0<\rho<1$. Assume

- every witness has measure at most $\rho$,
- for every $\delta>0$ and every $B\subseteq X$, at most $L(\delta)$ witnesses $H$ satisfy
$$
 \mu(B\cap H)>\rho\,\mu(B)+\delta.
$$

The uniformity of $L$ over spaces is what makes the next result useful. Suppose a family of sets $S_y\subseteq X$ indexed by a matroid obeys
$$
 \bigcap_{y\in A} S_y\ \subseteq\ H_A\in\mathcal H
 \qquad\text{whenever $A$ is an independent $r$-set}.
$$

**Lemma 3.** The rank of the indices with $\mu(S_y)>\rho+\epsilon$ is bounded in terms of $r,\epsilon$ and the function $L$ only.

*Proof.* We may assume $r\ge2$ and $0<\epsilon<1-\rho$. For $r=1$ all nonloop indices already have measure at most $\rho$. Suppose there is an arbitrarily large independent family of high-measure indices. We give bounds by a finite sequence of selections.

First choose an integer $m$ with $m\epsilon>r-1$ and $m\ge r$. Fix $\delta=\epsilon^r/8$, round $L(\delta)$ up to a positive integer $l$, and choose $N$ at least the finite Ramsey number for an $m$-set homogeneous under an $l^r$-coloring of $r$-sets. Increase $N$ so that $\binom r2/N<\delta$. By the finite Ramsey theorem applied successively to $(r-1)$-sets and $r$-sets we can select $N$ of our indices so that at each of these two sizes all intersection measures differ by at most $\delta$. Use colors given by intervals of length $\delta$ in $[0,1]$. Thus the required starting size depends only on the stated parameters.

For a random point of $X$ let $t$ be the fraction of these $N$ sets containing it. Then $\mathbb E t>\rho+\epsilon$. For $h=r-1,r$, the mean of the intersection measures over $h$ distinct indices differs from $\mathbb E t^h$ by at most $\binom h2/N$, by sampling with replacement and conditioning on no collision. Hence each individual intersection measure at size $h$ differs from $\mathbb E t^h$ by at most $2\delta$. By positive correlation of increasing functions of one variable and Jensen's inequality,
$$
 \mathbb E t^r-\rho\,\mathbb E t^{r-1}
 \ge (\mathbb E t-\rho)\mathbb E t^{r-1}>\epsilon^r .
$$
Consequently for **every** $r$-set $A$ of these indices and every face $F$ obtained by removing one member, with $B_F=\bigcap_{y\in F} S_y$,
$$
 \mu(B_F\cap H_A)\ \ge\ \mu\left(\bigcap_{y\in A}S_y\right)
 > \rho\,\mu(B_F)+\delta .
$$
Indeed $4\delta$ covers both approximation errors. Thus the witness $H_A$ belongs to a list of at most $l$ choices attached to each of its faces.

Order the $N$ indices, and fix an ordering of the exceptional list at each face. Color each $r$-set by the $r$ list positions of its chosen witness, using deletion of its first, second, and subsequent members in increasing order. On a homogeneous $m$-set the witness is constant. To see this, changing one member without changing its position in the ordered tuple leaves the corresponding face fixed and uses the same entry of its list. These moves connect all increasing $r$-tuples on the $m$-set, since one can lower the first member to the smallest value, the second to the next smallest and so on.

Write $H$ for the common witness. Outside $H$ no point can belong to $r$ of the selected $m$ sets. But each contributes more than $\epsilon$ in measure outside $H$, contradicting $m\epsilon>r-1$ upon summation. This proves the lemma. $\square$

## 2. The projective list bound and sharp density

Let $X=\operatorname{PG}(k-1,q)$ with $k\ge2$, $\rho=1/q$, and let the witnesses be all projective hyperplanes. Put
$$
 h=\frac{q^{k-1}-1}{q^k-1}<\rho,\qquad
 h_2=\frac{q^{k-2}-1}{q^k-1}.
$$
These are the normalized sizes of a hyperplane and of the intersection of two distinct hyperplanes. In particular $h_2\le h^2$. Put $v_H=1_H-h$ in real $L^2(X)$ for the uniform measure. Their Gram matrix has diagonal $h-h^2$ and constant off-diagonal $h_2-h^2\le0$. Its largest eigenvalue is at most $h-h_2\le1$, by splitting off the constant vector. Thus for any set $B$,
$$
 \sum_H |\mu(B\cap H)-h\mu(B)|^2\le \mu(B).
$$
This follows also by taking the adjoint of the linear map with columns $v_H$. In particular one may take $L(\delta)=\delta^{-2}$ in Lemma 3. Every nonspanning point set is contained in a hyperplane. Applying the lemma proves Theorem 1, with the one-point space immediate separately.

For Theorem 2 every set of bounded rank in the opposite projective space has bounded size, at most $(q^C-1)/(q-1)$ for rank at most $C$. Theorem 1 thus bounds the upper limit of the density by $\rho$. Orthogonality under a nondegenerate pairing between the two vector spaces gives density $h$ and blocks both orientations already for target one. For a second example choose a representative vector at each point and allow a pair when its pairing is one. For two distinct opposite points, any common neighbor is orthogonal to the nonzero difference of the representatives. Thus this blocks both orientations at targets at least two. Independent uniform choices of representatives have expected density $(1-h)/(q-1)$, tending to $\rho$.

In an extremizing sequence the mean positive deviation of the degrees from $\rho$ tends to zero by Theorem 1 and the vanishing proportion of any bounded-rank set. As the overall mean tends to $\rho$, the mean negative deviation vanishes too. Apply this on both sides. This proves Theorem 2. $\square$

The same one-sided density conclusion holds for any varying opposite probability measures giving vanishing mass to sets of each fixed rank. On the projective side one may also take nonuniform measures $\mu'$ with density of bounded $L^2(\mu)$ norm relative to uniform measure, provided the maximum hyperplane mass tends to $\rho$. Indeed apply the Gram estimate to the density times $1_B$. For every fixed $\rho'>\rho$, eventually all hyperplane masses are at most $\rho'$ and the exceptional lists at threshold $\rho'\mu'(B)+\delta$ have uniformly bounded size. Use Lemma 3 and then let $\rho'$ decrease to $\rho$.

## 3. Stability against all subrectangles

**Theorem 4.** Under the two prohibitions of Theorem 2, every sequence of relations $W$ of density tending to $\rho=1/q$ satisfies
$$
 \sup_{R\subseteq X,\ T\subseteq Y}
 \left|\mathbb E\,1_R(x)1_T(y)(W(x,y)-\rho)\right|\longrightarrow0 .
$$
The two dimensions may grow at unrelated rates. The assertion concerns sequences satisfying the density assumption.

The proof needs a refinement of Lemma 3. On one side, a large bias on a test set forces some neighborhoods to be close to a hyperplane. On the other side, uniformity of the degrees prevents a positive mass of columns from concentrating near any single hyperplane.

**Lemma 5.** In the setting of Theorem 1 fix $\eta,\tau>0$. For some $\gamma>0$ depending only on $r,\rho,\eta,\tau$, and every test set $R\subseteq X$, each of the following two classes of indices has bounded rank, uniformly in $R$ and the dimensions. The common requirements are
$$
 |\mu(S_y)-\rho|\le\gamma,\qquad
 \mu(S_y\mathbin{\triangle} H)\ge\tau\quad\text{for all hyperplanes }H .
$$
The two classes are given by either sign of
$$
 \pm\bigl(\mu(R\cap S_y)-\rho\mu(R)\bigr)\ge\eta .
$$

*Proof.* For $r=1$ a nonloop neighborhood is contained in a hyperplane, so $\gamma<\tau$ suffices.

Take $r\ge2$. Choose $0<\gamma<\min(\eta/2,\rho/2)$ sufficiently small that
$$
 (\rho-\gamma)^2+\eta^2/4>\rho(\rho+\gamma)+\eta^2/8.
$$
Suppose many independent indices satisfy the common requirements and the same sign. For any subcollection and its membership fraction $t$ as in Lemma 3, put $a=\mathbb E t$. Then $|a-\rho|\le\gamma$ and $|\int_R (t-a)|\ge\eta/2$. Cauchy–Schwarz gives $\mathbb E t^2\ge a^2+\eta^2/4$. Therefore
$$
 \frac{\mathbb E t^r}{\mathbb E t^{r-1}}
 \ge\frac{\mathbb E t^2}{\mathbb E t}
 >\rho+\eta^2/8.
$$
The first inequality is log-convexity of moments by Cauchy–Schwarz. As $\mathbb E t^{r-1}\ge(\rho/2)^{r-1}$, this gives a uniform positive gap $\Delta=(\eta^2/8)(\rho/2)^{r-1}$ in the moment comparison.

Apply the two Ramsey selections of Lemma 3 with $\delta=\Delta/8$ and with final size $m$ so large that $2(r-1)/m<\tau/2$. Decrease $\gamma$ further to be below $\tau/2$ if necessary. On the resulting homogeneous set a common hyperplane $H$ witnesses all $r$-sets. Some index has $\mu(S_y\setminus H)\le(r-1)/m$, and then
$$
 \mu(S_y\mathbin{\triangle} H)=\mu(H)-\mu(S_y)+2\mu(S_y\setminus H)
 \le\gamma+2(r-1)/m<\tau.
$$
This is a contradiction. $\square$

*Proof of Theorem 4.* Use uniform probability on each side and write
$$
 b_R(y)=\mu(R\cap S_y)-\rho\mu(R).
$$
We first prove
$$
 \sup_{H\ {\rm hyperplane}}\mathbb E_y |b_H(y)|\longrightarrow0. \tag{1}
$$
For any fixed $\eta>0$, if $S_y$ is within $\eta/3$ in symmetric difference of a hyperplane $J$, then
$$
 b_H(y)\ge h_2-\eta/3-\rho h>-\eta
$$
for all sufficiently large $k$, uniformly in $H,J$, since $h_2\to\rho^2$. Thus indices with $b_H(y)\le-\eta$ either have atypical degree in the sense of Lemma 5 or belong to the bounded-rank negative class of that lemma with $\tau=\eta/3$. Both have vanishing proportion uniformly in $H$, by Theorem 2 and the sizes of bounded-rank sets. It follows that the mean negative part tends to zero uniformly. On the other hand $|\mathbb E_y b_H(y)|$ is at most the mean absolute row degree deviation, tending to zero. This proves (1).

Now take any $R$ and fix $\eta>0$. Choose $\tau<\min(\eta/4,\rho(1-\rho)/4)$. By Lemma 5 and degree concentration, apart from a vanishing proportion of columns, $|b_R(y)|\ge\eta$ implies $\mu(S_y\mathbin{\triangle} J)<\tau$ for some hyperplane $J$. Such a $J$ must satisfy
$$
 |\mu(R\cap J)-h\mu(R)|\ge\eta-\tau-|\rho-h|>\eta/2
$$
for large $k$. By the Gram estimate there are at most $4/\eta^2$ possibilities, regardless of $R$. For each one the close columns have $b_J(y)\ge (1-\rho)h-\tau>\rho(1-\rho)/2$ once $k$ is large. Their proportion is uniformly vanishing by (1). Taking the union over the bounded list proves $\sup_R\Pr_y(|b_R(y)|\ge\eta)\to0$. Since $\eta$ was arbitrary, the same holds for $\sup_R \mathbb E_y |b_R(y)|$, which bounds the desired discrepancy. $\square$

## 4. Normalization by the spanning deletion costs

For unit masses on a projective point set $X$ the least deletion preventing spanning is $D_X=(1-h)|X|$. Thus for two copies of the same space and positive fixed targets, the sharp limiting forbidden cost divided by $D_XD_Y$ is
$$
 \frac{1-\rho}{(1-\rho)^2}=\frac{q}{q-1}.
$$
This follows from Theorem 2 with orthogonality giving the matching construction. Theorem 4 describes the rectangle discrepancy at equality. The proof is qualitative in the rate of convergence, since the exceptional rank estimates use finite Ramsey numbers.
