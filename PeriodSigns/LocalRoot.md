# A mixed odd conductor and the square root over a nonabelian extension

Let $n\equiv3\bmod4$ be odd, squarefree and composite. Put $K=\mathbb Q(\zeta_n)$, $E=\mathbb Q(\sqrt{-n})$ and $H=\operatorname{Gal}(K/E)$. Take any subgroup $P$ of $H$. Suppose $T/k$ is a Galois extension of number fields with

$$
G=C_n\rtimes P
$$

for the indicated action by units. Assume every real place splits completely and a principally polarized abelian variety $A/k$ of dimension $g$ has good reduction at all finite places ramifying in $T$. On the $E$-space $V=K$ let a generator of $C_n$ multiply by $\zeta_n$ and let $P$ act by field automorphisms.

**Theorem.** For $\operatorname{Res}_{k/\mathbb Q}(H^1(A)\otimes V^\vee)$ the first nonzero finite Taylor coefficient at one divided by the critical period and the projected height regulator belongs to diagonal $E^\times$. Thus the critical value satisfies the simultaneous Deligne assertion, including vanishing. There is no rank bound. We use ordinary BSD and finiteness [1], the twist order comparison [2], and the standard functional equations with local epsilon factors for these twists and the permutation constituents used below. Functional equations for linear characters over intermediate fields suffice by Brauer induction and induction of global epsilon factors.

In particular take $n=15$, $P=H$ cyclic of order four acting by powers of $2$. The two faithful induced representations are separated over $\mathbb Q(\sqrt{-15})$. In this example each is irreducible and is induced from one faithful linear character of the cyclic normal subgroup. Thus the theorem also separates a single twist over $T^{C_{15}}$ after coefficient extension. More generally, for every such conductor one can take $P=H$. Each of the two representations then has a single orbit of faithful weights with trivial stabilizer, so each is induced from any one of its weights. This separates a single primitive twist over the field fixed by $C_n$, subject to the descent of the variety and the stated field hypotheses.

## Non-normal subfields

For $b\mid n$ let $T_b$ be the fixed field of $C_{n/b}\rtimes P$, of degree $b$ over $k$. Write $[X]=\prod_{b\mid n}X(T_b)^{\mu(n/b)}$. In the rational permutation space on $C_n$ the primitive part $W_h$ for $h\mid n$ has exactly the weights of order $h$. Under the action of $P$ these weights are permuted by the indicated units, with no scalar on Fourier vectors. The permutation space on $C_b$ is the direct sum over $h\mid b$. Thus $[\,\cdot\,]$ selects $W_n$, which over $E$ is $V\oplus\bar V$ by the cyclotomic decomposition. If $C$ is the leading coefficient for $V$ using arithmetic Frobenius values as twist labels, Artin formalism gives

$$
C\bar C=[\Omega][\operatorname{Reg}][S].
$$

Here $\Omega$ is the BSD period, $\operatorname{Reg}$ uses field-summed heights, and $S$ consists of finite Tate–Shafarevich and Tamagawa orders divided by the two torsion orders. We write $\sim$ for equality modulo positive rational squares on positive real quantities.

We have $[S]\sim1$. Torsion denominators are squares. By Poonen–Stoll and Česnavičius [3], the square class of the Tate–Shafarevich order is unchanged in each odd degree $b$, since the characteristic self-pairing multiplies by $b$. Ramified places have good reduction. At an unramified place a Frobenius cycle of length $f$ on the cosets contributes $c_f$, the component count in residue degree $f$. For odd $f$ its square class is that of $c_1$ by [2, Lemma 10.5]. For even $f$ it is that of $c_2$, since composition of the perfect symmetric geometric component pairing with $T_0^{f/2}-T_0^{-f/2}$ for Frobenius $T_0$ gives an alternating pairing with radical the degree-$f$ kernel. The net number of even cycles is the multiplicity of $-1$ in $W_n$, and the net number of odd cycles is the multiplicity of $1$ minus that of $-1$. Both are even since $W_n$ is a conjugate pair.

## Heights with the complement fixed

Put $U=A(T)\otimes\mathbb Q$, $U_h$ its rational part of cyclic order $h$, and $m_h=\dim U_h^P$. These are mutually orthogonal parts for the field-summed height since the cyclic idempotents are self-adjoint. Write $r_b=\sum_{h\mid b}m_h$ for the rank over $T_b$. Heights over $T_b$ are the restrictions of the height over $T$ scaled by $b/(n|P|)$. Changing rational bases costs squares. Consequently

$$
[\operatorname{Reg}]\sim
B\,|\operatorname{disc} K_0|^d D^2,\qquad
B=\prod_{b\mid n}\left(\frac b{n|P|}\right)^{\mu(n/b)r_b},
\qquad K_0=K^P ,
$$

