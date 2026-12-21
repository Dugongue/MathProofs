# A square-root error in the van der Waerden lower bound for Erdős problem 169

Let $W=W_2(k)$ be the least interval length forcing a monochromatic nonconstant $k$-term arithmetic progression in any two-colouring. Let $f(k)$ be the supremum of reciprocal sums over sets of positive integers avoiding such progressions.

**Theorem.** As $k\to\infty$,

$$
f(k)\ge (1-O(k^{-1/2}))\log W_2(k).
$$

[Jaime Nistal, Harmonic sums at the van der Waerden scale](https://aixiv.online/pdf/2612.05115#page=1) obtains an error $O(k^{-1/4})$. We use his high-digit deletion and digit expansion method. The improvement comes from locating a long subsequence near the upper endpoint and sharing deletions across denominators with a common prime factor at each dyadic scale. The [question whether the ratio tends to infinity](https://erdosproblems.ai/wiki/problems/additive_combinatorics/E0169) remains open.

## Choice of radix

Take $M=W-2$ and a two-colouring of $[0,M]\cap\mathbb Z$ avoiding monochromatic $k$-term progressions. Put $Q$ equal to the largest power of two at most $\sqrt k$. Choose the least integer $b>(1+1/Q)M$ congruent to 1 modulo $Q!$. Then

$$
b-M>b/(Q+1),\qquad b/M=1+O(1/Q).
$$

Indeed $W>\lfloor 2^{k/3}\rfloor$ for large $k$, since a random two-colouring of that interval has expected number of monochromatic progressions at most $2^{2k/3}2^{1-k}<1$. Hence $Q!=o(M/Q)$.

We will retain a set $R\subset[0,M]\cap\mathbb Z$ by deleting $O(b/\sqrt k)$ integers, all at least $b/4$. Every nonconstant $k$-term progression modulo $b$ in $R$ will then be an ordinary integer progression in its given order.

## Shared deletions

For each power of two $2\le D\le Q$ put $L=\lfloor k/D\rfloor$. For each prime $\ell\le D$ let $u$ be its smallest power at least $L$. Thus $L\le u\le k$ since $u<\ell L$ for large $k$.

There exists a set $E_{D,\ell}$ of at most $\lceil 4(u/L)\log k\rceil$ residues modulo $u$ meeting every progression of length $L$ whose difference is coprime to $u$. Indeed each such progression has $L$ distinct residues. Sampling that many independent uniform residues misses any fixed progression with probability at most $k^{-4}$, and there are at most $u^2$ choices of start and step.

Delete all integers in $[0,M]$ satisfying both

$$
x\ge\max(b/4,b-6b/D),\qquad x\bmod u\in E_{D,\ell}.
$$

For one pair $(D,\ell)$ the number deleted is

$$
O\left((b/(Du)+1)(u/L)\log k\right)=O(b\log k/k)
$$

since $DL\ge k/2$ and $Du\le Qk=o(b)$. By the standard prime counting bound $\pi(D)\ll D/\log D$, the number of pairs is $O(Q/\log Q)$ by summation over powers of two. For example, the scales below $\sqrt Q$ contribute $O(\sqrt Q)$ by the trivial estimate. The total deletion count is $O(b/\sqrt k)$.

## Why a progression cannot wrap

Suppose $x_0,\ldots,x_{k-1}\in R$ form a modular progression of difference $0<d<b$. Dirichlet approximation gives coprime integers $a,q$ with $1\le q\le Q$ and

$$
|h|=|qd-ab|\le b/(Q+1)<b-M.
$$

Indeed two of the $Q+1$ points $jd\bmod b$ for $0\le j\le Q$ are within circular distance $b/(Q+1)$, and reducing the resulting fraction only decreases the error. We have $h\ne0$ since $b$ is coprime to every such $q$ and $0<d<b$. Every difference $x_{i+q}-x_i$ equals $h$ as an integer, since every other representative has magnitude greater than $M$. For $q=1$ this is the desired conclusion.

Suppose $q\ge2$. Use the first $q$ terms if $h>0$ and the last $q$ terms if $h<0$. On the circle of circumference $b$ these points differ from a rotated equally spaced grid by at most $b/(Q+1)$ each. In fact, relative to the first term of the chosen block, step $d$ differs from $ab/q$ by $h/q$, and $\gcd(a,q)=1$. Every empty arc therefore has length at most $b/q+2b/(Q+1)$, since trimming that displacement at both ends of a longer arc leaves room for a grid point. In particular the maximum representative in the block is at least

$$
b-b/q-2b/(Q+1)\ge\max(b/4,b-3b/q)
$$

for large $Q$. Starting there, move forward by $q$ indices if $h>0$ and backward by $q$ otherwise. This gives at least $\lfloor k/q\rfloor$ terms increasing by $|h|$.

Choose $D$ with $D/2<q\le D$ and a prime $\ell\mid q$. All those terms are in the deletion band for $D$, and $h\equiv-ab\not\equiv0\pmod\ell$. Thus the first $L$ terms have unit step modulo $u$ in the sense of being coprime to $u$. They must meet $E_{D,\ell}$, contradicting retention. This proves the asserted property of $R$.

## Harmonic sum

For completeness we give the digit argument. Split $R$ into its two retained colour classes $C_i$. Each avoids nonconstant modular progressions, since an ordinary decreasing progression can be reversed. Translate each nonempty class down by its minimum to $S_i$ containing zero. Modular avoidance is invariant under translation.

Take the nonnegative integers with all base $b$ digits in $S_i$, then add one to each integer. This set avoids nonconstant integer $k$-term progressions. Otherwise the units digits before the shift give a modular progression, hence are constant. Subtract the common digit and divide by $b$, repeating until the nonzero common difference is no longer divisible by $b$.

Write $H(C)=\sum_{x\in C}1/(x+1)$. The shifted zero contributes one. Each leading digit $z>0$ in $S_i$ with $j$ lower digits contributes at least $|S_i|^j/((z+1)b^j)$, since the shifted integers are at most $(z+1)b^j$. Summing geometrically and using $H(S_i)\ge H(C_i)$ yields

$$
(f(k)-1)(1-|C_i|/b)\ge H(C_i)-1.
$$

The inequality also holds for an empty class, and finite digit truncations suffice by taking limits. Adding gives

$$
f(k)\ge 1+\frac{H(R)-2}{2-|R|/b}.
$$

The deleted terms have total harmonic weight $O(1/\sqrt k)$ since they are at least $b/4$. Hence $H(R)=\log W+O(1)$ and $|R|/b=1-O(1/\sqrt k)$. As $\log W\gg k$, this proves the theorem.

Informal proof. No priority claim.
