# Two-row closedness tests using a fixed summand

We work over the rationals and use the closed linear rank cones $R_n$ and sector formula (1) of [Exact planar images](Offsets.md). Let
$$
 C_b=\{(s,t):s\ge0,\ 0\le t\le b s\},\qquad
 O_a=\{(s,t):s>0,\ 0\le t<a s\}\cup\{0\}.
$$
The elementary comparison used here is that $C_b+O_a$ is closed exactly when $a\le b$, for $a,b>0$. For $a>b$ the sum is $O_a$, since every nonzero summand has slope strictly below $a$. This strict endpoint convention is essential.

## A single family equivalent to the individual-value problem

There are fixed two-row integer maps $L,M$ on two fixed rank cones and a rational interval $I$ such that deciding closedness of
$$
 L(R_n)+\operatorname{diag}(v,u) M(R_m),\qquad u/v\in I,\quad u,v\in\mathbb N_{>0}
$$
has the same Turing degree as the entire rational fractional Haemers function. In this family closedness is computably enumerable. Its complement is computably enumerable if and only if every individual graph value is computable. The sums can be written as single two-row images of a fixed cone by the disjoint-label argument of the planar proof.

Indeed use the [universal graph](Universal.md) $U$ on $r$ vertices. Apply the integer transformation $(S,T)\mapsto(S,T+(r-1)S)$ to its sector formula. This gives $L$ with image $C_b$ where $b=r-1+1/h(U)$. Take $I=(0,r+1)$. The open sector $O_1$ is the conic hull of $(1,q)$ for rational $0\le q<1$, so [Chen, Theorem 4](https://arxiv.org/abs/2612.24922) supplies $M$ with image exactly $O_1$.

Thus closedness is the lower cut $u/v\le b$. If $b$ is irrational, it is left-c.e. by fitting witnesses and every rational comparison terminates given an approximation oracle for the value. If rational, the cut and value are computable by hardwiring the rational. In either case bisection recovers $b$ from the cut. This proves the claim about degrees, without a uniform rationality test.

## A consequence of universal offsets for the arithmetical hierarchy

If every right-c.e. real in $[0,1]$ occurs up to integer translation as a rational fractional Haemers bound, then closedness of two-row images is $\Pi^0_2$-hard even with a fixed summand $C_b$ and a fixed total number of labels. Together with the conditional upper bound in [the planar proof](Offsets.md), this gives the implications
$$
 \text{universal offsets}\ \Longrightarrow\
 \Pi^0_2\text{-hard two-row closedness}\ \Longrightarrow\
 \text{a noncomputable ordinary graph bound}.
$$

To prove the first implication let $W_e$ be a standard enumeration of computably enumerable sets, indexed from zero, with finite stage approximations $W_{e,s}$ increasing to $W_e$. Arrange $W_{e,s}=\varnothing$ for $e>s$. Write $n_{e,s}=|W_{e,s}|$. Put
$$
 w_{e,j}=2^{-e-j-5},\qquad
 b_s=\tfrac12+\sum_{e\le s}\sum_{j=0}^{n_{e,s}-1}w_{e,j},
 \qquad b=\lim_s b_s .
$$
Thus $1/2\le b\le5/8$. For each $e$ use the uniformly left-c.e. endpoint
$$
 a_e=\sup_{s\ge e}\bigl(b_s+w_{e,n_{e,s}}\bigr).
$$

If $W_e$ is infinite then every displayed extra weight eventually enters $b$, so $a_e=b$. If $W_e$ is finite then the extra weight eventually stays at a fixed positive value and $a_e>b$.

By the universal-offset hypothesis and [the sector equivalence](Offsets.md), $C_b$ is the exact image of a fixed rank cone. Hardwire that one integer map. For $O_{a_e}$ enumerate all rational slopes nonnegative and strictly below $a_e$ and apply Chen's exact image theorem. This step is effective in $e$ with fixed source size, since the cones contain a common rational interior ball around $(1,1/4)$. The resulting sum is closed precisely when $W_e$ is infinite. Infinitude is $\Pi^0_2$-complete, since for any predicate $\forall i\,\exists j\,R(e,i,j)$ with decidable $R$ one can enumerate every prefix length for which witnesses have been found for all earlier indices. This proves the reduction. The second implication follows from strictness of the arithmetical hierarchy and the conditional $\Sigma^0_2$ upper bound.

The proof of hardness only requires exact realization of the particular $C_b$ above. The argument does not obtain that realization unconditionally.

## A stronger degree consequence

In fact $\Pi^0_2$-hardness would imply that the degree of $h(U)$ is **high**, meaning its Turing jump computes the second jump of the empty set. Let $D$ be the enumerable cut from the first section. Relative to $D$ one can approximate all graph values by the universal graph argument. The final support and strict separation argument of Section 4 of [the planar proof](Offsets.md) therefore gives a $\Sigma^0_2(D)$ definition of closedness without any computability assumption. Explicitly the first existential quantifier selects a bound on lifts, and failure at that bound is enumerable with oracle $D$.

If closedness is $\Pi^0_2$-hard, every $\Pi^0_2$ set is consequently enumerable in the jump $D'$, by using that jump to check the absence of a failure at each proposed bound. Its complement is $\Sigma^0_2$ and is also enumerable in $D'$. Running the two enumerations together decides the set in $D'$. Applying this to the complement of the second jump proves the claim. Since $D$ is enumerable, $D'$ is also bounded above by the second jump.

