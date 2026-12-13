# Explicit smooth coefficients for both quartic incidence constructions

The quartics of *A smooth Fano quartic with undecidable line chains and direct conics* and *Every computably enumerable graph as rational lines on a smooth Fano quartic* can be given by a uniform formula. No search for a smooth member is needed. In particular this also applies to the real orbit-equivalence examples, independently of the arithmetic inputs used for computably enumerable graphs.

Write a block as $x=(a,u)$ with $a$ of length $m$ and $u$ of length at least $m$. Use

$$
 P(x)=\|x\|^4+5^{-4}\left(\sum_{i=1}^m u_i a_i^3+\sum_i u_i^4\right).
$$

Use the identical recipe for $Q(y)$ with the appropriate lengths. In either construction, clear all denominators in the entire list of bilinear constraints by one common factor. Let $M\ge1$ be an integer bounding the sum of the absolute values of all resulting coefficients. The Euclidean operator norm of this list is at most $M$. Use

$$
 \varepsilon=\frac{5}{(1+10M)^2}.
$$

In the affine bilinear construction take $\delta=1/2$. In the local two-line construction use $\beta=5/10001$ and retain $\alpha=1/241^2$.

## Real inequalities

The signed perturbation is bounded by

$$
 \sum_i|u_i a_i^3|\le\|u\|\,\|a\|^3\le\|x\|^4
$$

by Cauchy–Schwarz. Hence $P(x)\ge(1-5^{-4})\|x\|^4$. For directions $A=(a,u)$, $B=(b,v)$ the mixed coefficient of the signed sum is

$$
 3\sum_i(u_i a_i b_i^2+v_i b_i a_i^2),
$$

whose absolute value is at most $6\|A\|^2\|B\|^2$. The mixed coefficient of the fourth powers of the extra variables is nonnegative. Thus

$$
 [s^2t^2]P(sA+tB)\ge(2-6/625)\|A\|^2\|B\|^2.
$$

In particular the required coefficient bound holds. For the local two-line construction $2\varepsilon M^2<1/10<1/2$ and $16\beta^2<6\alpha$. For the affine construction $5\varepsilon M^2<1/4<\delta$. Thus all line-splitting inequalities used in the two proofs hold for these choices.

## Geometric smoothness

Make the invertible rational change of coordinates $x\mapsto5x,\ y\mapsto5y$, leaving $s,t$ and any auxiliary $z$ unchanged. The transformed equation is integral at five. Modulo five its two main blocks become

$$
 R(a,u)=\sum_{i=1}^m u_i a_i^3+\sum_i u_i^4
$$

and the corresponding $R$ in the second block. Indeed the pure norm terms acquire a factor $5^4$, the terms involving $\delta$ and block norms acquire $5^2$, and the mixed perturbations with coefficients $\varepsilon,\beta$ vanish because those coefficients are divisible by five. The terms in $s^4,t^4$ and, when present, $z_1^4,z_2^4$ retain nonzero coefficients.

Over the algebraic closure of $\mathbb F_5$, the equations $3u_i a_i^2=0$ and $a_i^3+4u_i^3=0$ force $a_i=u_i=0$. The derivatives in the unused extra coordinates force them to vanish too. Since the surviving blocks are disjoint and the remaining fourth powers have nonzero coefficients, the reduced equation has no projective singular point. Geometric smoothness over $\mathbb Q$ follows by good reduction in these coordinates, or by properness of the projective singular locus over $\mathbb Z_{(5)}$.
