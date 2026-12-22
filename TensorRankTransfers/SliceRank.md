# Sharp slice rank tradeoffs for asymptotic tensor rank

These are informal proofs. The input is the rectangular theorem of Josh Alman, Austin Conner, Mateusz Michałek and Virginia Vassilevska Williams, [*The sharp universal exponent for asymptotic tensor rank*, v1](https://hexagonmath.org/2612.05793v1), abbreviated ACMW. We use their theorem as stated, over each field. No priority claim is intended.

## The tradeoff

Let $T$ be a nonzero tensor of side $n\ge2$ over any field. Write $R$ for ordinary tensor rank, $\widetilde R$ for asymptotic rank (the limit of the $k$th roots of ranks of Kronecker powers), and $\mathrm{sr}$ for slice rank. A slice is a vector in any one factor times an arbitrary matrix in the other two. Set

$$
q_k=\mathrm{sr}(T^{\boxtimes k}),\qquad
S_-=\liminf_{k\to\infty}q_k^{1/k},\qquad
f(t)=\frac{2}{\sqrt{4-t^2}}\quad(0\le t\le1).
$$

**Theorem 1.** For every positive integer $k$,

$$
\log_n\widetilde R(T)\le
f\left(\frac{\log_n q_k}{k}\right)+\frac{\log_n3}{k}.
$$

In particular $\log_n\widetilde R(T)\le f(\log_n S_-)$. If $\widetilde R(T)\ge n^s$ for $s>1$, then

$$
S_-\ge n^{2\sqrt{1-s^{-2}}}.
$$

Thus a high rank exponent constrains even the cheapest subsequence of slice decompositions. No convergence hypothesis on normalized slice rank is required.

**Proof.** For format $N,N,\lfloor N^t\rfloor$ the ACMW exponent is $f(t)$. Indeed the triangle of sides $1,1,t$ has area $t\sqrt{4-t^2}/4$ for $t>0$ and is acute. At zero the tensor is a matrix. The rectangular bound applies also when the thin direction is permuted.

Here is a short proof of the subadditivity used below. For tensors $U_i$ in the same format and $\epsilon>0$, put $a_i=\widetilde R(U_i)+\epsilon$. There are constants $C_i\ge1$ with $R(U_i^{\boxtimes j})\le C_i a_i^j$ for every $j\ge0$, by the defining limit. Expand the $m$th power of their sum. Each word with multiplicities $j_i$ can be reordered in all three legs to group like factors. Its rank is at most $\prod_i C_i a_i^{j_i}$. Summation gives an upper bound $(\prod_i C_i)(\sum_i a_i)^m$. Take roots, pass to the limit, then let $\epsilon$ decrease to zero. Also $\widetilde R(T^{\boxtimes k})=\widetilde R(T)^k$ by the subsequence formula.

Group a minimal slice decomposition of the $k$th power by its singled-out direction. Each of the three sums lives on a subspace of dimension at most $q_k$ in that direction. Changing basis and dropping unused coordinates preserves rank at every power by inclusion and projection. Apply the rectangular estimate with $N=n^k$ and $t=\log_N q_k$ to each sum. Subadditivity now gives $\widetilde R(T)^k\le3N^{f(t)}$. Taking logarithms proves the first assertion. Continuity and monotonicity give the liminf formula. Invert $f$ to finish. $\square$

**Corollary (decompositions with varying thin directions).** Suppose a power is expressed as a sum of $M$ tensors each having some flattening of rank at most $b$. Then $q_k\le Mb$ by matrix factorization. If $s=\log_n\widetilde R(T)$ and $u=s-\log_n(3)/k>1$, every such decomposition satisfies

$$
Mb\ge n^{2k\sqrt{1-u^{-2}}}.
$$

This permits different directions and unrelated supporting subspaces in every summand.

## Sharpness with a single binary family across fields

**Theorem 2.** Fix $0\le t\le1$. There are zero-one tensors $B_N$ of side $N$, specified independently of the field, with

$$
\mathrm{sr}(B_N^{\boxtimes j})\le\lfloor N^t\rfloor^j
\quad(j\ge1),\qquad
\lim_{N\to\infty}\log_N\widetilde R_K(B_N)=f(t)
$$

for every fixed field $K$. Consequently $\log_N S_-(B_N)\to t$. The same holds with limsup in the definition of $S_-$. In particular both the ordinary slice cap and the cap on every power have the same optimal limiting rank exponent.

**Proof.** At $t=0$ use a single identity matrix slice. For $t>0$ set $m=\log_2 N$, $k=\lfloor(\log_2 m)/6\rfloor$, $d=2^k$, $e=\lfloor d^t\rfloor$ and $q=\lfloor(m-m^{3/4})/k\rfloor$ for sufficiently large $N$. Take word alphabets of sizes $d,d,e$ and word length $q$. A triple of words $x,y,z$ has a histogram $h(x,y,z)$ counting the occurrences of each letter triple. Let $\mathcal H$ be the set of occurring histograms.

We use the histogram idea in the ACMW direct-sum proof, which credits [Kaski and Michałek, *A universal sequence of tensors for the asymptotic rank conjecture*](https://doi.org/10.4230/LIPIcs.ITCS.2025.64). Only the first leg needs the histogram label. Put

$$
B((h,x),y,z)=\mathbf 1_{\{h=h(x,y,z)\}}.
$$

The bound $\log_2|\mathcal H|\le d^2e\log_2(q+1)\le\sqrt m\log_2(m+1)=o(m^{3/4})$ leaves space for the label. The first two dimensions are at most $N$, and the third is $e^q\le N^t$. Extend by zeros. The thin dimension proves the slice bound at every power.

For any tensor $U$ of shape $d,d,e$, send the first basis vector indexed by $(h,x)$ to the vector indexed by $x$ multiplied by $\prod_{abc}U_{abc}^{h_{abc}}$, omitting zero exponents. This produces $U^{\boxtimes q}$ exactly. Linear maps preserve rank upper bounds at every power. Hence $\widetilde R(B_N)\ge\widetilde R(U)^q$. For each fixed field, rectangular sharpness supplies $U$ with $\log_d\widetilde R(U)\ge f(t)-o(1)$. Only this witness depends on the field. Since $kq/m\to1$, the lower bound matches the rectangular upper bound. The conclusions for slice rates follow from Theorem 1 and strict increase of $f$. $\square$

## Symmetry, full flattening ranks and ordinary slice rank

**Theorem 3.** For every $0<t\le1$, the same optimal limiting exponent $f(t)$ under the **ordinary** cap $\mathrm{sr}\le\lfloor N^t\rfloor$ is attained by a field-independent family of symmetric zero-one tensors of side $N$ with all three flattening ranks equal to $N$.

**Proof.** Use the preceding construction before zero extension. Its dimensions $a,b,c$ satisfy $a+b+c\le N-1$ and $6c+3\le\lfloor N^t\rfloor$ for all sufficiently large $N$. Indeed the first two dimensions are at most $2^{m-m^{3/4}+o(m^{3/4})}$ and $c\le 2^{t(m-m^{3/4})}$. Embed the three alphabets disjointly into $N-1$ coordinates. Sum all six permutations of the tensor on these blocks. They have disjoint supports, so this is symmetric and binary in every characteristic. Restriction to the original ordered blocks recovers $B$. The slice cost is at most $6c$.

Adjoin a single coordinate $z$. For every old coordinate $i$ assign value one to all permutations of $(i,i,z)$, and put one at $(z,z,z)$. Keep all other new entries zero. Fixing the last coordinate at $z$ gives the identity matrix of size $N$. Symmetry therefore makes every flattening full. The entire correction costs at most three slices, by grouping the new entries according to the position of $z$ and including the triple diagonal in just one group. Restriction still recovers $B$. Theorem 2 gives the lower bound and Theorem 1 at $k=1$ gives the upper bound. $\square$

The distinction between Theorems 2 and 3 matters. In the symmetric construction different permutations can have different thin legs. Their mixed products need not preserve a common thin leg. The proof of Theorem 3 makes no powerwise slice cap claim.

## Exact cost of the padding correction in characteristic different from two

Let $P$ denote the correction above on $n$ old coordinates and one new coordinate, and use $z,e_i$ also for the basis vectors. Over every field $R(P)\ge2n$. If the characteristic is different from two then $R(P)\le2n+1$. If there are nonzero scalars $a_i$ with $\sum_i a_i^2=1$, then $R(P)=2n$. In particular equality holds over the reals for every $n\ge1$.

**Proof.** The first-leg slices are $I_{n+1}$ and the $n$ matrices $E_{iz}+E_{zi}$. In a decomposition into $r$ pure terms, the coefficient vectors of the terms projected to the old part of the first leg must span that part, by independence of the old slices. Choose $n$ of them forming a basis after projection. A functional taking value one on $z$ can be chosen to kill all $n$ selected vectors. The resulting matrix still has old principal block $I_n$ and is a sum of at most $r-n$ rank-one matrices. This gives the lower bound.

For arbitrary nonzero $a_i$ in characteristic different from two, expand

$$
P=\sum_{i=1}^n
\frac{(e_i+a_i z)^{\otimes3}-(e_i-a_i z)^{\otimes3}}{2a_i}
+\left(1-\sum_i a_i^2\right)z^{\otimes3}.
$$

The expansion has coefficient one on each ordered mixed entry with two copies of $e_i$. It gives both upper bounds. Over the reals take $a_i=1/\sqrt n$. $\square$
