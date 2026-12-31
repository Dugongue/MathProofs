# Encoding ordinary comparison in one determinant image

For a tensor $X$ over $\mathbb F_q$ write $N=q-1$, $D_X=\det\operatorname{Aut}_{\rm GL}(X)\le(\mathbb F_q^\times)^3$, with the three determinants taken separately, and
$$
 R(X)=|D_X|=\frac{|\operatorname{Aut}_{\rm GL}(X)|}{|\operatorname{Aut}_{\rm SL}(X)|}.
$$
The number of special orbits in its ordinary orbit is $N^3/R(X)$ by normality of the special group. Write $U=\mathsf{UP}\cap\mathsf{coUP}$. All functions below use total unambiguous polynomial time. These results use [Components, Sections 2–9](../PrimeFieldsAndTensorStabilizerOrders/Components.md) and the [power test](Determinants.md), independently of $M$ or any order certificates.

## Theorem 1. A small prime is enough in the reduction from ordinary comparison

For $A$ as in [Determinants](Determinants.md),
$$
              G\le_m^p A|_{\ell\in\{2,3\}}\le_m^p A\le_m^p S .
$$
In the first reduction the new tensor $Z$ is concise with scalar pairwise adjoints. Its field of size $Q$ is an odd prime field or the field of four elements. For the ordinary comparison bit $\delta$ and $t=2$ or $3$ respectively,
$$
                 R(Z)=(Q-1)^2 t^\delta .
$$
In fact its subgroup of third determinants with the first two one has order $t^\delta$. Thus even distinguishing the two values on these inputs with a unique transcript for each correct answer suffices for $G\in U$. A two-sided multiplicative estimate with fixed factor strictly below $\sqrt{2}$, or a one-sided upper estimate with fixed factor strictly below $2$, would suffice since the promised intervals are disjoint.

**Proof.** Present the tensors as bilinear maps on the first two duals with output the third space. Restrict scalars to the prime field and add multiplication by the polynomial-basis generator as a linear map on each space. Commuting with these maps is precisely linearity over the original field. In odd characteristic keep this prime field and use $t=2$. In characteristic two extend the resulting binary diagrams to $\mathbb F_4$, imposing binary matrices on each of the three spaces. Explicitly, use an auxiliary symmetric square with the bilinear multiplication and the linear map sending each basis vector to its square. The former forces the induced action, the latter forces entrywise $g^{[2]}=g$. This uses the symmetric algebra, including in characteristic two. Use $t=3$. Denote the two resulting diagrams by $X_0,Y_0$.

Use the coordinate algebra $E=\mathbb F_Q^t$ with its multiplication and the cyclic permutation $\sigma$ of coordinates as a named linear operator. Its algebra automorphisms permute the primitive idempotents, so its allowed maps are exactly the shifts. Put $Y_0$ at coordinate zero and $X_0$ at each other coordinate. For each named diagram space take the direct sum over coordinates, include the action of $E$ as a bilinear map, and put the diagram arrows on these spaces componentwise. Compatibility with $E$ forces maps between corresponding summands along the chosen shift. A nonzero shift is possible exactly when $X_0$ and $Y_0$ compare. In that event every shift is possible, by choosing local comparisons independently. This is the cyclic action used in [Order, Section 1](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Order.md).

Choose $\zeta$ of order $t$, namely $-1$ or a fixed nonidentity unit of $\mathbb F_4$. Include a named one-dimensional space by a nonzero map onto the $\zeta$-eigenline of $\sigma$ in $E$. Thus shift $\sigma^a$ forces the scalar $\lambda=\zeta^a$ on this line. Add two separate pinned lines. In Section 7 of Components use the two pinned lines followed by the eigenline as the three distinguished spaces, all of dimension one. Use duals and pairings throughout as in Section 2. Other types have balanced multiplicities. No original tensor arrow among these three lines is required, since the comparison formula in Section 5 holds for arbitrary named diagrams.

Take $s$ in that construction coprime also to $Q-1$. For instance take a prime above the polynomial size threshold avoiding the characteristic and the prime factors of $Q-1$. The prime number theorem gives polynomial magnitude since only $O(\log Q)$ primes are forbidden, as in Section 7 there. The three determinants are
$$
          \alpha^{sr_1},\qquad \beta^{sr_2},\qquad
             (\alpha\beta)^{-sr_3}\lambda^{r_3}.
$$
All $r_i$ are coprime to $Q-1$. The first two entries range freely and determine $\alpha,\beta$ uniquely. With both one the last entry runs through precisely the group of order $t^\delta$. This proves the ratio formula. Take $\ell=t$, $j=v_t(Q-1)$ and $u=\zeta$ in $A$. The exponent $(Q-1)/t^j$ is prime to $t$, proving the reduction. Invalid inputs can be mapped to fixed no instances. $\square$

