# Galois orbits of ratios in a finite spectrum

Let $\mu_\infty$ denote the roots of unity. We write the group
$$
 V=\overline{\mathbf Q}^{\,\times}/\mu_\infty
$$
additively, with class $[x]$. This is a rational vector space, since the multiplicative group is divisible and the quotient is torsion free. Put
$$
 m(x)=\#\{[\sigma x]:\sigma\in\operatorname{Gal}(\overline{\mathbf Q}/\mathbf Q)\}.
$$

**Theorem 1.** Let $A$ be a set of $n$ integers and $z_1,\ldots,z_n$ phases on the complex unit circle such that the matrix $(n^{-1/2} z_j^a)_{a\in A,1\le j\le n}$ is unitary. The ratios $z_i/z_j$ are algebraic. Suppose their classes in $V$ span a space of dimension at least two. Then
$$
 \#\{[\sigma(z_i/z_j)]:i,j,\sigma\}
 \ \le\ \exp\!\left(C(\log\log(3n))^2\right).
 \tag{1}
$$
Here and throughout, $C$ is an absolute positive constant which may increase from line to line. In particular (1) bounds both $m(z_i/z_j)$ and the number of distinct phases modulo torsion. After common rotation by $1/z_1$, all the phases are algebraic. At least $n\exp(-C(\log\log(3n))^2)$ of them have pairwise torsion quotients.

