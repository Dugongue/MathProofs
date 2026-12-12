# Addition, prime logarithms and the first undecidable quantifier block

Let $P$ contain exactly one number $a_n=\log p_n$ for each $n\ge0$, where $p_n$ is **any** prime satisfying

$$20(n+1)^2 \le \log p_n <20(n+1)^2+1.$$

Such primes exist. Apply Bertrand's postulate to the ceiling of the exponential of the left endpoint. Twice that ceiling is less than the exponential of the right endpoint. These intervals are disjoint. The least possible primes give a computable example (the endpoints before taking logs are transcendental).

For **every** choice of these primes the following hold.

| Language on the reals | Decision problem | Conclusion |
|---|---|---|
| $0,+,P$ | full first order | decidable |
| $0,+,<,P$ | existential, including negated atoms | decidable |
| $0,+,<,P$ | existential block followed by a universal block | computably enumerable hard |
| $0,+,<,P$ | full first order | interprets standard arithmetic without parameters |

No nonzero constant is named. No multiplication or exponential function occurs in these languages. In particular the first undecidable level of the existential-first prenex hierarchy is exactly two. We give two further constructions below to isolate how little information about successor can suffice on the multiplicative side.

## 1. What the unordered structure remembers

Unique factorization gives rational linear independence of $P$ by clearing denominators and exponentiating. The following argument applies to any infinite independent subset of a nonzero rational vector space. Rational scalar operations are definable in the additive group of the reals.

Axiomatize a rational vector space with an infinite distinguished independent set by the vector space axioms, the assertions of arbitrarily many distinct marked points and the scheme excluding each nontrivial rational linear relation on distinct marked points. This is a recursive list of axioms. Here is a completeness argument.

In two countably saturated models, match finite lists of distinct marked vectors and finite lists of auxiliary vectors independent modulo the span of **all** marked points. Map their finite-dimensional spans by linearity. The only marked vectors in such a span are the listed ones. These maps extend in both directions. If a new vector is in the sum of the current span and the span of the marked set, add the finitely many required marked points. Otherwise add an auxiliary vector, choosing its mate outside the corresponding sum. For the latter choice, the countable type forbids each expression as a fixed rational combination of the old list and a specified finite number of arbitrary marked points. Every finite part is realized by a sum of more fresh marked points than any of the forbidden expressions can use, by independence modulo the marked span and then independence of the marked set. Saturation supplies the mate.

Thus the models agree on all sentences by back-and-forth. Passing to saturated elementary extensions proves completeness in general. Enumerating proofs of a sentence and its negation in parallel decides the theory.

## 2. What existential order tests remember

More generally, take any countable independent $P\subset\mathbb R_{>0}$ containing an increasing sequence tending to infinity with consecutive ratios tending to one. It meets every fixed open interval in the positive half-line after every sufficiently large common dilation.

Flatten an existential sentence and split into conjunctions. Use real variables for arguments of predicate occurrences, retaining their linear equations. Split weak inequalities and disequalities so only equalities and strict inequalities remain. Enumerate equality patterns of the positively marked variables. Write $x$ for their distinct representatives, requiring positivity and branching on their strict order.

Solve all linear equalities over the rationals, with $x$ as parameters. Any nontrivial residual equality on $x$ makes the branch impossible. Every negatively marked argument is now a rational linear form in $x$ and free real variables. If it uses only $x$, it belongs to $P$ exactly when it is a coordinate projection, by independence. Reject such a branch. If it uses a free variable, it can be kept outside $P$ simultaneously with every other such constraint. For fixed feasible $x$ the strict inequalities leave a nonempty open fiber, and countably many proper affine hyperplanes cannot cover it.

Project the strict inequalities onto $x$ by real linear elimination. The resulting open homogeneous cone is effectively tested for feasibility. When nonempty it contains a box around a feasible point. Dilate that box until each coordinate interval meets $P$. This proves sufficiency, including distinctness. With no marked variables just test ordinary linear feasibility and apply the same avoidance argument. The procedure never queries a prime. Our sequence has the required ratio limit.

## 3. One universal block measures a second difference

Let $a_0$ be the first marked point and use the successor relation on $P$. Each assertion that two given marked points are consecutive requires just a universal test excluding an intermediate point. Put

$$g=a_1-a_0,\qquad u_n=a_{n+1}-a_n-g,\qquad h=g/6.$$

Writing $a_n=20(n+1)^2+e_n$ with $0\le e_n<1$ gives $59<g<61$ and $|u_n-40n|<2$. Subscripts describe the proof, while the formulas use marked points and their successors. Differences, absolute-value bounds and division by six abbreviate additive comparisons after clearing denominators.

* Addition of indices is equivalent to $|u_i+u_j-u_k|<h$. The error is below 6 and the spacing is 40.
* Given the point with index $s=i+j$, multiplication $ij=k$ is equivalent to
  $$|a_s-a_i-a_j+a_0-u_k|<h.$$
  The error from $40(ij-k)$ is below 4.

