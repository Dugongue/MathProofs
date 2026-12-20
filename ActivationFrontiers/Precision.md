# Dimension, comparison count and relative precision

Consider fixed smooth connected complex projective varieties of dimension $d$, with a fixed palette of very ample line bundles. The arguments of an observation are tensor products of palette members with nonnegative integral affine exponents in $n,z\ge0$, with nonnegative coefficients. Each atom is a weak order comparison of two section counts $h^0$. Boolean connectives are allowed but no auxiliary variables. The target is the exact graph $z=n^2$ on natural inputs.

For counts $A,B$ define relative separation $|A-B|/\max(1,A,B)$. A formula has uniform exponent $p$ if **every** atom on **every** input has separation at least $c(1+n+z)^{-p}$ for a fixed $c>0$. Thus ties are forbidden. This is a robustness measure for the integer comparisons.

**Theorem.** Optimizing over varieties and palettes at each dimension gives the following exact diagram.

| Dimension | One atom | Two or more available |
|---|---|---|
| 1 | Impossible | Impossible |
| 2 or 3 | Impossible | Best exponent 2 |
| At least 4 | Best exponent 4 | Best exponent 2 |

Impossibility here holds even with ties allowed. The two optimal resource triples $(d,\text{atom count},p)$ are $(2,2,2)$ and $(4,1,4)$. Relative accuracy corresponds to $p\log_2(1+n+z)+O(1)$ bits in the worst case for these uniform guarantees. This is a statement about direct comparisons. Extra quantified witnesses can change the problem.

## Lower bounds

On the three inputs $z=n^2-1,n^2,n^2+1$ for sufficiently large $n$, each count agrees with a polynomial of total degree at most $d$. This follows from Kodaira vanishing and Hirzebruch–Riemann–Roch whenever some exponent grows, and constant arguments give constant counts. A count depending on $z$ through a nonzero exponent slope grows as $\Theta(n^{2d})$ there, since its leading $z$-direction is ample.

Give $n$ weight one and $z$ weight two. For a nonzero difference $F$ let $W$ be the largest weighted degree and write its top part as $n^W P(z/n^2)$. A fixed finite Boolean formula must have some atom switching between the center and the upper neighbor for infinitely many $n$. For that atom $P(1)=0$, by dividing both values by $n^W$. Weighted degrees $2d$ and $2d-1$ each have only one possible monomial, so $W\le2d-2$. The difference between neighboring values is $O(n^{W-2})$, bounding each absolute margin at a switch. Since a switch requires a varying $z$-argument, relative separation there is at most $O(n^{-4})$. For $d=1$ the degree bound forces a constant, precluding a switch. This proves the lower bound of two on the exponent.

With just one atom, orient the sign so the center is nonnegative and both neighbors nonpositive, allowing strictness on either side. Both the forward and backward first differences, divided by $n^{W-2}$, tend to $P'(1)$ with opposite weak signs. Thus $P'(1)=0$. The top part is divisible as a polynomial by $(z-n^2)^2$, since polynomial division of $P$ by $(t-1)^2$ lowers its degree by two. Ordinary degree is at least four, and at least $4+(W-4)/2$, so $d\ge4$ and $W\le2d-4$. The centered second difference is $O(n^{W-4})$ and bounds each of the three absolute margins by the sign pattern. Relative separation is at most $O(n^{-8})$, proving the lower bound of four.

## Two atoms on a surface

On $(\mathbb P^1)^2$, bidegree $(a-1,b-1)$ gives $ab$ sections. Set $N=n+10$, $Z=z+20n+100$, $x=4N$. Compare

$$
(t+x+1)(t-x+1)-t^2=2t+1-x^2
$$

at $t=8Z-1$ and $t=8Z$, requiring respectively a nonpositive and nonnegative value. The differences are $16(z-n^2)-1$ and $16(z-n^2)+1$. Both counts are $O((1+n+z)^2)$ and both margins are at least one. Every bidegree has strictly positive constant, $n$ and $z$ coefficient vectors, giving the required finite very ample palette.

## One atom in dimension four

Keep $N,Z$ and put

$$
(a,b,c)=4Z(7,1,5)+4N(5,5,4)+(1,7,5).
$$

Define $R=4(a-b)^2(a+b)^2$ and $S=16(a-c)(a+c)(c-b)(c+b)$. Then

$$
R-S=4(a^2+b^2-2c^2)^2=576^2(n^2-z)^2.
$$

Each product has four positive affine factors after distributing the fixed multipliers, for instance $2(a-b),2(a-b),a+b,a+b$ for $R$ and twice each displayed factor for $S$. Even $a-b=24Z-6$, $a-c=8Z+4N-4$ and $c-b=16Z-4N-2$ have positive coefficients in both variables. Subtracting one from each factor gives very ample multidegrees on $(\mathbb P^1)^4$. Thus $R\le S$ defines the graph already, with equality on it.

