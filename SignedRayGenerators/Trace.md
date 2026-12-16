# A canonical trace correction for signed division values

Fix an embedded number field $K$. Use the arithmetic Artin convention. For a signed modulus $m$ put $L_m=K(m)$, $G_m=\operatorname{Gal}(L_m/K)$ and $n_m=|G_m|$. We use the value $\alpha_m=V_{m,1}(1)$ in the notation of Howe, Huffman, Kohlmeyer and Kruer, [*Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1), with the signs incorporated in $m$. This fixes the identity ray class at every level. Arbitrarily translating each level separately could destroy the compatibility used below.

## Input from the division law

We use Proposition 5.1 and §5.4 of that preprint. Each $\alpha_m$ is normal over $K$. Write $P_{m,d}$ for **normalized** field trace to $L_d$, where $d\mid m$. Removing one sign or lowering a finite exponent from at least two gives $P_{m,d}\alpha_m=\alpha_d$. When $m=d\mathfrak p$ with $\mathfrak p\nmid d$, put $q=N\mathfrak p$ and $F=\operatorname{Art}_d(\mathfrak p)$. Then

$$
P_{m,d}\alpha_m=\frac{q-F^{-1}}{q-1}\alpha_d.
\tag{1}
$$

Indeed the average over the ray classes above the identity is the field average by reciprocity. In the Fourier expansion (37) this kills precisely the characters that fail to descend. Each surviving term acquires the factor for a newly introduced prime, as computed in §5.4. Equivalently among the $q$ division lifts, the one of lower annihilator contributes the inverse prime translate and the other $q-1$ give the generator average with equal multiplicities on the fibre. The factor in (1) would be lost by identifying the full division average with the field average.

## Theorem 1. A positive rational correction

For each finite prime $\mathfrak p\mid m$ write $m'$ for $m$ stripped of the entire $\mathfrak p$-part. In $\mathbf Q[G_m]$ let

$$
I=\ker(G_m\longrightarrow G_{m'}),\qquad
e_I=|I|^{-1}\sum_{h\in I}h,\qquad
T_{\mathfrak p,m}=e_I t,
$$

where $t$ lifts $\operatorname{Art}_{m'}(\mathfrak p)^{-1}$. Define

$$
C_{\mathfrak p,m}=(q-1)(q-T_{\mathfrak p,m})^{-1},\qquad
b_m=\left(\prod_{\mathfrak p\mid m}C_{\mathfrak p,m}\right)\alpha_m,\qquad
a_m=b_m/n_m.
$$

Then $b_m$ is a rational convex combination of the orbit, independent of all lifts, and is normal. The $b_m$ agree under normalized traces. The $a_m$ agree under ordinary traces. There is a unique extension of the latter family to every finite abelian extension $E/K$ in the chosen closure, given by

$$
a_E=\operatorname{Tr}_{L_m/E}(a_m)\quad(E\subseteq L_m).
$$

Every $a_E$ is normal. Thus the construction supplies the input for the simultaneous complete normality and duality theorem in [Normal](Normal.md).

**Proof.** Multiplication by any member of $I$ fixes $e_I$. Hence $T=T_{\mathfrak p,m}$ is independent of the lift. If $d$ is the order of $t$ modulo $I$, then $T^{d+1}=T$. A finite expression for the correction is

$$
C_{\mathfrak p,m}=\frac{q-1}{q}
\left(1+\frac{T}{q^d-1}\sum_{i=0}^{d-1}q^iT^{d-1-i}\right).
\tag{2}
$$

Multiplication by $q-T$ telescopes to $q-1$. Each power of $T$ has nonnegative coefficients of sum one, and augmentation of (2) is one. In particular the product is a unit and preserves normality, since the orbit map $\mathbf Q[G_m]\to L_m$ extends to a $K[G_m]$-module isomorphism $K[G_m]\simeq L_m$ at $\alpha_m$.

For a reduction $m\to c$ the image of $I$ is the corresponding kernel at $c$, taken to be trivial when $\mathfrak p\nmid c$. Indeed the ray sequence identifies $I$ with the image of the local units at $\mathfrak p$, and their reductions are surjective. The pushforward of a uniform subgroup average is uniform on its image. Frobenius on the stripped levels commutes with restriction. Thus $T$ descends to the corresponding $T$ when the prime remains, and to inverse Frobenius when it disappears. Corrections specialize accordingly by uniqueness of inverses.

Normalized trace intertwines the group algebra actions via restriction. In a one-step reduction all surviving factors therefore commute through the trace, while the disappearing factor cancels (1). This proves normalized compatibility, and $n_m/n_c=[L_m:L_c]$ gives ordinary compatibility. Any two ambient moduli divide their least common multiple. Transitivity of trace gives independence, and class field theory gives existence of an ambient modulus. The traces of a normal basis along distinct cosets are sums of disjoint subsets of the basis and hence independent. This proves normality and uniqueness. $\square$

## Theorem 2. Rigidity and conditioning

Among compatible corrections preserving the trivial character and acting by $(q-1)/q$ on the characters ramified at $\mathfrak p$, the local factor is forced if its projection to the stripped level must invert (1). Moreover for every character $\chi$ of $G_m$,

$$
\prod_{\mathfrak p\mid m}\frac{N\mathfrak p-1}{N\mathfrak p+1}
\ \le\
\left|\chi\left(\prod_{\mathfrak p\mid m}C_{\mathfrak p,m}\right)\right|
\ \le 1 .
$$

The same lower and upper bounds hold for the singular values in the Euclidean group basis.

**Proof.** Characters nontrivial on $I$ kill $e_I$, so their local multiplier is $(q-1)/q$. The other characters factor through $G_{m'}$ and have multiplier $(q-1)/(q-\chi(t))$. These two sets exhaust the character table and force the factor by Fourier inversion. The triangle inequalities give the bounds. The unitary Fourier transform diagonalizes convolution, giving the last assertion. $\square$

The normalization on ramified characters is a choice. Positivity and the finite formula (2) explain its usefulness. The estimates control only the change of orbit coordinates. They do not estimate the precision required to evaluate the original analytic functions.
