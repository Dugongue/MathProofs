# Recovering a hidden quadratic subsystem in fixed-parameter time

Write \(V=\mathbb F_2^n\), \(E=\mathbb F_2^r\), and let \(Q\colon V\to E\) be given by quadratic polynomials. For \(\lambda\in E^\ast\) put \(q_\lambda(x)=\lambda(Q(x)+Q(0))\) and \(B_\lambda(x,y)=q_\lambda(x+y)+q_\lambda(x)+q_\lambda(y)\). For any subspace \(L\le E^\ast\), its common translation-invariance space is
\[
K(L)=\{v\in V: B_\lambda(v,w)=0\text{ for all }w\in V,\quad q_\lambda(v)=0\text{ for all }\lambda\in L\}.
\]
Indeed \(q_\lambda(x+v)+q_\lambda(x)=q_\lambda(v)+B_\lambda(x,v)\). This proves the equivalence with translation invariance and shows how to compute \(K(L)\) by first taking common radicals, then solving linear equations on that radical.

**Theorem.** Suppose there exists \(L_*\le E^\ast\) with \(\dim L_*\le k\), \(\operatorname{codim}K_*\le k\) for \(K_*=K(L_*)\), and with the following residual-rank promise. Put \(h=r-\dim L_*\). Either \(h=0\), or for every \(\lambda\notin L_*\),
\[
\operatorname{rank}(B_\lambda|_{K_*\times K_*})>2h(h-1).
\]
A deterministic algorithm, given only \(Q,k\), finds an \(L\) with \(\dim L\le k\) and \(\operatorname{codim}K(L)\le k\), plus a polynomial-size certificate that all remaining coordinates admit a constructible affine section on every coset of \(K(L)\). Its bit running time is \(2^{O(k)}\operatorname{poly}(\text{input size})\). For any prescribed output, finding a full preimage or ruling out its existence has the same bound. The algorithm verifies its output certificate even on inputs without the promise.

The residual rank is well defined on \(E^\ast/L_*\), since rows in \(L_*\) vanish on \(K_*\times K_*\). The rank hypothesis is weaker than either of the prior bounds \(2h^2\) and \(3h(h-1)\). The two bounds on the recovered core have factor one relative to the supplied \(k\).

## A triangular completion certificate

Fix \(L\) and a complement in \(E^\ast\), and write \(R\colon V\to\mathbb F_2^d\) for the remaining \(d=r-\dim L\) output coordinates in this complement. Put \(K=K(L)\). Write \(B_R\) for their vector-valued polar map. We construct pairs \(u_i,v_i\in K\) for \(1\le i\le d\), with
\[
 B_R(v_j,v_i)=0,\qquad B_R(u_j,v_i)\in C_{j-1}\quad(j<i),\qquad
 w_i=B_R(u_i,v_i),\quad C_i=\operatorname{span}(w_1,\ldots,w_i),\quad \dim C_i=i .
\]
At step \(i\), take \(u_i\) from a basis of \(K\). Take \(v_i\) from a basis of \(W_i\), the subspace of \(K\) defined by \(B_R(v_j,v_i)=0\) and \(B_R(u_j,v_i)\in C_{j-1}\) for \(j<i\). The first constraint costs at most \(d\) linear equations per prior pair, and the second costs at most \(d-(j-1)\). Thus
\[
 \operatorname{codim}_K W_i\le 2d(i-1)-\frac{(i-1)(i-2)}2 .
\]
Scan all basis pairs for one with output independent of the earlier \(w_j\). If none exists then bilinearity gives \(B_R(K,W_i)\subseteq C_{i-1}\). A nonzero functional on the residual output that kills \(C_{i-1}\) yields a residual form with right kernel containing \(W_i\), hence rank at most the displayed codimension bound on \(K\). In particular this construction succeeds whenever all nonzero residual ranks exceed \((d-1)(3d+2)/2\), for \(d\ge1\).

To use the resulting pairs on a coset \(x_0+K\), take a basepoint \(a=x_0+\sum_j t_j u_j\) for bits \(t_j\). The derivative column along \(v_i\) is
\[
 c_i(t)=R(x_0+v_i)+R(x_0)+\sum_j t_j B_R(u_j,v_i).
\]
Choose \(t_d,\ldots,t_1\) in reverse order, with unset bits kept zero. Just before setting \(t_i\), the columns \(w_1,\ldots,w_i,c_{i+1}(t),\ldots,c_d(t)\) are independent. Toggling \(t_i\) adds \(w_i\) to \(c_i(t)\) and changes each later column only by a member of \(C_{i-1}\). Modulo \(C_{i-1}\) the other columns are therefore unchanged, so at least one choice keeps the columns independent after replacing \(w_i\) by \(c_i(t)\). One can select that choice by Gaussian elimination. This proves the induction. The span of the \(v_i\) is common isotropic for \(B_R\), so \(R\) restricts to an affine map on \(a+\operatorname{span}(v_1,\ldots,v_d)\), with invertible derivative matrix \(c_1(t),\ldots,c_d(t)\). Inverting it yields a section on that affine plane. The same pair certificate works for every coset, with the \(t_i\) recomputed for the chosen representative. When \(d=0\), the empty list is a certificate and the section uses \(x_0\).

This asymmetric construction also proves an improved universal affine-section bound by taking \(L=0,K=V,d=r\). The minimum rank required by the algorithm is the smallest even integer strictly greater than \((r-1)(3r+2)/2\). Its leading coefficient is \(3/2\). If the algorithm fails, it gives a verifiable nonzero combination whose rank is at most that expression.

## Recovery when \(r\ge 10k+1\)