The first point and its successor code zero and one. Introduce all circuit values and successors existentially and impose minimality and adjacency universally. All tests occur positively in a conjunction. By [Davis–Putnam–Robinson–Matiyasevich](https://www.scholarpedia.org/article/Matiyasevich_theorem), solvability of these arithmetic circuits is computably enumerable complete. This proves the lower bound, and the same graphs give the full interpretation.

### Transcendence

Schanuel's conjecture would imply algebraic independence of this entire set. For any finite tuple the exponentials are primes, hence algebraic, and the logarithms are rationally independent. The asserted transcendence degree bound therefore falls entirely on the logarithms. See the [OpenAI manuscript on Schanuel's conjecture](https://github.com/openai/math/blob/main/preprints/Schanuels-conjecture-December-11-2026/README.md). No step of the decision results uses that assertion.

There is also an unconditional algebraically independent example. For each $n$ choose a positive rational multiple $b_n$ of the square root of a different prime such that $\exp b_n$ lies in the displayed interval for $a_n$. This is possible by density. Independent sign changes in the multiquadratic field give rational independence of the $b_n$. Distinct monomials in the exponentials are exponentials of distinct algebraic numbers. Lindemann–Weierstrass gives the required independence. Use $a_n=\exp b_n$ throughout.

## 4. Four observations of successor on a thin set

In the multiplicative monoid of positive integers write $R(x,y)$ for $x\in S$ and $y=x+1$. Take

$$S=\{2^k(i+2^k j): k\ge1,\ 1\le i\le k,\ 0\le j\le k\}.$$

This computable set has $O((1+\log X)^3)$ members up to $X$. The following conjunction, with all auxiliary variables existential, defines $a+b=c$:

$$R(dac,u),\quad R(dbc,v),\quad R(dab,w),\quad R(dc^2w,uv).$$

Indeed expansion gives $dc(a+b)=dc^2$. Conversely take $d=2^k$ with $k$ at least the maximum of $ac,bc,ab,c^2,abc^2$. The fourth input is $d(c^2+dabc^2)$, so all four are observed. This is a scaled form of the classical successor identity in [Julia Robinson's arithmetic definability work](https://www.math.umd.edu/~laskow/713/Spring17/juliarobinson.pdf).

Consequently the primitive positive theory is computably enumerable complete. One is the unique multiplicative idempotent, natural variables can be shifted by one and signed coefficients moved to opposite sides. Enumeration of witnesses gives the upper bound. Taking logarithms carries this example to addition on the set of logs of positive integers.

The same conclusion holds with a computable set whose counting function is eventually bounded by any prescribed computable nondecreasing unbounded function $f$. Enumerate all positive pairs in stages $r=1,2,\ldots$, set $c=a+b$ and choose $d$ larger than every previous input with $f(d)\ge4r$. Insert just the four inputs at that scale. The strictly separated finite blocks make membership decidable and give the bound.

## 5. Prime divisors as a substitute for successor

Keep multiplication on positive integers. For a set $Q$ of odd primes add just the unary predicate

$$U_Q=\{q\,2^k:q\in Q,\ k\ge1,\ q\mid 2^k-1\}.$$

Suppose every positive integer occurs as the gcd of two orders $d_q=\operatorname{ord}_q(2)$ with $q\in Q$. Then this structure interprets arithmetic without parameters.

Primes are the nonunit multiplicative atoms. The prime 2 is the unique prime common to all members of $U_Q$, since at least two odd primes occur. The powers of 2, including 1, are defined by having no prime divisor other than 2. On these codes multiplication adds exponents and the divisibility order compares them. For an odd prime $q$, testing $U_Q(qx)$ on a code $x$ picks out exactly the positive multiples of $d_q$ in exponent coordinates when selected, and nothing otherwise.

For two nonempty columns take all nonnegative differences of their members. In exponent coordinates a difference $t$ is witnessed by $z=t+w$ with $z,w$ in the respective columns. This set consists of the multiples of their gcd, by Bézout with a common shift to make both witnesses positive. Identify the least positive difference $n$ by order. Thus $n\mid m$ for $n>0$ iff some such pair has minimum positive difference $n$ and admits difference $m$. Handle zero by $0\mid m$ iff $m=0$. Finally $\operatorname{lcm}(n,n+1)=n^2+n$ defines squares using divisibility and addition, and polarization defines products.

Even a computable, arbitrarily thin selection of primes suffices. For each $n\ge1$ use orders $nK,n(K+1)$ with $K>6$. [Bang–Zsigmondy](https://mathworld.wolfram.com/ZsigmondyTheorem.html) supplies a prime of each order. Each exceeds its order. At each stage make both orders exceed all prior primes and any desired computable increasing bound, then search for the two primes. Repeat each $n$ infinitely often for robustness to finite deletions. Sparsity here concerns the selected primes.

## Scope

These are written proofs. The following Lean calculation checks the cancellation in Section 4 only.

```lean
import Mathlib.Tactic.Ring

namespace SparseArithmetic

theorem scaledAddition (a b c d : ℕ) (hc : 0 < c) (hd : 0 < d) :
    (d * a * c + 1) * (d * b * c + 1) = d * c ^ 2 * (d * a * b + 1) + 1 ↔
      a + b = c := by
  let t := d ^ 2 * a * b * c ^ 2 + 1
  have left : (d * a * c + 1) * (d * b * c + 1) = d * c * (a + b) + t := by
    dsimp [t]
    ring
  have right : d * c ^ 2 * (d * a * b + 1) + 1 = d * c * c + t := by
    dsimp [t]
    ring
  rw [left, right, Nat.add_right_cancel_iff]
  exact ⟨Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hd hc), congrArg (d * c * ·)⟩

end SparseArithmetic
```
