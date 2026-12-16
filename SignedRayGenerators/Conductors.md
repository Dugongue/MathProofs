# How many places must occur together in a ray class generator?

Let $K$ be a number field, $U=\mathcal O_K^\times$, $r=\operatorname{rank}U$ and $w=|\mu(K)|$. Factor a signed modulus into pairwise disjoint blocks $m_i$ indexed by a finite set $I$. A block may be a prime power, a real sign, or a product of these. Write $m_S=\prod_{i\in S}m_i$, $L_S=K(m_S)$ and $L_S^{(\ell)}$ for its maximal subextension of $\ell$-power degree over $K$. Thus $L_\varnothing$ is the ordinary Hilbert class field. All composita are taken over $K$.

**Theorem 1 (sharp support bound).** Put $d_\ell=r+\mathbf1_{\ell\mid w}$. Then

$$
 L_I^{(\ell)}=\prod_{|S|\le d_\ell+1} L_S^{(\ell)},\qquad
 L_I=\prod_{|S|\le r+2} L_S .
$$

Both bounds are best possible for **each** $K$, even with distinct finite prime blocks away from any prescribed finite set. More precisely, for infinitely many squarefree $m_I$ on exactly $d_\ell+1$ primes,

$$
 \operatorname{Gal}\left(L_I^{(\ell)}\Big/\prod_{S\subsetneq I} L_S^{(\ell)}\right)
 \simeq
 \begin{cases}
 \mathbf Z/\ell^{v_\ell(w)}\mathbf Z & \ell\mid w,\\
 \mathbf Z/\ell^t\mathbf Z & \ell\nmid w
 \end{cases}
$$

where in the second case $t$ can be any sufficiently large integer.

Consequently, taking one marked value of [Howe, Huffman, Kohlmeyer and Kruer, *Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1) at each modulus on at most $r+2$ places generates $K^{\mathrm{ab}}$. At a fixed target modulus the same bound suffices using only divisors. Sharpness here concerns divisors of the target. Allowing extraneous ramification changes the problem. The field identities themselves use ordinary class field theory and are independent of the analytic construction.

## Unit relations and the proof of the upper bound

For block $i$ let $R_i$ be the product of its finite residue unit groups and copies of $\{\pm1\}$ at its real places. Write $D=\mathbf Q_\ell/\mathbf Z_\ell$, $X_i=\operatorname{Hom}(R_i,D)$ and $A_i\subseteq\operatorname{Hom}(U,D)$ for the image under restriction $\rho_i$. The ray sequence gives the exact sequence

$$
 0\to\operatorname{Hom}(\mathrm{Cl}_K,D)\to
 \operatorname{Hom}(\mathrm{Cl}_{m_S},D)\to
 B_S:=\ker\left(\bigoplus_{i\in S} X_i
   \xrightarrow{\sum\rho_i}\operatorname{Hom}(U,D)\right)\to0 .
$$

Indeed the principal subgroup in the ray class group is $(\prod R_i)/\operatorname{im} U$ by approximation, and every character of that subgroup extends since $D$ is divisible. Inflation pads a tuple by zeros. For any family of subsets containing $\varnothing$, the $\ell$-primary character group of the relative Galois group over the corresponding compositum is therefore $B_I/\sum B_S$. This follows by annihilator duality, since the compositum corresponds to the intersection of the kernels of restriction on Galois groups.

The finite group $A=\sum A_i$ has $\ell$-rank at most $d_\ell$, by Dirichlet's unit theorem applied to $\operatorname{Hom}(U,D)[\ell]$. Select a basis of $A/\ell A$ from the images of the $A_i$. The set $J$ of indices used has size at most $d_\ell$ and $\sum_{j\in J} A_j=A$, since a finite $\ell$-group equal to its own $\ell$-multiple vanishes. Given a relation in $B_I$, cancel each entry outside $J$ by subtracting a relation supported on that entry and $J$. The remainder belongs to $B_J$. This proves the primary formula, and taking all primes proves the second.

For later use, when $|I|\ge2$, quotienting $B_I$ by singleton relations replaces $X_i$ by $A_i$ and gives precisely $\ker(\bigoplus A_i\to A)$. In particular two blocks have relative character group $A_1\cap A_2$ over the compositum of their individual fields. Equivalently the full relative Galois group for two blocks is $U/(U_1U_2)$ where $U_i=\ker(U\to R_i)$. Indeed the kernel on principal subgroups is $(U/U_1\times U/U_2)/\operatorname{diag}U$, identified by the ratio of the representatives.

