# Finite powers in a separation argument for lifted terms

We give a finite observation theorem for the algebraic separation step in the anonymous project *gln*. The input is a list of identities at powers of a twisting function. Under independent term functions, one separating place and finite fibres of the lift of terms, we give a bound on how many powers suffice. A single recovered multiset works simultaneously at every place with a uniform bound on repetitions of the unwanted terms. No density hypothesis on those places is needed.

The source interfaces are [Power sums and Vandermonde](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/EisensteinSums/PowerSumsVandermonde.lean), [linear independence and lifts](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/RecurrencesAndSeparation/LinearIndependence.lean) and [separation at degree-one places](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/RecurrencesAndSeparation/Separation.lean). Sections 1–3 below state all hypotheses independently. Section 4 explains their relation to that argument. We assume the required term and lift identities, without claiming any new existence or automorphy result for them.

## 1. Data and the separating place

Use finite multisets, with $+$ denoting addition of multiplicities. Let $X$ be a set of upper labels carrying independent functions $\phi_x:P\to\mathbb C$. Denote their multiset sum by $\Phi$. Use $r$ permutations $T_i$ and functions $\xi_i:P\to\mathbb C$ for $0\le i<r$ with
$$
 T_0=\mathrm{id},\qquad \xi_0=1,\qquad \phi_{T_i x}=\xi_i\phi_x .
$$
Let $L$ be a set of lower labels. Each $y\in L$ has a nonempty finite multiset of lifts $\Delta(y)$ on $X$, extended additively to multisets. For every $x\in X$ assume only finitely many $y$ have $x\in\Delta(y)$.

Use a set $J$ of nonnegative exponents with $0,\ldots,r-1\in J$. At these exponents suppose finite multisets $Y_j$ on $L$ obey
$$
 \Phi(\Delta(Y_j))=\sum_{i=0}^{r-1}\xi_i^j\psi_i\qquad(j\in J)
 \tag{1}
$$
for fixed functions $\psi_i:P\to\mathbb C$.

At one place take coordinates $p_h\in P$ for $h=1,2,\ldots$. Suppose
$$
 \phi_x(p_h)=\sum_{a\in L_x}a^h,\qquad
 \xi_i(p_h)=\eta_i^h,\qquad
 \psi_i(p_h)=\sum_{a\in A_i}a^h
 \tag{2}
$$
for finite multisets $L_x,A_i$ in $\mathbb C^\times$, all $L_x$ nonempty, and $\eta_i\in\mathbb C^\times$ with no quotient of distinct indexed terms a root of unity. Write
$$
 s=\sum_i |A_i|\ge1,\qquad b=|A_0|,\qquad
 w(x)=|L_x|,\quad w(y)=\sum_{x\in\Delta(y)}w(x).
$$
Extend weights by addition.

Equality of all positive moments determines a finite multiset of nonzero complex numbers. Indeed use the successive powers beginning with one up to the size of the union of the supports. The coefficient matrix is Vandermonde times an invertible diagonal. Applying this to (1) at (2) shows $w(Y_j)=s$, hence
$$
 |\Delta(Y_j)|\le s .
$$
Moreover the powers of the permutations are separated. If $T_i^n x=T_l^n x$ for $n>0$, then $\eta_i^{hn}=\eta_l^{hn}$ for an $h$ with $\phi_x(p_h)\ne0$. Such an $h$ exists by nonemptiness and moment uniqueness. Therefore $i=l$.

Assume
$$
 |J|\ge N(r,s):=r+\binom r2 (r\cdot r!\cdot s)^2(2s+1)^{(r-1)^2}.
 \tag{3}
