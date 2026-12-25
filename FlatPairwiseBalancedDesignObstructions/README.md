# Obstructions to flat pairwise balanced designs

Status: written proof, audited once; not peer-reviewed.

## Summary

Erdős asked for non-trivial pairwise balanced designs on $n$ points in which every block size occurs only $O(\sqrt n)$ times (Erdős Problem #734). The problem is open. We show that several natural sources of such designs cannot work:

* restricting a Steiner system $S(2,K,v)$ to $n$ points with $nK/v \ge 8$ (for example any projective or affine plane of order at most about $n/8$) always produces some block size at least $n^{3/4}/10$ times, and a random restriction of $\mathrm{PG}(2,Q)$ with $Q \asymp \sqrt n$ achieves $O(n^{3/4})$, so $3/4$ is the exact exponent for this family;
* point sets in a projective plane over any field of characteristic $0$ never give flat designs, by a Hirzebruch-type inequality;
* designs with an abelian group acting regularly on the points (for example cyclic designs) always have some block size at least $n/\log_2 n$ times.

Proof file: [Obstructions to flat pairwise balanced designs](Proof.md).

## Results

| Result | Statement | Where |
|---|---|---|
| Lemma 2.1 | A flat design has no block of size $\ge 2n/3$, and $\sum_x r_x = O(n^{3/2})$ | [Proof](Proof.md), §2 |
| Theorem 3.1 | Restriction of a $2$-$(v,K,1)$ design to $n \ge 100$ points with $nK/v \ge 8$: some size $t \ge 3$ occurs $\ge n^{3/4}/10$ times | [Proof](Proof.md), §3 |
| Corollary 3.2 | The same for restrictions of projective planes of order $\le n/8 - 1$ and affine planes of order $\le n/8$ | [Proof](Proof.md), §3 |
| Proposition 4.2 | For $n \ge 256$ some restriction of $\mathrm{PG}(2,Q)$ has every size occurring $\le 210\,n^{3/4}$ times | [Proof](Proof.md), §4 |
| Theorem 5.1 | No $C$-flat linear space is spanned by $n \ge 100(1+C)^2$ points of a projective plane over a field of characteristic $0$ | [Proof](Proof.md), §5 |
| Lemma 6.1 | An abelian group with a non-trivial partition is elementary abelian (self-contained proof) | [Proof](Proof.md), §6 |
| Theorem 6.2 | An abelian point-regular automorphism group forces some size $\ge n/\log_2 n$ times | [Proof](Proof.md), §6 |

## What is new

To our knowledge Theorems 3.1, 5.1 and 6.2 are new; they are elementary given the cited inequalities. The special case of Theorem 3.1 for ambient planes of order about $\sqrt n$ has been observed informally. Proposition 4.2 is a natural random construction that is presumably folklore; we give a complete proof, with the binomial local estimates proved by Fourier analysis. Lemma 6.1 is the abelian case of the Kontorovich–Suzuki theorem on partitions of groups. The inputs from the literature are the de Bruijn–Erdős theorem, Fisher's inequality, Bojanowski's inequality for complex line arrangements (as stated by Pokora), and, for the real case only, the Csima–Sawyer theorem.

## Open questions

- Problem #734 itself: construct flat designs, or prove they do not exist. By Corollary 3.2, a flat design inside a projective plane must sit very sparsely in a plane of order greater than $n/8 - 1$, and by Theorem 5.1 that plane cannot be over a field of characteristic $0$.
- Is there any construction with $M = O(n^{\theta})$ for some $\theta < 3/4$?
- Theorem 6.2 excludes abelian point-regular groups. Can non-abelian regular groups, or groups with $\Theta(\sqrt n)$ point orbits, give flat designs?

## References

- J. Csima and E. T. Sawyer, There exist $6n/13$ ordinary points, *Discrete Comput. Geom.* 9 (1993), 187–202.
- N. G. de Bruijn and P. Erdős, On a combinatorial problem, *Indag. Math.* 10 (1948), 421–423.
- P. Erdős, On the combinatorial problems which I would most like to see solved, *Combinatorica* 1 (1981), 25–42.
- P. Pokora, Hirzebruch-type inequalities viewed as tools in combinatorics, *Electron. J. Combin.* 28(1) (2021), P1.9; arXiv:1808.09167.
- G. Zappa, Partitions and other coverings of finite groups, *Illinois J. Math.* 47 (2003).
