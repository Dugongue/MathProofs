# One extension suffices for exact descent

Let $k=\mathbb F_q$, $q=p^e$, and let $A$ be a product of groups $\mathrm{GL}_{n_i}$. Write $n=\sum n_i$, $a=\sum n_i^2$, with $n_i\ge1$. Allow **any** subgroups $H(K)\le A(K)$ stable under entrywise $q$-Frobenius $F$, with $H(k)=H(K)^F$. A comparison set $X(K)$ may be empty or a single coset of $H(K)$, provided it is $F$-stable with $X(k)=X(K)^F$. This includes systems of simultaneous tensor equations, special-linear constraints and prescribed determinants over $k$, with the homogeneous constraints defining the subgroup. There is no smoothness requirement.

## Theorem 1

Choose a prime $\ell\ne p$ with $\ell>n+1$ and
$$
                      \operatorname{ord}_\ell(p)>ea.
$$
Take $K=\mathbb F_{q^\ell}$. Nonemptiness of $X$ is unchanged. Given only $p,e,(n_i),\ell$ and $b=|H(K)|$, the following recovers $h=|H(k)|$ deterministically in polynomial bit time for polynomially bounded $\ell$.
$$
 D=\gcd\left(b,\prod_i\prod_{s=1}^{n_i}(q^s-1)\right),
 \qquad h=Dp^j,\qquad
 0\le j\le ea,\quad Dp^j\equiv b\pmod\ell .
$$
The displayed exponent exists and is unique. The same rule, with zero mapped to zero separately, recovers $|X(k)|$ from $|X(K)|$. No integer factorization or generators of $H$ are needed.

**Proof.** Since $q^\ell\equiv q\bmod\ell$, the prime $\ell$ divides neither ambient group order. The nonempty coset has size prime to $\ell$ and all nonfixed Frobenius orbits have size $\ell$. Thus it has a fixed point. The converse is immediate.

Consider a prime $r\ne p$ dividing $|A(k)|$. The order of $q$ modulo $r$ is at most $\max_i n_i$, hence prime to $\ell$. Thus $r\mid q^{s\ell}-1$ exactly when $r\mid q^s-1$. For these factors the geometric-series quotient is $\ell\bmod r$, a unit. Consequently the ambient Sylow $r$-subgroups have the same size over the two fields.

Take an $F$-stable Sylow $r$-subgroup $S$ of $H(K)$. It exists since the number of such Sylow subgroups before imposing stability divides $b$. There is an $F$-stable ambient Sylow $r$-subgroup containing $S$. Indeed, until the current $F$-stable $r$-subgroup is Sylow in $A(K)$, replace it by an $F$-stable Sylow $r$-subgroup of its normalizer. Existence follows by the same orbit count. The replacement contains the current subgroup by normality and is strictly larger by the normalizer condition in a Sylow $r$-group.

A Sylow $r$-subgroup of $A(k)$ is also Sylow in $A(K)$. The set of ambient elements conjugating it to the stable ambient Sylow just obtained is an $F$-stable coset of a normalizer, hence has a fixed point. Thus that stable ambient Sylow is pointwise fixed. In particular $S\le H(k)$, giving equality of the $r$-parts of $b$ and $h$. This proves the formula for $D$, the full part of $h$ prime to $p$.

Finally $h\equiv b\bmod\ell$ by counting $F$-orbits on $H(K)$. The bound $|A(k)|\le p^{ea}$ and the choice of $\ell$ prove the claim about $j$. Testing all $ea+1$ possibilities suffices. $\square$

## Uniform choice and construction

One may prescribe any polynomial lower bound on $\ell$. Discard $p$ and all primes dividing $\prod_{i=1}^{ea}(p^i-1)$. Their number is polynomial by bit length. The elementary prime counting bounds of Chebyshev give a polynomial search range, even after discarding all integers up through the lower bound. Trial division of candidate degrees and modular powering suffice. A common degree works for any polynomial list of formats over $k$, using the largest bounds.

In the explicit finite field model with the characteristic and a basis, one can construct this extension by a total unambiguous polynomial-time procedure. Use sorted complete factorizations of monic finite field polynomials, verified by multiplication, multiplicities and the deterministic Frobenius irreducibility tests. One canonical binary encoding of the sorted factors makes these transcripts unique. For the construction put $f=\operatorname{ord}_\ell(q)$. Adjoin a primitive $\ell$-th root $\zeta$ using the first irreducible factor of the cyclotomic polynomial. The resulting field $L$ has degree $f\mid\ell-1$. Starting with $\zeta$, whenever possible replace the current element by the first $\ell$-th root in $L$, using sorted factorization again. Each replacement increases its order by a factor $\ell$, so this takes at most $\log_2 |L|$ replacements.

For the terminal element $z$, the polynomial $x^\ell-z$ is irreducible over $L$. Adjoining one root gives the entire splitting field, whose automorphisms inject into the group of $\ell$-th roots of unity, and the extension is nontrivial and separable. In this field of degree $f\ell$ over $k$, take the fixed space of the $q^\ell$-power map by linear algebra with a fixed pivot convention. This is $K$ with its explicit $k$-embedding. If a simple presentation over the prime field is desired, one may use the field presentation conventions in [Selection](../TensorStabilizersByFlagsAndWeights/Selection.md), or take a generator as follows.

For each distinct prime divisor $v$ of the absolute degree $E=e\ell$, take one element of full degree $v^{\nu_v(E)}$ in the corresponding subfield, using a basis of that subfield and selecting the first vector outside its unique maximal proper subfield. Sum the selected prime-power elements. An automorphism fixing the sum fixes each summand because its powers can isolate its action on one prime-power field by the Chinese remainder theorem. Hence the sum has absolute degree $E$. All required subspaces are kernels of explicit linear maps. This construction, including conversion of coordinates and the minimal polynomial, has polynomial bit complexity.

The descent formula itself is independent of the field construction. It replaces reconstruction from many Frobenius congruences by one congruence together with the full prime-to-characteristic part. For the earlier multiple-degree approach see [unambiguous comparison](../UnambiguousTensorComparison/counting.md).
