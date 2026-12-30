# A rational matrix root lemma

Let $p$ be an odd prime. For $A\in\mathrm{GL}_d(\mathbb Q)$ with $d<p-1$ there is at most one rational matrix $B$ with $B^p=A$. Existence and the root can be determined deterministically in time polynomial in $p$ and the input bit length.

For any nonzero algebraic number $\mu$ of degree at most $d$ put $\lambda=\mu^p$, $F=\mathbb Q(\mu)$ and $E=\mathbb Q(\lambda)$. Let $a=[F:E]$. Then $N_{F/E}(\mu)^p=\lambda^a$. Choose integers $b,c$ with $ab+pc=1$. The element $\gamma=N_{F/E}(\mu)^b\lambda^c$ of $E$ satisfies $\gamma^p=\lambda$. Thus $\mu/\gamma$ is a $p$th root of unity in $F$. Since $[F : \mathbb Q]<p-1$, it must be one. In particular $\mu\in E$. Two such roots of the same $\lambda$ therefore lie in the same small field and coincide.

Factor $\chi_A(X^p)$ over the rationals and let $f$ be the product of all distinct irreducible factors of degree at most $d$. This uses [Lenstra, Lenstra and Lovász](https://doi.org/10.1007/BF01457454). If $d>0$ and $f=1$, no root exists. Otherwise put $D=f^d$ and $s=\deg D$. Any candidate $B$ satisfies $D(B)=0$ by its characteristic polynomial, since every eigenvalue has degree at most $d$ and its $p$th power is an eigenvalue of $A$.

The residues $1,X^p,\ldots,X^{p(s-1)}$ form a basis modulo $D$. Indeed, if $D$ divides $Q(X^p)$, then $Q$ vanishes with multiplicity at least $d$ at every $\mu^p$ for $f(\mu)=0$. The derivative of the power map is nonzero at these roots, and all the images are distinct by the field argument. Hence a nonzero $Q$ has degree at least $s$.

Solve the rational linear system $X=Q(X^p)\bmod D$ with $\deg Q<s$. Necessarily $B=Q(A)$. Check this candidate by powering. All degrees are polynomial in $p,d$, and reduction of powers uses polynomially many iterations of the same rational companion matrix, hence polynomial bit lengths. The linear solve and evaluation also have polynomial bit complexity by determinant bounds. Dimension zero is immediate.

At dimension $p-1$ even the identity has both an identity root and a companion matrix of the $p$th cyclotomic polynomial as a root. Invertibility matters as well, since nonzero nilpotents can have zero $p$th power.
