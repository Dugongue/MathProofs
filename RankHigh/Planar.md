# Exact complexity of two-row closedness relative to fractional Haemers approximation

We use ordinary computable many-one reductions throughout, including for the relativized classes below. Write $R_n$ for the closed conic hull of dimension vectors of arrangements of $n$ subspaces over $\mathbb Q$, with coordinate $H(I)$ the dimension of the sum over a subset $I$. Let $\mathsf{Closed}_2$ be the set of two-row integer matrices $L$ for which $L(R_n)$ is closed, including the source size in the input. Write $h$ for the rational fractional Haemers bound. Take the graph $U$ of the [universal graph theorem](Universal.md) and put
$$
 \beta=1/h(U), \qquad D=\{q\in\mathbb Q:q<\beta\}
$$
with a fixed computable numbering of the rationals. The set $D$ is computably enumerable by finite fitting witnesses. Its degree is that of uniform approximation of $h$. Indeed bisection recovers $\beta$ from $D$, and if $\beta$ is irrational a value oracle decides every rational comparison. If it is rational both the cut and the value are computable by hardwiring a rational.

**Theorem.** The problem $\mathsf{Closed}_2$ is $\Sigma^0_2(D)$-complete. Hardness holds for one fixed source size and **only one variable integer entry**. There are fixed integer rows $A,B$ and a standard coordinate row $E$ such that the matrices
$$
 \begin{pmatrix}A\\B+eE\end{pmatrix},\qquad e\in\mathbb N ,
$$
already give a complete problem in the parameter $e$.

Thus the problem has Turing degree $D''$. It is $\Pi^0_2$-hard **if and only if** $D$ is high, meaning $D'\equiv_T\varnothing''$. In that case it is $\Sigma^0_3$-complete. It is $\Sigma^0_2$-complete if and only if $D$ is low, meaning $D'\equiv_T\varnothing'$.