$$
One may replace this by $s+2$ when $r=2$. By [Finite separation of powers](SeparatedPowers.md) with [the improved bound](TwoTwists.md#4-a-smaller-exponent-with-more-twists), we have unique fixed finite multisets $U_i$ on $X$ such that
$$
 \Delta(Y_j)=\sum_i T_i^j U_i\qquad(j\in J).
 \tag{4}
$$

At each $p_h$ the first $r$ exponents give ordinary Vandermonde independence since the $\eta_i^h$ are distinct. Thus $\Phi(U_i)(p_h)=\psi_i(p_h)$. By moment uniqueness the combined multiset of $L_x$ for $x\in U_i$ is exactly $A_i$, so $w(U_i)=|A_i|$. In particular $\sum_i |U_i|\le s$.

## 2. Returning to the lower labels

Define
$$
 \mathcal H=\{y\in L : \Delta(y)\text{ meets }U_0,\quad w(y)\le s\},
 \qquad H=|\mathcal H|.
$$
Here meeting means meeting on supports. The set is finite by the hypothesis on fibres. Use any set $\mathcal V$ of places, finite or infinite. At each $v\in\mathcal V$ let $E_v$ assign to $y\in L$ a multiset of complex numbers of cardinality $w(y)$, extended by addition. Suppose
$$
 E_v(Y_j)=C_v+O_{v,j},\qquad |C_v|=b,\qquad
 \#\{j\in J:a\in O_{v,j}\}\le h_0
 \tag{5}
$$
for every $v$ and every complex number $a$, with the same nonnegative integer $h_0$.

**Finite separation theorem.** In addition to (3) suppose
$$
 |J|>s^2 H+h_0(s+1)^H.
 \tag{6}
$$
Then there is a single finite multiset $B$ on $L$ with
$$
 \Delta(B)=U_0,\qquad E_v(B)=C_v\quad\text{for all }v\in\mathcal V .
 \tag{7}
$$
Moreover $B\le Y_j$ at more than $h_0$ distinct exponents.

Indeed the union $F$ of the supports of the $\Delta(y)$ for $y\in\mathcal H$ has size at most $sH$. It contains the support of $U_0$ by (4) and $w(Y_j)=s$. For $i\ne0$ and $x\in U_i$, the points $T_i^j x$ are pairwise distinct as $j$ varies, by separation from $T_0$. Therefore at most $s^2H$ exponents in $J$ can have any of these moving points in $F$.

At every remaining exponent, restrict $Y_j$ to $\mathcal H$ and call the result $B_j$. All lifts of $B_j$ are in $F$, so are contained in $U_0$ with multiplicities. Every occurrence of $U_0$ comes from $\mathcal H$, giving $\Delta(B_j)=U_0$ exactly. At most $(s+1)^H$ different $B_j$ are possible. Thus some $B$ recurs more than $h_0$ times. If $E_v(B)$ has greater multiplicity at any value than $C_v$, that value must occur in every $O_{v,j}$ at these exponents. This contradicts (5). Since $|E_v(B)|=w(U_0)=b$, (7) follows.

## 3. The same finite bound for multiple twists

Suppose several choices of twisting data use the same $\phi,\Delta,\psi_0$ and the same place and weights, satisfying (1)–(3). Then **$U_0$ is identical for all choices**.

In fact for any one choice put $D=\prod_{i<l}(\xi_i-\xi_l)$. Multiplication by $D$ preserves the span of the $\phi_x$ and is injective on it, by the separated-shift argument of Section 2 of [Finite separation](SeparatedPowers.md) at times $0,\ldots,r-1$. Also
$$
 D\big(\Phi(U_0)-\psi_0\big)=0
$$
by applying the adjugate of the ordinary power matrix to (1) and (4). For two choices the product of the two determinants annihilates the difference between the two candidate sums. As that product is injective on the span, their multisets agree by independence.

Consequently, for fixed $r,s,h_0$, the threshold (6) can be set using one successful set of observations satisfying just (3), before the other choices are made. If the number of lower labels lifting to any specified upper label is at most $D_0$, one can directly use $H\le sD_0$. Finiteness of each fibre alone need not give such a global numerical estimate.

Suppose the $E_v,C_v$ are fixed for a larger set of places, and for every finite subset we have a choice meeting (1)–(6) on that subset. Then a single multiset satisfies (7) on the whole larger set. All candidates with $\Delta(B)=U_0$ lie on $\mathcal H$ with multiplicities at most $s$. If none worked, choose one violating place for each of these finitely many candidates and apply the hypothesis to that finite subset.

## 4. Degree-one induction parameters

Here is the concrete unwanted-term estimate for the multiset formula in the source. For a degree-one place $v$ over a lower place, take the finite fibre of places $w$ over the same lower place and their residue degrees $f_w$, with $f_v=1$. Suppose there are at most $r$ places in the fibre. Use multisets $c_w,D_v$ in $\mathbb C^\times$ of cardinalities $n,n'$ respectively. At exponent $j$ take the union, counting multiplicities, of
$$
 \left\{\frac{d\zeta}{\kappa(v)^j}:
 a\in c_w,\ d\in D_v,\ \zeta^{f_w}=a\,\kappa(w)^j\right\}
$$
over $w$, where the $\kappa$ values are nonzero. At $w=v$ this gives the fixed multiset $C_v$ of products $ad$. If for every $w\ne v$ the ratio
$$
 \frac{\kappa(w)}{\kappa(v)^{f_w}}
$$
has infinite order, any fixed complex number $b'$ occurs for given $w,a,d$ in the remaining part at most once. Indeed it requires
$$
 (b'/d)^{f_w}/a=\left(\kappa(w)/\kappa(v)^{f_w}\right)^j .
$$
Thus (5) holds with $h_0=(r-1)nn'$. This is uniform over every place with that noncollision condition.

In the notation of [the source linear-independence file](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/RecurrencesAndSeparation/LinearIndependence.lean) the lower labels are shifted terms over the intermediate field, $Y_j$ their chosen multisets, and $\Delta$ is the map called $Dl$ giving their lifts to the Galois field. The functions $\phi$ are the upper degree-one power sums called $fM$. The identity called $St\_e1$ is (1) with $r$ embeddings indexing the twists. The permutation action comes from $St\_e2$ and the independence input there. At one completely separated fibre the functions denoted by $xi$ evaluate to powers of ratios of the twisting values, and $ph$ evaluates to moments of the product multisets of cardinality $nn'$. In that situation (2) has $s=rnn'$ and $b=nn'$.

The positive cardinalities and their preservation by lifting at this place are the term-size input used in [ParameterNumber](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/Proofs/RecurrencesAndSeparation/Separation/ParameterNumber.lean). Separation of the twisting values there is the hypothesis used in [ParameterFiniteness](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/Proofs/RecurrencesAndSeparation/Separation/ParameterFiniteness.lean). The lower evaluation in (5) is the twisted induction multiset just described. The static amplitude $\psi_0$ is the product moment for the distinguished embedding, independent of the chosen twisting character.

Thus in this part of the argument one needs the identities only at a finite set of powers containing $0,\ldots,r-1$ and large enough for (3) and (6). This is a conditional finite replacement of the separation step. It supplies no bound on conductors, no construction of the twisting characters and no verification of the analytic or automorphic inputs. These are informal proofs.
