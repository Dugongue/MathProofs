# Cardinal thresholds for avoiding slow sequences in the Erdős similarity problem

Status: written proof, audited once; not peer-reviewed.

## Summary

The Erdős similarity problem asks whether for every infinite set $A\subset\mathbb R$ there is a set of positive measure containing no affine copy $x+sA$ $(s\ne0)$. For *slow* sequences ($a_n\downarrow0$, $a_{n+1}/a_n\to1$) Falconer and Eigen proved that the answer is yes. Here we ask how many slow sequences one set of positive measure can avoid at the same time.

Countably many can always be avoided, and the family of all slow sequences cannot, since every set of positive measure contains slow sequences at each density point. The least size of an unavoidable family is an uncountable cardinal, and we compare it with the dominating number $\mathfrak d$ and the covering number $\operatorname{cov}(\mathcal N)$ and cofinality $\operatorname{cof}(\mathcal N)$ of the null ideal. The answer depends on how exact the copies must be:

* if copies may be distorted by an arbitrarily small factor (bi-Lipschitz copies of distortion at most $1+\delta$), or by any bounded factor, the threshold is exactly $\mathfrak d$;
* for exact affine copies the threshold $\kappa_1$ satisfies $\max\{\mathfrak d,\operatorname{cov}(\mathcal N)\}\le\kappa_1\le\operatorname{cof}(\mathcal N)$; in the random model it is strictly larger than $\mathfrak d$;
* for exact dilates with a prescribed centre, inside sets of density one at that centre, the threshold is exactly $\operatorname{cof}(\mathcal N)$.

The lower bound $\operatorname{cov}(\mathcal N)$ comes from a theorem that involves no set theory: there is one random compact set $\mathbf E\subset[0,1]$ of measure close to $1$, whose law does not depend on any sequence, such that for each null sequence with $\liminf a_{n+1}/a_n>0$, almost surely $\mathbf E$ contains no affine copy of it.

Proof files:

* [Near-affine copies](NearAffineCopies.md): Theorem A, Theorem A′, Proposition 4.1.
* [A random avoiding set](RandomAvoidingSet.md): Lemma 2.1, Proposition 2.2, Theorem 2.5 and corollaries.
* [Exact copies and the cofinality of the null ideal](ExactCopies.md): Theorem D, Theorem C, consequences.

## Results

$\kappa_C$ is the least size of a family of slow sequences such that every set of positive measure contains a copy of distortion at most $C$ of a member ($C=\infty$: a bi-Lipschitz copy; $C=1$: an affine copy). $\kappa_0$ is the least size of a family of slow sequences such that every measurable $E\subset(0,\infty)$ of density one at $0$ contains a dilate $sa$, $s>0$, of a member. $\mathcal L$ is the set of null sequences with $\liminf a_{n+1}/a_n>0$.

| Result | Statement | Where |
|---|---|---|
| Theorem A | $\kappa_C=\mathfrak d$ for all $C\in(1,\infty]$: fewer than $\mathfrak d$ slow sequences are avoided, with all bi-Lipschitz copies of all tails, by one compact set; some $\mathfrak d$ slow sequences are not avoided even with distortion $1+\delta$ for every $\delta$ | [Near-affine copies](NearAffineCopies.md), §2 |
| Theorem A′ | A set of gauge classes can be avoided by one set iff a single gauge exceeds each of them at arbitrarily small scales; the least number of unavoidable gauge classes is $\mathfrak d$ | [Near-affine copies](NearAffineCopies.md), §3 |
| Proposition 4.1 | Some $\mathfrak d$ null sequences (of the form $2^{-g(k)}$) form an unavoidable family for exact dilates | [Near-affine copies](NearAffineCopies.md), §4 |
| Proposition 2.2 | Random frequencies: a fixed small open set $\mathcal U$ in a torus is hit by $\xi+tp_kR$ for all centres $\xi\notin\mathcal U$ and dilations $1\le\lvert t\rvert\le\Lambda$, with high probability | [A random avoiding set](RandomAvoidingSet.md), §2 |
| Theorem 2.5 | One random compact set of measure $>1-\eta$ avoids, almost surely, all affine copies of all tails of any given $a\in\mathcal L$ | [A random avoiding set](RandomAvoidingSet.md), §3 |
| Corollary 2.7 | For every Borel probability measure $\mu$ on $\mathcal L$ one compact set avoids $\mu$-almost every sequence | [A random avoiding set](RandomAvoidingSet.md), §3 |
| Theorem D | $\kappa_0=\operatorname{cof}(\mathcal N)$ | [Exact copies](ExactCopies.md), §2 |
| Theorem C | $\max\{\mathfrak d,\operatorname{cov}(\mathcal N)\}\le\kappa_1\le\operatorname{cof}(\mathcal N)$; fewer than $\operatorname{cov}(\mathcal N)$, or fewer than $\operatorname{non}(\mathcal{SN})$, members of $\mathcal L$ are avoided by one compact set | [Exact copies](ExactCopies.md), §3 |
| Consequences | $\kappa_1>\kappa_C$ $(C>1)$ in the random model; "some $\aleph_1$ slow sequences cannot be avoided together" is independent of ZFC + $\neg$CH | [Exact copies](ExactCopies.md), §4 |

