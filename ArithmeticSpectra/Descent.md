# What local solutions forget, over the integers and beyond

## 1. Exactly which arrows are lost?

Take the family of [Periodic, §1](Periodic/Periodic.md) over the integers. Its projection to $(t,z)$ uses $c=6F(t,z)$, $d=2y+c$, three units $x,y,x+d$ and the equation $A(x-c)+Bd=1$. In particular even the locations of the projected local witnesses give no restriction on $z$.

Here is an explicit two-open cover **before specializing** either $t$ or $z$. Use

| Open | $x$ | $y$ | $A$ | $B$ |
|---|---:|---:|---|---:|
| $D(1-c)$ | $1$ | $-1$ | $(1-c)^{-1}$ | $0$ |
| $D(1+c)$ | $-1$ | $1$ | $-(1+c)^{-1}$ | $0$ |

The opens cover because any common residual zero would have characteristic two, where $c$ vanishes. Both rows satisfy the equations. There is also a useful test at *every semilocal ring*. Choose $x,y$ matching a valid row at each of the finitely many maximal ideals, by the Chinese remainder theorem. Then $x,y,x+d,x-c$ are units. Take $A=(x-c)^{-1}$ and $B=0$. This proves surjectivity on points over such rings with no restriction on the ring maps. No compatibility of the chosen lifts is asserted.

Over $\mathbb Z$ the projection has image precisely $F=0$. Over a fixed integral base point $(t,z)$, existence of **some** pair of sections agreeing on the overlap of this cover is therefore equivalent to that equation, by gluing. The two exhibited sections usually disagree. Failure of a particular choice to glue would prove nothing about other choices.

There is an equivalent statement using completions. For any affine scheme $Y$ of finite type over $\mathbb Z$, the set of tuples

$$
 (P,(P_p)_p)\in Y(\mathbb Q)\times\prod_p Y(\mathbb Z_p)
 \quad\text{with}\quad P|_{\mathbb Q_p}=P_p|_{\mathbb Q_p}\quad\text{for every }p
$$

is naturally $Y(\mathbb Z)$. Embed in an affine space and use $\mathbb Q\cap\bigcap_p\mathbb Z_p=\mathbb Z$, interpreted via the diagonal rational point. The equations still hold by injectivity. In particular the natural local-ring bijections with the zero model in Periodic cannot, for an insoluble parameter, be replaced by **any** family of bijections respecting both types of arrows into $\mathbb Q_p$. The field inclusions are already local maps. The missing arrows are the passages from valuation rings to their fraction fields. This identifies a precise compatibility condition that recovers the decision problem.

## 2. The height of the first global witness

