/-!
# Exact logspace counting of skew tableaux beyond factorial-size ranks

Given unary partitions \(\mu\subseteq\lambda\), let \(N\) be the total input length and \(d\) the Durfee rank of \(\mu\). For each fixed positive integer \(C\), the function returning the number of standard tableaux of shape \(\lambda/\mu\) on the domain
\[
\lceil\log_2(d+1)\rceil^2\le C\lceil\log_2(N+1)\rceil,
\]
and zero outside that domain, lies in deterministic logspace with a write-only output. In particular it lies in \(\#L\). This permits \(d\) up to \(2^{O(\sqrt{\log N})}\), with arbitrary outer Durfee rank and number of rows. Invalid inputs can be assigned zero. The question for unrestricted shapes is broader. [Gutiérrez–Ikenmeyer–Panova, Question 5.15](https://arxiv.org/html/2607.15881#S5.Thmde15)

## Small determinants with long entries

More generally, let a \(d\times d\) integer matrix have entries of polynomial bit length in \(N\) whose bits can be generated in FL from the input and their indices. Under the stated size constraint on \(d\), its exact signed determinant has an FL bit generator.

Choose a fixed polynomial bit bound \(B=B(N)\) with \(|\det M|< 2^{B-1}\), using \(|\det M|\le d!\max(1,\|M\|_\infty)^d\) where \(\|M\|_\infty\) here denotes maximum entry magnitude. Let \(S\) consist of the primes at most \(16B^2\). Trial division lists them in logarithmic space. There are at least \(B\) such primes: for even \(x\) the central binomial coefficient is at least \(2^x/(x+1)\) and at most \(x^{\pi(x)}\), since each prime contributes at most \(x\) by Legendre's formula. Substituting \(x=16B^2\) gives the required prime count. Their product \(T\) exceeds twice \(|\det M|\).

For a prime \(p\in S\), each input matrix entry can be reduced modulo \(p\) in FL by repeatedly asking for its bits and maintaining one residue of \(O(\log N)\) bits. The determinant modulo \(p\) admits a polynomial-size, logspace-uniform bounded-fan-in Boolean circuit of depth
\[
O\big(\log(d+1)\log(d+\log(N+1))\big).
\]
Here is the depth accounting. For each trailing principal block \(U\) of \(M\), write \(U\) in block form with first scalar entry \(a\), first row remainder \(R\), first column remainder \(C\), and next trailing block \(V\). The formal Schur complement gives
\[
\det(I-zU)=\det(I-zV)\big(1-a z-z^2R(I-zV)^{-1}C\big).
\]
This is an identity over \(\mathbb F_p[[z]]\), since \(I-zV\) has an inverse there. The second factor, truncated at degree \(d\), needs only \(RV^j C\) for \(0\le j\le d-2\). Compute all such powers independently by binary powering. Compute the product of the resulting \(d\) truncated series in a balanced tree, truncating after each multiplication. The coefficient of \(z^d\) is \((-1)^d\det M\). There are \(O(\log(d+1))\) sequential rounds of matrix multiplication and truncated convolution. All dimensions and lengths are \(O(d)\), and the repeated-power and product indices are logspace-uniform. This is the parallel structure underlying Berkowitz's construction. [Berkowitz, 1984](https://doi.org/10.1016/0020-0190(84)90018-8)

Each modular matrix entry or convolution coefficient is a sum of at most \(d+1\) products of integers with \(O(\log N)\) bits, reduced by a modulus of the same size. A uniform constant-depth threshold circuit computes it using iterated addition, multiplication and division. Each of its threshold gates can be replaced by a bounded-fan-in circuit of logarithmic depth in its input length. Indeed sum its input bits by carry-save addition followed by one carry-propagating sum and a comparison. The local bit circuit thus has depth \(O(\log(d+\log(N+1)))\) and polynomial size in \(d+\log(N+1)\). The wiring of the local operations is logspace-uniform. [Hesse–Allender–Barrington, Corollary 6.3](https://people.cs.rutgers.edu/~allender/papers/division.pdf)

The prescribed bound on \(d\) makes the total Boolean depth \(O(\log N)\). Evaluate one output bit by storing a branch path to the current gate and partial truth values along the path. Every gate index can be recomputed from the root and that path using the uniform wiring; input bits are generated as described above. This uses \(O(\log N)\) bits and expands at most polynomially many nodes. Hence the determinant residue modulo \(p\) is in FL.

For reconstruction, form \(T\) by FL iterated multiplication with the primes as virtual inputs. With \(t_p=T/p\), find \(b_p\) with \(b_p t_p\equiv 1\bmod p\) by a logspace scan; \(t_p\bmod p\) uses its generated bits. If \(r_p\) is the determinant residue, compute the least nonnegative residue of \(\sum_{p\in S} t_p b_p r_p\) modulo \(T\), and subtract \(T\) if it exceeds \(T/2\). The sum, products, divisions and bit generation use a fixed nesting of FL arithmetic transducers on polynomial-length virtual inputs. The centered representative is the true signed determinant by the bound on \(T\). This proves the general small-determinant statement.

## The reduced determinant for a skew shape

Remove trailing zeros from \(\lambda\), leaving length \(l\), and pad \(\mu\) to length \(l\). The empty shape is immediate. For \(1\le i,j\le l\), put
\[
a_i=\lambda_{l+1-i}+i-1,\qquad b_j=\mu_{l+1-j}+j-1,\qquad
P_h(t)=\prod_{k=0}^{h-1}(t-k),\qquad n=|\lambda|-|\mu|.
\]
Aitken's determinant formula is
\[
f^{\lambda/\mu}
=\frac{n!\det[P_{b_j}(a_i)]}{\prod_i a_i!}.
\]
The row and column reversals used to make the two index sequences increasing have net sign one. The entry convention \(P_h(a)=0\) for \(0\le a<h\) handles negative factorial indices.

The reference column degrees \(0,\dots,l-1\) give determinant \(\Delta=\prod_{i<j}(a_j-a_i)>0\) because the falling factorials are monic. The new degrees have \(d\) degrees \(k_1<\cdots<k_d\) at least \(l\), since \(b_j\ge l\) corresponds to a row of \(\mu\) hitting its diagonal box. They omit \(d\) degrees \(h_1<\cdots<h_d\) below \(l\). Let \(R_k\) interpolate \(P_k\) at the \(a_i\) in degree less than \(l\), and let \(c_{h,k}\) be its coefficient of \(P_h\). Replace reference column \(h_t\) by the evaluation vector of \(P_{k_t}\). In reference coordinates all unchanged columns are identity columns. Expanding along those columns leaves the determinant of \([c_{h_s,k_t}]\) at the missing positions. Moving the replaced columns to the end in the given order contributes sign
\[
(-1)^I,\qquad I=\sum_{t=1}^{d}\big(l-1-h_t-(d-t)\big).
\]

Lagrange interpolation and the \(h\)-th forward difference at zero give
\[
c_{h,k}=\frac{1}{h!}\sum_{s=0}^h(-1)^{h-s}\binom hs
\sum_{i=1}^l \frac{P_k(a_i)\prod_{j\ne i}(s-a_j)}{\prod_{j\ne i}(a_i-a_j)}.
\]
The common scaling \(D=\Delta(l-1)!\) clears all denominators because each signed product \(\prod_{j\ne i}(a_i-a_j)\) divides \(\Delta\). Every bit of \(M_{s,t}=D c_{h_s,k_t}\) is generated in FL by the displayed signed products and quotients, using polynomially many factors with \(O(\log N)\) bits and signed parallel arithmetic on polynomial-length virtual integers. The indices, partition validity and the displayed domain predicate are all computable with logarithmic-space counters. Apply the preceding determinant statement and form the exact integer quotient
\[
f^{\lambda/\mu}=
\frac{(-1)^I n!\Delta\det M}{D^d\prod_i a_i!}.
\]
When \(d=0\) interpret the empty determinant as one. All operations outside the \(d\times d\) determinant use a fixed nesting of FL arithmetic. This proves the deterministic logspace result without enumerating permutations of the Durfee index.

A nonnegative polynomial-output-length FL function is in \(\#L\): guess a binary integer of a fixed polynomial bit length and accept exactly when it is smaller than the generated output, comparing one bit at a time in logarithmic space. This gives the stated counting consequence. The characteristic polynomial construction is classical. The asserted extension is its modular-depth composition with the reduced tableau determinant under the displayed growing-rank bound.
-/