### Removing every tie

Blow up eight distinct points of a common affine chart. Multiply each of the four factors on either side by a sufficiently large common integer $K$ before subtracting one to obtain the multidegrees. On the $R$ side impose vanishing at the eight points to orders $u+j$, where $u=n+z+1$ and the shifts $0,2,4$ have multiplicities $1,6,1$. On the $S$ side use shifts $1,3$ with multiplicities $4,4$. On the blowup this means subtracting the corresponding multiples of the exceptional divisors.

These are allowed palettes. For each side separately, the constant and two slope divisors are pullbacks of large multiples of positive multidegrees plus fixed divisors, with strictly negative exceptional coefficients. The fixed part is relatively ample for the blowup, so a sufficiently large ample base twist makes each very ample. This uses the usual [blowup line bundle](https://stacks.math.columbia.edu/tag/01OF) and relative ampleness theorem. At the distinct centers the exceptional weights are independent.

The jet conditions are independent uniformly. For orders $m_i$, polynomials of total degree at most $\sum_i m_i-1$ suffice. For each point multiply linear forms vanishing at each other point but nonzero there, to the other prescribed orders. This product is a unit at the chosen point. Multiply it by a representative of the desired local jet divided by that unit, of degree below the chosen order. Summing gives the interpolation. Each multidegree dominates the required total degree for large fixed $K$ by coefficient positivity. Thus the loss per point is $\binom{m_i+3}{4}$.

The fourth forward difference of $\binom{u+3}{4}$ equals one. Consequently the modified counts satisfy

$$
R'-S'=K^4\,576^2(n^2-z)^2-1.
$$

The single test $R'\le S'$ is exact, with margin at least one and counts $O((1+n+z)^4)$. This attains exponent four. For larger dimensions take products with projective lines, giving both sides the same added positive multidegrees affine in $n,z$ with positive coefficients. The common section factor cancels in relative separation, and the palette remains very ample.

## Arithmetic consequence

High powers of any chosen ample ray compare affine expressions by eventual monotonicity. The square test therefore implements multiplication using three squares and $(x+y)^2=x^2+y^2+2xy$. The usual existential arithmetic reduction follows. The table optimizes the direct square gate, without claiming a lower bound for all possible arithmetic encodings.

## Lean excerpt

The following proof checks the product identity and the numerator of the fourth-difference identity over the integers. The geometry and lower bounds are written proofs.

```lean
import Mathlib.Tactic.Ring

theorem oneComparison (n z a b c u : ℤ)
    (ha : a = 28*(z+20*n+100)+20*(n+10)+1)
    (hb : b = 4*(z+20*n+100)+20*(n+10)+7)
    (hc : c = 20*(z+20*n+100)+16*(n+10)+5) :
    (4*(a-b)^2*(a+b)^2 - 16*(a-c)*(a+c)*(c-b)*(c+b)
      = (576*(n^2-z))^2) ∧
    (u*(u+1)*(u+2)*(u+3) - 4*(u+1)*(u+2)*(u+3)*(u+4)
      + 6*(u+2)*(u+3)*(u+4)*(u+5) - 4*(u+3)*(u+4)*(u+5)*(u+6)
      + (u+4)*(u+5)*(u+6)*(u+7) = 24) := by
  constructor
  · have h : 2*(a^2+b^2-2*c^2) = 576*(n^2-z) := by
      rw [ha,hb,hc]
      ring
    rw [← h]
    ring
  · ring
```


```lean
import Mathlib.Tactic.Ring

theorem oneComparison (n z a b c u : ℤ)
    (ha : a = 28*(z+20*n+100)+20*(n+10)+1)
    (hb : b = 4*(z+20*n+100)+20*(n+10)+7)
    (hc : c = 20*(z+20*n+100)+16*(n+10)+5) :
    (4*(a-b)^2*(a+b)^2 - 16*(a-c)*(a+c)*(c-b)*(c+b)
      = (576*(n^2-z))^2) ∧
    (u*(u+1)*(u+2)*(u+3) - 4*(u+1)*(u+2)*(u+3)*(u+4)
      + 6*(u+2)*(u+3)*(u+4)*(u+5) - 4*(u+3)*(u+4)*(u+5)*(u+6)
      + (u+4)*(u+5)*(u+6)*(u+7) = 24) := by
  constructor
  · have h : 2*(a^2+b^2-2*c^2) = 576*(n^2-z) := by
      rw [ha,hb,hc]
      ring
    rw [← h]
    ring
  · ring
```
