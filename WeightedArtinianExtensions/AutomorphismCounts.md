# Counting automorphisms over finite local coefficient algebras

Let \(k=\mathbb F_Q\) have characteristic \(p\). Let \(R\) be a finite commutative local \(k\)-algebra with residue field \(k\) and maximal ideal \(\mathfrak m\). Give the variables of \(A=k[x_1,\ldots,x_n]/(x_1^{a_1},\ldots,x_n^{a_n})\), \(a_i\ge2\), any positive integer weights \(w_i\). We count all \(R\)-algebra automorphisms of \(A_R=R\otimes_k A\) reducing to the identity on \(A\). These are transporters from an algebra to itself over a prescribed residue isomorphism. The count above any fixed residue automorphism is the same by composing with its constant lift.

**Theorem.** Put \(L_i=p^{v_p(a_i)}\), \(N=\prod_i a_i\), \(N_i=N/a_i\), \(H_i=\prod_{j\ne i}\lceil a_j/L_i\rceil\), and \(\mathfrak m[L]=\{b\in\mathfrak m:b^L=0\}\). The count is
\[
 \prod_i |\mathfrak m|^{\,N-H_i}\ |\mathfrak m[L_i]|^{\,H_i}.
\]
For the descending weight filtration, the index of the filtration-preserving subgroup in this identity fibre is
\[
 \prod_i |\mathfrak m|^{\,U_i-V_i}\ |\mathfrak m[L_i]|^{\,V_i}.
\]
Here \(U_i\) counts monomials in the variables other than \(x_i\) within the usual truncations and of weight less than \(w_i\); \(V_i\) counts the same monomials satisfying \(L_i\alpha_j<a_j\) at every other variable. Both counts include the constant monomial. Thus the answer distinguishes weight-lowering translations which survive indefinitely in a coefficient direction from those cut off by a Frobenius power. For general background on automorphism schemes of truncated algebras see [The structure of Frobenius kernels for automorphism group schemes, §10](https://msp.org/ant/2023/17-9/ant-v17-n9-p04-p.pdf).

**Proof.** Write each image uniquely as the sum of terms divisible by \(x_i\) and terms independent of \(x_i\), namely \(x_i u_i+b_i\). In the first part the leading residue is \(x_i\), so we can choose \(u_i\equiv1\bmod\mathfrak m\). Count the divisible part itself, to avoid counting choices of \(u_i\) in the annihilator of \(x_i\). There are \(|\mathfrak m|^{N-N_i}\) possible divisible parts. The other part is in \(\mathfrak m A_{R,\hat i}\), where the hat omits \(x_i\).

Write \(a_i=L_i h_i\) with \(p\nmid h_i\). The equation on the image is precisely \(b_i^{L_i}=0\). Indeed the \(a_i\)-th power equals \((x_i^{L_i}u_i^{L_i}+b_i^{L_i})^{h_i}\). If \(c=b_i^{L_i}\ne0\), take its first nonzero component in the finite \(\mathfrak m\)-adic filtration, say at depth \(j\ge1\). Modulo \(\mathfrak m^{j+1}\) the sole surviving term is \(h_i x_i^{a_i-L_i} c\). It is nonzero because \(c\) involves no \(x_i\) and the remaining \(x_i\)-exponent is below \(a_i\). If \(c=0\) the equation follows directly. Any tuple satisfying these independent equations gives an endomorphism, which is invertible since its reduction is the identity and \(A_R\) is finite free.

The Frobenius power of \(b_i\) is the sum of the powers of its terms. For exactly \(H_i\) monomials the powered monomial survives, and these powers are distinct basis elements. Their coefficients must lie in \(\mathfrak m[L_i]\); the other coefficients are arbitrary in \(\mathfrak m\). Multiplication of the counts gives the formula. Filtration preservation requires all the independent coefficients of weight below \(w_i\) to vanish. No divisible term has such a weight. Counting the excluded choices gives the index. The resulting automorphisms map each filtration step onto itself since it is finite.

**Congruence growth.** For \(R=k[t]/t^r,\ r\ge1\), the first count is \(Q^{E(r)}\), where
\[
 E(r)=nN(r-1)-\sum_i H_i\left\lfloor(r-1)/L_i\right\rfloor.
\]
Indeed \(|\mathfrak m|=Q^{r-1}\) and \(|\mathfrak m[L]|=Q^{r-\lceil r/L\rceil}\). Successive exponent increments are \(nN-\sum_{L_i\mid r}H_i\) and have **least period** \(L=\max_i L_i\). They attain their minimum precisely at multiples of \(L\), since all \(H_i>0\) and all \(L_i\) are powers of the same prime. Thus \(E(r+L)-E(r)=nNL-\sum_i H_i L/L_i\) for all \(r\). This gives an exact growth law from the first level for this nonlinear transporter. In \(A=k[x]/x^p\) the increment is \(p-1\) at multiples of \(p\) and \(p\) elsewhere.

**Infinitesimal interpretation.** Over dual numbers a residue-identity algebra automorphism is \(1+\epsilon D\) for a unique derivation \(D\). Consequently the base-\(Q\) logarithm of the filtration index is exactly the dimension of the space of strictly negative derivations in this example. For general local \(R\) the preceding formula refines this tangent dimension at every order. In particular all identity lifts preserve the filtration if \(p\) divides none of the \(a_i\).

More generally, let \(C\) be any connected finite-dimensional positively graded \(k\)-algebra with zero negative derivations. Every residue-identity automorphism of the constant algebra \(C_R\) preserves its descending weight filtration for every such \(R\). To see this, lift inductively through the layers \(\mathfrak m^j/\mathfrak m^{j+1}\). Choose \(k\)-linear splittings of the coefficient layers and write the automorphism as the identity plus coefficients in successive depths. If all earlier coefficients preserve weights in the filtration sense, each negative homogeneous component of a depth-\(j\) coefficient satisfies Leibniz: in the multiplicativity identity the products of earlier corrections have nonnegative weight shift and the depth-zero term is the identity. Pair with linear functionals on the coefficient layer to obtain ordinary negative derivations of \(C\). They all vanish. Induction proves the assertion, and the dual-number case gives the converse. Thus any sufficient degree, level or separability test for vanishing supplies a filtration theorem for every order of thickening.

**Finite local points of the flat pencil.** For the [plane pencil](SmallCharacteristic.md) take \(R=k[z]/z^\ell\) and set \(T=z^j,\ 0\le j\le\ell\). Write \(s=p^{v_p(N)}\) in the notation of that construction. Its group of automorphisms inducing the identity for the increasing weight filtration on the associated graded has exactly
\[
 Q^{(q-a)\min(j,\ell-\lceil\ell/s\rceil)}
\]
elements. Indeed fixing \(y\), the allowed images of \(x\) are \(x+\sum_{u=a}^{q-1}c_u y^u\) with \(Tc_u=c_u^s=0\). Each \(c_u\) independently belongs to the ideal generated by \(z^{\max(\ell-j,\lceil\ell/s\rceil)}\). In particular all field-valued counts can agree while counts on the nilpotent thickenings recover the jump.
