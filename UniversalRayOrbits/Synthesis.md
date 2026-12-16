# A single coherent system attaining every power threshold

Let $L/K$ be a fixed finite abelian extension of number fields. Write $x_T=\operatorname{Tr}_{L/T}x$ for $K\subseteq T\subseteq L$. For a nonempty collection $\mathcal F$ of distinct such fields put

$$
 W=\prod_{T\in\mathcal F}T,\quad G=\operatorname{Gal}(W/K),\quad
 X=\bigcup_{T\in\mathcal F}\widehat{\operatorname{Gal}(T/K)}\subseteq\widehat G.
$$

Use inflation, write characters additively and set $s=\min\{j\ge1:jX=\widehat G\}$. This exists since the subgroups generate by Galois duality. Define

$$
 y=\sum_{T\in\mathcal F}x_T,\qquad z=\prod_{T\in\mathcal F}x_T.
$$

Call an element of $W$ good if it and its normal-basis dual over $K$ are completely normal in $W/K$. Complete normality requires the orbit under each subgroup to be a basis over its fixed field. Ordinary traces of a good element and its dual down to any intermediate field are again a good dual pair.

## Theorem

There is one $x\in L$ of trace one, simultaneous for **every** collection $\mathcal F$, with the following properties.

1. Among positive integers $a$, $y^a$ is normal exactly for $a\ge s$, and then it is good. **Every negative power** of $y$ is good.
2. Every nonzero integral power of $z$ is good. Every product $\prod_{T\in\mathcal F}x_T^{a_T}$ with independently chosen positive exponents is good.
3. The last assertion allows arbitrary nonzero signed integer exponents provided each field occurring with a negative exponent is not contained in the compositum of the others. In particular every Laurent monomial with nonzero exponents works for an irredundant family.
4. The elements $x_T$ extend to the coherent system of [Trace coherence](Towers.md), Theorem 1, including its simultaneous power, dual and local congruence assertions. The finite list of primes and precisions there can be prescribed in advance.

