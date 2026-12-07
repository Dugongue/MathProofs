# Exact length spectra for commuting tensor networks

One fixed rational matrix-product bulk and one fixed right boundary yield a family of states with a computable left boundary indexed by a program and a sign. Every state is positive definite, invariant under permutations of its internal sites, and maximally mixed on every proper marginal. The arithmetic index problems for entanglement at some, all, infinitely many, and all sufficiently large lengths are respectively Σ⁰₁-, Π⁰₁-, Π⁰₂-, and Σ⁰₂-complete. The same statement holds for corner entanglement on square PEPS grids with fixed rational tensors except at one corner. Each state has at most one histogram of internal letter counts supporting negative-partial-transpose entanglement. Matrix blocks with that histogram can occur with multiplicity because their words and keys remain distinct.

## Exact spectra

Let \(W_e\subseteq\mathbb N\) be the \(e\)-th computably enumerable set in a standard enumeration. By the singlefold representation theorem applied to \(\{(e,n):n\in W_e\}\), there is a fixed integer polynomial \(P(e,n,w)\) such that \(P(e,n,w)=0\) has one complete natural tuple \(w\) exactly when \(n\in W_e\), and has none otherwise. Here and below \(\mathbb N\) includes zero. This is Theorem 1.1 of Cantone and Omodeo. [Canonical Height Quotients and Exact Witness Transfer](https://arxiv.org/html/2611.38234v1#S6)

Write \(y=(n,w)\in\mathbb N^d\) with \(d\ge1\). The Cantor polynomial \(p(a,b)=(a+b)(a+b+1)/2+b\) is a bijection \(\mathbb N^2\to\mathbb N\) since it fills consecutive disjoint intervals indexed by \(a+b\). It also satisfies \(p(a,b)\ge a+b\). Starting with the identity for \(d=1\) and iterating \(p\), let \(h(y)\) be one plus the resulting bijection. Then \(h\) is a rational polynomial and a bijection from \(\mathbb N^d\) to positive integers, with \(h(y)\ge 1+\sum_i y_i\).

An internal word on the alphabet \(\{0,\dots,d\}\) gives a histogram \(k=(k_0,\dots,k_d)\), length \(m=\sum_i k_i\), and \(y=(k_1,\dots,k_d)\). The first count supplies the unique padding \(k_0=m-\sum_i y_i\). Clear the denominators of \(m-h(y)\) with a fixed positive integer to obtain an integer polynomial \(Q(m,y)\). Define
\[
J_e^+(k)=1-2P(e,y)^2-2Q(m,y)^2,\qquad
J_e^-(k)=P(e,y)^2(1-2Q(m,y)^2).
\]
Since \(P\) and \(Q\) have integer values, \(J_e^+>0\) exactly when \(Q=0=P\), while \(J_e^->0\) exactly when \(Q=0\) and \(P\ne0\). Every \(m\ge1\) has exactly one feasible histogram with \(Q(m,y)=0\), by bijectivity and the padding inequality. Thus the two positive length sets form a partition of \(\mathbb N_{\ge1}\), and \(n\mapsto h(n,w)\) is a bijection from \(W_e\) to the positive length set for \(J_e^+\).

## A fixed commuting rational bulk

Choose a common degree bound \(D\) for the histogram polynomials and a fixed \(\beta=2^{D+1}\). If \(L_e^\pm\) is one plus the sum of absolute coefficients of \(J_e^\pm\), then \(|J_e^\pm(k)|\le L_e^\pm m^D\) at every \(m\ge1\). Hence
\[
\varepsilon(k)=\frac{J_e^\pm(k)}{8L_e^\pm\beta^m}
\quad\text{satisfies}\quad
|\varepsilon(k)|\le 2^{-m}/8.
\]
Let \(v(k)\) list the monomials in \(k\) of degree at most \(D\). The fixed rational matrices \(A_a\) for \(v(k+e_a)=A_a v(k)\) commute by the binomial theorem. The row \(c_{e,\pm}\) of coefficients of \(J_e^\pm/(8L_e^\pm)\) therefore yields \(\varepsilon(k)=\beta^{-m}c_{e,\pm} A_{a_1}\cdots A_{a_m}v(0)\).

Place a qubit at each end. Use the real Pauli matrices \(X,Z\) and \(W=XZ\). The two-qubit block is
\[
\tau(\varepsilon)=\tfrac14\bigl[I\otimes I+
(1/3+\varepsilon)X\otimes X+W\otimes W/3+Z\otimes Z/3\bigr].
\]
Its eigenvalues are \((2+\varepsilon)/4,(2/3+\varepsilon)/4\), and \((2/3-\varepsilon)/4\) twice. They are positive on our interval. Writing \(W\otimes W=-Y\otimes Y\), the partial transpose has singlet eigenvalue \(-\varepsilon/4\). When \(\varepsilon\le0\), the three absolute Pauli coefficients sum to \(1+\varepsilon\le1\). Then \(\tau\) is a convex combination of \(I\otimes I/4\) and the separable states \((I\otimes I\pm \sigma\otimes\sigma)/4\), each a mixture of product eigenstates of its Pauli matrix. The two one-qubit marginals are always maximally mixed.

Use a classical flag \((a,g)\) at every internal site with the letter \(a\) and a key \(g=(u,v)\in(\mathbb Z/2)^2\). For a flag word dress \(\tau(\varepsilon(k))\) on the right qubit by conjugating with \(X^{\sum u}Z^{\sum v}\). Assemble the blocks with uniform probability \(q^{-m}\), where \(q=4(d+1)\), in their orthogonal flag-word basis. The resulting density matrix is rational and positive definite. If any \(\varepsilon(k)>0\), partial transpose on the left qubit has a negative eigenvalue in that block. If every \(\varepsilon(k)\le0\), expanding the separable endpoint blocks with product flags shows full separability. A missing endpoint leaves its counterpart maximally mixed. A missing internal site sums over a uniform key and kills every nonidentity Pauli term. These observations give all claimed proper marginals. The histogram and the sum of the keys are permutation invariant, so the internal sites are permutation invariant.

For the matrix product representation, let \(\chi_R(g)\in\{-1,1\}\) be the conjugation sign on \(R\in\{X,Z,W\}\) for the key \(g\). Use the physical-diagonal bulk matrices
\[
T_{a,g}=q^{-1}\operatorname{diag}\left(1,\chi_W(g),\chi_Z(g),\chi_X(g),\chi_X(g)A_a/\beta\right).
\]
All off-diagonal physical entries are zero. The left boundary at endpoint matrix entry \(ij\) is \((\delta_{ij}/4,W_{ij}/12,Z_{ij}/12,X_{ij}/12,X_{ij}c_{e,\pm}/4)\). The right boundary at entry \(r\ell\) is the column with blocks \((\delta_{r\ell},W_{r\ell},Z_{r\ell},X_{r\ell},X_{r\ell}v(0))\). Their contraction yields exactly the flagged matrix. The matrices \(T_{a,g}\) commute, and their coefficients, the right boundary and the sizes of all tensors are fixed. The bond dimension is at most \(4+\binom{d+1+D}{D}\).

## Classification

Entanglement across the left qubit versus the rest is decidable uniformly at each finite length by evaluating the integer sign condition over the finite set of histograms. Quantifying the length with \(\exists m\), \(\forall m\), \(\forall M\,\exists m\ge M\), and \(\exists M\,\forall m\ge M\) gives the four class upper bounds. Nonemptiness of \(W_e\) is Σ⁰₁-complete and gives existence of an entangled length for \(+\). Emptiness is Π⁰₁-complete and gives entanglement at all lengths for \(-\). Infinitude is Π⁰₂-complete and gives infinitely many entangled lengths for \(+\). Finiteness is Σ⁰₂-complete and gives cofinite entanglement for \(-\). These facts give the many-one lower bounds with the same fixed bulk.

For completeness, the standard infinitude reduction uses the normal form \(\forall j\,\exists s\,R(e,j,s)\) with computable \(R\). At stage \(t\) enumerate every \(k\le t\) for which each \(j\le k\) has a witness \(s\le t\). This gives infinitely many \(k\) exactly when the normal form holds. The finite-set class is its complement. For nonemptiness, a simulator enumerates one number when the supplied program halts and otherwise none.

## Square grids

Use \(Q(m,y)\) from \(m+2-(h(y)+1)^2\), clearing its denominators as before. On an \(n\times n\) grid, \(n\ge2\), there are \(m=n^2-2\) internal flags. Thus the unique feasible histogram with \(Q=0\) is indexed by \(h(y)=n-1\). Padding is nonnegative because \(n^2-2\ge n-1\ge\sum_i y_i\). The resulting entangled grid sizes for \(+\) are bijective to \(W_e\), and \(-\) accepts their complement among \(n\ge2\).

To realise the matrix product on the grid, use horizontal forward and return channels of the original bond size. Downward bonds have that bond size only in the first column and dimension one elsewhere. Each interior flag site applies its \(T_{a,g}\) on the forward channel and the identity on the return channel. The right edge applies \(T_{a,g}\) and sends the result back on the return channel. A left-edge flag site applies \(T_{a,g}\) from the incoming vertical channel to the horizontal forward channel and carries the horizontal return channel downward unchanged. The top-left corner supplies the left boundary and passes the first return channel down. The bottom-left corner sends its vertical input to the forward channel and contracts its return with the right boundary. The two horizontal channels can be represented by a tensor product of forward and return bond spaces of dimension \(\chi^2\). On each row the first component carries the forward contraction, and the second carries the return contraction. This gives the stated matrix product over all \(n^2-2\) flags. The same upper and lower bounds therefore hold for the square-grid index problems.

## Verification and antecedents

The argument is an informal proof. The singlefold arithmetic input is the published preprint theorem cited above. Earlier fixed-commuting-bulk constructions in this project provided the polynomial sign encoding and exact Cantor pairing readout. The new deduction uses singlefoldness to make that exact readout preserve infinitude and finiteness, and uses the complementary readout for cofinite entanglement in the same architecture. The count statement is about accepting letter histograms. When a histogram is accepted, every permutation of its letters and every assignment of the Pauli keys carries a negative block, so the multiplicity of the negative eigenvalue is \(4^m m!/\prod_{i=0}^d k_i!\).
