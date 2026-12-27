# An explicit power in the fixed-radius Moore gap

## Scope

Put $q=d-1$, $M=1+d\sum_{j=0}^{k-1}q^j$. For each fixed integer $k\ge4$ set
$$
m=k+1,\qquad
K=10^9m^3,\qquad \eta=K^{-4}.
$$
For all sufficiently large $d$, every finite simple undirected graph of maximum degree at most $d$ and diameter at most $k$ has order **less than** $M-d^\eta$. Every nonempty finite simple undirected graph of minimum degree at least $d$ and girth at least $2k+1$ has order **greater than** $M+d^\eta$.

The qualitative power gap is prior work. We follow the spectral clustering, discriminants and symmetric trace combinations of [Cinna Davis and OpenAI Codex, *Power gaps from the Moore bound*](https://itsdavis.com/solved-conjectures/results/moore-fixed-radius/proof/), on the [Solved conjectures site](https://itsdavis.com/). We give a quantitative argument using the cubic perturbation of the path spectrum and Schmidt's Subspace Theorem to reduce the determinant estimate to dimension at most two. It works even when the limiting weights are rational, including $k=5$, where stronger estimates are known. The exponent is explicit, the degree threshold is asymptotic. This does not determine optimal orders or constructions, or treat digraphs. The additive gap is consistent with [asymptotic attainment in relative order](https://arxiv.org/abs/2608.03965).

## Spectral profiles

Suppose there is a sequence of counterexamples with $d\to\infty$ in either case. Write $n$ for the order. Counting nonbacktracking walks of lengths zero through $k$ from a vertex gives the usual bound $n\le M$ in the diameter case and $n\ge M$ in the girth case. In the former every vertex is reached. In the latter all walks have distinct endpoints from a fixed start, since repetition produces a cycle of length at most $2k$. Thus $\delta=|n-M|\le d^\eta$. A degree shortfall or surplus of one at the start in the respective cases changes the walk bound by at least $q^{k-1}$, so the graphs are regular. They are connected since in the girth case each component already has order at least $M$.

In the diameter case the girth is at least $2k-1$. Otherwise split a cycle of length at most $2k-2$ into two arcs of length at most $k-1$ with common endpoints. Extend both arcs from their shared destination by each of the $d-2$ edges there outside the two cycle edges. This gives at least $d-2$ distinct endpoints reached twice, exceeding the available $\delta$.

Let $A$ be adjacency and $J$ the all-ones matrix. Put $Q_0=1,Q_1=x,Q_j=xQ_{j-1}-qQ_{j-2}$ for $j\ge2$. The matrix
$$
F(A)=Q_k(A)+Q_{k-1}(A)
$$
counts all these walks. Indeed the separate counts for $j\ge2$ are $Q_j(A)-Q_{j-2}(A)$, by excluding $d$ reversals at length two and then $q$ forbidden extensions per shorter nonbacktracking walk in the recurrence. The sum telescopes. One of $F(A)-J$ and $J-F(A)$ is entrywise nonnegative with row sum $\delta$. Hence every eigenvalue $t$ outside the single trivial copy of $d$ satisfies $|F(t)|\le\delta$.

Set $s=q^{-1/2}$. The roots of $F$ are $\sqrt q\, y_i(s)$ where $y_i(s)$ are eigenvalues of the path matrix on $k$ vertices with first diagonal entry changed to $-s$. This follows by the determinant recurrence. At zero they are simple,
$$
\alpha_i=2\cos\theta_i,\qquad \theta_i=i\pi/m,\qquad 1\le i\le k.
$$
The scaled monic polynomial $q^{-k/2}F(\sqrt q\,x)$ has uniformly separated roots for small $s$. Its value at $t/\sqrt q$ tends to zero, so one root is close and every other factor is bounded away from zero. Thus each $t$ lies in one cluster $i$ with
$$
t=\sqrt q\,y_i(s)+O_k(d^\eta q^{-(k-1)/2})
 =\sqrt q\,y_i(s)+o(q^{-1}).
$$

The proportions of the $n-1$ eigenvalues in the clusters, with multiplicity, tend to
$$
p_i=\frac{2}{m}\sin^2\theta_i .
$$
Indeed for $0\le j<k$ the normalized trace $n^{-1}\operatorname{tr}(A/\sqrt q)^j$ counts scaled closed walks in the regular tree by the girth bound. Each nonnegative up-down return path has weight tending to one, since every outward step has either $d$ or $q$ choices and every return step has one. These limiting moments are the first endpoint moments of the $k$-vertex path, whose normalized sine eigenvectors give weights $p_i$. The omitted trivial eigenvalue contributes $O_k(q^{j/2-k})$. The Vandermonde matrix at the distinct $\alpha_i$ determines the limiting masses.

For each monic irreducible factor over $\mathbb Q$ of the nontrivial characteristic polynomial, let $D$ be its degree and $v_i$ the fraction of its roots in cluster $i$. The overall proportions are convex combinations of these vectors. By Carathéodory's theorem in the probability simplex retain at most $k$ vectors for each graph. Pass to a subsequence with convergent weights and vectors, and each degree either fixed with constant counts or tending to infinity. Denote the resulting limits again by $v$. Their convex hull contains $p$.

For $u=(1/k,\ldots,1/k)$, each retained limit satisfies
$$
\|v-u\|^2\le R^2+1/D,\qquad
R^2=\frac{1}{k-2\eta}-\frac1k\le\eta,
\tag{1}
$$
with $1/\infty=0$. Indeed the nonzero integral discriminant bounds the product of absolute differences over ordered distinct pairs below by one. All differences are $O_k(\sqrt q)$, and the $D^2\sum_i v_i^2-D$ within-cluster pairs before passage to the limit gain a factor $O_k(q^{-k/2+\eta})$. Taking logarithms and dividing by $D^2\log q/2$ gives
$$
0\le 1-1/D-(k-2\eta)(\|v\|^2-1/D)+o(1).
$$
This implies (1).

## The cubic coefficient

Write the analytic expansions
$$
y_i(s)=\alpha_i-p_i s+B_i s^2+h_i s^3+O_k(s^4).
$$
Here $\alpha,B$ are antisymmetric and $p,h$ symmetric under $i\mapsto m-i$, by conjugating the path matrix by alternating signs and negating. We record
$$
\sum_i h_i=0,\qquad \|h\|\le20/\sqrt m,\qquad
p\cdot h=\frac{(m-1)(m-2)}{6m^3}.
\tag{2}
$$
The first identity follows from the trace. For the expansion set $U=\sin\theta_i,V=\cos\theta_i$ and $y_i=2\cos(\theta_i+z)$. The sine recurrence gives
$\sin(m(\theta_i+z))+s\sin((m-1)(\theta_i+z))=0$, equivalently
$mz=\operatorname{Im}\log(1+s e^{\mathrm i(\theta_i+z)})$ near zero. Expanding $z=a s+b s^2+c s^3+O_k(s^4)$ gives
$$
a=U/m,\quad b=-(m-1)UV/m^2,\quad
mc=bV-a^2U/2-a(V^2-U^2)+\sin(3\theta_i)/3.
$$
Consequently the linear coefficient is $-2Ua=-p_i$,
$$
B_i=(2m-3)U^2V/m^2,\qquad
h_i=-2Uc-2Vab+Ua^3/3.
$$
These formulas give $|h_i|\le20/m$. For the last identity in (2) the trace of the cubed perturbed path is $-3s-s^3$. Equating cubic coefficients yields
$$
3\sum_i\alpha_i^2 h_i=-1+6\sum_i\alpha_i p_i B_i+\sum_i p_i^3
=-1+(3m-2)/m^2,
$$
using $\sum_i U^6=5m/16$ and $\sum_i U^4V^2=m/16$ by summing the Fourier modes over $0\le i<m$. Now $p_i=(4-\alpha_i^2)/(2m)$, proving (2). In particular $e=h/\|h\|$ satisfies
$$
e\cdot u=0,\qquad H=e\cdot p\ge 1/(300\sqrt m).
\tag{3}
$$

## Simultaneous traces and the Subspace Theorem

Let $V_0$ be the real span of the retained fixed-degree vectors. For such a profile $v$ of degree $D$, write $a=Dv$, an integer count vector constant on our subsequence. Its actual root sum $z_a$ is an integer by monicity and integrality. With $t=\sqrt q$ we have
$$
z_a=t\,a\cdot\alpha-a\cdot p+t^{-1}a\cdot B+t^{-2}a\cdot h+o(t^{-2}).
\tag{4}
$$
Only a fixed number of roots occurs in each such sum.

**Claim.** The numbers $a\cdot\alpha$ span a space of dimension at most two over $\mathbb Q$.

Otherwise take three with independent leading coefficients $A_i=a_i\cdot\alpha$, and put $P_i=a_i\cdot p$, $z_i=z_{a_i}$ for $1\le i\le3$. Consider integer points $(1,z_1,z_2,z_3)$ and the four linear forms
$$
X_0,\quad X_1,\quad
X_i+P_i X_0-(A_i/A_1)(X_1+P_1X_0)\quad (i=2,3).
$$
These are independent and real algebraic. Their absolute product is $O(t^{-1})$ since the last two are $O(t^{-1})$ each. The sup norm of the points is comparable with $t$. By Schmidt's Subspace Theorem in the Archimedean form (W. M. Schmidt, *Diophantine Approximation*, Lecture Notes in Mathematics 785, Chapter VI), the points eventually lie in finitely many proper rational subspaces. Indeed the product is smaller than the norm to power $-1/2$. One fixed nontrivial rational linear relation therefore holds infinitely often. Divide by $t$ and take limits. Independence forces all coefficients except the constant one to vanish, which is impossible. This proves the claim. Subtracting the algebraic constant terms in these forms is essential.

Let $F=\mathbb Q(\zeta_{2m})$, and form the real matrix $T$ with rows $(\sigma(\alpha_i))_{i=1}^k/(4m)$ for all embeddings $\sigma$ of $F$. It has operator norm at most one by its Frobenius norm. It kills $u$ and $p$ by antisymmetry. On rational vectors its kernel is exactly the kernel of $x\mapsto x\cdot\alpha$. On $V_0$ its real rank is at most two, since each $a\cdot\alpha$ is a rational combination of at most two fixed numbers and the same coefficients apply in every embedding.

We have
$$
e\cdot x=0\quad(x\in V_0\cap\ker T).
\tag{5}
$$
Indeed this intersection is spanned by rational vectors. Expand $\alpha_i$ in a rational basis of $F$ and use the invertibility of its embedding matrix to replace $T$ by a rational matrix with the same real kernel. For a rational vector in the intersection clear denominators to make it an integral combination of the count vectors. Apply the same combination to (4). The integers converge to the constant term, hence eventually equal it. Multiplication by $t$ first forces the coefficient of $t^{-1}$ to vanish, and multiplication by $t^2$ then forces the coefficient of $t^{-2}$ to vanish. This proves (5).

## Quantitative separation of the profiles

Select retained fixed-degree profiles $v_1,\ldots,v_j$ with independent images under $T$, starting with the empty family. Write $D_i$ for their degrees. Maintain
$$
D_i R^2\le1,\qquad U_j=(64m^2)^j\prod_{i=1}^j D_i\le K^{2^j-1}.
\tag{6}
$$
There exists a linear functional $\ell$ on the target of $T$ with
$$
\ell(Tv_i)=e\cdot v_i,\qquad \|\ell\|\le\sqrt{2U_j}.
$$
For $j=0$ take zero. Otherwise $j\le2$. Choose a nonzero $j$-row minor of the columns $4mD_iTv_i$. Its determinant is a nonzero algebraic integer since each $\alpha_i$ is a sum of roots of unity. Some conjugate has absolute value at least one by the norm. Conjugation merely permutes the rows, so a minor of the columns $D_iTv_i$ has absolute determinant at least $(4m)^{-j}$. Solve on those coordinates, zero elsewhere. In the transposed system the row augmented by $D_i e\cdot v_i$ has norm at most
$$
\sqrt2 D_i\|v_i-u\|\le2\sqrt{D_i}
$$
by (1) and (6). Cramer's rule and Hadamard's inequality give the stated norm bound. By (5) the same interpolation holds for every retained fixed-degree profile whose image belongs to the selected span.

The functional $f(x)=e\cdot x-\ell(Tx)$ satisfies $f(u)=0$ and $f(p)=H$. By convexity a retained profile $v$ satisfies $f(v)\ge H$. Thus by (3)
$$
\|v-u\|^2\ge \frac{H^2}{(1+\sqrt{2U_j})^2}
\ge\frac1{10^6 m U_j}.
$$
For $j\le2$ we have $R^2U_j\le K^{-1}$ by (6) and $\eta=K^{-4}$. Hence (1) forces finite degree $D\le 2\cdot10^6mU_j$ with $DR^2\le1$. Its image is independent of the selected ones since $f(v)>0$. Adjoining it gives $U_{j+1}\le K U_j^2\le K^{2^{j+1}-1}$. Starting at $U_0=1$ we obtain three independent images in rank at most two, a contradiction.

The exponent depends polynomially on the reciprocal of the radius. The use of the Subspace Theorem here does not give a numerical threshold for the degree.
