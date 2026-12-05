# Exact degree-restricted border strength at prime-power size

For a fixed list of positive degrees \(d_j<n\), a length-\(r\) homogeneous strength layout of a degree-\(n\) form is a sum of products with factor degrees \(d_j,n-d_j\). In its geometric border one takes closure over an algebraic closure at fixed degrees.

**Theorem.** Let \(n=p^a\) be a prime power, and allow only layouts with \(p\nmid d_j\) for each product. The ordinary and geometric border homogeneous strength of \(\det_n\) with these allowed degrees are exactly \(n\), over every field. In particular, allowing every degree type except \(3+6\), the determinant of size nine has border strength nine.

In fact for general \(n\), a fixed geometric border layout of the determinant satisfies

\[
\sum_{j=1}^r p^{v_p(d_j)}\ge p^{v_p(n)}
\quad\text{for every prime }p\mid n.
\]

We show that the exterior Euler class of the selected factor line bundles survives specialization. Work over an algebraic closure \(k\). Model border membership by an integral family over a discrete valuation ring \(R\), using a curve through the target and a finite function-field extension to realize the chosen degrees on the generic fiber. Let \(U_R\) be the complement of the family hypersurface in the projective space of matrices over \(R\), and write \(L=\mathcal O(-1)|_{U_R}\). On the generic fiber the chosen factors give a nowhere-zero section of \(\bigoplus_j L^{-d_j}\). Its exact Koszul complex shows that

\[
e_R=\prod_j (1-[L]^{d_j})
\]

restricts to zero in the coherent Grothendieck group of the generic fiber. Write \(i:U_k\to U_R\) for the closed fiber. Localization expresses \(e_R\) as \(i_*\alpha\) in \(G_0(U_R)\). Derived pullback \(i^!\) is the alternating sum of the two Tor groups for the Cartier immersion. On a sheaf pushed forward from \(U_k\), the two groups have the same class, since a uniformizer acts as zero and trivializes the conormal line. Thus \(i^!i_*=0\). On the bundle class \(e_R\) this pullback is ordinary restriction, proving \(e_k=0\) in \(G_0(U_k)=K_0(U_k)\), since \(U_k=\mathrm{PGL}_n\) is smooth. [Weibel, The K-book, localization and homotopy invariance](https://www.maths.ed.ac.uk/~v1ranick/papers/weibelKbook.pdf) · [Chen and Zhao, Chow obstruction for ordinary strength](https://arxiv.org/html/2607.21015v1#S4)

For completeness, put \(z=1-[L]\) on \(\mathrm{PGL}_n\). Its \(K\)-ring is

\[
 \mathbb Z[z]/\bigl(z^n,\ \tbinom n j z^j\ (1\le j<n)\bigr).
\]

To compute it, project each invertible matrix line to the line of its first column. Begin over \(\mathbb P^{n-1}\), with relation \(z^n=0\). After \(i\) columns have been chosen, normalized relative to the first line \(L\), they give \(i\) independent sections of \(E=L^\vee\otimes k^n\), spanning a trivial subbundle \(F\). The next column lies in \(E\setminus F\). Homotopy invariance and localization give the quotient by \(\lambda_{-1}((E/F)^\vee)\) at this step, using the Koszul resolution of \(F\) in \(E\). For \(j=n-i\) the exterior-power series of \((E/F)^\vee\) is \((1+[L]t)^n/(1+t)^i\) truncated at \(j\). Expand \(1+[L]t=(1+t)-zt\). In degrees at most \(j\) the resulting polynomial is \(\sum_{b=0}^j\binom n b(-zt)^b(1+t)^{j-b}\). At \(t=-1\) only \(b=j\) remains, giving \(\binom n j z^j\).

Reducing modulo \(p\mid n\) gives \(\mathbb F_p[z]/(z^{p^{v_p(n)}})\) by the binomial theorem and Frobenius. The first nonzero term of \(1-(1-z)^{d_j}\) has order \(p^{v_p(d_j)}\). Vanishing of their product gives the stated degree inequality. For \(n=p^a\) with \(p\nmid d_j\), each contribution is one, so \(r\ge n\). A Laplace expansion has \(n\) terms of type \(1+(n-1)\), completing the proof.