This estimate is uniform in the diameter of $A$ and the torsion orders. It imposes no primality or primitivity condition. It concerns the rationality obstruction in [ProofAtlas 471](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The complementary rank one argument in [*Prime cardinality and rank one in the rationality problem for spectra*](../RankOneSpectra/Finiteness.md) uses row orthogonality. Here even an incomplete family of orthogonal columns satisfies (1) with $n=|A|$, with the size of the family replacing the numerator in the last conclusion.

We prove a more general statement. Write $h$ for the absolute logarithmic Weil height. For a monic polynomial $P\in\mathbf Z[X]$ with constant coefficient $\pm1$, put
$$
 B=\log M(P)=\sum_{P(\alpha)=0}\log^+|\alpha|
$$
with roots counted with multiplicity.

**Theorem 2.** Consider all triples of roots $x,y,x/y$ of $P$ such that $[x],[y]$ are linearly independent in $V$. The union of the classes of all entries of all these triples has size at most
$$
 \exp\!\left(C\log^2(2+B)\right).
 \tag{2}
$$
This union already contains all its Galois conjugates.

## 1. Degrees after passage to classes

For a root $\alpha$ write $d=[\mathbf Q(\alpha):\mathbf Q]$, $m=m(\alpha)$ and $b=d/m$. The absolute conjugates of $\alpha$ fall into $m$ classes of size $b$, by transitivity. Form
$$
 g_\alpha=\prod_{\substack{\beta\ {\rm conjugate\ to}\ \alpha\\[\beta]=[\alpha]}}\beta
$$
using distinct conjugates. This is $\alpha^b$ times a root of unity. Its stabilizer equals that of $[\alpha]$. Indeed stabilizing the class permutes the factors, and fixing the product fixes $b[\alpha]$, hence $[\alpha]$. Thus
$$
 [\mathbf Q(g_\alpha):\mathbf Q]=m,\qquad
 m h(g_\alpha)=d h(\alpha)\le B.
 \tag{3}
$$
The equality uses invariance of height under torsion twists. The inequality follows by summing $\log^+$ over the conjugates of this unit $\alpha$ in the definition of $B$.

We use the product estimate of [Amoroso and Viada, *Small points on rational subvarieties of tori*, Corollary 1.6](https://ems.press/content/serial-article-files/43285#page=5), strengthening the [Amoroso–David bound](https://doi.org/10.1515/crll.1999.058). For $j=1,2$ multiplicatively independent algebraic numbers $\alpha_1,\ldots,\alpha_j$ in a number field of degree $D$, it gives
$$
 D\prod_{i=1}^j h(\alpha_i)
 \gg (\log(3D))^{-j^2(j+1)^2}.
 \tag{4}
$$

Take one triple and write $\alpha_1=x,\alpha_2=y,\alpha_3=x/y$, $m_i=m(\alpha_i)$ and $M=\max_i m_i$. Any two of the classes determine the third, and each pair is independent. Let $D$ count the simultaneous conjugates of the triple of classes. By the stabilizer argument, for each pair of different indices $i,j$ we have
$$
 D=[\mathbf Q(g_{\alpha_i},g_{\alpha_j}):\mathbf Q]\le m_i m_j .
$$
The two products are multiplicatively independent because their classes are nonzero multiples of the given independent classes. Applying (3) and (4) to them, and using $D\le M^2$, gives
$$
 \frac{m_i m_j}{L}\le D\le m_i m_j,\qquad
 L=C(2+B)^2(\log(3M))^{36}\ge2 .
 \tag{5}
$$
Comparing pairs in (5) gives $\min_i m_i\ge M/L$, whence $D\ge M^2/L^2$. It is essential here that all three pairs use the same simultaneous orbit size.

## 2. A finite rational orbit with a concentration in small dimension

Let $X$ be a single orbit of nonzero vectors under a finite group $G$ acting linearly on a rational vector space. Suppose a subspace of dimension $d$ contains a fraction at least $\delta>0$ of $X$. Then
$$
 |X|\le (d/\delta)^d 3^{d^2}.
 \tag{6}
$$

To see this, put $c_j=\max_{\dim W=j}|W\cap X|/|X|$ for $0\le j\le d$. Since $c_0=0$, there is $1\le k\le d$ such that $c_k-c_{k-1}\ge\delta/d$. Choose a maximizing $k$-space $W$. For each translate $gW$, $k$ independent uniform samples from $X$ span $gW$ with probability at least $(\delta/d)^k$. Indeed while the previous samples lie in $gW$ and are linearly independent, their span has mass at most $c_{k-1}$ until we have a basis. The events for distinct translates are disjoint. Thus the stabilizer of $W$ has index at most $(d/\delta)^k$.

Its image acting on $W$ has order at most $3^{k^2}$. To prove this, take a full lattice in $W$ and sum all its images under this finite group. This is still a lattice by clearing denominators, and is invariant. In its basis reduction modulo $3$ is injective on the finite group. Otherwise the kernel contains an element of prime order $\ell$, say $I+3^s B_0$ with $s\ge1$ and an integral matrix $B_0$ nonzero modulo $3$. For $\ell\ne3$, its $\ell$th power differs from $I$ modulo $3^{s+1}$ by the binomial expansion. For $\ell=3$ its cube differs from $I$ modulo $3^{s+2}$. Both are impossible. Taking a point in $X\cap W$ and counting its translates first under the stabilizer, then under all cosets, proves (6).

## 3. Energy of the conjugate classes

Let $X$ be the orbit of a class attaining $M$ in (5), and $Y$ that of a second class, with sign chosen so that the difference of these two classes is the remaining class up to sign. The simultaneous conjugates give $D$ distinct pairs in $X\times Y$ whose differences take at most $M$ values. Write $E(X,Y)$ for the number of ordered pairs of pairs in $X\times Y$ having equal differences, and $E(X)=E(X,X)$. Cauchy–Schwarz and (5) give
$$
 E(X,Y)\ge D^2/M\ge M^3/L^4 .
$$
Counting instead by the common difference of two elements of $X$ and two of $Y$ gives $E(X,Y)^2\le E(X)E(Y)$. Since $E(Y)\le M^3$, we have
$$
 E(X)\ge M^3/L^8 .
$$

In the finite-dimensional rational span of $X$ choose a basis and clear denominators, so $X$ may be treated as a subset of some $\mathbf Z^a$. The action on the span factors through the finite permutation group on $X$. We use two results as in [Green, *Additive Combinatorics*, Theorems 3.13(ii) and 7.1](https://people.maths.ox.ac.uk/greenbj/papers/C3.10-Oxford-2025.pdf).

* Balog–Szemerédi–Gowers gives a subset $X_1$ of size at least $M L^{-C}$ with $|X_1+X_1|\le L^C|X_1|$.
* Weak polynomial Freiman–Ruzsa in the integers gives a subset $X_2$ of $X_1$ of size at least $|X_1| L^{-C}$ in an affine space of dimension at most $C\log L$.

Taking the rational linear span costs at most one further dimension. Applying (6) to $X$ with $\delta\ge L^{-C}$ and $d\le C\log L$ yields
$$
 \log M\le C\log^2 L
 \le C\left(\log^2(2+B)+(\log\log(3M))^2\right).
$$
The last term involving $M$ is $o(\log M)$ as $M$ grows. Absorbing it for large $M$, and increasing $C$ in the bounded range, proves
$$
 M\le M_0:=\exp(C\log^2(2+B)).
 \tag{7}
$$

For each distinct orbit of classes represented in Theorem 2, choose one participating root $\alpha$. These roots have disjoint sets of absolute conjugates and none is torsion. By (3), (4) with $j=1$ and (7), each set contributes at least
$$
 m(\alpha)h(g_\alpha)\gg (\log(3M_0))^{-4}
$$
to $B$. Thus there are at most $C B(\log(3M_0))^4$ such orbits, each of size at most $M_0$. This proves (2), with an increased absolute constant.

## 4. Application to phases

Translate $A$ to have minimum zero. Orthogonality of distinct columns gives
$$
 P(z_i/z_j)=0\quad(i\ne j),\qquad P(X)=\sum_{a\in A}X^a .
$$
This is monic with constant coefficient one. Jensen's formula, concavity and Parseval give
$$
 B=\int_0^1\log|P(e^{2\pi i t})|\,dt
 \le\tfrac12\log\int_0^1|P(e^{2\pi i t})|^2\,dt
 =\tfrac12\log n .
$$
Work with normalized phases $z_j/z_1$. If a ratio $z_i/z_j$ is nontorsion, the two corresponding classes are distinct. Some third class is outside their affine line, since the normalized classes contain zero and span dimension at least two. Use the three roots
$$
 x=z_i/z_j,\qquad y=z_k/z_j,\qquad x/y=z_i/z_k
$$
for that third index $k$. Their first two classes are independent. Thus Theorem 2 accounts for every nontorsion ratio and every conjugate of it. Adding the single torsion class proves (1).

