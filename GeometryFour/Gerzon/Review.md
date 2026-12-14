# Independent internal check of the large-prime symmetry criterion

**Verdict.** The stated necessary conditions and Sylow restriction pass this review. They do not rule out an extremal configuration with no large prime symmetry. Priority has not been certified.

The projector basis gives the exact symmetric-square character, and the determinant-one lift in odd dimension is faithful and rational. Each moving orbit contributes a multiple of $p$ to the fixed Gram block because the orientation signs cancel. The off-diagonal congruence is $2s_{ij}\equiv q(n-3)\equiv q(t-3)$ modulo $p$. In the constant case the eigenvalue $p-q$ is even. The characteristic polynomial of $J+I$ over the field of two elements has zero as a root of multiplicity at most one. Thus that eigenvalue, if present, is simple. The row-sum bound and trace force the other integral root to be $-1$.

For $q\ge101$, the first trace estimate implies $u<1.22q$, for which $u(u-1)/(q^2-u)<1.51$. In the long interval $u>p$ gives $t>0$, justifying $c=(n-t)/p<q^2/p$. Thus $q/p>0.86$ and $b<0.82\sqrt q$. Both $t$ and $b^2-2$ lie in $(0,p)$, so their congruence is an equality. Now $f$ is odd. The triangle product determines the switched edge sign, with the two admissible values $s_0\pm p$ giving opposite signs. The identity

$$s_0^2+4(f-1)=b^2(t+1)^2/4$$

gives the claimed discriminant on the perpendicular subspace. In the even case $R$ is even and $R/q<0.82(1.5+1/\sqrt{101})/2<0.66$. A square discriminant forces $R=p\pm1$. Otherwise conjugate multiplicities force the impossible row sum in the proof. The central fixed-line argument and the separate rational dimension bound at $p=5$ also check.

I ran the supplied checker and independently enumerated the small parameters by looping over $1\le c<q$ first, then primes through $1+\lfloor n/c\rfloor$. I lifted the single modular residue of $s$ to the allowed interval with parity and tested multiplicities $1\le m<f$ using

$$(f-2m)^2(s^2+4(f-1))=f^2s^2,\qquad (f-2m)s\ge0.$$

There were 46, 41, 24 and 36 survivors at traces 0, 1, 2 and 3 respectively, giving 147 in total. The dimension-119 row agrees.

## Reviewed source hashes (SHA-256 published files with LF line endings)

- Proof.md — `09f7f1d8f9eef62d90c9f9414d655781db17c3bed009b42a3747b6d9a8de02d9`
- Check.py — `ab695145c1560c522468f0114a37ccd54278f6ea4aae3a9e17345c46f73f3b36`