Start at \(L=0\). Attempt the triangular construction. If it fails, add the failed residual combination to \(L\), then try again. The invariant \(L\le L_*\) holds. In fact, under that invariant \(K(L)\supseteq K_*\). If the residual combination is outside \(L_*\), its rank on \(K(L)\) is greater than \(2h(h-1)\), since restriction to \(K_*\) never increases rank. When \(k\ge1\) and \(r\ge10k+1\), both ratios \((r-k)/r\) and \((r-k-1)/(r-1)\) are at least \(9/10\). In particular \(r\ge11\), so
\[
2h(h-1)\ \ge\ 2(r-k)(r-k-1)\ \ge\ \tfrac{81}{50}r(r-1)\ \ge\ \tfrac12(r-1)(3r+2)\ \ge\ \tfrac12(d-1)(3d+2)
\]
when \(d\ge1\). The penultimate inequality uses \((81/50-3/2)r\ge1\). When \(k=0\), \(h=d=r\) at the start and \(2r(r-1)\ge (r-1)(3r+2)/2\) for \(r\ge2\), with both sides zero for \(r=1\). The rank bound of a failed combination contradicts these inequalities. Every failed attempt thus adds a new row in \(L_*\), and the algorithm succeeds within \(k+1\) attempts. It can abort this branch if either dimension bound of the output is exceeded, so its prescribed running time also holds without the promise.

## Recovery when \(r\le 10k\)

For any \(v\in V\), define a candidate subspace
\[
 L(v)=\{\lambda\in E^\ast:B_\lambda(v,w)=0\text{ for every }w\in V\}.
\]
It is computed by a linear nullspace calculation. For \(v\in K_*\), it contains \(L_*\). Choose one representative of every nonzero coset of \(E^\ast/L_*\) for this analysis. For each such representative \(\lambda\), the vectors in \(K_*\) with \(B_\lambda(v,\cdot)|_{K_*}=0\) form a subspace of relative codimension at least \(h+1\). For \(h=1\) this follows because positive alternating rank is at least two. For \(h\ge2\) it follows from the strict bound and \(2h(h-1)\ge h\). Thus a uniform vector in \(V\) has probability at least \(2^{-k-1}\) of lying in \(K_*\) and avoiding all these bad subspaces, by the union bound within \(K_*\). If \(h=0\) the union is empty and the same lower bound holds. Every such good vector satisfies \(L(v)=L_*\). Representatives can be used in the union because for \(v\in K_*\) the summand from \(L_*\) vanishes on all of \(V\).

A distribution is \(\epsilon\)-biased if for every nonzero binary linear functional, the absolute expected sign of that functional is at most \(\epsilon\). The probability it assigns to any linear subspace differs from uniform by at most \(\epsilon\), by expanding the subspace indicator into the average of its annihilator's characters. For \(\epsilon=2^{-(k+r+3)}\), subtract the sampled mass of the at most \(2^h-1\) bad subspaces from the sampled mass of \(K_*\). The lower bound is \(2^{-k-1}-2^h\epsilon>0\). Hence any explicit such distribution has a good vector in its support.

Use the powering construction of Alon, Goldreich, Håstad and Peralta, in trace-pairing coordinates. Take a binary field \(F\) of size at least \(\max(2,n/\epsilon)\), using a power-of-two extension degree, and enumerate all \(a,b\in F\) with equal weights. Output the binary vector with coordinates \(\operatorname{Tr}_{F/\mathbb F_2}(b a^j)\) for \(0\le j<n\), with \(a^0=1\). For a nonzero character the exponent is \(\operatorname{Tr}(bP(a))\) for a nonzero degree at most \(n-1\) polynomial \(P\). For \(P(a)\ne0\), the mean over \(b\) vanishes since the trace is a nonzero linear functional and multiplication is invertible. Thus the bias is at most \((n-1)/|F|\). If \(n=0\), enumerate only the empty vector. The degree can be chosen at most twice \(\max(1,\lceil\log_2(n/\epsilon)\rceil)\) for \(n>0\), so field enumeration costs \(2^{O(k)}\operatorname{poly}(n)\). [Simple Constructions of Almost k-wise Independent Random Variables, Section 5](https://www.wisdom.weizmann.ac.il/~oded/PSX/aghp.pdf).

For completeness, the field is constructed deterministically by repeatedly doubling its dimension, starting with \(\mathbb F_2\). At each step choose an element of absolute trace one by testing the current basis and adjoin a root of \(Z^2+Z+a\) for that element \(a\). The trace polynomial is nonzero of degree strictly smaller than the field size and is therefore nonzero as a map. The map \(z\mapsto z^2+z\) has two-element kernel and trace-zero image, so the quadratic is irreducible. The representation by nested quadratic extensions gives arithmetic and trace in polynomial time in the binary field degree.

Enumerate the sample, form \(L(v)\) and \(K(L(v))\), and run the triangular construction when the dimension bounds hold. At a good vector the subspace is \(L_*\), and its residual rank promise guarantees success because \(2h(h-1)\ge (h-1)(3h+2)/2\) for \(h\ge2\), with the rank bound zero for \(h=1\) and the certificate empty for \(h=0\). If another vector succeeds sooner, its verified pairs already prove the desired conclusion. All work per vector is polynomial. This also provides a finite termination rule without the promise.

## Using the recovered core

For a target \(y\in E\), the constraints from \(L\) are constant on each coset of \(K(L)\). Enumerate the at most \(2^k\) cosets and evaluate them on a representative. If none qualifies then the fiber is empty. Otherwise use the verified affine section on a qualifying coset to satisfy every residual coordinate and obtain a preimage. Equivalently one can use the smaller of the coset enumeration and exhaustive Fourier evaluation on the \(\dim L\) core coordinates. The proof concerns systems with the explicit residual-rank promise and gives a constructive algorithm for their full target fibers.
