# The closure of the set of log canonical thresholds in positive characteristic, modulo principalization

**Status: written proof, not independently audited.** Conditional on log principalization in characteristic p (supplied by Theorem B(iii) of the Resolution Lean project, as printed in its overview) and on lemmas of hexagon:2612.00684, which we read and found correct but did not audit line by line.

## Setting

Fix n ≥ 1 and a prime p. Let T_{n,p} be the set of log canonical thresholds lct_x(X, a), X smooth of dimension n over an algebraically closed field of characteristic p, x a closed point, 0 ≠ a_x ⊆ m_x, together with 0. Let T^for_{n,p} be the set of thresholds lct_R(a), R = K[[x₁,…,x_n]], K algebraically closed of characteristic p, 0 ≠ a ⊆ (x), together with 0. Thresholds are the divisorial ones (infimum of A(E)/ord_E(a)).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Theorem B(iii) of the Resolution project implies the hypothesis LP_{n,p} of hexagon:2612.00684 (log principalization on smooth n-dimensional varieties and on K[[x₁,…,x_n]], K algebraically closed of characteristic p), including the snc condition on support plus exceptional divisors. | PROVED (statement comparison) |
| 2 | Under LP_{n,p}: T_{n,p} ⊆ T^for_{n,p}, every threshold of a germ equals the threshold of its completion. | PROVED from 2612.00684 Prop. 2.3, Lemma 2.4, Lemma 3.6, Cor. 3.7 |
| 3 | Under LP_{n,p}: **closure(T_{n,p}) = T^for_{n,p} ⊆ Q.** In particular the formal thresholds form a closed set of rationals, and every formal threshold is a limit of thresholds of m-primary polynomial ideals on A^n. | PROVED from 2612.00684 Thm. 1.3, Lemmas 3.3, 3.6, Cor. 3.7 |
| 4 | Whether T_{n,p} is itself closed (as in characteristic 0, de Fernex–Mustaţă). | OPEN. The obstacle is isolated: a formal ideal whose threshold is computed only by divisors with non-closed centre. |

Hence, modulo Theorem B(iii): the accumulation points of characteristic-p log canonical thresholds in fixed dimension are exactly the thresholds of formal power series ideals over algebraically closed fields of characteristic p, and all are rational.

## Open questions

1. Is T_{n,p} closed, i.e. T_{n,p} = T^for_{n,p}? Equivalently: is the threshold of every ideal a ⊂ K[[x]] attained by an ideal on a smooth variety? The characteristic-0 route (restrict to a general closed point of the centre of a computing divisor) uses generic smoothness.
2. ACC for T_{n,p} (known in characteristic 0 by de Fernex–Ein–Mustaţă).

## Credits

hexagon:2612.00684, *Rational limits of log canonical thresholds under principalization* (generic limits in characteristic p, uniform truncation, completion lemma). The Resolution Lean project (anonymous; hosted by B. Bhatt and J. Kollár, 6 December 2026), Theorem B(iii). T. de Fernex and M. Mustaţă (generic limits, closedness in characteristic 0); Z. Zhu (jet-space formula in characteristic p).

Full text: [Proof.md](Proof.md).