The theorem gives a relative classification for the planar question of [Chen, Theorem 6](https://arxiv.org/abs/2612.24922). It does not decide whether the particular degree is high. The central point in the lower bound is to realize an oracle-dependent distinction by a fixed rational map even though only ordinary programs are available in Chen's exact image theorem.

## 1. Upper bound

We give the relativization explicitly. Put $K=\{H\in R_n:H([n])\le1\}$, a compact convex set. For a planar image, closedness is equivalent to
$$
 \exists b\in\mathbb N_{>0}\quad
 \forall v\in K\quad Lv\in b\|Lv\|_\infty L(K). \tag{1}
$$
A closed convex cone in the plane is finitely generated, including in the cases of a line, a half-plane or the whole plane. Choose a lift of each generator. Every nonzero vector is a nonnegative combination of a linearly independent subset, by eliminating dependencies. The finitely many coefficient maps on their spans have bounded norm, giving the uniform bound on lift size in (1). Conversely the unit directions of the image are then precisely the intersection of the unit sphere with $bL(K)$, which is compact.

A dense list in $K$ is supplied by rationally scaled finite arrangements, since rational conic combinations can be made by direct sums and rescaling. Testing (1) on this list suffices by compactness. With oracle $D$ the [universal graph theorem](Universal.md) provides uniform approximation of $h$, hence support values of $K$ in all integer directions by [the effective support construction in Section 4](Offsets.md). Strict rational separation thus enumerates any failure for a fixed $b$ and a tested point. The case $Lv=0$ always passes. Existence of a $b$ with no failure is $\Sigma^0_2(D)$.

## 2. Comparing two rank sums with a linear penalty

Let $a,b$ be two nonempty finite sums of coordinates, allowing repetitions. There is a fixed extension by finitely many labels and an integer linear form $\Delta$ on the larger rank cone with
$$
 \Delta\ge |a-b|.
$$
Moreover every original vector has an extension attaining equality. The extension need only preserve the original coordinates.

Write $a=\sum_i H(A_i)$ and $b=\sum_j H(B_j)$, where tuples stand for their spans. Add new labels $X_{ij},Y_{ij},C_{ij}$. For a tuple $Z=(Z_1,\ldots,Z_l)$ set
$$
 d(A,Z)=2H(A,Z)-H(A)-H(Z)+\sum_k H(Z_k)-H(Z).
$$
It dominates $|H(A)-\sum_k H(Z_k)|$ by the triangle inequality. It vanishes when $Z$ is a direct decomposition of $A$. Also put
$$
 m(X,Y,C)=H(X)+H(Y)-2I(X;Y\mid C)
$$
where $I(X;Y\mid C)=H(X,C)+H(Y,C)-H(X,Y,C)-H(C)$. This intersection dimension in the quotient by $C$ is at most either original dimension, so $m\ge|H(X)-H(Y)|$. Equality is possible when $X,Y$ have equal dimension by choosing $C$ a common complement. Such a complement exists by extending a basis of the intersection separately to bases in the two spaces, pairing the added vectors and using their differences, then adjoining a complement of $X+Y$.

Set
$$
 \Delta=\sum_i d(A_i,X_{i*})+\sum_j d(B_j,Y_{*j})
       +\sum_{ij}m(X_{ij},Y_{ij},C_{ij}).
$$
The triangle inequality gives the required estimate on all finite arrangements, hence on the closed cone.

For finite arrangements match $\min(a,b)$ dimensions between the two lists, regarding repeated occurrences as separate supplies. This is just a partial bijection of basis lists of the external sums. Split each $A_i$ into the subspaces $X_{ij}$ spanned by its matched groups and an unused part, and each $B_j$ into the corresponding $Y_{ij}$ and an unused part. Their paired dimensions agree. The $m$ terms vanish by common complements and the $d$ terms sum to the unmatched dimension. All new labels can be chosen in the original total span. For a general vector approximate it by scaled finite arrangements. The scaled extensions have bounded total dimension, so a convergent subsequence proves equality by continuity.

In particular if $u$ is any integer linear form on one label set and $S$ is total rank on a disjoint label set, we can use such a $\Delta$ for $|u-S|$ by moving negative terms across. One may pad both sides by the same coordinate if necessary.

## 3. Expressing oracle finiteness by rational thresholds

Let $W_e^D$ be the sets enumerated by all programs with oracle $D$. The index set of finite $W_e^D$ is $\Sigma^0_2(D)$-complete by ordinary many-one reductions. Indeed finiteness says that some bound is never exceeded. For a predicate $\exists j\,\forall u\,R^D(x,j,u)$ with $R^D$ decidable in $D$, produce the index of an oracle program which at stage $s$ outputs the least $j\le s$ passing all tests up to $s$, or $s+1$ if none passes. Its range is bounded precisely in the positive case. Only writing the program is part of the reduction.

We claim there is a uniformly **computable** double sequence $q_{e,i}\in[0,2]\cap\mathbb Q$ such that
$$
 W_e^D\text{ is finite}\quad\Longleftrightarrow\quad
 \{i:q_{e,i}>\beta\}\text{ is finite}. \tag{2}
$$
If $\beta$ is rational, fix it in the program and use $2$ at each step reporting a new element and zero otherwise, allowing at most one output per step. This case distinction concerns a single fixed degree and requires no rationality test on input data.

Otherwise $0<\beta<1$ is irrational. For each $j\ge1$ enumerate the finite transcripts of the deterministic oracle program up to exactly the first step at which it has reported $j$ distinct elements. Branch only at actual queries, using consistent answers and no unused oracle bits. Ignore transcripts containing a negative answer at a negative rational. Wait until every affirmative answer of a transcript is certified by the computable enumeration of $D$. Then issue once the number
$$
 q=\min\bigl(\{2\}\cup\{r: \text{the transcript answered negatively at }r\}\bigr).
$$
Dovetail these tasks, placing at most one issued number at each step and filling other positions by zero. The output is greater than $\beta$ exactly when all negative answers were correct, because $\beta$ is irrational. Every affirmative answer is already certified. For each $j$ there is consequently exactly one output greater than $\beta$ from its transcripts if the actual computation has at least $j$ distinct outputs, and none otherwise. This proves (2). Using first occurrences prevents one true transcript from giving infinitely many contributions.

## 4. A one-entry family

For $i,j\ge0$ set
$$
 w_i=2^{-i-1},\quad y_j=2-\frac1{j+1},\quad
 d_j=y_{j+1}-y_j,\quad \kappa_j=d_j/8,\quad
 z_j=\sum_{l<j}(l+1/2)d_l .
$$
At an integer input $e$ the expression $\ell_j(e)=e y_j-z_j$ is maximized at $j=e$. In fact
$$
 \ell_{j+1}(e)-\ell_j(e)=(e-j-1/2)d_j,
$$
so $\ell_e(e)-\ell_j(e)\ge d_j/2$ for $j\ne e$, using that $d_j$ decreases. Also $\ell_e(e)\ge\ell_0(e)=e$.

For each $j$ and every finite subset $F$ of the nonnegative integers form the rational vector
$$
 g(j,F)=\left(1,y_j,z_j,\ \kappa_j\sum_{i\in F}w_i q_{j,i},\
 \kappa_j\left(1-\sum_{i\in F}w_i\right)\right).
$$
Take the conic hull of this computable list and the additional vectors
$$
 (1,0,0,0,0),\qquad (0,0,0,-1,0).
$$
By [Chen, Theorem 4](https://arxiv.org/abs/2612.24922) this cone **without taking a closure** is the image of a fixed rank cone under five integer forms $(s,y,z,t,u)$. The fixed list spans the output space. Indeed the only relation on the triples $(y_j,z_j,\kappa_j)$ is trivial since $z_j$ diverges, $y_j\to2$ and $\kappa_j\to0$ through positive values. Together with the extra vectors this gives five independent rational generators, providing interior data if needed. In particular $u,y\ge0$.

On disjoint labels take the two fixed forms $S,T$ of [the graph sector formula](Offsets.md), applied to $U$. Here $S$ is total dimension on those labels, $T\le\beta S$, and every pair $(S,\beta S)$ with $S\ge0$ occurs. Use a fresh label $Y$ and apply Section 2 twice with separate auxiliary labels to get
$$
 \Delta_u\ge|u-S|,\qquad \Delta_y\ge|y-H(Y)|.
$$
Use the following two rows on the enlarged cone for input $e$:
$$
 \left(s+\Delta_y,\quad t+T-\Delta_u-z+e H(Y)\right). \tag{3}
$$
All coefficients are integers, and only the coefficient of the singleton $Y$ in the second row varies. Putting $\Delta_y$ in the first row allows an unbounded multiplier $e$ in the second.

For any point in the five-coordinate cone we can lift so that (3) has value
$$
 (s,\ t+\beta u-z+ey). \tag{4}
$$
Indeed choose the graph-sector vector with $S=u$ and $T=\beta u$, and a one-label rank-cone vector with $H(Y)=y$. These separate rank-cone vectors admit a joint lift by extending each by zero on the other labels and adding. Extend twice by Section 2 to make both penalties zero.

For any other lift the second coordinate of (3) is bounded above by
$$
 t+\beta u-z+ey+e\Delta_y, \tag{5}
$$
since $T-\Delta_u\le\beta S-|u-S|\le\beta u$ and $H(Y)\le y+\Delta_y$. We now show that the possible gain $e\Delta_y$ is offset by the corresponding increase in the first coordinate.

On $g(j,F)$ the second coordinate of (4) equals
$$
 \ell_j(e)+\kappa_j\left(\beta+\sum_{i\in F} w_i(q_{j,i}-\beta)\right).
$$
The quantity in parentheses is at most two. Thus for $j\ne e$ the value is strictly less than $\ell_e(e)$, whereas $g(e,\varnothing)$ gives more than $\ell_e(e)$. The first extra vector gives zero and the second supplies the negative vertical ray at $s=0$. Since the five-coordinate cone consists of finite conic combinations, the supremum of the second coordinate of (4) at $s=1$ is
$$
 M_e=\ell_e(e)+\kappa_e\left(\beta+\sum_{i\ge0}w_i\max(q_{e,i}-\beta,0)\right)>e.
$$
It is attained exactly when there are finitely many strict positive contributions. With infinitely many, every summand with first coordinate one in any finite combination falls strictly short, so averaging cannot recover the endpoint.

By (5) the second coordinate of (3) is at most $M_e s+e\Delta_y\le M_e(s+\Delta_y)$, with the latter inequality strict when $\Delta_y>0$. Thus at first coordinate one the supremum and its attainment are unchanged. At first coordinate zero the image consists precisely of the nonpositive vertical ray. By addition of this ray the image contains every point of positive first coordinate strictly below the extremal slope. Thus (3) has closed image precisely when $W_e^D$ is finite. This proves hardness with a single variable entry.

## 5. Consequences for the ordinary hierarchy

By the standard jump characterization, $\Sigma^0_2(D)$ is the class of sets enumerable in $D'$, and its complete sets have Turing degree $D''$. Since $D$ is computably enumerable, $\varnothing'\le_T D'\le_T\varnothing''$.

If closedness is $\Pi^0_2$-hard, then every $\Pi^0_2$ set is enumerable in $D'$ by the upper bound. Its complement is enumerable in $\varnothing'$ and thus also in $D'$. Hence $D'$ decides every such set, including the complement of $\varnothing''$. Conversely if $D'$ computes $\varnothing''$, then $\Sigma^0_2(D)=\Sigma^0_3$ and the lower bound proves the claimed completeness.

If $D'$ has degree $\varnothing'$, then $\Sigma^0_2(D)=\Sigma^0_2$. Conversely if closedness is $\Sigma^0_2$, hardness puts both $D'$ and its complement in $\Sigma^0_2$ since both are decidable in $D'$. Thus $D'$ is computable in $\varnothing'$.

In particular, even an upper bound of $\Sigma^0_2$ would establish only lowness by this argument. Failure of that upper bound would already force noncomputability of one graph bound. The stronger $\Pi^0_2$-hardness target is equivalent to highness rather than mere noncomputability.

## 6. A second one-entry family distinguishing completeness from highness

The same construction also yields a family with a different exact degree. There are fixed rows $\widetilde A,\widetilde B$ and a singleton coordinate $E$ for which closedness at $(\widetilde A,\widetilde B+eE)$ is $\Pi^0_1(D)$-complete. This family is $\Pi^0_2$-hard precisely when $D$ computes the ordinary halting problem.

In Section 4 replace the sequence for program $j$ by the sequence repeating every term $q_{j,i}$ infinitely often, via an ordinary pairing of indices. The preceding proof gives closedness precisely when no original term exceeds $\beta$, equivalently when $W_j^D$ is empty. In the rational case use the explicit simulation in Section 3. Emptiness is $\Pi^0_1(D)$-complete by enumerating a singleton on detection of a counterexample to any proposed universal oracle predicate.

If $D$ computes the halting problem, then $\Pi^0_1(D)=\Pi^0_2$ since $D$ is itself enumerable. Conversely if this family is $\Pi^0_2$-hard then every $\Sigma^0_2$ set is enumerable in $D$ by taking complements. In particular the complement of the halting problem is enumerable in $D$. Running both enumerations decides halting in $D$.

The universal offset assertion of [the planar image paper](Offsets.md) implies this stronger form of hardness. Indeed the sum of $2\cdot3^{-j}$ over positive indices outside a complete enumerable halting set is right-c.e. and computes the halting set by the separated ternary digits. If this number occurs up to integer translation, the universal graph computes it. No random-real assumption is needed.


