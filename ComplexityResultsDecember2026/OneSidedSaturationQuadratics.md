# One-sided saturation formula for bipartite quadratic query complexity

**Status.** Self-contained informal theorem; no Lean kernel audit. This sufficient condition includes every full-column-rank biadjacency matrix and also many rank-deficient graphs.

Let \(G=(L\sqcup R,E)\) be bipartite with \(|L|=a\), \(|R|=b\), and biadjacency matrix \(B\in\mathbb F_2^{a\times b}\). For arbitrary linear coefficient vectors \(s_L,s_R\), put
\[
f(x_L,x_R)=x_L^\mathsf T Bx_R+s_L^\mathsf T x_L+s_R^\mathsf T x_R
\]
and \(W_L=\max_{z\in\mathbb F_2^b}\operatorname{wt}(s_L+Bz)\).

**Theorem.** If \(\mathbf1_R+s_R\in\operatorname{im}B^\mathsf T\), then
\[
s(f)=D(f)=C(f)=bs(f)=b+W_L.
\]
The symmetric formula holds after swapping \(L,R\): if \(\mathbf1_L+s_L\in\operatorname{im}B\), then the common value is \(a+\max_{z\in\mathbb F_2^a}\operatorname{wt}(s_R+B^\mathsf T z)\).

**Proof.** The two sensitivity halves depend on independent inputs, so in general \(s(f)=W_L+W_R\), where \(W_R=\max_{z\in\mathbb F_2^a}\operatorname{wt}(s_R+B^\mathsf T z)\). Under the hypothesis, \(W_R=b\). Query all \(b\) variables in \(R\) first. Once their values are \(x_R=z\), the residual function on \(L\) is a linear parity with coefficient vector \(s_L+Bz\), and hence can be determined with exactly its Hamming weight in further queries. This gives \(D(f)\le b+W_L\).

At an input \((x_L,z)\), the vector of sensitive singletons on \(L\) is \(y_L=s_L+Bz\), and on \(R\) it is \(y_R=s_R+B^\mathsf T x_L\). Choose \(z\) attaining \(W_L\). The hypothesis supplies an \(x_L\) with \(B^\mathsf T x_L=\mathbf1_R+s_R\), so \(y_R=\mathbf1_R\). This input has \(b+W_L\) sensitive singleton bits. Thus \(s(f)=b+W_L\), and the universal inequalities \(s(f)\le bs(f)\le C(f)\le D(f)\) prove equality. The swapped formula is identical. \(\square\)

**Full-rank corollary.** If \(B\) has full column rank, then \(B^\mathsf T\) is surjective. The theorem applies for every choice of \(s_L,s_R\), with no restriction on cycles, connectivity, or the size difference \(a-b\).


**Evasiveness boundary in the full-rank class.** Under the full-column-rank corollary, \(D(f)=a+b\) exactly when \(W_L=a\), equivalently when the linear system \(Bz=\mathbf1_L+s_L\) is solvable. Thus deciding whether such a quadratic is evasive is polynomial-time by binary Gaussian elimination, even though computing its exact depth is NP-hard in this class.

**Scope.** The condition guarantees an all-sensitive vector on one queried side. When neither side condition holds, this proof gives an upper bound but no matching sensitivity witness; some such cases still satisfy \(D=C=bs\) by other methods.
