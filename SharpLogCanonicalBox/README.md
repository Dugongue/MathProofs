# The sharp second log canonical threshold in a box and an ordered criterion for pairs

Over an algebraically closed field of characteristic zero, let $I$ be a nonzero ideal in $n$ variables given by polynomials of degree at most $b\ge2$ in each variable separately.

**Sharp gap theorem.** The global log canonical threshold equals $1/b$ if a nonconstant $b$th power divides all the generators. In every other case
$$
 \boxed{\displaystyle \operatorname{lct}(I)\ge \frac{n}{bn-1}.}
$$
Equality in the second bound occurs for
$$
 f=\left(\prod_i x_i^{b-1}\right)\sum_i\prod_{h\ne i}x_h.
$$
Indeed there is no common power of the forbidden size, and the order at the origin is $bn-1$, so the ordinary blowup gives the reverse inequality (use order at the point for $n=1$).

More precisely one can replace $n$ by the maximum number $r$ of variables used by **one irreducible factor** of the generic linear combination of the generators over the rational function field in the parameters. Take $r=1$ for constants. In characteristic $p>b$ the corresponding second bound for the $F$-pure threshold is
$$
 \frac{\lfloor (p-1)r/(br-1)\rfloor}{p-1}.
$$
In particular when $br-1$ divides $p-1$ the characteristic-zero value is attained as a sharp uniform bound, using the same example in $r$ variables. The upper bound follows there by total degree. For degree two a [digit argument](../QuadraticThresholdExtremizer/README.md) gives a sharp dimension bound even outside the congruence class.

## Ordered criterion

Let $B$ range over finitely many distinct irreducible polynomials and let $w_B$ be nonnegative rational weights. Write
$$
 d_{iB}=\deg_i B,\quad D_i=\sum_B d_{iB}w_B,\quad z_i=(D_i-1)_+.
$$
Choose an order on the variables. At variable $i$ make a list with $d_{iB}$ copies of each number
$$
 u_{iB}=\left(w_B-\sum_{j<i,\ d_{jB}>0} z_j\right)_+.
$$
If for every $i$ with $z_i>0$ the largest entry is at least $z_i$ and the sum of all **other** entries is at least $z_i$, then the pair with divisor $\sum_B w_B\operatorname{div}(B)$ is log canonical. The two requirements allow a large factor to provide the largest entry, and several small factors collectively to provide the other side.

## The prime-level calculation

In characteristic $p$ suppose the individual degrees of the distinct irreducibles $B$ are less than $p$. Use nonnegative integer multiplicities $m_B$ and replace $w_B$ by $m_B$, the budget $1$ by $p-1$ in the definition of $z_i$. Write $J_i=(\sum_B d_{iB}m_B-(p-1))_+$ for these integer excesses. With the same list hypotheses in integer units,
$$
 \prod_B B^{m_B}\notin \mathfrak m^{[p]}
$$
at every point. The argument works over arbitrary coefficient fields at rational points.

Translate the chosen point to zero. Reverse all variables using the actual individual degrees of each $B$. A noncoordinate factor becomes an irreducible of the same individual degrees by Laurent inversion, since its minimum exponent in each variable is zero. A coordinate factor becomes one. We need a monomial of the reversed product with exponent at least $J_i$ in every variable. Take Hasse derivatives of orders $J_i$ in the prescribed order.

Before processing $i$, the remaining expression is divisible by the product of the reversed noncoordinate factors with multiplicities
$$
 U_B=\left(m_B-\sum_{j<i,\ d_{jB}>0}J_j\right)_+ .
$$
This follows from the product rule since order $J_j$ can remove at most that many copies. Its degree in $x_i$ is at most $D=\sum_B d_{iB}m_B$ minus the original multiplicity of any coordinate factor $x_i$. We show that if it is nonzero then it remains so.