where $d=\dim_{K_0}U_n^P$. Here $U_n$ is a $K$-space with semilinear $P$-action, so the asserted structure of its invariants also follows by Galois descent. The height on those invariants is the trace of a Hermitian form over $K_0\otimes\mathbb R$ by trace duality, since the adjoint of multiplication by $\zeta_n$ on $U_n$ is multiplication by its inverse. The number $D$ is the product of the determinants of this Hermitian form over the embeddings above the chosen embedding of $E$, using one $K_0$-basis. The rational Gram determinant in an expanded basis is $|\operatorname{disc}K_0|^dD^2$ up to squares, by the trace pairing with conjugation.

More explicitly the projected regulator pairs $G$-maps from $V$ and $V^\vee$ into the point space over $E$ by contracting the height on dual bases. The coset basis of the permutation representation on $C_n$ identifies the Hom space with $U^P$ by evaluation at the identity coset. The contracted pairing is then $n$ times the original height. Passing to order $n$ selects $U_n^P$. The two projectors corresponding to $E$ and its conjugate select the two sets of embeddings of $K_0$ on this space, possibly exchanged by inversion. To see the action directly, precomposition by a $P$-invariant group ring element on the permutation module acts by that element on the value at the identity coset. The primitive invariant algebra is $K_0$. The coset pairing identifies the two conjugate projectors as duals. Hence the projected determinant is $D$ up to a diagonal $E$-unit, since expanding a $K_0$-basis over $E$ changes the split determinant by the relative trace discriminant up to units in $E$. Its order of vanishing is

$$
t=m_n/2=d[H:P]
$$

by [2]. Here $[H:P]$ denotes the subgroup index. The signed discriminant of $K_0$ has square class $(-n)^{[H:P]}$ in $\mathbb Q$. Indeed the discriminant character is the sign of the regular permutation action of $\operatorname{Gal}(K_0/\mathbb Q)=\langle-1\rangle\times(H/P)$. If $[H:P]$ is even its Sylow 2-subgroup is noncyclic and every sign is positive. Otherwise the sign character cuts out $E$. Since $K_0$ is totally imaginary we conclude

$$
(-1)^t|\operatorname{disc}K_0|^d\in E^{\times2}.
$$

## Periods and root numbers

Let $l=\dim_E V=\varphi(n)/2$, which is even. Write $a$ for the absolute norm of the Artin conductor of $V$, equal for the two conjugates. Write $P_A$ for the plus integration determinant of $A$ after restriction to $\mathbb Q$ in rational bases. The archimedean splitting and the conductor-discriminant formula give

$$
[\Omega]\sim |P_A|^{2l}a^{-g}.
$$

Indeed the finite differential factors base change by unramifiedness or good reduction and occur to power $2l$. Each archimedean factor occurs with the same exponent. The usual discriminant of the ground field is included in $P_A$ by expanding a $k$-basis of invariant differentials in a rational basis of $k$. The additional relative discriminant quotient is $a^2$ by the permutation identity. Real volumes differ from the plus integral determinant by rational factors from connected components and lattice indices. At complex places the stacked period matrix and its conjugate give the measure $2\,dx\,dy$ on each coordinate. Its conjugation sign cancels that of the field basis determinant, so $P_A$ may be taken real.

Let $R$ be the product over embeddings of $k$ of the determinants of the Artin de Rham-to-Betti comparisons for the inverse-action twist $V^\vee$, with compatible bases. Then the critical period is represented by $P_A^l R^{-g}$ modulo $E^\times$, by taking the tensor determinant on plus cycles. Here one takes the same Artin basis at paired complex places by transporting along conjugate extensions. There is no minus contribution at real places. The determinant is the Artin comparison of the one-dimensional character $\det V^\vee$. In particular if $\tau=\sqrt a\,\epsilon_f(V)$, where $\epsilon_f$ denotes the product of finite character root numbers in Hecke convention, then

$$
\tau R\in E^\times .
$$

We recall the Galois check for this last assertion. For a linear character $\psi$, use a normal basis generator $y$ of its cyclic splitting field. The de Rham resolvent at an embedding extended by $\tilde\sigma$ is $\sum_h\psi(h)^{-1}\tilde\sigma(hy)$. A Frobenius over $E$ at a rational prime $p$ away from all the data multiplies its product by $\psi(p\mathcal O_k)$ when $\psi$ is $E$-valued, by following the cycles of embeddings. Apply this to $\psi=\det V$. The unnormalized Gauss factor transforms by the reciprocal multiplier. For detail, write $V$ as an integral sum of inductions of linear characters $\psi_j$ over fields $k_j$, with signed multiplicities. For each induction the normalized **global** root number is that of $\psi_j$ by induction in degree zero and the root number one of a permutation representation. All real places split in $T$, so the finite root numbers agree as well. The unnormalized product picks up the positive square root of the norm of the relative discriminant of $k_j/k$ by the conductor formula. This square root is the ratio of the embedding determinants of the two fields with the base determinant raised to the extension degree, up to a rational factor, since their complex places multiply by that degree. Its Frobenius sign is the product over primes above $p$ of the determinants of the coset permutations. In each linear Gauss sum the coefficient automorphism replaces $\psi_j$ by its conjugate, and the additive character scaling by $p$ contributes $\psi_j(p\mathcal O_{k_j})^{-1}$ by changing the unit variable and using principal idèles. The permutation sign times this reciprocal is the reciprocal determinant of the induced character evaluated over $p$, by the cycle formula for an induced matrix. Multiplication gives the claimed reciprocal for $V$, since its coefficient conjugate over $E$ is isomorphic to itself. Chebotarev in a finite normal field containing the data finishes the check. These use the local epsilon conventions of [4].