## Realizing the sharp examples

We use the Kummer pairing and Chebotarev's theorem. In a field $E$ containing $\mu_n$, the Galois group obtained by adjoining $n$th roots of a finitely generated subgroup of $E^\times$ is dual, with values in $\mu_n$, to its image modulo $E^{\times n}$. At an unramified prime with residue size $q$ away from $n$ and the divisors of the inputs, arithmetic Frobenius pairs with $u$ by reduction of $u^{(q-1)/n}$. This follows by reducing the quotient of the Frobenius translate of an $n$th root by that root. When $n=\ell^{v_\ell(q-1)}$ the residue character so obtained generates the local $\ell$-character group. We identify roots of unity with the corresponding cyclic subgroup of $D$.

**Case 1.** Suppose $s=v_\ell(w)>0$, set $n=\ell^s$, and choose a primitive $n$th root $\zeta$ and a free basis of $U$ modulo torsion. Put $R=\mathbf Z/n\mathbf Z$. In these coordinates $\operatorname{Hom}(U,D)[n]=R\oplus R^r$ with torsion first. Every vector $(1,v)$ is realizable as a generator of $A_i$ at infinitely many primes with $v_\ell(q-1)=s$. Indeed $U/U^n$ injects into $K^\times/K^{\times n}$ by valuations. Prescribe the vector as a Kummer automorphism of $K(U^{1/n})/K$ and apply Chebotarev. Its pairing with $\zeta$ has order $n$, so the residue formula forces $(q-1)/n$ prime to $\ell$.

Use $r+1$ primes realizing the basis $b_0=(1,0)$ and $b_j=(1,e_j)$ for $1\le j\le r$. If $\ell$ is odd or $r$ is even, choose units $c_1,\ldots,c_r$ of $R$ with $\sum c_j\not\equiv1\bmod\ell$. Taking all ones works unless $r\equiv1\bmod\ell$, in which case for odd $\ell$ change one to two. A further prime realizes $(1,\sum c_j e_j)$. Its coordinates in the chosen basis are all units, including the zeroth coordinate $1-\sum c_j$. Thus the sum map on the cyclic images has cyclic kernel of order $n$ and every nonzero relation uses all blocks. This argument includes $r=0$.

**The dyadic case with odd $r$.** Choose the largest $t$ for which $E=K(\mu_{2^{s+1}})$ contains $\mu_{2^t}$. Then $E/K$ is quadratic, $t>s$, and $E=K(\sqrt\zeta)$. A free basis unit $\epsilon$ remains nonsquare in $E$, since its square class in $K$ is independent of $\zeta$ by valuations and the unit decomposition. The quadratic extensions $E(\sqrt\epsilon)$ and $E(\mu_{2^{t+1}})$ admit a simultaneous nonidentity Frobenius, even if equal. Their compositum is Galois over $K$, so Chebotarev over $K$ gives a prime splitting in $E$, of $v_2(q-1)=t$, at which $\epsilon$ is nonsquare. Indeed the two required actions are invariant under conjugacy since the two fields are Galois over $K$.

The resulting local image has a generator $a$ of order $2^t$, because the quadratic residue character is nontrivial on $\epsilon$. Its intersection with the $2^s$-torsion is generated by $2^{t-s}a=(h,v)$, where $h$ is even and $v$ has a unit coordinate. The latter follows by evaluation at $\epsilon$. Choose a basis $e_1,\ldots,e_r$ of $R^r$ summing to $v$, possible since both $v$ and the all-ones vector extend to bases by elementary elimination. Realize the preceding $b_0,b_1,\ldots,b_r$ using this basis. Now $(h,v)$ has coordinates $(h-r,1,\ldots,1)$, all units. Every relation must use a multiple of $2^{t-s}a$ in the final block, and each such multiple has a unique cancellation by the first blocks. The kernel again has order $2^s$ and no nonzero relation has proper support. This finishes the first case, proving sharpness of the full bound by taking $\ell=2$.

