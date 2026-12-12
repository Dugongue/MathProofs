# The Picard group of the integral multiple zeta algebra and its square-zero reduced K-theory

Let $A$ be the $\mathbb Z$-span of all convergent numerical multiple zeta values, including $1$.

**Conditional written theorem.** As an abelian group,
$$
\operatorname{Pic}(A)\ \simeq\
\bigoplus_{p\ {\rm prime}}\ \bigoplus_{r\ge1}
(\mathbb Z/p^r\mathbb Z)^{(\mathbb N)}.
$$
For the Grothendieck ring of finitely generated projective modules,
$$
\widetilde K_0(A)^2=0,\qquad
\widetilde K_0(A)=\ker\bigl(\operatorname{rank}:K_0(A)\to\mathbb Z\bigr).
$$
The Picard group embeds as a direct summand of the additive group of this square-zero ideal via $[M]\mapsto[M]-1$. In particular the reduced ideal contains independent classes of every prime-power order. This concerns projective modules over a period ring. The Grothendieck ring of varieties is a separate object.

We assume the [numerical Hoffman basis theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L121-L156) from OpenAI's December 12 release and [Hirose's Theorem 4](https://arxiv.org/pdf/2610.23719#page=2), through the [integral basis theorem](../IntegralMultipleZetaAlgebra/README.md). That theorem gives
$$
B=A\otimes\mathbb Q=\mathbb Q[t,z_1,z_2,\ldots],\qquad
A=\bigoplus_{n,\alpha}\mathbb Z\,\frac{t^n z^\alpha}{H_n\prod_i\alpha_i!},
$$
where the $z_i$ are countably many independent divided power generators. All exponents have finite support. The positive-weight ideal of $A$ is closed under divided powers, by shuffle.

## The reduced product

Every positive-weight element has $p$th power in $pA$. Thus $A/pA$ is local with residue field $\mathbb F_p$, and the only prime of $A$ above $p$ is $\mathfrak m_p$. The same local assertion holds modulo $p^k$. Consequently reduction modulo any nonzero integer turns a finite projective of constant rank into a free module, by the Chinese remainder theorem.

Let $P,Q$ be finite projectives of ranks $a,b$. Over $B$ they are free by [Quillen–Suslin](https://www.matem.unam.mx/~javier/homologica/rotman.pdf#page=223), since the idempotent matrices involve only finitely many variables. Clear denominators in a basis of $P_B$ to obtain an injection $A^a\to P$ with cokernel $C$ killed by a nonzero integer. Indeed the kernel is torsion and a finite set of $A$-generators of the cokernel is killed by a common integer. Thus $C\otimes_A Q\simeq C^b$. The presentations of this common module obtained by tensoring with $Q$ or taking $b$ copies give by Schanuel's lemma
$$
([P]-a)([Q]-b)=0.
$$
The reduced ideal is generated additively by such differences. The assertion for line bundles follows because the square-zero identity turns tensor product into addition under $[M]\mapsto[M]-1$, and determinant is a left inverse.

## Local description of line bundles

Write $A_{(p)}=A\otimes\mathbb Z_{(p)}$. For a monomial $X^\beta=t^n z^\alpha$ define
$$
d_p(\beta)=v_p(H_n)+\sum_i v_p(\alpha_i!),\qquad
\lambda_p(\beta)=
\left(\frac{2p}{(p-1)^2}-v_p(24)\right)n+
\frac{\sum_i\alpha_i}{p-1}.
$$
A coefficient $c$ is allowed at this monomial in $A_{(p)}$ exactly when $v_p(c)\ge-d_p(\beta)$. For $\beta\ne0$ we have $d_p(\beta)<\lambda_p(\beta)$, with difference at most logarithmic in total degree when the set of variables is fixed. Indeed
$$
v_p(H_n)=q+v_p(q!)-nv_p(24),\qquad q=\lfloor 2n/(p-1)\rfloor,
$$
so the assertion follows from Legendre's digit formula, including the case $0<2n<p-1$.

Call $f=1+w\in B$ admissible at $p$ when $w$ has zero constant term and every nonzero term $cX^\beta$ of $w$ satisfies
$$
v_p(c)+\lambda_p(\beta)>0.
$$
For such $w$ all sufficiently high powers $w^j$ belong to $A_{(p)}$. The minimum positive margin grows at least linearly under powering, whereas the gap $\lambda_p-d_p$ grows at most logarithmically. In particular $f$ is a unit in $A_{\mathfrak m_p}[1/p]$, by multiplying it by a sufficiently long finite geometric sum.

Conversely, if a polynomial $f$ with constant term $1$ has a polynomial partner $g$ with constant term $1$ and $fg\in A_{(p)}$, then $f$ and $g$ are admissible. The minimum of $v_p(c)+\lambda_p(\beta)$ over all terms is additive under products. To see this, clear the denominators of the finitely many rational slopes by adjoining a root of $p$, rescale the variables by elements of those valuations and reduce the normalized polynomials modulo the maximal ideal. The product of two nonzero polynomials stays nonzero. Both minima are at most zero, so both are zero, and the reductions multiply to $1$ since every positive-degree term of $fg$ has strictly positive margin. Hence both reductions are constant.

Let $G_p$ be the group of local classes of these admissible polynomials modulo multiplication by units of $A_{\mathfrak m_p}$. Every inverse has a polynomial representative by the geometric sum argument. A normalized polynomial represents zero exactly when it belongs to $A_{(p)}$. Indeed if it is a local unit write it as a quotient of members of $A$ whose constant terms are units at $p$. Expanding the denominator inverse by total degree gives coefficients in the degreewise completion of $A_{(p)}$, so the polynomial belongs to $A_{(p)}$. The converse follows by the constant term.

We claim
$$
\operatorname{Pic}(A)\simeq\bigoplus_p G_p.
$$
Trivialize a line bundle over $B$, making it a fractional module in $B$. Its dual is similarly realized in $B$ with pairing multiplication. At $\mathfrak m_p$ select generators $f,g$ from the two modules whose product is in $A\setminus\mathfrak m_p$. Normalize both constant terms to $1$ by rational scaling. Their product belongs to $A_{(p)}$, so the first gives a class in $G_p$. This is independent of choices since $B^\times=\mathbb Q^\times$, and normalizing a local unit by its constant term keeps it a local unit. Only finitely many classes occur since the rational trivialization spreads to inverting one integer. If all classes vanish, the local fractional modules are $p^{k_p}A_{\mathfrak m_p}$ for finitely supported integers $k_p$. Scaling by $\prod p^{-k_p}$ makes the module equal to $A$ at all primes, proving injectivity.

For surjectivity let $f$ represent a class at $p$. There is $s\in A\setminus\mathfrak m_p$ such that $f$ is a unit in $A[1/p,1/s]$, by clearing the finitely many local denominators of it and its inverse. The opens $D(s),D(p)$ cover the spectrum. Glue the free fractional modules generated by $f$ on the first and $1$ on the second, identified on the overlap. This realizes the chosen class and zero at every other prime.

## The logarithmic coordinates

Map $G_p$ additively by the formal logarithm, reducing each nonconstant coefficient modulo $p^{-d_p(\beta)}\mathbb Z_{(p)}$. This is well defined and injective. Indeed in the total-degree completion, logarithm takes $1$ plus the positive-degree part of $A_{(p)}$ into that positive-degree part, and exponential gives the inverse. This follows from closure under divided powers, applied degreewise. Thus changing a representative by a normalized local unit does not change the coordinates, and zero coordinates put the polynomial representative back in $A_{(p)}$.

Each logarithm has only finitely many nonzero reduced coordinates, since $w^j/j$ belongs to $A_{(p)}$ for all large $j$ by the same linear margin argument. The slopes are multiples of $1/(p-1)^2$. For any positive margin $\delta$, the values $j\delta-v_p(j)$ have a finite lower bound uniform in $j$ and in $\delta\ge1/(p-1)^2$. Consequently at each fixed monomial the logarithm coordinate lies in a finite $p$-group, even without a positivity assertion. For monomials involving only the $z_i$, which are the ones used below, discard all $t$ terms by setting $t=0$. Then $\delta\ge1/(p-1)$ and $j/(p-1)-v_p(j)>0$, proving strict positivity on these monomials.

This embeds $G_p$ in a direct sum of finite abelian $p$-groups. In particular it is countable with no nonzero element of infinite height. By the [Prüfer–Baer theorem](https://ndl.ethernet.edu.et/bitstream/123456789/53818/1/L%C3%A1szl%C3%B3%20Fuchs.pdf#page=117) it is a direct sum of finite cyclic $p$-groups. It remains to determine their multiplicities.

## Isolating every order

Fix $r\ge1$. Use $b=r+1$ variables for odd $p$ and $b=r+2$ for $p=2$. Set
$$
M=(z_1\cdots z_b)^{p-1},\qquad x=p^{-r}M.
$$
The formal series $\exp(x)$ defines a class represented by a polynomial. Indeed $x^j/j!$ has margin $j(b-r)-v_p(j!)$, growing linearly in either case. Thus every sufficiently high term lies in $A_{(p)}$. Take the polynomial $f$ given by truncation after $K$ terms of positive degree in $x$, for sufficiently large $K$. It is admissible. The product $f\exp(-x)$ equals $1$ plus a series in the completed positive part of $A_{(p)}$, because its coefficients beyond $K$ are integer multiples of $x^j/j!$ by the binomial theorem. Hence the logarithmic class $u$ of $f$ has exactly the coordinate $x$. It has order $p^r$ because $d_p(M)=0$, writing $d_p$ also for the function on monomials.

We show $p^{r-1}u\notin p^rG_p$. For odd $p$ the coefficient at $M$ of any logarithm has valuation at least $-r$ by strict positivity and $\lambda_p(M)=r+1$. This proves the assertion there.

At two the extra unit of margin requires a separate check. For any representative $1+w$, set $t=0$. For every nonconstant monomial $N$ in the remaining variables, write $a_N$ for the residue modulo two of $2^{\deg N-1}[N]w$, and $b_N$ for the same residue using $\log(1+w)$. Here degree means ordinary total degree in the $z_i$. Positive margins are at least one. In the logarithm only $w-w^2/2$ can contribute to margin one, because $j-v_2(j)\ge2$ for $j\ge3$. The mixed products in $w^2$ disappear at this margin. Therefore
$$
b_N=a_N+a_{\sqrt N}
$$
in $\mathbb F_2$, with the second term zero for a nonsquare monomial. Since $w$ is polynomial and $M$ is squarefree,
$$
\sum_{i\ge0} b_{M^{2^i}}=0.
$$
These residues are determined by the reduced logarithmic coordinates, because on this entire chain $\deg N-d_2(N)=b=r+2$ by binary digit sums. If $2^r v=2^{r-1}u$, the logarithm of $v$ would have margin-one residue $1$ at $M$ and zero at all later members of the chain. Indeed dividing this congruence by $2^r$ allows errors of margin at least $b-r=2$. This contradicts the sum.

Repeat with countably many disjoint blocks of variables. The resulting order-$p$ classes $p^{r-1}u$ are independent modulo $p^rG_p$, by testing one block at a time. In a direct sum of cyclic $p$-groups the dimension of the image of $(p^{r-1}G_p)[p]$ in $G_p/p^rG_p$ counts exactly the summands of order $p^r$, as is seen on each cyclic factor. This dimension is countably infinite for every $r$, completing the proof.
