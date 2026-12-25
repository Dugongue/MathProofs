# The OEIS A215926 conjectures and almost perfect numbers

Status: written proof, audited once; not peer-reviewed.

## Summary

For $n\ge 2$ let $a(n)$ be the least deficient number $k$ such that $kn$ is perfect or abundant (OEIS A215926). The entry conjectures (1) that every term is $3$ or a power of $2$, and (2) that the first occurrence of $2^m$ is at the least prime exceeding $2^m$ (OEIS A014210). We determine $a(n)$ completely for even $n$, show that for odd $n$ it is always an almost perfect number ($\sigma(k)=2k-1$) lying within a factor $2$ of an explicit quantity, and prove that Conjecture 1 is *equivalent* to the classical open problem of whether every almost perfect number is a power of $2$. For Conjecture 2 we prove one half unconditionally and reduce the other half to the absence of almost perfect non-powers of $2$ in explicit short intervals. In particular Conjecture 1 implies Conjecture 2.

Proofs: [Smallest deficient multipliers and almost perfect numbers](Proof.md).

## Results

| Result | Statement | Where |
|---|---|---|
| Theorem A | $a(n)\in\{1,2,3\}$ for even $n$ (explicit rule); for odd $n$, $a(n)$ is almost perfect, equal to the least power of $2$ that is $\ge\theta(n)=\sigma(n)/(2(\sigma(n)-n))$ unless a smaller non-power-of-2 almost perfect number works | Proof, §3 |
| Corollary A1 (new) | for odd deficient $n$: $\theta(n)\le a(n)<2\theta(n)$; and $a(n)<n$ for all $n\ge 3$ | Proof, §3 |
| Theorem B | Conjecture 1 $\iff$ every almost perfect number is a power of $2$ | Proof, §4 |
| Proposition B1 | a counterexample $n$ to Conjecture 1 is odd and all its prime factors exceed $a(n)$ | Proof, §4 |
| Theorem C(a) | unconditionally, $a(n)\ne 2^m$ for all $n<p_m$ | Proof, §5 |
| Theorem C(b),(c) | $a(p_m)=2^m$ unless a non-power-of-2 almost perfect number lies in $[(p_m+1)/2,2^m)$; hence Conjecture 2 $\iff$ no such number $k$ has a prime in $(2^{j+1},2k)$, $2^j<k<2^{j+1}$ | Proof, §5 |
| Corollary C1 | Conjecture 1 $\Rightarrow$ Conjecture 2; unconditionally $2^{m-1}<a(p_m)\le 2^m$ | Proof, §5 |
| Corollary C2 | under Conjecture 2, every non-power-of-2 almost perfect $k>2^{18}$ lies in $(2^j,\,2^j(1+1/(25(j+1)^2\ln^2 2))]$ | Proof, §5 |

## What is new and what is known

* The two conjectures are stated in the OEIS entry A215926 without proof. The reductions above (Theorems A, B, C) are, to our knowledge, not in the literature. Corollary A1 is a small new two-sided bound obtained from Theorem A.
* The almost perfect number problem (are all solutions of $\sigma(k)=2k-1$ powers of $2$?) is classical and open; see Guy, *Unsolved Problems in Number Theory*, §B2. Lemma 4 (an almost perfect number is $2^b w^2$ with $w$ odd) is the standard parity observation. Kishore proved that an odd almost perfect number other than $1$ has at least six distinct prime factors.
* Consequently Conjecture 1 cannot be proved or refuted without settling the almost perfect number problem. Conjecture 2 is weaker: it tolerates almost perfect non-powers of $2$ only in the windows $2^j<k<p_{j+1}/2$.

## Open questions

* Is every almost perfect number a power of $2$? (Equivalent to Conjecture 1.)
* Prove Conjecture 2 without settling the almost perfect number problem, i.e. exclude almost perfect non-powers of $2$ from the windows $2^{m-1}<k<(p_m+1)/2$.

## References

* The On-Line Encyclopedia of Integer Sequences, sequences A215926 and A014210.
* R. K. Guy, *Unsolved Problems in Number Theory*, 3rd ed., Springer, 2004, §B2.
* M. Kishore, Odd integers $N$ with five distinct prime factors for which $2-10^{-12}<\sigma(N)/N<2+10^{-12}$, *Math. Comp.* 32 (1978), 303–309.
* P. Dusart, Estimates of some functions over primes without R. H., arXiv:1002.0442, Proposition 6.8.
* P. L. Chebyshev, Mémoire sur les nombres premiers, *J. Math. Pures Appl.* 17 (1852), 366–390 (Bertrand's postulate).