Suppose $J_i>0$. Over the algebraic closure of the field of the other variables the finite roots furnished by the reversed factors are distinct by primitivity and separability. Each comes with at least the corresponding listed multiplicity $U_B$. A lost factor $x_i$ supplies instead a single entry at infinity, namely the deficit from the degree cap $D$ is at least its listed multiplicity.

If the chosen largest entry is finite, the multiplicity of that root lies between $J_i$ and $D-J_i=p-1$, the upper bound following from the other entries. The leading term at the root survives the Hasse derivative by the binomial formula. If the chosen entry is at infinity, the actual degree lies between $J_i$ and $p-1$, so the highest term survives. This proves the nonvanishing by induction and establishes the assertion.

If a polynomial $g$ survives at a point at level $p$, then $g^{1+p+\cdots+p^{l-1}}$ survives there at level $p^l$. Indeed over a perfect field, write $g=\sum a_\alpha^p x^\alpha$ in translated coordinates for residues $\alpha$ modulo $p$. Some $a_\alpha$ is a unit locally. Multiplication by the $p$th power of the previous surviving expression preserves the required nonvanishing since that residue component has the unit multiplier. Thus a surviving $m$th power gives local $F$-pure threshold at least $m/(p-1)$.

## Passage to characteristic zero

For rational weights clear denominators by $L$ and set $g=\prod B^{Lw_B}$. Take arbitrarily large primes $p\equiv1\bmod L$ and specialize the coefficients to algebraically closed fields of those characteristics, preserving irreducibility, distinctness and individual degrees. These are open conditions after spreading out over a finitely generated domain over the integers. For irreducibility one may homogenize at the fixed total degree and exclude the finitely many closed multiplication images of projective spaces of forms. Any specified nonempty open of the base has fibers at all sufficiently large primes by constructibility, and the progression has infinitely many primes by Dirichlet's theorem.

With $m_B=(p-1)w_B$ the list test just scales. Thus the reductions of $g$ have threshold at least $1/L$. We use the standard comparison of test and multiplier ideals under reduction (Hara and Yoshida, see also [Bhatt, Hernández, Miller and Mustaţă](https://arxiv.org/abs/1106.0207)). Explicitly, if the characteristic-zero threshold were smaller, take a rational exponent strictly between it and $1/L$. At that fixed exponent the proper multiplier ideal specializes to the test ideal over a dense open after spreading out, and remains proper there after shrinking, by spreading out a point of its zero locus. This contradicts the bound. Thus $\operatorname{lct}(g)\ge1/L$, exactly the claimed log canonicity.

## Deriving the sharp gap

Write $H$ for the generic linear combination. Dividing by the gcd gives a primitive linear polynomial in the parameters, irreducible by Gauss's lemma and hence a unit or a distinct irreducible after localization. Fixed factors retain their multiplicities. In the absence of a common $b$th power every multiplicity is at most $b-1$. In characteristic zero this persists over the algebraic closure of the parameter field since separable extensions introduce no repeated factors. Supports can only shrink.

Give each factor of multiplicity $a_B$ weight $a_B\lambda$ where $\lambda=r/(br-1)$. Each excess is at most $b\lambda-1=\lambda/r$. Whenever there is a positive excess, the degree in that variable must equal $b$, since $(b-1)\lambda\le1$. Thus the list has at least two entries, as no single multiplicity reaches $b$. Each entry is at least $\lambda-(r-1)\lambda/r=\lambda/r$. This proves log canonicity for $H$ by the criterion. The threshold of $I$ is at least that of $H$ by inclusion after extending the field, which preserves the threshold by base change of a log resolution. With no exclusion at all, weight parameter $1/b$ has zero excess everywhere. A common $b$th power forces equality by its divisor.

For $p>b$ work directly over the parameter field. Take $m=\lfloor (p-1)r/(br-1)\rfloor$ and multiplicities $m a_B$. Now the integer excesses are at most $m/r$, and the same proof applies. At each translated point over the ground field a surviving coefficient of $H^m$ stays nonzero for a constant specialization of the parameters by infinitude. This yields the stated bound for $I$ by the prime-level argument. $\square$
