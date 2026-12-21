# Computing planar self-affine dimension with exact overlaps by counting factorizations

A planar diagonal system has maps
$$
 (x,y)\longmapsto(a_i x+s_i,b_i y+t_i)
$$
with $0<|a_i|,|b_i|<1$, and attractor $K$. Suppose at least one $|a_i|\ne |b_i|$. No ordering of the two rates is imposed. We give effective two-sided dimension bounds in terms of exact affine maps at a single depth. In particular this computes the dimension to arbitrary additive accuracy in each of the following cases with algebraic data.

* Each coordinate has a single contraction magnitude, which may differ between coordinates.
* In each coordinate all contraction magnitudes are positive integral powers of a common base for that coordinate.
* More generally, in each coordinate and at each place of a number field containing its ratios, their absolute values all lie weakly on one side of $1$, with strict inequality on the contracting side at archimedean places. For rational ratios this simply says that no prime divides both some reduced numerator and some reduced denominator in the same coordinate.

These classes permit arbitrary exact overlaps at every level and need no geometric separation promise. In the first two cases the mathematical formula below works even for arbitrary real bases and translations, though the computational claim presumes one can recognize equal maps and obtain the stated bounds.

The proof uses the homogeneous measure theorem of the companion note *Dimension from coordinate entropy cuts, including exact overlaps*. That result relies on [Rapaport's entropy estimates](https://arxiv.org/abs/2612.02048). For carpets under weak separation on both axes see [Bárány and David](https://arxiv.org/abs/2506.06851). Our arithmetic hypothesis concerns equality of products. For instance $x\mapsto 2x/3$ and $x\mapsto 2x/3+1/3$ pass it and fail weak separation. The $2^n$ words are distinct by the rational root theorem, but lie in bounded width and have scale $(2/3)^n$, giving normalized distances tending to zero. In particular the entropy caps in the formula are important.

## 1. Finite bounds

Use base-two logs. At word depth $n$ let $\mathcal A_n$ be the set of distinct planar maps, each viewed as an ordered pair of one-dimensional maps. For a probability vector $p$ on this set write $H$ for its entropy, $H_x,H_y$ for its marginal entropies, and $\alpha,\beta$ for the expected negative log absolute contractions in the two coordinates.

When $\alpha\le\beta$ put
$$
 u=\min(\alpha,H_x),\qquad
 v=\min(\alpha+\beta,H,\alpha+H_y,\beta+H_x),
 \qquad
 F(p)=u/\alpha+(v-u)/\beta .
$$
When $\beta<\alpha$ interchange the coordinates. The two definitions match at equality. Write $U_n=\max_p F(p)$.

Define $M_x(n)$ as the supremum over all finite products on the first coordinate of the number of distinct length-$n$ maps $g$ in that coordinate which can begin a factorization of the product as $g\circ h$, with $h$ an arbitrary finite product (identity allowed). Use $M_y(n)$ on the other coordinate. Let $c_*>0$ be the smallest single-letter negative log absolute contraction over both axes.

**Theorem.** For every $n$,
$$
 U_n-\frac{\log M_x(n)+\log M_y(n)}{n c_*}
 \ \le\ \dim_H K\ \le\ U_n .
$$
In particular subexponential ambiguity suffices for convergence, and polynomial ambiguity gives error $O(\log(n+1)/n)$. The upper bound needs no nonconformality assumption. The lower bound requires one nonconformal symbol.

## 2. Upper bound by empirical types

Fix $n$ and regard $\mathcal A_n$ as the alphabet. Every coding of $K$ becomes a sequence on this alphabet. At length $N$ let $p_N$ be the type (empirical frequency vector) and put $\lambda=N\alpha(p_N)$, $L=N\beta(p_N)$. For a fixed type with $\lambda\le L$, each projected word puts the corresponding coordinate in an interval of length at most $C2^{-\lambda}$ or $C2^{-L}$ respectively, with a fixed diameter constant. There are at most $2^{NH}$ joint words, $2^{NH_x}$ first-coordinate words and $2^{NH_y}$ second-coordinate words, by the multinomial bound.

We show every coding is covered infinitely often by collections costing at most
$$
 2^{L(U_n+o(1))}
$$
squares of diameter $O(2^{-L})$ per type and auxiliary type, or the interchanged estimate. All auxiliary lengths are $O(N)$ and types are polynomially numerous for fixed $n$. More precisely the estimates hold with arbitrarily small fixed positive slack on infinitely many lengths for each coding. This suffices since at any exponent greater than $U_n$ the sums over those lengths and types then have convergent geometric tails.

If $|\lambda-L|=o(N)$ along a subsequence, orient along the smaller exponent and use just the prefix type. The square count, up to a fixed factor, is bounded by the minimum of
$$
 2^{2L},\quad 2^{NH+L-\lambda},\quad
 2^{L+NH_y},\quad 2^{NH_x+L-\lambda+L}.
$$
These are respectively the ambient square count, the word count with a subdivision, and the counts using just one projected word with the other coordinate free. The log of this minimum is at most $Nv+O(|L-\lambda|)\le LF(p_N)+o(N)$. This covers the case of infinitely many orientation changes as well, since a single step changes the signed gap by a bounded amount.

Otherwise take the eventual orientation $\lambda<L$ after swapping if needed, and set $R=\limsup_N H_x(p_N)/\alpha(p_N)$. Pass to lengths approaching this limsup. If $R\ge1$ the same four bounds give log count at most $Nv+L-\lambda+O(1)=LF(p_N)+o(N)$, since $u/\alpha\to1$.

For $R<1$ extend each selected prefix to the first length $m$ at which its first-coordinate exponent reaches $L$. Then $m=O(N)$ and $m\alpha(p_m)=L+O(1)$. For suffix type $q$ on the $m-N$ added symbols, concavity gives
$$
 (m-N)H_x(q)
 \le mH_x(p_m)-NH_x(p_N)
 \le R(L-\lambda)+o(N).
$$
At these lengths $u=H_x$ and $v=\min(H,\beta+H_x)$ by subadditivity of joint entropy. Use either the joint prefix or just the first-coordinate prefix and a free vertical coordinate. Each needs at most the projected suffix word count for further horizontal subdivision. This gives log count at most
$$
 Nv+(m-N)H_x(q)+O(1)\le LF(p_N)+o(N).
$$
In these counts we retain all type choices satisfying the numerical square bound with the chosen fixed slack, so no uniform convergence rate for any individual sequence is needed. This proves the upper bound.

## 3. Lower bound by repeating a type

Take a rational $p$ and $N$ a multiple of its denominators. Draw uniformly from all strings of $N$ letters of $\mathcal A_n$ of type $p$. The projected strings on either or both coordinates are uniform on their corresponding type classes by permutation symmetry. Their entropies for $S=x,y,xy$ are $N H_S+O(\log N)$ with $H_{xy}=H$. The three bounds here and below allow constants depending on $n,p$.

The product has a fixed diagonal linear part, since all strings use the same frequencies. If the two absolute rates coincide, append a fixed nonconformal original symbol to each string. This changes the exponents by bounded amounts. Use these extended words as independent blocks, giving a homogeneous measure supported on $K$.

After $k$ blocks the projected product on $S$ admits at most
$$
 \left(\prod_{j\in S}M_j(n)\right)^{kN}
$$
possible projected strings of the sampled letters. Indeed decode one length-$n$ prefix map at a time, then apply its inverse to the product to recover the remaining product. At a prescribed extra symbol no choice is needed. Coordinate choices bound the joint count because a map is the pair of projections. Since the final slopes are fixed, the resulting walk entropy per block is at least
$$
 NH_S-N\sum_{j\in S}\log M_j(n)-O(\log N).
$$
Apply the coordinate entropy formula to this homogeneous measure. Its exponents divided by $N$ tend to $\alpha,\beta$. Its three walk entropies divided by $N$ are at least the target entropies less the respective losses and a vanishing error. At fixed rates $\alpha\le\beta$ the dimension expression is
$$
 (1/\alpha-1/\beta)u+v/\beta .
$$
Both coefficients are nonnegative. Subtracting at most $\Delta=\log M_x(n)+\log M_y(n)$ from each entropy thus costs at most $\Delta/\alpha$, and similarly for the other orientation. Taking $N\to\infty$ proves the lower bound for $F(p)$, including tied rates by continuity. Rational approximation gives the maximum.

## 4. Arithmetic bounds on ambiguity

Treat a single coordinate, writing its maps as $z\mapsto r_i z+t_i$. The number of possible length-$n$ slopes is at most $(n+1)^b$ for $b$ original symbols. Fix the slope $r$ of a candidate prefix. If two prefix translations $u,u'$ are possible for the same total product, then
$$
 (u-u')/r=v'-v
$$
where $v,v'$ are suffix translations. We bound the possibilities for this displacement from a fixed candidate.

**Algebraic ratios.** Let $E$ be a real number field containing the ratios. Suppose for each place $w$, either all $|r_i|_w\le1$ or all $|r_i|_w\ge1$, requiring all $|r_i|_w<1$ in the former case at an archimedean place unless all moduli there are one. Translations can be arbitrary. Expand them on a basis of their finite span over $E$, multiplying by a common integer so every coefficient is an algebraic integer. The multiplier does not affect ambiguity. Apply the displayed identity coefficientwise.

At each finite place with $|r_i|_w\le1$ the suffix expression is integral there. In the opposite case the prefix divided by its slope is a sum of digit translations multiplied by inverse partial products from the end, so that expression is integral there. Thus each coefficient of the displacement lies in the ring of integers.

At an archimedean embedding with every $|r_i|_w\ge1$, the same inverse expression bounds each coefficient by $2nB_w$, with $B_w$ a bound on the digit coefficients. If all $|r_i|_w\le1$ and all are strictly smaller than one, the suffix expression is bounded by $2B_w/(1-\max_i|r_i|_w)$. This covers every archimedean place by hypothesis.

The algebraic integers lie in a full lattice under the real and complex embeddings. Counting in the preceding boxes gives polynomially many possibilities per coefficient, with effective constants for specified algebraic data. For example use an integral basis and the inverse real embedding matrix to bound the integer coordinates. Multiplying over the finitely many coefficients and slopes proves the required bound.

**Transcendental common base.** Suppose $r_i=\pm t^{k_i}$ with $t\in(0,1)$ transcendental and positive integers $k_i$. Expand translations over $\mathbb Q(t)$ as above and clear a common polynomial denominator, so digit coefficients are polynomials of degree at most $D$. For fixed prefix exponent $k$ every suffix contribution to the total translation is divisible by $t^k$ in the polynomial ring. Equality at the transcendental parameter is equality of polynomials, so each prefix coefficient is fixed in degrees below $k$. The terms of degree at least $k$ in that prefix come only from positions within the final $D+1$ steps, since exponents increase by at least one. Thus only boundedly many possibilities occur there, even including signs. This again gives polynomial ambiguity.

**Computability.** For algebraic inputs one can enumerate distinct maps and their projections at a given depth, obtain the preceding polynomial estimates, and compute $U_n$ on the simplex to arbitrary accuracy. For instance use the uniform continuity bound on entropy from a finite alphabet and the positive lower bound on denominators in $F$. The formulas meet at the orientation boundary, so the same modulus works up to a constant by splitting a segment at that boundary. Letting $n$ grow until the explicit error and numerical errors are below the tolerance gives the assertion. The algorithm makes no exact threshold decision.