## What is new and what is known

*Known.* A single slow sequence can be avoided (K. J. Falconer, *On a problem of Erdős on sequences and measurable sets*, Proc. Amer. Math. Soc. 90 (1984) 77–78; J. Eigen, *Putting convergent sequences into measurable sets*, Studia Sci. Math. Hungar. 20 (1985) 411–412), also with bi-Lipschitz copies (Feng, Lai and Xiong, arXiv:2312.01319); the periodic gaps in the proof of Theorem A(1) are of the same kind. Every member of $\mathcal L$ is non-universal: this is the theorem of Jiang and Xi (arXiv:2610.11449), extending the case of geometric sequences, whose proof is presented by Iosevich and Yavicoli (arXiv:2611.02454). Kolountzakis (*Infinite patterns that can be avoided by measure*, Bull. London Math. Soc. 29 (1997) 415–424) showed that for every infinite $A$ some set of positive measure contains only a null set of copies, in the parameter space. The cardinal $\operatorname{cof}(\mathcal N)$ is also the least size of a dense subset of the measure algebra (Cichoń, Kamburelis and Pawlikowski, *On dense subsets of the measure algebra*, Proc. Amer. Math. Soc. 94 (1985) 142–146); the upper bound in Theorem D is in this spirit. The slalom characterisation of $\operatorname{cof}(\mathcal N)$ is Bartoszyński's theorem.

*New, to our knowledge.* The thresholds themselves and Theorems A, A′, C and D, and Theorem 2.5 (a single law that works for every member of $\mathcal L$, treating all centres and dilations simultaneously). We found no earlier work connecting the Erdős similarity problem for measure with cardinal characteristics. Theorem 2.5 uses the tree of the geometric-sequence proof, replacing random tables on cells by random frequencies, together with a phase test of the form "is $zR+\gamma$ in a fixed small set", a device that also appears in *The two-summand case of the Erdős similarity conjecture with independent dilations* (Hexagon 2612.05234). Remark 3.1 of [Exact copies](ExactCopies.md) notes that by the Fremlin–Miller theorem the $\operatorname{non}(\mathcal{SN})$ bound is subsumed by $\mathfrak d$ for slow sequences.

## Open questions

1. Determine $\kappa_1$. Is $\kappa_1=\max\{\mathfrak d,\operatorname{cov}(\mathcal N)\}$, or is $\kappa_1<\operatorname{cof}(\mathcal N)$ at least consistent? The hashing argument behind $\kappa_0\ge\operatorname{cof}(\mathcal N)$ uses a prescribed centre and long blocks of scales with holes of density $1/j$; with a free centre the total removed measure must be finite, and an analogous argument would need, for given $\varepsilon$, arbitrarily large families of sets of density at least $1-\varepsilon$ such that no sequence has copies in more than $h(\varepsilon)$ of them. Whether such families exist is open.
2. Does Theorem 2.5 extend beyond $\mathcal L$, for instance to sequences with $\log(a_n/a_{n+1})$ growing slowly? For fixed sequences such as $2^{-2^n}$ even non-universality is open.

## References

- T. Bartoszyński, *Combinatorial aspects of measure and category*, Fund. Math. 127 (1987) 225–239.
- T. Bartoszyński and H. Judah, *Set Theory: On the Structure of the Real Line*, A K Peters, 1995.
- A. Blass, *Combinatorial cardinal characteristics of the continuum*, in: Handbook of Set Theory, Springer, 2010.
- J. Cichoń, A. Kamburelis and J. Pawlikowski, *On dense subsets of the measure algebra*, Proc. Amer. Math. Soc. 94 (1985) 142–146.
- J. Eigen, *Putting convergent sequences into measurable sets*, Studia Sci. Math. Hungar. 20 (1985) 411–412.
- K. J. Falconer, *On a problem of Erdős on sequences and measurable sets*, Proc. Amer. Math. Soc. 90 (1984) 77–78.
- D.-J. Feng, C.-K. Lai and Y. Xiong, arXiv:2312.01319 (bi-Lipschitz version of the Erdős similarity problem).
- D. H. Fremlin and A. W. Miller, *On some properties of Hurewicz, Menger and Rothberger*, Fund. Math. 129 (1988) 17–33.
- A. Iosevich and A. Yavicoli, arXiv:2611.02454 (exposition of the geometric-sequence case).
- Jiang and Xi, arXiv:2610.11449 (non-universality when $\liminf a_{n+1}/a_n>0$).
- M. N. Kolountzakis, *Infinite patterns that can be avoided by measure*, Bull. London Math. Soc. 29 (1997) 415–424.
- *The two-summand case of the Erdős similarity conjecture with independent dilations*, Hexagon 2612.05234.
