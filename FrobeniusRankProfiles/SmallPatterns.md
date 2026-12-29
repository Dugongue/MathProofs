# Analytic-rank patterns in multiplication tables of dimension twice the label count

Let $L/\mathbb Q$ be finite Galois with group $G$, and $X$ a finite $G$-set of size $n\ge2$. Let $a_g=|X^g|$. There is a unital algebra of dimension $2n$ over $\mathbb Q$, not required to be associative, with a unital integral lattice whose multiplication tensor $T$ satisfies
$$
 \operatorname{GR}(T)=2n-1,\qquad
 |Z_T(\mathbb F_q)|=a_g q^{2n+1}+O_T(q^{2n}),
 \qquad |Z_T(\mathbb F_q)|\ge q^{2n}
$$
for $q=p^f$, $g=g_p^f$, all sufficiently large $p$ and all $f\ge1$. Here $g_p$ represents Frobenius and $Z_T$ is the zero variety of multiplication on pairs. In fact its point count is a polynomial in $q$ determined by the cycle lengths of $g$ on $X$. With analytic rank $4n-\log_q|Z_T(\mathbb F_q)|$, the limiting gap from geometric rank is therefore one if $a_g=0$ and zero otherwise.

The [complete graph construction](PrimeGaps.md) has format $n^2\times2n\times2n$. This construction has format $2n\times2n\times2n$, with the same gap and the same coefficient in dimension $2n+1$. The label action is arbitrary. In particular all the monotone gap functions in that note are realizable by multiplication in unital algebras, taking products over their levels. For each nontrivial level the label set in that construction has at least two elements, since a globally fixed label would make the gap identically zero. An identically zero function by itself is realized by the one-dimensional algebra.

The starting bilinear equations are the split form of the finite étale construction in [Tomar, Sections 4–5](https://aixiv.online/pdf/2612.07478), also obtained as the complete graph case of [graph-gated étale tensors](../GraphGatedEtaleTensorsAndTheOscillationAmplitudeBarrier/Proof.md). The change is to use one coefficient for each row, together with a single generic rational linear map whose diagonal vanishes in splitting coordinates.

## 1. A linear map and the algebra

Let $E$ be the finite étale algebra of the $G$-set $X$, with one fixed field per orbit. Choose a linear endomorphism $A$ of its underlying rational vector space with zero diagonal in the split coordinates and with the following property. For any row and column subsets $J,S$,
$$
 \rho(J,S)=\operatorname{rank}(A_{J,S})=\min(|J|,|S|)
$$
except that $\rho(\{i\},\{i\})=0$.

Indeed the zero-diagonal linear space descends to $\mathbb Q$ because Galois permutes the labels simultaneously on rows and columns. Every square minor of size at least two is generically nonzero. Its allowed entries contain a perfect matching since a single row sees all but at most one column, and two or more rows together see every column. Different matchings yield distinct monomials. Also every off-diagonal entry can be made nonzero. These conditions give the displayed rank rule, and are open conditions on the split linear space. Impose also nonzero row sums. A common rational point exists by Zariski density. Divide each row by its row sum, an operation over $\mathbb Q$ given by multiplication by the inverse of $A(1)$ on the output. We now have $A(1)=1$ with the same rank rule.

On $E\oplus E$ define
$$
 (\lambda,\gamma)\cdot(v,u)=(\lambda v,\lambda u+\gamma A(v)).
 \tag{1}
$$
This has two-sided unit $(1,0)$ and square-zero ideal $0\oplus E$, with quotient $E$. To obtain an integral lattice, take a basis starting with the unit and multiply all other basis vectors by a common denominator of the structure constants. In this basis products are integral. After excluding finitely many primes all basis changes are invertible, splitting coordinates still realize (1) and every indicated nonzero minor remains nonzero. The action on those coordinates is now by Frobenius as in [Cyclic ranks](CyclicRanks.md).


## 2. The top dimension

Over a splitting field consider a zero pair and write $S$ for the support of $v$, $T_0$ for the zero set of $\lambda$, and $J$ for the zero set of $A(v)$ inside $T_0$. Thus $S\subseteq T_0$ and $J\subseteq T_0$. For this pattern:

* The dimension of the $v$ choices, if nonempty, is $|S|-\rho(J,S)$ by the row equations and the remaining open conditions.
* There are $n-|T_0|$ free nonzero coordinates of $\lambda$. On $T_0\setminus J$ we require $\gamma_i=0$, leaving $n-|T_0|+|J|$ free coordinates of $\gamma$.
* Off $T_0$ the second equation determines $u_i$ uniquely, and on $T_0$ it is free.

The sum is
$$
 2n+|S|-|T_0|+|J|-\rho(J,S).
$$
With the full rank rule this is $2n+\max(|S|,|J|)-|T_0|\le2n$. With the exceptional rank rule it is $2n+2-|T_0|$, so the **only** pieces above dimension $2n$ have $S=J=T_0=\{i\}$. Each is nonempty of dimension $2n+1$, with two nonvanishing conditions on vertex arrays, namely $v_i\ne0$ and all $\lambda_j\ne0$ for $j\ne i$. This proves the geometric rank.

Over $\mathbb F_q$ any realized pattern is a union of cycles in each index set. Each exceptional top piece therefore requires a fixed vertex, and for each such vertex its count is
$$
 (q-1)\prod_{O\ne\{i\}}(q^{|O|}-1)\cdot q^{n+1}
  = q^{2n+1}+O_n(q^{2n}).
$$
The free $v$ choices of each remaining piece lie in a descended linear space of the indicated dimension, so the same dimension calculation bounds each count by $q^{2n}$. Taking $v=u=0$ gives the lower bound $q^{2n}$ in the theorem.

## 3. Exact polynomial by cycle lengths

In this section all indexing subsets are unions of cycles of $g$. Write $c(U)$ for the number of cycles in $U$, and
$$
 P(U)=\prod_{O\subseteq U}(q^{|O|}-1)
$$
with the product over cycles. Define
$$
 H(S,J)=\sum_{S'\subseteq S}(-1)^{c(S)-c(S')}
               q^{|S'|-\rho(J,S')}.