Take the one-parameter polynomial for a computably enumerable complete set. One can use a fixed bilinear system from [Theorem 3.14 of the bilinear extension preprint](https://hexagonmath.org/pdf/2612.00484v2), taking the sum of squares of the integer equation errors, or use a universal Diophantine polynomial directly. For a soluble parameter let $h(t)$ be the minimum maximum absolute coordinate of an integral witness in the affine presentation, including any inverse coordinates. Then:

* No total computable function of $t$ bounds $h(t)$ on the soluble parameters. Otherwise finite search would decide membership.
* The function $H(N)=\max(\{0\}\cup\{h(t):0\le t\le N,\ t\text{ soluble}\})$ has exactly the Turing degree of the halting problem. Its value at $N$ allows a decision for every $t\le N$. A halting oracle first identifies the soluble inputs, then finite searches in expanding boxes compute each minimum.
* The same conclusions hold for the integral tensor transformations in [Periodic, §4](Periodic/Periodic.md) measured in their own matrix entries, using ordinary integral invertibility of the third matrix. The argument needs no quantitative comparison between the two presentations.

There is a concrete role for the product formula here. For a proposed integral vector of height at most $B$, each defining polynomial $P_t$ of degree $k$ has absolute value at most $\|P_t\|_1(1+B)^k$, with the coefficient norm taken after specialization. Vanishing modulo a product of distinct primes exceeding this bound forces actual vanishing. The vector must be the **same** at every prime. This gives finite tests for each box. Even allowing the complete common zeta data as a fixed explicit formula cannot supply a computable cutoff in the unbounded problem.

## 3. A uniform construction over domains with finite unit rank

The sign argument over $\mathbb Z$ fails in the presence of large units. The following construction replaces it by a finite collection of tests. Its size is extremely large.

**Theorem.** Fix a nonnegative integer $r$. Every finite polynomial system $F_j(t,z)=0$ with integral coefficients admits a smooth affine scheme over the parameter and witness space, with geometrically integral rational fibres, having these properties.

1. Over every characteristic-zero integral domain $R$ with unit group of rank at most $r$, the image on $(t,z)$ is exactly the solution set. It has a specified lift on that set.
2. Over local rings with local homomorphisms and over finite rings with all homomorphisms, its point functor over $(t,z)$ is naturally isomorphic to the one for the identically zero system with the same number of equations. The schemes are piecewise isomorphic over the base. Every semilocal point of the base lifts.
3. For each fixed number field $K$ one may use coefficients in its ring of integers $\mathcal O_K$ instead, working over that base, with $r=[K : \mathbb Q]-1$. The local and piecewise assertions are relative to the chosen base. Arbitrary fixed coefficients in a characteristic-zero domain also work by base change.

The rank of a multiplicative group is the dimension after tensoring it as an abelian group with $\mathbb Q$. Use the first $r+1$ rational primes as possible multipliers $a$. At least one is a nonunit in $R$, since those primes are multiplicatively independent in the fraction field. For rings of integers just use $a=2$, by the norm. Put

$$
 L=3^{30^{15}(5r+2)},\qquad M=64L.
$$

For each equation, multiplier and $0\le i\le M$ take a separate copy of the construction with

$$
 c_i=6a^i F_j(t,z).
$$

Use independent coordinates in the copies, sharing exactly the original base. Properties concerning geometry and local points follow by products over the base. In particular each geometric fibre is a product of rational open sets with affine-line bundles as in Periodic. Zeros lift by the first row of §1 in every copy.

**Proof of the converse.** Work in the fraction field and choose a nonunit multiplier. Suppose a point lies over $F_j\ne0$. Writing $w_i=x_i+2y_i+c_i$, all three of $w_i,x_i,y_i$ are units. For each $1\le i\le M$ we have the six-term relation

$$
 a^i(w_0-x_0-2y_0)-(w_i-x_i-2y_i)=0.
$$

The sums of the left and right triples are separately nonzero. Partition the signed terms into minimal vanishing subsums by repeatedly removing such a subsum. At least one subsum meets both triples. Select its support and normalize by a term in the second triple, chosen by a fixed rule on the support.

The result has the form $\sum_{\nu=1}^n b_\nu U_\nu=1$ with $1\le n\le5$ and no nonempty vanishing subsum on the left. The coefficients depend only on the support and absorb the signs and factors of two. For this support the variable tuple belongs to the group generated by $(R^\times)^n$ and the **one** vector with entry $a$ at each position from the first triple and $1$ elsewhere. Its rank is at most $nr+1$. By [Evertse, Schlickewei and Schmidt, Theorem 1.1](https://arxiv.org/pdf/math/0409604#page=2) in the algebraic closure of the fraction field there are at most

$$
 \exp\big((6n)^{3n}(nr+2)\big)\le L
$$

such tuples. For $n=1$ use the direct bound one. Each tuple for that support determines $i$, since a first-triple coordinate is $a^i$ times a unit and no positive power of $a$ is a unit. There are at most $(2^3-1)^2=49$ mixed supports. This gives $M\le49L$, a contradiction. The proof imposes equations separately and never uses a sum of squares over a non-real field. The rank bound for rings of integers is Dirichlet's unit theorem. $\square$

## 4. Consequences for number fields

Fix $K$. By [Koymans and Pagano, Theorem 1.2](https://arxiv.org/pdf/2412.01768#page=2), the integers are Diophantine in $\mathcal O_K$. Apply this input to each integer variable of a universal Diophantine system, with auxiliary variables over $\mathcal O_K$. Keep the parameter $t$ an ordinary nonnegative integer. The construction in §3 gives a fixed smooth family over $\mathcal O_K$ for which section existence on these inputs is computably enumerable complete and all the finite-ring data above are constant. Here the Diophantine definition and hence the system may depend on $K$. The local construction itself is independent of that theorem. No uniform definition across all fields is required.

If there are $b$ copies and $m$ free base coordinates besides $t$, the count over any extension of any residue field of size $Q$ and characteristic $p$ is

$$
 Q^m [Q(Q-1)(Q-\epsilon_p)]^b,\qquad
 \epsilon_2=1,\quad\epsilon_p=2\quad(p\ne2).
$$

Thus the common zeta function is a product of integral powers of shifted Dedekind zeta functions with explicit corrections at the primes over two. Indeed expand the odd-characteristic polynomial as $\sum a_j Q^j$ and take $\prod_j\zeta_K(s-j)^{a_j}$. At each dyadic place of norm $q$ multiply by $\prod_j(1-q^{j-s})^{a_j-a'_j}$ for the even-characteristic coefficients $a'_j$. This uses the local exponential identity in Periodic. Assuming the [announced extended Riemann hypothesis for Dedekind zeta functions](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf), all nonreal zeros or poles contributed by the nontrivial Dedekind zeros lie on the shifted lines $\Re s=j+1/2$, subject to cancellation. The finite corrections have separate divisors on integer lines. This conditional localization supplies no parameter information. The separation theorem needs no zero-location hypothesis.

The fixed-presentation tensor transfer in Periodic also works over $\mathcal O_K$, using integral matrices over that ring and invertibility over that ring. It adds the stated smooth auxiliary factors. This is about a prescribed system of compatible linear maps. Ordinary tensor rank over a field is a different decision problem.