Thus for any finite collection of the ramification problems in [Splitting conditions](Wild.md), including all intermediate budgets of chosen optimal lists, take $L$ to contain all their fields. The same coherent system works for every budget and every subcollection of the split fields. In a signed ray field $R$ containing $L$, one marked normal value of [Howe, Huffman, Kohlmeyer and Kruer](https://hexagonmath.org/2612.02201v1) suffices as input. Its trace to $L$ is normal by disjoint coset sums, so $x$ is a $K$-linear combination of its translates.

## Fourier tests

In embedding coordinates use the Fourier coefficients $\widehat v(\chi)=|G|^{-1}\sum_g v_g\chi(g)^{-1}$. Products of vectors become convolution. Ordinary normality is equivalent to every coefficient being nonzero by diagonalization of the embedding matrix. For a subgroup $H$ and character $\psi$ of $H$, the Fourier coefficient of the restricted vector is the sum of the coefficients over $\chi|_H=\psi$. The dual vector has coefficients $1/(|G|^2\widehat v(-\chi))$ by the trace pairing. Thus goodness is tested by the nonvanishing of all coefficients and of all sums and reciprocal sums over such extension sets. Trace to a quotient retains exactly the inflated characters, multiplying their coefficients by the kernel order. This proves the claim about descent by applying the tests to inverse image subgroups. The support of $y$ lies in $X$, so the support of $y^a$ lies in $aX$ for $a>0$. This proves the obstruction for $a<s$ independently of $x$.

## One finite place for infinitely many exponents

Take a sufficiently large rational prime $p$ split completely in a normal closure of $L$ containing also the roots of unity of order $[L:K]$. Such primes exist by Chebotarev. Use a chosen place over $p$, identifying the local embedding coordinates with copies of $\mathbf Q_p$. Let $N=[L:K]$. In the trace-one hyperplane require the vector of $x$ to agree modulo $p^3$ with

$$
 X_g=\frac{1+p^2\mathbf1_{g=1}}{N+p^2}.
$$

For $n_T=[T:K]$, multiplying the trace to $T$ by $n_T$ gives a vector of mean one, equal to $1+p^2 V_T$, with integral coefficients in the group basis of functions and

$$
 V_T\equiv (n_T\mathbf1_{g|_T=1}-1)/N\pmod p.
$$

Thus the Fourier coefficients of $V_T$ vanish outside the nontrivial characters of $T$ and equal $1/N$ modulo $p$ on that set. Everything here can be viewed on $G$ by inflation.

Divide $y$ by $\sum_T 1/n_T$. This gives $1+p^2 V$ where $V$ is the corresponding weighted average of the $V_T$ with weights proportional to $1/n_T$. The Fourier coefficients of $V$ on $X\setminus\{0\}$ reduce to fixed positive rational numbers, with zero coefficients elsewhere. Positivity in this argument always means positivity of the rational numbers **before** reduction.

Let $l=l(\chi)$ be the least number of summands from $X$ giving $\chi$, with $l(0)=0$. For $a\ge s$ or $a<0$, the coefficient of $(1+p^2V)^a$ at $\chi$ has the form

$$
 p^{2l}\binom{a}{l}(c_\chi+O(p)),
$$

where $c_\chi$ is a fixed positive rational, obtained by convolution at length $l$. Indeed shorter terms vanish. For $k>l$ the ratio $\binom{a}{k}/\binom{a}{l}$ has valuation at least $-v_p(k!/l!)$. This is at least $-(k-l)$ for $p>s+2$ since $l\le s$ and $v_p(k!)\le k/(p-1)$. Thus the later terms are negligible, uniformly in $a$, also for the convergent negative binomial series.

The valuations of $p^{2l}\binom{a}{l}$ strictly increase with $l\le s$, because each successive denominator is a unit. Therefore in any extension set the smallest length controls the sum, the largest length the reciprocal sum. At a tied length the common scalar factors out and the remaining leading coefficients sum to a positive rational, also for the reciprocals. Choose $p$ avoiding the finitely many prime divisors of all these numerators and denominators, over all the collections and extension sets. This proves assertion 1.

For $z$ use the product $\prod_T(1+p^2V_T)^a$, up to scaling. At length $l$ a minimal representation uses $l$ distinct fields, since two characters from the same field combine within that field. Consequently its coefficient at $\chi$ has the form

$$
 (p^2 a)^l(c'_\chi+O(p))
$$

with $c'_\chi$ a fixed positive rational, for **every** $a\ne0$. To justify the error bound, a term of total degree $k>l$ with powers $k_T$ must use at least $l$ active fields, since each active field contributes a single character after combination. Each nonempty binomial coefficient contains a numerator factor $a$. After division by $a^l$ the valuation loss is at most $\sum_T v_p(k_T!)\le v_p(k!)\le k-l$. The same length comparison proves goodness, excluding finitely many more primes in the initial choice of $p$.

## Independent signed exponents

Use a separate large completely split rational prime for each collection and allowed sign pattern. At this prime we arrange that the vector of each positive factor is the identity delta modulo $p$, and each negative factor has valuation one at the identity and zero elsewhere. Their signed product then has a uniquely dominant coordinate at the identity, since each nonidentity element of $G$ moves at least one factor's field. Dividing by that coordinate gives the identity delta modulo $p$. The same is true for its dual after inverse scaling by inversion of the trace pairing matrix. Restriction to each subgroup therefore gives an invertible embedding matrix on both sides.

Here is a simultaneous prescription in the trace-one hyperplane. Start on $G$ with the identity delta. For a negative factor $T$ let $J_T$ be the image on $T$ of the subgroup fixing every other field. By hypothesis $j=|J_T|>1$. On $\operatorname{Gal}(T/K)$ choose a vector having first entry $p$, all other entries units and coset sums on $J_T$ equal to the identity delta on the quotient. In the identity coset use $(1-p)/(j-1)$ at the other entries. In each remaining coset use $j-1$ copies of one and one copy of $1-j$. The difference from the identity delta has zero sum on every $J_T$-coset. Inflate this difference to $G$, dividing by $[W:T]$. Its trace to $T$ is the desired change, and its trace to every other field is zero, because the corresponding trace kernel maps onto a subgroup containing $J_T$. Add these changes for all negative factors, then lift the resulting vector to $L$ by inflation divided by $[L:W]$. All prescriptions persist on a relatively open neighborhood by the strict valuation conditions. This proves assertions 2 and 3, with the all-positive case requiring no changes.

## Completing the system

At another large completely split prime require the identity coordinate of $x$ to be a unit and all other coordinates to have pairwise distinct integral valuations strictly between $M$ and $2M$, with $M>N$. This is compatible with trace one by adjusting the identity entry. Summing over cosets gives the same property on every subfield. After factoring out the unit identity entry in the convolution algebra, inversion of $1+u$ gives $1-u$ modulo $p^{2M}$. The dual vector therefore retains those valuations up to reversal of indices. Every nonzero integer power of either vector has a unique dominant coordinate. Translating that coordinate to the identity proves goodness by the preceding determinant argument. Goodness is preserved by translation since the group is abelian and trace is invariant.

At each prime prescribed in [Trace coherence](Towers.md), Theorem 1, take the identity delta to the required precision on the maximal subfield split there. This local prescription lifts to the trace-one hyperplane in $L$ by division by the relative degree and inclusion. It descends to every split subfield by coset summation and is preserved by duality. Use fresh primes avoiding these places in all earlier steps. Weak approximation on the affine trace-one hyperplane meets all the finitely many open conditions. The extension assertion of that theorem now applies to this exact starting vector. $\square$