The coprime twist formula for the root number gives

$$
\epsilon(A,V)=\epsilon(A)^l\det V(\mathfrak N_A)\epsilon_f(V)^{2g}.
$$

At primes of bad reduction the Artin representation is unramified, giving its determinant on the conductor including monodromy. At ramified primes the unitary weight-one representation is unramified of determinant one. At infinity the twist is trivial of multiplicity $l$. The functional equation therefore gives

$$
\left(\frac{C}{P_A^lR^{-g}D}\right)^2
\in\det V(\mathfrak N_A)\, B\, E^{\times2}.
$$

Here $C/\bar C=(-1)^t\epsilon(A,V)$, the discriminant calculation absorbs the sign, and the Gauss expression $(\tau R/a)^{2g}$ is a square.

## Cancellation at the omitted primes

Since $m_n$ is even, expanding $B$ and summing the Möbius coefficients shows

$$
B\sim\prod_{p\mid n}p^{m_{n/p}} .
$$

Indeed the total rank exponent is $m_n$, and summing over divisors containing $p$ gives $m_n+m_{n/p}$. For $h>1$ the parity of $m_h$ is the determinant character of $W_h$ on $\mathfrak N_A$ in the sense that

$$
(-1)^{m_h}=\det W_h(\mathfrak N_A).
$$

Apply the same twist formula to this self-dual permutation difference. Its dimension is even and its finite root number is one by the zeta functional equations and complete archimedean splitting. The order is $m_h$ by the permutation identity.

On $C_n$ the determinant of $W_h$ is trivial by inversion of the weights. The determinant of $V$ is also trivial there because the projection of $H$ to each prime factor of the unit group is uniform, using the nontrivial quadratic character on another prime to adjust membership. On $P$ the determinant of $W_h$ is the regular permutation sign on $(\mathbb Z/h)^\times$, and that of $V$ is the regular sign on $H$.

If $n$ has at least three prime factors, each $n/p$ has at least two. The corresponding unit groups and $H$ all have noncyclic Sylow 2-subgroups, so all these signs are trivial. If $n=pq$, exactly one prime is $3\bmod4$, say $p$. The other is $1\bmod4$. On $H$ the two Legendre characters coincide by definition. The Sylow 2-subgroup of $H$ is cyclic, projecting isomorphically onto the Sylow 2-subgroup at $q$, since at $p$ its order-two coordinate is forced by the Legendre character at $q$. Thus the regular sign of $H$ is also this common character. Consequently $m_p$ and $m_q$ have the same parity $e$, and

$$
\det V(\mathfrak N_A)B\in(-pq)^e\mathbb Q^{\times2}\subset E^{\times2}.
$$

This proves the square cancellation in all cases. Both roots of a nonzero $E$-square lie in $E$. Conjugating the plus comparison, the real regulator and the leading coefficient gives the opposite coordinate in the conjugate bases, proving simultaneous descent. At positive order the critical values are both zero. The proof treats the displayed semidirect products and representations. It does not assert the result for arbitrary stabilizer representations or ramified bad reduction.

## References

1. OpenAI, *The Birch and Swinnerton-Dyer conjecture for abelian varieties over number fields*, December 25, 2026, Theorem 1.1, and *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026, Theorem 1.1.
2. OpenAI, *Artin twists and the equivariant Birch and Swinnerton-Dyer conjecture*, December 25, 2026, Theorem 1.1, §1.3, Lemma 10.5 and §10. The order theorem uses the synthetic comparison in §§8–9.
3. B. Poonen and M. Stoll, [The Cassels–Tate pairing on polarized abelian varieties](https://arxiv.org/abs/math/9911267), Theorem 8, and K. Česnavičius, [The ℓ-parity conjecture over the constant quadratic extension](https://arxiv.org/pdf/1402.2939), Lemma 3.4.
4. P. Deligne, *Les constantes des équations fonctionnelles des fonctions L*, Lecture Notes in Mathematics 349 (1973), §§3.4, 5.5 and 8.12.
