# One off-diagonal heat observation can expose a count

For the polynomial on a signed system of binary equations described below, the constant term is computable with GI queries. Yet unique approximation of arbitrary site overlaps of its finite heat operator is equivalent to $\mathrm{PP}=\mathrm{UP}$. Here arbitrary sites and nonnegative rational times are inputs.

## Recovering a pair of coefficients

Use [the finite translation construction](Measurements.md) with $C=2BI+(P(S)+P(S)^\top)/2$ on the grid of side $2D+1$. Site overlaps with one time zero include entries of $e^{-tC}$. For nonzero displacement $u$ in the exponent box the derivative at zero gives $-(c_u+c_{-u})/2$ with no aliasing. Indeed the second derivative in operator norm for nonnegative time is at most $9B^2$ by positivity. Take $0<t<1/(100B^2)$ and error below $t/20$. Divide the off-diagonal entry by $-t/2$ and round. This uses polynomial precision. The transfer theorem supplies the counting upper bound.

## A cubic sign system

Over $\mathbb F_2$ take two copies of the coordinate algebra of odd dimension $d$. Use unknown matrices $U,V,W,T,R,S$ with equations
$$
U(e_i)V(e_j)=W(e_i e_j),\qquad UT=VR=WS=I.
$$
Products in the first equations are coordinatewise. Attach a separate multiplier bit to each scalar equation. Expand the sum of the products of equations and multipliers over $\mathbb F_2$. For each surviving monomial make a factor whose sign is minus one exactly when all its bits are one. Give each incidence between a bit and a monomial a separate coordinate. Sum over global bit values and independent local values at all incidences, weighting by the product of local signs. Each exponent is local bit minus global bit. This defines a Laurent circuit by a two-term sum per bit and a constant-size table per monomial. Degree and log mass are polynomial by the number of incidences and bits. Zero exponents give the Walsh count in [Transport](Transport.md).

Reduce from counting independent sets of a bipartite graph. This suffices for general graphs. Replace each edge by $k$ internally disjoint paths of length two, deleting all original edges. If the chosen old points form $A$, each old edge disjoint from $A$ has $2^k$ choices on its new points. Interpolate the resulting polynomial in $2^k$ at zero to count vertex covers.

Index the two vertex classes by disjoint sets $I,J$ of matrix indices. Use odd $d$ large enough for them and at least four spare indices. The free matrix bits will be $U_{a1}$ for $a\in I$ and $T_{1b}$ for $b\in J$. The free multipliers are those for entries $(a,b)$ of $UT$ corresponding to graph edges, plus one off-diagonal multiplier $(c,e)$ of $VR$. All other bits should be fixed to zero.

Specify a displacement with coordinates zero except for the following positive ones. A positive incidence forces the global bit zero and the local copy one. For each inverse equation block $XY=I$, write its cubic monomials as $\lambda_{ab}X_{ai}Y_{ib}$. Use spare indices $a_0,b_0$ outside $I,J$ with $c\ne a_0,e\ne b_0$.

* For each fixed $X_{ai}$ use the incidence of that matrix bit in the monomial with $b=b_0$. For each fixed $Y_{ib}$ use its incidence at $a=a_0$.
* For each fixed multiplier of an inverse equation use its incidence in the monomial with $i=2$. Both matrix bits there are fixed globally.
* For each multiplier of a coordinatewise equation use its incidence in the cubic term with the two $U,V$ entries. Its $V$ copy stays zero.

Every fixed bit thus has a prescribed incidence, and every other local copy follows its global bit. A fixed inverse multiplier contributes only a known constant sign because its only locally nonzero occurrence has fixed matrix inputs. The free edge multipliers have no altered incidences in their equations. Their sums impose $U_{a1}T_{1b}=0$ because $I,J$ are disjoint. The spare multiplier contributes two at this displacement. The coefficient is therefore a known sign times $2^{|E|+1}$ times the independent-set count.

At the opposite displacement all fixed global bits become one. No altered matrix incidence belongs to the spare equation. Its left side is the sum of $d$ ones, with right side zero, so summing its free multiplier cancels the entire coefficient. The heat observation recovers the desired count. This example uses only the coordinate algebras, even though the constant-term comparison permits all split square-zero extensions.

## The leading coefficient requires no extra certificate

Consider the same construction for any two unital algebras over $\mathbb F_2$, using basis-pair equations, the three inverse blocks and a multiplier per scalar equation. Keep one factor per surviving squarefree monomial in the binary expansion. For the [balanced radix collapse](Measurements.md) of this particular Laurent family, all nine logarithmic, root and prediction measurements are equivalent. This holds for **any equivalent circuit representation**. It suffices to find the leading coefficient of $z^W(1+t h)$ deterministically. At $t=0$ it is one.

Each incidence exponent is $-1,0$ or $1$. A singleton monomial can only be a multiplier from a diagonal inverse equation. Its bit occurs also at a nonsingleton factor. Such factors exist because the dimension is positive. Order the coordinates from the least significant radix digit upward. For $a$ write $s_a=c_a+c_{-a}$.

Consider the all-ones vector. In the positive term it forces all used global bits zero and all local copies one. In the opposite term the values are reversed. Unused bits contribute a common power of two. Thus if the number of monomials is even, $s_a$ is nonzero and gives the highest frequency. Otherwise it vanishes.

In the odd case every vector retaining digit one at **all nonsingleton incidences** also has $s_a=0$. Indeed at those incidences the used global bits are fixed, including every singleton's global bit. Complementing all bits pairs the two expansions. Each nonsingleton factor changes sign since all its local bits go from one to zero, and every singleton changes sign regardless of its local bit. The odd number of factors gives cancellation.

Now change just one all-ones digit to zero at a nonsingleton incidence. The corresponding $s_a$ is positive. With global bit zero the local bit changes to zero, switching the sign of just that factor in the positive expansion. In the complemented expansion that factor still has at least one local zero and has positive sign. If the global bit occurs only once there is a second possibility with global bit one and local bit one. That contribution cancels its complement just as at the all-ones vector. This proves positivity in either case.

Consequently the highest surviving frequency is attained by changing the least significant nonsingleton incidence to zero, keeping all others one. Any higher frequency would have to keep all nonsingleton incidences at one. It suffices to inspect the all-ones vector and its $m$ single-zero modifications, in frequency order. The highest surviving frequency is positive since there are at least two incidences in a nonsingleton factor.

These tests are polynomial time even with no port labels. In the circuit for $P(z)+P(z^{-1})$ set all variables equal to $Z$ to get the coefficient at exponent $m$. For a candidate position $i$ set that variable to $Z$ and all others to $Z^2$. The coefficient at $2m-2$ isolates exactly the requested single-zero vector, one below the maximum $2m-1$. To avoid huge intermediate degrees, use cyclic polynomial arithmetic modulo $Z^{4m+1}-1$ and a power of two greater than $4B$, centering the final coefficients. No final exponent aliases. Multiplying the first nonzero test value by $t$ yields the required leading coefficient.
