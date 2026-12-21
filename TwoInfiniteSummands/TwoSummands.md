# The Erdős similarity problem for two arbitrary infinite summands

**Theorem.** For any two infinite sets $X,Y\subset\mathbb R$ and any $\eta>0$ there is a compact set $E\subset[0,1]$ of Lebesgue measure greater than $1-\eta$ such that

$$
 a+sX+tY\not\subseteq E
 \qquad (a,s,t\in\mathbb R,\quad st\ne0).
$$

In particular no sum or difference of two infinite subsets of the line is measure universal. The summands can coincide. There is no separation, decay or arithmetic hypothesis on either summand.

This is an informal proof for review of the two-summand case of the Erdős similarity conjecture. The full problem, for an arbitrary single infinite set, is [ProofAtlas](https://www.proofatlas.ai/open-problems/) number 494 in the December 19 list. The theorem does not imply that every infinite set contains such a sum.

## Idea and precedents

Bourgain obtained non-universality for sums of three infinite sets. [Mora Cuellar, Iosevich, Kulkarni, Rojas Aravena and Yavicoli](https://arxiv.org/pdf/2607.03584) describe the two-set question and prove that one summand can be arbitrary if the other has a lacunary subsequence of at most exponential decay. [OpenAI Codex and Cinna Davis's collection](https://itsdavis.com/solved-conjectures/results/erdos-120-similarity/) gives a further sufficient condition using the diameter and separation of finite subsets. Two ingredients here come from the latter reciprocal-frequency construction and from OpenAI's work on the geometric case, explained by [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454).

We use many stages of tests on the first summand. At any stage where the base point passes all tests, the rows of the sumset force **every** label at that stage. Each label contributes a frequency to a single final phase test. Adding frequencies lets us pay for only one thin periodic set at each point, however many stages we use.

The decisive choice is to arrange the second summand in **reverse scale order**. The frequencies added before the chosen stage are identical on all its rows. They can be absorbed by choosing a label, no matter how large their sum is. Later frequencies can vary independently from row to row, since they have negligible effect on the small offsets assigned to the chosen stage. This avoids counting possible joint configurations of the two dilations.

## 1. The finite statement

Let $U,V\subset(0,\infty)$ each have zero as a limit point. Fix $0<p<1/8$. We construct a measurable set $H\subset[0,1]$ of measure less than $4p$ meeting every configuration contained in $[0,1]$ of the following form:

$$
 \{x\}\ \cup\
 \{ w_{h,i},\ w_{h,i}+t v_{h,j}:
         1\le h\le D,\ 1\le i\le m,\ 1\le j\le k\}.
 \tag{1}
$$

Here $u_{h,i}\in U$ and $v_{h,j}\in V$ are selected as part of our construction. We allow arbitrary row centers and a common real $t$ satisfying

$$
 u_{h,i}\le |w_{h,i}-x|\le 2u_{h,i},
 \qquad 1\le |t|\le 2.
 \tag{2}
$$

In particular one may take $w_{h,i}=x+s u_{h,i}$ with $1\le|s|\le2$. All scales used in (1) can be required to lie below any prescribed positive bound.

Choose an integer $C\ge100/p$, and put

$$
 k=C,\qquad m=(2C)^k.
$$

Enumerate the vectors in $\{0,\ldots,2C-1\}^k$ as $b_i=(b_{i,1},\ldots,b_{i,k})$, $1\le i\le m$. Take $D$ so large that $(1-8^{-m})^D<p$. All these parameters are finite.

## 2. Forcing one row of each label

Put $N=Dm$. Order the pairs $(h,i)$ first by $h$, then by $i$. In this section write $u_n$ for $u_{h,i}$ at position $n$ in that order. Choose the $N$ terms successively with $u_1<1$ and

$$
 u_{n+1}<\frac{p}{1000 N}u_n.
$$

Choose a number $v_*>0$ less than $p u_N/(1000N)$. All $v_{h,j}$ will be below $v_*$.

For each $n$ take an independently and uniformly translated periodic union $M_n$ of half-open intervals of length $u_n/2$ and period $4u_n$. The translation is uniform over one period. At stage $h$ give $z$ label $i$ if $i$ is the first index at this stage with $z\notin M_{h,i}$. Give it label $0$ if it belongs to every interval union of the stage. Denote this label by $I_h(z)$.

For each fixed $x$, the probability of label $0$ at a stage is $8^{-m}$, independently over stages. By integration, we can fix the translations so that the subset of $[0,1]$ having no label $0$ at any stage has measure less than $p$. Include this subset in $H$.

Also include in $H$ the points of $[0,1]$ within distance $3u_{n+1}$ of a boundary of $M_n$, for every $1\le n\le N$, using $u_{N+1}=v_*$. This costs less than $p$ in total. Indeed at most $10/u_n$ endpoints have neighborhoods meeting $[0,1]$, and the cost is at most $60\sum_{n=1}^N u_{n+1}/u_n$.

Suppose (1) avoids these deletions. Pick $h$ with $I_h(x)=0$. For each $i$ the point $w=w_{h,i}$ has

$$
 I_\ell(w)=I_\ell(x)\quad (\ell<h),\qquad I_h(w)=i.
 \tag{3}
$$

Indeed, if $(h,i)$ is at position $n$, the displacement is at most $2u_n$, too small to affect any test preceding position $n$ because $x$ survived the boundary deletions. At position $n$, the point $x$ belongs to $M_n$. A displacement of absolute value in $[u_n,2u_n]$ takes it outside $M_n$, since this exceeds the interval length and is less than the gap between intervals. This proves (3). Moreover $w$ itself survived the boundary deletions, so every test has the same outcome at $w+t v_{h,j}$ as at $w$ for every $j$.

## 3. Choosing frequencies in reverse order

Write $\|z\|$ for distance to the nearest integer. Choose the blocks of $V$ in order $D,D-1,\ldots,1$. For each $h$ define

$$
 B_{h,0}=0,\qquad
 B_{h,i}=\sum_{j=1}^k\frac{b_{i,j}}{C v_{h,j}}
 \quad(1\le i\le m).
$$

When choosing block $h$, all $B_{\ell,i}$ for $\ell>h$ have already been fixed. Choose $0<v_{h,1}<v_*$ in $V$ small enough that

$$
 2v_{h,1}\sum_{\ell>h}\max_i B_{\ell,i} < p/20.
 \tag{4}
$$

Choose each successive term in $V$ with $0<v_{h,j+1}<v_{h,j}/(100C)$.

**Phase claim.** For any $h$, any $A\in\mathbb R$ and any $1\le|t|\le2$, some $1\le i\le m$ satisfies

$$
 \left\| t v_{h,j}(A+B_{h,i})-j/k \right\|<3/C
 \qquad (1\le j\le k).
 \tag{5}
$$

To prove it, write $v_j=v_{h,j}$. Choose digits $b_k,\ldots,b_1$ in that order. At step $j$, choose $b_j$ to bring

$$
 t v_j A + \sum_{\ell>j} t v_j b_\ell/(C v_\ell) + t b_j/C
$$

within $2/C$ of $j/k$ modulo one. This is possible since the multiples of $t/C$ for indices $0$ through $\lceil C/|t|\rceil-1$ have maximal circular gap at most $2/C$, also for negative $t$. The later choices change the displayed phase by at most

$$
 4\sum_{\ell<j}v_j/v_\ell\le 4/(100C-1)<1/C.
$$

The resulting digit vector is among the enumerated labels. This proves (5).

## 4. A single final deletion

Define the measurable function

$$
 B(z)=\sum_{\ell=1}^{D} B_{\ell,I_\ell(z)}.
$$

For a shift $\gamma$ uniform in $[0,1]$, the expected measure of
$\{z\in[0,1]:\|B(z)z+\gamma\|<p\}$ is $2p$. Fix a shift giving measure at most $2p$ and add this set to $H$. The total measure is less than $4p$.

Consider a configuration surviving the earlier deletions and its chosen stage $h$. Use (5) with

$$
 A=\sum_{\ell<h} B_{\ell,I_\ell(x)}.
$$

For the resulting label $i$, set $w=w_{h,i}$. By (3) the value $B(w)$ is $A+B_{h,i}$ plus a sum over later stages. By (4) and (5),

$$
 \|t v_{h,j} B(w)-j/k\|<p/20+3/C
 \quad (1\le j\le k).
$$

Choose $j$ so that $\|B(w)w+\gamma+j/k\|\le1/(2k)$. Since $B(w+t v_{h,j})=B(w)$ by Section 2, the point $z=w+t v_{h,j}$ satisfies

$$
 \|B(z)z+\gamma\|<1/(2k)+p/20+3/C<p.
$$

Thus the last deletion meets the configuration, proving the finite statement.

## 5. All translations and dilations

If either summand is unbounded, fix a point of the other and the conclusion is immediate. Otherwise choose limit points $x_0,y_0$ of $X,Y$ and signs $\sigma,\tau\in\{-1,1\}$ so that

$$
 U=\{u>0:x_0+\sigma u\in X\},\qquad
 V=\{v>0:y_0+\tau v\in Y\}
$$

both accumulate at zero. For each pair $(a,b)\in\mathbb Z^2$ apply the finite statement to $2^a U,2^b V$ with parameters $p_{a,b}>0$ chosen below $1/8$ and satisfying $\sum 4p_{a,b}<\eta$. By inner regularity the complement in $[0,1]$ of the union of the resulting deletions contains a compact $E$ of measure greater than $1-\eta$.

If $c+sX+tY\subset E$ with $st\ne0$, closedness gives $x=c+s x_0+t y_0\in E$ and all the row centers $x+s\sigma U$ in $E$. Take $a,b$ with $2^a\le|s|<2^{a+1}$ and $2^b\le|t|<2^{b+1}$. The scaled sets have multipliers $s\sigma/2^a,t\tau/2^b$, so $E$ contains the entire configuration (1) for this pair. The corresponding deletion forbids this, a contradiction.
