# A shadow and a residue class for matroids of girth at least rank minus one

Let $M$ be a finite matroid of rank $r\ge 3$ on $n$ elements, with no circuit shorter than $r-1$. Write $d=r-1$, $N=n-r$, and let $c$ be the cogirth, the smallest size of a complement of a hyperplane. Let $f_i$ count independent $i$-sets. We use the independence polynomial in the form

$$
\sum_{i=0}^r h_i t^i=\sum_{i=0}^r f_i t^i(1-t)^{r-i}.
$$

**Theorem.** The sequence $(h_0,\ldots,h_r)$ counts monomials by degree in a divisor-closed family with all maximal elements of degree $r$ under either of the following hypotheses.

1. $h_r\ge h_{r-1}>0$. In particular $c\ge r+1$ suffices.
2. $r\ge24$, $n\ge16r^2$ and $c\ge \lceil r/2\rceil+4$.

There is also an exact numerical sufficient condition below that applies outside both ranges. The construction treats two incomplete final layers. It leaves Stanley's conjecture for unrestricted matroids open.

For context, the case of girth at least $r$ is the [paving theorem of Merino, Noble, Ramírez-Ibañez and Villarroel](https://arxiv.org/abs/1008.2031). Compare [Peng and Wu on rank five](https://hexagonmath.org/pdf/2612.01255v1), including the comparison of the final two entries used below, and [Cinna Davis's project on dense flats](https://itsdavis.com/solved-conjectures/results/stanley-pure-o-sequence/) for different sufficient conditions. Our argument uses the modular colouring method for covers and a separate colex estimate for the missing monomials.

## The upper shadow of a missing layer

Assume $N\ge1$ and write $B_i(v)=\binom{v+i-1}{i}$ for the number of monomials of degree $i$ in $v$ variables, using $B_0(0)=1$. Let $a,b$ count the dependent $d$-sets and $r$-sets respectively. Subtracting their contributions from the uniform matroid gives

$$
h_i=B_i(N)\quad(0\le i<d),\qquad
h_d=B_d(N)-a,\qquad h_r=B_r(N)-b+a.
$$

Indeed the unrestricted binomial sum before truncating to degree $r$ gives $(1-t)^{-N}$.

The dependent $d$-sets are circuits and fall into groups indexed by their closures $F$ of rank $d-1$. If $s=|F|$ and $u=s-d+1$, the group has size $a_F=\binom{s}{d}=B_d(u)$. The number of $r$-sets containing a member of the group is

$$
b_F=\binom{s}{r}+(n-s)a_F.
$$

Two distinct dependent $d$-sets inside the same $r$-set meet in an independent $(d-1)$-set, hence have the same closure. Consequently $\sum_F b_F\le b$ and $\sum_F a_F=a$.

Order the degree-$d$ monomials in variables $1,\ldots,N$ by comparing their sorted index lists from the right, smaller first. Let $A$ consist of the first $a$ monomials, and $\partial^+ A$ be all their degree-$r$ multiples. For a monomial in the shadow, deleting its largest index gives its earliest degree-$d$ divisor, which necessarily belongs to $A$. Thus each $w\in A$ contributes exactly $N+1-\max(w)$ distinct multiples in this partition. These summands are nonincreasing along the list.

For a group of size $a_F$, the prefix of that length consists of the entire layer on $u$ variables. Its shadow has size

$$
B_r(u)+(N-u)B_d(u)=\binom{s+1}{r}+(N-u)a_F=b_F-a_F.
$$

Here $u\le N$ whenever $a\le B_d(N)$. Divide the prefix $A$ into consecutive pieces of lengths $a_F$. The contribution of any piece is at most that of the prefix of the same length. We conclude that

$$
|\partial^+ A|\le b-a. \tag{1}
$$

Hence at least $h_r$ degree-$r$ monomials have all their degree-$d$ divisors outside $A$. Call these monomials admissible.

## A covering family inside the admissible layer

Suppose some integer $1\le k\le N$ satisfies $a\le B_d(N-k)$. The last $k$ variables are absent from $A$. Every monomial of degree $d-1$ therefore extends to a retained degree-$d$ monomial by multiplication by one of these variables.

If $w$ is retained and $j$ is among the last $k$ indices, then $w x_j$ is admissible. Any divisor obtained by deleting a different variable still has a last-block variable. Assign distinct residues modulo $k$ to these last variables, zero to the others, and add the labels with multiplicities. Among admissible degree-$r$ monomials involving at least one last-block variable, each residue class covers all retained $w$, because the $k$ choices of $j$ realize every residue.

There are $B_r(N)-B_r(N-k)$ degree-$r$ monomials involving the last block before testing admissibility. Exactly $ka$ fail the test, since any such failure is the product of a member of $A$ with exactly one last-block variable, uniquely. The smallest class has cardinality at most

$$
T_k=\frac{B_r(N)-B_r(N-k)}{k}-a
    =\frac1k\sum_{j=0}^{k-1} B_d(N-j)-a. \tag{2}
$$

**Numerical criterion.** If $a\le B_d(N-k)$ and $h_r\ge\lfloor T_k\rfloor$, select the smallest class and enlarge it arbitrarily among all admissible monomials to size $h_r$ using (1). Its divisors have exactly the required counts, proving purity.

In case 1, [Ardila, Denham and Huh's log-concavity theorem](https://arxiv.org/abs/2004.13116) gives $h_d\ge h_{d-1}$. This is equivalent to $a\le B_d(N-1)$, so use $k=1$, for which $T_1=h_d$. The cogirth corollary uses $(c-1)h_d\le r h_r$ from Peng and Wu. A coloopless matroid has $h_r>0$, for instance by the activity expansion with any basis ordered last. Log-concavity without internal zeros then gives $h_d>0$.

## Lowering the cogirth threshold

In case 2 take $k$ as large as possible. We first show $k\ge k_0=\lceil r/3\rceil-1$. If $a=0$ this holds immediately. Otherwise take a largest rank-$(d-1)$ flat of size $s=n-L$ among the groups. Then $L\ge c+1$ by extending to a hyperplane. For a uniform ordered sample of $d$ distinct elements, the first $d-1$ determine a unique flat. The last element has at most $s-d+1$ choices there. Hence

$$
\frac{a}{\binom nd}\le 1-\frac{L}{n-d+1}.
$$

A second bound separates the largest flat. Every other group flat meets it in at most $d-2$ elements, so in such a flat the last element has at most $L-1$ choices. Therefore

$$
\frac{a}{\binom nd}\le (1-L/n)^d+\frac{L}{n-d+1}
\le e^{-x}+2x/d,\qquad x=dL/n.
$$

We need the deficit from one to be at least $(k_0+2)d/n$. This suffices since $B_d(N-k_0)=\binom{n-2-k_0}{d}$ and a union bound controls the probability of hitting any of $k_0+2$ designated elements. The required deficit is below $1/16$.

* If $L\ge n/16$ use the first bound.
* If $L<n/16$ and $x\ge1/4$, the second bound is at most $4/5+1/8$.
* Otherwise $1-e^{-x}\ge7x/8$. Thus the deficit is at least $(7/8-2/d)x\ge 3x/4$, enough since $3L/4\ge k_0+2$.

If $k<N$, maximality gives $a>B_d(N-k-1)$. The values $B_d(v)$ are convex in the nonnegative integer $v$ by Pascal's identity. Interpolating the chord from $N-k-1$ to $N$ gives

$$
B_d(N-j)-a\le (1-j/(k+1))h_d,\qquad 0\le j< k .
$$

If $k=N$ then $a=0$, and the chord from $0$ gives the same bound. Averaging yields

$$
T_k\le \left(\frac12+\frac1{k+1}\right)h_d.
$$

Thus $T_k\le (1/2+3/r)h_d\le h_r$. This proves case 2.

## Finite checks

The [verification program](Checks.md) builds the divisors explicitly for test matroids obtained by direct sums and truncations starting from uniform matroids. It compares their counts to independent-set enumeration and checks the shadow and residue bounds separately. Optional finite-domain elimination counts admissible top monomials in small instances. These tests supplement the general counting argument.

[Back to overview](README.md)