**Corollary.** With $S\in\mathsf{UP}$, the following are equivalent over all explicit fields.
$$
    S\in U \quad\Longleftrightarrow\quad A\in\mathsf{coUP}
         \quad\Longleftrightarrow\quad A\in U .
$$
Indeed $A\in\mathsf{coUP}$ already supplies $G\in\mathsf{coUP}$ by Theorem 1. Now apply [Determinants, Theorem 1](Determinants.md). In both B and E, $A$ has exactly the positive polarity. In E even the promise that the underlying comparison is an automorphism question leaves a problem outside $\mathsf P^G$.

## Theorem 2. Three padded ratios recover all the needed orders

Let $X^{(i)}$ be $X$ with one spare dimension added in each slot after $i$. Write $H_i$ for the possible $i$th determinants on source automorphisms having determinants one before $i$, and $d_i=|H_i|$. Then
$$
 R(X^{(i)})=N^{3-i}|\operatorname{pr}_{1,\ldots,i}D_X|
            =N^{3-i}\prod_{j\le i}d_j .
$$
The projection is unchanged by [support restriction](Queries.md) and arbitrary determinants on the spare lines lift independently. The second equality is the kernel formula for successive prefix projections. In particular $R(X^{(0)})=N^3$ is known.

Consequently
$$
 R\in\mathsf{FUP}_{\rm total}\ \Longrightarrow\ G\in U,\qquad
 R\in\mathsf{FUP}_{\rm total},\quad S\in\mathsf{UP}
       \ \Longrightarrow\ G,S\in U .
$$
The first assertion follows from Theorem 1. For the second, after the ordinary answer, at each feasible prefix the next determinant coset $C$ has a **single** $d_i$th power value. Guess the value with its unique positive [power comparison](Determinants.md). It equals one exactly when $1\in C$ since $H_i=\mu_{d_i}$. Stop at the first failure or after three successes. This gives a unique decision transcript on every input. The same conclusions hold if given the number of special orbits in an ordinary orbit, by division.

In the other direction define the root-free problem $A_0(X,\ell,j)$ by asking whether $\ell$ divides the order of the image of $z\mapsto z^{N/\ell^j}$ on $H_3$. Use the same validity rules as for $A$ without a supplied root. Then
$$
          R\in\mathsf{FUP}_{\rm total}\quad\Longleftrightarrow\quad A_0\in U.
$$
Indeed the test is $v_\ell(d_3)>v_\ell(N)-j$. Padded ratios yield this bit. Conversely use this bit on each partial padding with the tested coordinate moved last and all other determinants fixed to one. The spare dimensions ensure that this computes precisely the corresponding $H_i$. The sorted checked factorization of $N$ and all prime-power tests recover $d_1,d_2,d_3$ and their product. Hence in B and E, $A_0$ cannot even be in coUP since $A\le_m^p A_0$ by dropping a valid root. For malformed input always output a fixed no instance.

## What profile A gives back

When a multiplicative generator $\omega$ is supplied or generated in total FUP, $S\in U$ gives $R$ in total FUP. Test $\omega^{N/\ell^j}$ for membership in each $H_i$ to recover its order. Prescribing a determinant is just twisting the target by a diagonal matrix of the inverse determinant and padding free slots. The generator assumption is avoidable when all prime divisors of $N$ have polynomial magnitude. For each such prime, guess the sorted full list of $\ell$th roots, then lift the first nonidentity root successively by guessing the sorted lists of all $\ell$th roots of the previous choice, until reaching order $\ell^{v_\ell(N)}$. Each list is forced and complete by cyclicity. The product of the final elements generates the units.

For arbitrary fields, polynomial advice suffices for generator selection. For $r$ distinct primes in $N$, $N/\phi(N)\le\prod_{i=1}^r(i+1)/i=r+1$. Thus a uniformly random field element is primitive with probability at least $1/(2(1+\log_2 N))$. Use independent polynomial-length bit blocks reduced modulo $q$ as field indices, losing at most another factor two. Polynomially many blocks suffice by the union bound over all inputs of a given length. Take the first verified generator, checking powers for the prime divisors of $N$ with its unique factorization transcript. For $N=1$ take the identity. This is a nonuniform statement.

With such a generator, for a feasible prefix choose the unique exponent $0\le e<N/d_i$ whose $\omega^e$ occurs next. Guess it with the positive proof for the enlarged prefix. For cross comparisons this obtains one canonical determinant triple. For each $i$, begin a self-comparison with earlier determinants one and current value $\omega^{N/d_i}$ and complete it in this fashion. The three resulting triples generate $D_X$ by eliminating coordinates in order. In particular, on these domains the two stabilizer orders are intercomputable in total FUP in profile A. This conclusion concerns determinant data and conversion between orders. It leaves uniform generator selection in general fields and computation of an absolute stabilizer order unresolved here.
