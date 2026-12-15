# Hiding an entire finite list of algebraic values

Write $F_1\cdots F_n$ for the strong product. We develop the [partial-word argument](Delay.md) for mixed products and then combine it with [algebraic interpolation](Algebraic.md).

## Mixed delay lemma

For each position $\nu$, let $X_\nu$ be a disjoint union of terms $G^iH^j$ with $1\le |i-j|\le m$. Let $f_\nu$ be the corresponding sum of $x^i(63/x)^j$. Suppose all have derivative zero at the same $t\in(7,9)$, and put $T_\nu=f_\nu(t)$. Take integers $2\le R_\nu<T_\nu$ and $J_\nu=E_{R_\nu}\vee X_\nu$, with $I_\nu$ the independent side.

There is $c_t>0$ such that whenever

$$
n\max_\nu (T_\nu/R_\nu-1)\le c_t/m^2,
$$

the unique maximum code of $J_1\cdots J_n$ is $\prod_\nu I_\nu$. Also, without any length condition, the capacity of this product is $\prod_\nu T_\nu$.

**Proof.** In the two clique estimates of the delay lemma use the corresponding component probabilities $t^i(63/t)^j/T_\nu$ independently at position $\nu$. For a partial word with specified set $S$ the combined contribution is now $B(D)\prod_{\nu\in S}T_\nu^{-1}$ with the same total imbalance $D$ and function $B$ from that proof. The factor $B$ has a strict minimum at zero, so
$\gamma=\min(B(1),B(-1))-1>0$. In the correlated density take any $0<\beta\le\min(1/10,\gamma/(10+10\gamma))$. The same modulus bound holds and the factors still have expectation one. For $D\ne0$ the gain is at least $(1-3\beta)(1+\gamma)-1\ge\gamma/2$. For $D=0$ the gain is at least $\beta |S|/(500m^2 n)$ exactly as before. Thus

