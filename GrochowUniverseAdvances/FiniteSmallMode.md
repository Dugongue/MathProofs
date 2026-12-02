# Sparse PC+INV when only one tensor mode has field equations

Let \(F=\mathbb F_q\). For tensors \(A,B\) of format \(a\times b\times k\) that are nonisomorphic over \(F\), take the original cubic action equations and named inverse equations. Add \(z_{ij}^q-z_{ij}=0\) only for the entries of the forward \(k\times k\) third-mode map \(Z\). Then these equations have an expanded sparse PC+INV refutation of size
\[
 q^{O(k^2)}(a+b+k+1)^{O(1)}.
\]
The monomial count charges every line, matrix annotation, and premise reference. For fixed \(q,k\) this gives a polynomial sparse bound. The prior bounded-mode result gives polynomial-size circuit IPS for fixed \(k\) even on the \(\log q\) scale. The present result derives expanded proofs in PC+INV, with dependence on \(q\) as displayed. [Earlier circuit IPS result](https://github.com/Dugongue/MathProofs/blob/main/ExactMatrixProofDegrees/FiniteModeIPS.md)

For \(t\in F\) use the univariate selector \(L_t(x)=1-(x-t)^{q-1}\). It equals \(1\) at \(t\) and \(0\) at all other field elements. Thus \(\sum_t L_t(x)=1\) as a polynomial of degree at most \(q-1\), and
\[
(x-t)L_t(x)=-(x^q-x).
\]
Moreover \(L_t^2-L_t=-L_t(x)(x-t)^{q-1}\), so the idempotence equation has a certificate using the same field equation. For each \(\xi\in F^{k\times k}\) put \(e_\xi(Z)=\prod_{ij}L_{\xi_{ij}}(z_{ij})\). Their sum is exactly \(1\). Telescoping product factors certifies \(e_\xi^2=e_\xi\), and each \(e_\xi(z_{ij}-\xi_{ij})\) follows directly from the corresponding field equation. All this lives in the \(k^2\) small variables with degree \(O(k^2q)\).

On the branch \(Z=\xi\), first substitute the constant matrix via the branch linear equations, by entrywise multiplication and addition. If \(\xi\) is singular, a nonzero constant row in its left kernel applied to \(ZZ'=I\) gives a constant nonzero entry. If \(\xi\) is invertible, the cubic equations now compare fixed matrix tuples by left-right equivalence. The prior directed-quiver PC+INV proof applies to this comparison. Its algebraic premise is nonisomorphism over the coefficient field itself, which follows because otherwise the fixed third-mode map and the two left-right maps give an isomorphism over \(F\). The proof prepares the forward and reverse maps by constant linear projection onto Hom spaces, takes the mismatched corner ranks in the semisimple quotient of their joint endomorphism algebra, and uses one inversion on a padded rectangle. This uses polynomial sparse size and absolute constant degree outside the selector variables. [Fixed quiver inversion proof](https://github.com/Dugongue/MathProofs/blob/main/MatrixInverseAxioms/InversionRule.md)

Gate the branch by \(e_\xi\) to derive \(e_\xi=0\). For an inversion from \(UV=I\), use \(I+e_\xi(U-I)\), \(I+e_\xi(V-I)\) and expand their product as \(I+e_\xi(UV-I)+(e_\xi^2-e_\xi)(U-I)(V-I)\). The reversed product gives the gated reversal. The gate is in the small variables alone. Every line and annotation after gating has bounded large-variable degree and small-variable degree \(O(k^2q)\). The number of monomials in the latter is at most \(\binom{O(k^2q)+k^2}{k^2}=(O(q))^{O(k^2)}\), and each monomial multiplication is a sequence of \(O(k^2q)\) legal variable multiplications. The number and sides of all annotated matrices and premise lists per branch are polynomial in the large format. Summing over \(q^{k^2}\) branches still gives the stated size. Summing the derived selectors gives the refutation.

This proof also works from either named inverse direction at each mode by first using one block-diagonal substitution to derive the missing products. It is a written proof in the stated sparse model.
