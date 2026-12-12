# Two-prime certificates for coupled exponential equations

**Status.** The proof assumes [OpenAI, The p-adic Schanuel conjecture, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-p-adic-Schanuel-conjecture-December-11-2026/paper.pdf) and the cited results on twisted rational zeros. Only the size bound for the first prime uses [OpenAI, The extended Riemann hypothesis for Dedekind zeta functions, Corollary 1.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf). This is an informal extension of [Piotr Bacik, Theorems 5, 17 and 29](https://arxiv.org/pdf/2609.16392), with no priority claim.

## Statement

Fix multiplicatively independent positive rational numbers $a_1,\ldots,a_r$, and take any number $s$ of integer indices $x_1,\ldots,x_s$, allowing negative values. Given integral polynomials $F_\nu(X,Y)$, ask for
$$
F_\nu(x,(a_i^{x_j})_{i,j})=0 \quad\text{for all }\nu .
$$
An admissible prime divides no numerator or denominator of a base. All congruence tests use the **same** integer tuple for every equation and every factor of the modulus under test.

Regard the $Y_{ij}$ first as independent variables. For each $j$, require that the Zariski closure $W_j$ of the projection of the common affine zero set to $(X_j,Y_{1j},\ldots,Y_{rj})$ have dimension strictly below $r$. This is decidable by elimination. Equivalently each projected set satisfies at least two independent conditions in the sense of codimension. Fibers need not be finite or rational, and $s$ need not be less than $r$.

**Theorem.** Under this projection condition, an integer solution exists if and only if every modulus of the form $(pq)^h$, with $p,q$ distinct admissible odd primes and $h\ge1$, admits a solution. One prime $p$ can be chosen in advance using just the bases and a bound on the number of power monomials in any equation. If there is no integer solution, a positive Dirichlet density set of second primes $q$ works, with the obstructing depth allowed to depend on $q$.

Consequently existence is decidable by parallel searches for a solution and for an obstruction. The obstruction is a finite certificate. At modulus $m$ coprime to the bases, both the indices and their powers are periodic modulo $m$ with common period dividing $m\varphi(m)$, so a complete finite test suffices.

**Example of the scope.** With $r=3$ one may impose at each index two independent affine-linear equations on the three powers with coefficients affine in that index, provided the resulting local variety in four variables has dimension at most two. For instance solve for two powers as affine combinations of the remaining power, the index and their product. One may then impose arbitrary further polynomial equations coupling all the indices and powers. In particular there can be extra bilinear relations as in [Manin, §7](https://arxiv.org/pdf/2007.10632). The local power fibers can be entire lines before the coupling equations are imposed. The result also applies after restricting indices to fixed arithmetic progressions by substitution, since positive integral powers of the bases preserve multiplicative independence. For different progression steps in different columns the proof simply uses the corresponding independent bases separately in each column.

## Proof

### 1. Rational local limits

At any admissible odd prime $l$, let $H$ be the least common multiple of the orders of the bases modulo $l$. On the branch $x_j=c_j+Ht_j$ interpolate each power as
$$
a_i^{c_j}\exp_l(t_j L_i),\qquad L_i=\log_l(a_i^H),\qquad t_j\in\mathbb Z_l.
$$
The finitely many branches form a compact space. Limits along integer tuples satisfying congruences to unbounded depth give actual zeros on these branches after passing to a subsequence.

Every local zero has all index coordinates rational. Here is the argument, following [Bacik, Ouaknine, Purser and Worrell, revised Lemma 10 and Theorem 11](https://arxiv.org/pdf/2504.14413). The $L_i$ are rationally independent by multiplicative independence and injectivity of the principal logarithm. They are algebraically independent by Theorem A. For $t\notin\mathbb Q$, the tuple $(L_i,tL_i)_i$ admits at most one independent rational relation. Each relation writes $t$ as a ratio of two nonproportional rational linear forms evaluated at $L$. Cross multiplication gives a polynomial identity by algebraic independence, and unique factorization makes any two such representations proportional.

If there is no relation, Theorem A gives transcendence degree at least $2r$ for $(L,t,\exp_l(tL_i))$. Removing $L$ costs at most $r$. If there is one relation, the bound is $2r-1$ and removing $L$ costs at most $r-1$ because of that linear relation over $\mathbb Q(t)$. Either way, the index and its $r$ powers have transcendence degree at least $r$ after undoing the invertible affine branch changes. This contradicts membership in $W_j$.

### 2. The first prime eliminates twists at integer tuples

Write the equations as sums of distinct monomials in $Y$ with polynomial coefficients in $X$. Let $B\ge1$ bound the number of these monomials in each equation. Choose
$$
M=8\prod_{\ell\in S}\ell ,
$$
where $S$ consists of the odd primes up to $B$ and all odd primes appearing in the bases. Take any prime $p\equiv-1\bmod M$. It is admissible. By quadratic reciprocity every odd prime in $S$ is a square modulo $p$, and the same is true of 2 because $p\equiv7\bmod8$. Thus the common order $H$ at $p$ divides $(p-1)/2$, which is odd and has no prime factor at most $B$. The least such $p$ is at most $(\varphi(M)\log M)^2$ by [Lamzouri, Li and Soundararajan, Corollary 1.2](https://arxiv.org/pdf/1309.3595) using the Dirichlet case of the stated hypothesis.

At an interpolated zero with all indices ordinary integers, each power value differs from $a_i^{x_j}$ by an $H$-th root of unity, as is seen by taking the $H$-th power. Substituting in one equation gives $\sum_{k=1}^b c_k\zeta_k=0$ with $b\le B$, $c_k\in\mathbb Q$ and $\zeta_k^H=1$. Then $\sum_k c_k=0$.

For completeness, the last assertion is a special case of [Mann's theorem as recalled by Evertse](https://www.math.leidenuniv.nl/~evertsejh/98-roots.pdf). Here is a short proof. For $\ell^a$ exactly dividing $H$, write each root as a product of an $\ell^a$-th root and an $(H/\ell^a)$-th root. Group the terms as a polynomial in a primitive $\ell^a$-th root, of degree less than $\ell^a$. Its coefficients lie in the cyclotomic field of order $H/\ell^a$. The minimal polynomial is $\Phi_{\ell^a}$ by multiplicativity of Euler's function on coprime moduli. Any nonzero multiple of $\Phi_{\ell^a}=\sum_{j=0}^{\ell-1}X^{j\ell^{a-1}}$ of that degree has at least $\ell$ nonzero terms because the quotient has degree below $\ell^{a-1}$. Here there are fewer. The polynomial vanishes identically, so one may replace the $\ell$-power parts by 1. Repeat over all prime factors.

Thus at any such integer tuple the original equations hold with the honest powers, whatever the interpolation branches were. This argument treats a coupled equation as a whole.

### 3. A one-index recurrence for each projection

If any $W_j$ is empty, the equations have no common zero over any characteristic-zero extension, so compactness already gives an obstructing $p$-power. Otherwise choose a nonzero polynomial $P_j(X,Y_1,\ldots,Y_r)$ vanishing on $W_j$ whose coefficients as a polynomial in the $Y_i$ have no common root in $X$. To construct it, take generators of the defining ideal over $\mathbb Q$. Their full list of coefficients has no common root, since otherwise $W_j$ would contain a full $r$-dimensional fiber. Multiply the generators by sufficiently separated powers of $Y_1$ so the supports are disjoint and add, then clear denominators.

Write
$$
u_j(n)=P_j(n,a_1^n,\ldots,a_r^n)=\sum_m C_{jm}(n)\lambda_m^n,\qquad
\lambda_m=\prod_i a_i^{m_i}.
$$
The positive characteristic roots are distinct by independence, hence no ratio of distinct roots is a root of unity. These are nondegenerate linear recurrences. A twisted rational zero is a rational argument at which one can make this sum vanish by choosing values of the rational powers and multiplying each term by a root of unity. It is called trivial if all the coefficient polynomials vanish. Our choice excludes trivial zeros.

Let $S_j$ be the set of **integer** twisted rational zeros of $u_j$, including the genuine zeros. It is finite by [Bilu, Luca, Nieuwveld, Ouaknine and Worrell](https://arxiv.org/pdf/2401.06537), also stated as [Bacik, Theorem 11](https://arxiv.org/pdf/2609.16392). Computing $S_j$ will not be necessary.

### 4. The second prime forces compatibility

Suppose there is no integer solution. By step 2 the compact set of interpolated zeros at $p$, projected to its index coordinates, is disjoint from the finite product $\prod_j S_j$. Some $N=p^e$ therefore separates them modulo $N$. This also covers the case of an empty product of candidate tuples if any $S_j$ is empty.

Consider the finite family of recurrences
$$
u_{j,c}(z)=u_j(c+Nz),\qquad 0\le c<N .
$$
They remain nondegenerate with no trivial twisted rational zeros, since the new roots are $\lambda_m^N$ and the new coefficients $\lambda_m^c C_{jm}(c+Nz)$ have no common root. By [Bacik, Theorem 17(1)](https://arxiv.org/pdf/2609.16392), a positive Dirichlet density set of primes $q$ simultaneously avoids all noninteger twisted rational zeros as $q$-adic zeros of these recurrences. Discard $2,p$ and the finitely many inadmissible primes.

For such a $q$, suppose there were integer solutions modulo $(pq)^h$ for every $h$. Pass to a subsequence with fixed residues $c_j\bmod N$, fixed interpolation branches at $p,q$ and converging index coordinates at both primes. At $p$ the limiting tuple of indices is congruent to $(c_j)$ modulo $N$ and belongs to the projected zero set. At $q$ write the limit as $x'$ and put $z_j=(x'_j-c_j)/N$. These are rational by step 1. Each $z_j$ is a $q$-adic zero of $u_{j,c_j}$, since the corresponding integer subsequence converges to it and the projected polynomial vanishes at the interpolated point. This last assertion uses continuity of the recurrence along the fixed branches. It needs no claim that every projected polynomial vanishes modulo the original modulus before taking the limit.

By [Bacik, Lemma 14](https://arxiv.org/pdf/2609.16392) a rational local zero is a twisted rational zero. By the choice of $q$ and the absence of trivial zeros, $z_j$ must be an integer. The twist identity for $u_{j,c_j}$ then gives the same twist identity for $u_j$ at the integer $c_j+Nz_j$. Hence $(c_j)$ is congruent modulo $N$ to a tuple in $\prod_j S_j$, contradicting the separation at $p$.

Thus some depth fails for every such $q$. The good set of second primes has at least the stated positive-density subset. Sufficiency of the obstruction and necessity of all congruences for an actual solution are immediate. Enumerating all pairs $(q,h)$ for the selected $p$ avoids any need for an effective bound in Theorem 17. $\square$

## Why one prime can fail

Here is a variant of [Bacik, Example 26 and the discussion after Theorem 29](https://arxiv.org/pdf/2609.16392). Set $Y=4^x$ and require
$$
x(2x-1)=0,\qquad Y^2=1+6x,\qquad (2x-1)(Y+1)=0.
$$
The formal variety is zero-dimensional, so the projection test holds with $r=1$. The only integer candidate $x=0$ would require $4^0=-1$.

Nevertheless every odd prime power passes. For an odd prime $l$ write $N_l=\operatorname{ord}_l(4)$ and fix depth $h$. If $N_l$ is even, choose $x\equiv0\bmod l^h$ and $x\equiv N_l/2\bmod N_l$. Then $4^x\equiv-1\bmod l^h$. Indeed the order modulo $l^h$ divides $N_l l^{h-1}$, and $2x$ is divisible by this number, with $4^x\equiv-1\bmod l$. If $N_l$ is odd, arrange $2x\equiv1\bmod N_l l^h$ to get $Y^2\equiv4\bmod l^h$.

The product $7\cdot29$ already fails. Modulo 7 the order of 4 is three, which excludes $Y=-1$ and forces $2x\equiv1\bmod7$. Modulo 29 the order is fourteen, so $Y^2=4$ would force $2x\equiv1\bmod14$, impossible. Hence $Y=-1$ there, forcing $x\equiv7\bmod14$, contrary to the condition at 7.