**Case 2.** Suppose $\ell\nmid w$. Choose $t$ sufficiently large that $E=K(\mu_{\ell^t})$ has a degree $\ell$ extension $E'=K(\mu_{\ell^{t+1}})$. All sufficiently large $t$ work because the intersections of $K$ with the cyclotomic tower stabilize. Set $n=\ell^t$. No $u\in U\setminus U^\ell$ has an $\ell$th root in any cyclotomic extension of $K$. Indeed such a root generates a degree $\ell$ extension. If its degree were smaller, taking norms would make $u$ an $\ell$th power by Bézout and hence an $\ell$th power in $U$. This degree $\ell$ extension cannot be Galois since it would contain $\mu_\ell$, of nontrivial degree dividing $\ell-1$.

Consequently the free basis units are independent modulo $E^{\times\ell}$. They generate a free $(\mathbf Z/n\mathbf Z)$-module of rank $r$ modulo $E^{\times n}$. To see this, divide the exponents of a putative relation by their common $\ell$-power $\ell^a$ with $a<t$. The resulting product is an $\ell^{t-a}$th power up to a factor in $\mu_{\ell^a}$, itself an $\ell$th power in $E$. This contradicts independence. Moreover $E(U^{1/n})$ is disjoint over $E$ from $E'$, since every degree $\ell$ subextension of the former is generated by an $\ell$th root of a nontrivial unit class, by Kummer duality.

Thus one may prescribe any Kummer vector and a nonidentity automorphism of $E'/E$ simultaneously. Chebotarev over $K$ supplies primes splitting in $E$ with $v_\ell(q-1)=t$ realizing the prescribed cyclic image. Conjugation only changes the vector by a unit scalar, as $U$ is fixed. For $r>0$ take $r$ coordinate vectors and their sum. Once again the relation group is cyclic of order $n$ with every nonzero relation of full support. For $r=0$ take one prime of that valuation. Its full local $\ell$-character group of order $n$ is trivial on units, giving the asserted degree over the Hilbert class field. This proves Theorem 1.

## Exact conductors from one orbit

Let $\alpha$ be a marked normal value at $m=m_I$ and $G=\operatorname{Gal}(L_I/K)$. For any signed divisor $d\mid m$, let $T_d$ be the normalized trace onto $K(d)$ and define

$$
 \beta_d=\sum_{e\mid d}\mu(d/e)T_e\alpha .
$$

Here $\mu$ is ordinary divisor Möbius inversion with each real sign treated as a squarefree prime. For any set $C$ of divisors, put $b_C=\sum_{d\in C}\beta_d$. Its conjugate span has dimension

$$
 \sum_{d\in C}\sum_{e\mid d}\mu(d/e)[K(e):K],
$$

and its stabilizer is the intersection of the kernels of all characters with conductor in $C$. Indeed after scalar extension the regular representation has one line per character and $\alpha$ has nonzero projection on every line by normality. The trace $T_e$ keeps exactly those lines whose conductors divide $e$. Inversion selects exact conductors, proving the claims. Thus $K(b_C)$ is the compositum of the cyclic fields attached to the selected characters. Every operation here uses rational combinations of Artin translates, with no choice of character values needed to form the element.

Taking $C$ to consist of divisors meeting at most $r+2$ blocks gives a single primitive element for $L_I$ by Theorem 1. Projecting first by normalized trace to $L_I^{(\ell)}$ permits $d_\ell+1$ instead. In the sharp squarefree examples the sum over *proper* divisors after this projection misses precisely the stated cyclic degree. A further centered difference $\gamma-\operatorname{Tr}_{L_I^{(\ell)}/F}(\gamma)/[L_I^{(\ell)}:F]$, where $\gamma$ is the projected normal value and $F$ the compositum of the proper primary subfields indexed by divisors, already generates $L_I^{(\ell)}$ over $K$. Indeed its coefficients in the normal basis have a unique positive entry, so no nonidentity translate fixes it. The normality of $\gamma$ follows by summing disjoint cosets of the original basis.

Classical background is given in J. S. Milne, [*Class Field Theory*](https://www.jmilne.org/math/CourseNotes/CFT.pdf), Chapter V, and [*Fields and Galois Theory*](https://www.jmilne.org/math/CourseNotes/FT.pdf), section on Kummer theory.
