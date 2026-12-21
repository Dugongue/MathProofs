# Evasiveness of all monotone graph properties determined by the degree sequence

**Theorem.** Let $n\ge2$ and let $\mathcal P$ be a nonconstant monotone graph property on $n$ vertices. Suppose its value on vertex-transitive graphs depends only on the degree. Then deciding it requires all $\binom n2$ adjacency queries in the worst case.

In particular this proves the evasiveness conjecture for every property of the degree sequence, whenever it is nonconstant and monotone under edge addition. There is no requirement of monotonicity under majorization or any other order on degree sequences. The values on graphs which are not vertex-transitive can be arbitrary subject to the original monotonicity and isomorphism invariance. For background on the role of transitive test graphs see [Engström](https://arxiv.org/abs/math/0512421).

## Orbit polynomials

Complement the answer if necessary so the property is increasing. On vertex-transitive graphs the accepted degrees form a final interval with first element $t$ between 1 and $n-1$. For odd $n$ this follows by adding cyclic difference pairs successively. For even $n$ the cyclic difference pairs and the antipodal matching give nested examples from each even degree to the next odd degree. For the step from $2j+1$ to $2j+2$, take $j$ cyclic difference pairs excluding the distance-one cycle. Add first the matching pairing $2i$ with $2i+1$, then the other matching of that cycle. Even the intermediate graph is transitive since rotations by two and reflection $v\mapsto 1-v$ act transitively. This argument for odd-to-even steps is needed only for $n\ge4$.

For a transitive permutation group on the vertices each orbit of unordered pairs gives a regular graph, say of degree $d_i$. Write
$$
                     F(x)=\prod_i (1-x^{d_i}).
$$
The signed sum of $(-1)^{\text{number of selected orbits}}$ over invariant graphs **failing** the property is the coefficient of $x^{t-1}$ in $F(x)/(1-x)$. By the [fixed-point test](CombHamilton.md), a nonzero coefficient proves evasiveness whenever the group has a normal prime-power subgroup with cyclic quotient.

For odd $n$ the cyclic translations give $F=(1-x^2)^{(n-1)/2}$. After division the coefficient is a nonzero alternating partial binomial sum, since $0\le\lfloor(t-1)/2\rfloor<(n-1)/2$. For even $n$ the same translations give $F=(1-x)(1-x^2)^{(n-2)/2}$, proving the result when $t$ is odd.

If $4\mid n$, use regular translations by $C_2\times C_{n/2}$. The Sylow 2-subgroup is normal with cyclic quotient. There are three nonzero involutions. Thus
$$
             F(x)/(1-x)=(1-x)^2(1-x^2)^{(n-4)/2}.
$$
Every odd coefficient through $n-3$ is nonzero. This treats all remaining even thresholds in this case.

## The twice-odd case

Let $n=2m$ with $m$ odd and $t$ even. Since $1\le t/2<m$, some full prime-power divisor $q=p^a$ of $m$ does not divide $t/2$. Write $m=qu$. Use $2u$ cyclically ordered blocks of size $q$. Act by independent cyclic translations inside the blocks and by a cyclic rotation of the blocks preserving their coordinates. The internal translation group is a normal $p$-group with cyclic quotient.

There are $(q-1)/2$ internal difference orbits of degree two. Antipodal block pairs form one orbit of degree $q$, since the translations at the ends are independent. The other block distances give $u-1$ orbits of degree $2q$. Put $r=(q-1)/2$. We obtain
$$
         F(x)/(1-x)=(1-x^2)^r(1+x+\cdots+x^{q-1})(1-x^{2q})^{u-1}.
$$
Extracting the odd part and writing $y=x^2$ gives
$$
                      x(1-y)^{r-1}(1-y^r)(1-y^q)^{u-1}.
$$
The first two factors in $y$ have product supported with no gaps on exponents $0,\ldots,2r-1=q-2$, because the two translates have disjoint supports. Multiplication by $(1-y^q)^{u-1}$ places disjoint copies on intervals of length $q-1$ spaced by $q$. Therefore the only missing exponents between zero and $m-1$ are those congruent to $q-1$ modulo $q$. The required exponent $t/2-1$ is not one of them. This proves the theorem.
