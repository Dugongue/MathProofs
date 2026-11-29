# An elementary proof of the truncated Jacobi determinant theorem

Set \(Q(i,j)=i^2+5ij+5j^2\). For odd \(m\ge5\), let \(H_m\) have entry
\((Q(i,j)/m)\), the Jacobi symbol, with rows and columns indexed by
\(\mathbb Z/m\mathbb Z\). Let \(H_m^\circ\) delete \(0,1,-1\).

If \(m\equiv13,17\pmod{20}\) is a sum of two squares, then
\(\det H_m^\circ=0\). If \(m\equiv11,19\pmod{20}\), then
\(\gcd(\det H_m^\circ,m)\ne 1\).
These statements for \(m=2n+1\) are the two conjectures in OEIS A372394.
Guo Li and Xiaojun Yan proved them in Theorem 1.1(f). The proof below gives
an elementary replacement for the coefficient vanishing in their argument.
[OEIS A372394](https://oeis.org/A372394) ·
[Li and Yan, arXiv:2608.08509](https://arxiv.org/abs/2608.08509)

## The quarter coefficients

Let \(p\) be a prime in one of the four classes \(11,13,17,19\bmod20\).
Write \(M=(p-1)/2\), \(s=\lfloor p/4\rfloor\),
\(q(T)=T^2+5T+5\), and \(f(X)=Xq(X^2)\). We prove that the coefficients
of \(T^s\) and \(T^{p-1-s}\) in \(q(T)^M\) vanish over \(\mathbb F_p\).

For the first coefficient put \(t=M\bmod2\) and \(N=p-1\). For the
second put \(t=1-(M\bmod2)\) and \(N=2p-1\). In each case the desired
coefficient equals the coefficient \(c_N\) of
\(P(X)=X^t f(X)^M=\sum_{d=0}^{B}c_dX^d\), where \(B=5M+t\).
Indeed the exponents are \(M+t+2s\) and \(M+t+2(p-1-s)\), respectively.

In \(\mathbb F_p[U]\) form the polynomial
\[
 G(U)=\sum_{d=0}^{B} c_d U^{B-d}(1+U^2)(1-U^2)^d.
\]
Its coefficient in degree \(B-N\) is \(c_N\). Terms \(d<N\) cannot
contribute. For \(d\ge N\), only the coefficient in degree \(d-N\) of
\(W_d=(1+U^2)(1-U^2)^d\) matters. With \(V_d=(1-U^2)^{d+1}\), the
product rule gives
\[
 (d+1)W_d=(d+1)V_d-U V_d'.
\]
In degree \(d-N\), the right-hand side is \((N+1)[U^{d-N}]V_d=0\).
Thus the contribution vanishes whenever \(p\nmid d+1\). Since \(B+1<3p\),
the only remaining indices are \(p-1\) and \(2p-1\). In the first case
\(P\) is even, so \(c_{2p-1}=0\). In the second case \(p-1<N\).
Finally, \(W_N\) has constant term \(1\).

The degree-five Dickson identity
\[
 f(U^{-1}-U)=U^{-5}-U^5
\]
follows by expansion. Consequently
\[
 G(U)=U^B(1+U^2)P(U^{-1}-U)
      =(1+U^2)(1-U^2)^t(1-U^{10})^M.
\]
The first two factors give \(1+U^2\) for \(t=0\), and \(1-U^4\)
for \(t=1\). Thus a nonzero coefficient in degree \(B-N\) requires
\(B-N\) or \(B-N-(2+2t)\) to be divisible by ten.

| \(p\bmod20\) | First extraction residues | Second extraction residues |
| --- | --- | --- |
| 11 | 6, 2 | 4, 2 |
| 13 | 8, 6 | 6, 2 |
| 17 | 4, 2 | 8, 4 |
| 19 | 8, 4 | 8, 6 |

Both extracted coefficients vanish.

## Prime kernels

Put \(s'=p-1-s\). For \(e=s,s'\), the vector \(w_e(j)=j^e\)
is in the kernel of \(H_p\) over \(\mathbb F_p\). To see this,
write \(q(T)^M=\sum_u a_uT^u\). Euler's criterion gives the matrix entry
\(Q(i,j)^M=\sum_u a_u i^u j^{p-1-u}\), including when \(i\) or \(j\) is
zero. The \(e\)-th power vector sends its \(i\)-th row to
\[
 \sum_u a_u i^u\sum_{j\in\mathbb F_p}j^{p-1-u+e}.
\]
The inner sum is zero unless \(u=e\), when it is \(-1\), because the
exponents involved are positive and less than \(2(p-1)\).
The vanishing of \(a_e\) completes the argument.

The vector \(w_s-w_{s'}\) vanishes at \(0,1,-1\), since \(s,s'>0\)
and are the same parity. It is nonzero, by the root bound for the
polynomial \(X^s-X^{s'}\) of degree less than \(p\).

When \(p\equiv1\pmod4\), one also obtains an integer kernel vector.
Here \(s'=3s\). Choose \(c\in\mathbb F_p\) with \(c^2=-1\) and let
\(v(j)\) be \(1\) if \(j^s=c\), \(-1\) if \(j^s=-c\), and zero
otherwise. Fermat's theorem says a nonzero \(j^s\) is a fourth root
of unity. The factorization of \(z^4-1\) therefore gives
\(2c\,v(j)=j^s-j^{3s}\) in \(\mathbb F_p\). The integer vector
is nonzero and vanishes at \(0,1,-1\). Every integer row product
is divisible by \(p\), and its absolute value is at most \(p-1\),
since the zero coordinate contributes zero and the other \(p-1\)
terms have absolute value at most one. It is therefore zero over
\(\mathbb Z\).

## Composite moduli and the exact OEIS conventions

If \(m=p^2b\) for a prime \(p\) and \(m\ge7\), rows \(2\) and \(2+pb\)
both occur in \(H_m^\circ\). For each column their numerators differ
by a multiple of \(pb\). Factoring the denominator as \(p\cdot p\cdot b\)
by Jacobi multiplicativity makes each factor agree, so the rows
are equal and the integer determinant is zero.

Otherwise \(m\) is squarefree. In each of the stated progressions,
quadratic reciprocity gives
\((-5/m)=(-1/m)(m/5)=-1\). By multiplicativity, some prime \(p\mid m\)
has \((-5/p)=-1\). The same reciprocity formula shows that \(p\)
belongs to one of the four progressions under consideration.
In the sum-of-two-squares case every prime divisor of squarefree
\(m\) is \(1\bmod4\). If a prime \(3\bmod4\) divides a sum of two squares
then it divides both summands' square roots, which would force its
square to divide \(m\). Thus use the integer kernel in this case.
For the other case use the kernel over \(\mathbb F_p\).

Write \(m=pb\). If \(b=1\), the prime kernel restricts to \(H_m^\circ\).
Otherwise \(p\) and \(b\) are coprime. The Chinese remainder
identification makes \(H_m\) the tensor product \(H_p\otimes H_b\).
Tensor the chosen kernel with the vector supported only at zero
modulo \(b\). The resulting vector is nonzero and vanishes on the
three deleted indices. In the first case the truncated determinant
is zero over \(\mathbb Z\). In the second it is zero modulo \(p\), and
\(p\mid m\) proves the gcd claim.

For \(m=2n+1\), the kept indices \(2,\dots,m-2\) are exactly the
catalogue's \(\operatorname{Fin}(2n-2)\) indices shifted by two.
The classes \(n\equiv6,8\bmod10\) and \(n\equiv5,9\bmod10\) map to
the two corresponding classes modulo twenty for \(m\).