$$
This counts vectors $v$ of exact support $S$ satisfying $A(v)_J=0$. Indeed imposing support contained in $S'$ gives the displayed linear kernel over the residue field by descent, and inclusion-exclusion uses whole cycles.

Then the exact answer is
$$
 |Z_T(\mathbb F_q)|=
 q^n \sum_{T_0\subseteq X} P(X\setminus T_0)
        \sum_{S\subseteq T_0}\sum_{J\subseteq T_0} P(J)\, H(S,J).
$$
To see this, fix $\lambda,v$ of the indicated patterns. The free $u$ on $T_0$ and free $\gamma$ outside $T_0$ supply $q^n$. On each cycle in $T_0$ the remaining $\gamma$ must vanish unless $A(v)$ vanishes there. Its number of choices on the cycle is therefore
$$
 1+(q^{|O|}-1)\mathbf 1_{\{A(v)_O=0\}} .
$$
Expanding gives the sum over $J$, now a subset of the vanishing locus and no longer required to equal it. This proves the formula. All terms use only cycle lengths and the common rank rule, so no coefficient of $A$ beyond that rule enters the answer.


## 4. Product formula and the inverse problem

The indexing sum simplifies completely. For given $T_0,J$ the sum of $H(S,J)$ over $S\subseteq T_0$ simply counts all vectors supported in $T_0$ and killed in rows $J$, hence is $q^{|T_0|-\rho(J,T_0)}$. Temporarily using $\rho(J,T_0)=|J|$ throughout gives a product. For each orbit $O$ of length $e$ its three possible positions, outside $T_0$, in $T_0\setminus J$, or inside $J$, contribute respectively $q^e-1$, $q^e$ and $q^e-1$. For $J=T_0$ a singleton the kernel count must instead be increased by $q-1$. Thus the exact normalized answer is
$$
 q^{-2n}|Z_T(\mathbb F_q)|=
 \prod_{O}(3-2q^{-|O|})+
 a_g(q-1)\prod_O(1-q^{-|O|}).
 \tag{2}
$$
The exceptional correction is the sum of $a_g$ identical terms.

Consequently even after the format reduction, one exact analytic rank over a known sufficiently large field determines the entire cycle type on the label set. As in [the inverse problem for the larger tensor](PrimeGaps.md), at fixed $n$ it suffices to distinguish the finitely many formal Laurent polynomials in $w=q^{-1}$ given by (2). The coefficient of $w^{-1}$ is $a_g$, and the constant term is $3^c-a_g(a_g+1)$ for $c$ the number of cycles. Thus we know $c$ and the number of singleton cycles.

Suppose two different types agree up to lengths strictly below $j$ and first differ in the multiplicity of length $j\ge2$. If $a_g>0$, their coefficients of $w^{j-1}$ differ by $-a_g$ times this multiplicity difference, since the first product is still identical through that degree. If $a_g=0$, the coefficients of $w^j$ differ by $-2\cdot 3^{c-1}$ times the multiplicity difference. This proves injectivity. It gives the same recovery of the full sequence of ordinary étale trace tensor ranks as the larger construction, now from a cubic format with side length linear in $n$.