$$
\sum_w\left(1+c'_t\frac{|S(w)|}{m^2 n}\right)
\prod_{\nu\in S(w)}T_\nu^{-1}\le1,\qquad
c'_t=\min(\gamma/2,\beta/500).
$$

With $c_t=c'_t/4$ this gives a strict bound with factors $R_\nu^{-1}$ for any nonempty partial code without an all-wildcard word. The counting over all pure words in the join now uses $\prod_{\nu\in S}R_\nu$ completions. It proves uniqueness. For $t=7+1/a$ the constants in the delay proof itself work without change.

For the capacity assertion omit the correlation and use $B(D)\ge1$ to get the partial code bound at $T_\nu$. Summing over pure words gives

$$
\sum_w\prod_{\nu\in S(w)}(R_\nu/T_\nu)\le\prod_\nu R_\nu .
$$

Each summand is at least $\prod_\nu(R_\nu/T_\nu)$. This argument applies to every repetition of the list. Concatenating independent codes gives the opposite asymptotic bound. The same proof permits extra independent alphabets as factors, since fixing their letters partitions a code into disjoint classes, each allowing the full code on the other positions. $\square$

## Many rational answers and three edits

Use the family of [Theorem 1](Delay.md). Any product of at most $L$ members, with repetitions, has **exactly the same unique maximum code** $I^n$. This follows from the mixed lemma, including for the comparison graph with independent alphabet $I$. Universal padding preserves uniqueness also on mixed products, by replacing a universal letter in one occurrence in two different ways. The capacities of arbitrary products multiply by the lemma. They continue to multiply with universal padding since replacement by any fixed original letter preserves codes in every product.

Furthermore, for each higher-capacity member three explicitly specified edges suffice to reduce capacity to exactly $R$ without changing these initial maximum codes. Insert the [three edges](Capacities.md) in the bare $H$ summand of $X_h$. Its enclosing disjoint union loses at least $1/1000$, which exceeds $T_h-R$ for sufficiently large $s$. The join formula and universal padding give the claim. All intermediate graphs still contain $I$, and adding edges can only remove allowed codes. At the first strict drop one obtains a one-edge pair with identical unique initial codes and different capacities.

For any of the original graphs, arbitrary nonzero polynomials with nonnegative integer coefficients evaluate exactly on capacities. Indeed every product has the asserted value, and every finite independence number of a product is bounded by that value. Expand the powers of a disjoint union into products for the upper bound, and use the binomial code construction for the lower bound. For expressions of total degree at most $L$ even the maximum code at one use is fixed by the common independent alphabet and the expression alone.

## Prescribed algebraic differences at equal order

**Theorem.** Fix a positive integer $L$ and a finite nonempty list of real algebraic numbers $\xi_1,\ldots,\xi_s$. For every sufficiently large common integer $n$ there are connected diameter-two graphs $F_i$ of common order $n+O(1)$ with capacities **exactly** $n+\xi_i$. They have the same labeled independent set $I$ with $|I|=n-O(1)$ as the unique maximum code at one use. Every product of $j\le L$ of these graphs has $I^j$ as its unique maximum code. Every nonzero polynomial with nonnegative integral coefficients evaluates exactly on capacities, with no degree restriction.

The constants and starting threshold depend on the list and $L$.

**Proof.** Apply the common critical point construction of [Theorem 1](Algebraic.md) to the list. Before adding the final integral shifts write each corrected Laurent expression as

$$
c_i+f_i(x),\qquad
f_i(x)=\sum_{j\ge1} a_{ij}x^j+w_i\,63/x,
$$

with $c_i$ integral and $a_{ij},w_i$ nonnegative integers. All $f_i$ have zero derivative at the same $t$, and $T_i=f_i(t)=\xi_i-c_i$. In that construction the constant coefficient of the correction $U$ is strictly negative because $U(t)=0$ and all its other coefficients are positive. Increasing its common multiplier sends every $c_i$ to negative infinity while keeping all degrees fixed.

Fix a nonnegative integer $b$ with $b+\xi_i>0$ for all $i$. Set $R_i=-b-c_i$. Then $T_i-R_i=b+\xi_i$ is fixed. Choose the multiplier large enough so that $R_i\ge2$ and the mixed delay lemma applies through length $L$ to any choices from this list. For $X_i$ corresponding to $f_i$ put

$$
F_i=E_{n+c_i}\sqcup(E_{R_i}\vee X_i),
$$

taking $n$ sufficiently large to make all sizes positive. The independent side together with the isolated vertices has size $n-b$, so the same labels may be used for it in every graph. Each product splits into disjoint parts according to which coordinates use isolated vertices and their individual labels. The mixed lemma gives a unique maximum on every part for lengths through $L$. Their union is precisely the common code claimed.

The product and disjoint union argument above gives the polynomial assertion, in particular $\Theta(F_i)=n+c_i+T_i=n+\xi_i$. The orders differ from $n$ by fixed constants. Equalize them with universal vertices, adding at least one to each. This preserves the conclusions on codes, products and capacities. $\square$

Thus **any finite list of algebraic differences**, with no scaling, can be hidden from these finite observations. For example the same initial optimal words can be consistent with capacities $n$, $n+\sqrt2$ and $n+\sqrt[3]{2}$ simultaneously.

**Corollary (exact excess).** For every finite list of positive real algebraic numbers $\xi_i$ and every fixed $L$, the graphs can be chosen with

$$
\alpha(F_i)=n,\qquad \Theta(F_i)-\alpha(F_i)=\xi_i
$$

for every sufficiently large common integer $n$. Take $b=0$ in the proof. One may include excess zero by adding the graph on the same labels obtained from $E_n$ by universal padding. The mixed conclusions still hold by fixing the independent letters at its positions. Thus even the entire collection of unique maximum codes through any prescribed finite length is consistent with every member of the chosen list of excesses.

## Linear delay for a fixed absolute gap

For each fixed nonempty finite list of positive algebraic excesses there is a constant $C$ such that the exact excess corollary works **simultaneously for all $L\ge1$ and $n\ge C L$**, on any common order $N\ge n+C L$. Furthermore, for each excess $\xi_i$ at most $3\lceil 1000\xi_i\rceil$ explicit edge additions bring the capacity down to $n$ while preserving every stated initial maximum code. One of those steps decreases capacity by at least $\xi_i/(3\lceil 1000\xi_i\rceil)$.

**Proof.** In the critical point construction replace the target root $8$ by $29/4$ and take the neighborhood small enough that $7<t<15/2$. The sign proof is unchanged since the positive leading term in each degree at least two is unchanged, and the limiting linear coefficient is still negative.

Clear denominators once in the correction $U$, including the divisibility by $63$, and call the resulting polynomial $V$. Use the correction $qV$ with $q$ a positive integer. Put $a=-[X^0]V>0$. Then $R_i=aq+O(1)$, $T_i-R_i=\xi_i$, and all component multiplicities are $O(q)$ at fixed degrees. The number of bare $H$ copies tends to infinity linearly. Taking $q$ a sufficiently large fixed multiple of $L$ ensures nonnegativity of all required coefficients, enough bare copies for the edits, and

$$
L\max_i \xi_i/R_i\le c_t/m^2 .
$$

The isolated set has size $n-R_i$, positive for $n\ge C L$ after increasing $C$. The full order before universal padding is $n+|V(X_i)|=n+O(L)$, where $|V(X_i)|$ counts vertices of $X_i$. Increase $C$ once more to leave room for universal padding.

On each of $\lceil1000\xi_i\rceil$ distinct bare $H$ copies perform the three additions in the [clique cover argument](Capacities.md). Its product estimate replaces each edited price $63/t$ by $(63/t)(1-1/1890)^\lambda$ with $\lambda=\log(9/t)/\log(9/7)>1/2$. The reduction per copy exceeds $1/1000$, and the estimate applies simultaneously by expanding component patterns. Thus the edited union has capacity at most $R_i$. The join with $E_{R_i}$ has capacity exactly $R_i$, and restoring the isolated set and universal padding gives $n$. The initial pure words remain independent throughout, and added edges cannot create any additional codes. The one-step bound follows by summing the successive decreases. $\square$

For example, take excess $1$ and $n=\lfloor N/2\rfloor$. At every sufficiently large order there are graphs with capacities $n$ and $n+1$ having identical unique maximum codes through a positive constant times $N$. This gives a fixed absolute gap. The superpolynomial delay in the [rational family](Delay.md) uses a shrinking gap.
