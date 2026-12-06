# Deterministic forward rules on free-group Bernoulli shifts

## The theorem

Let \(\Gamma=F_d=\langle s_1,\ldots,s_d\rangle\) with \(d\ge1\), and use the action \((g\cdot\omega)(h)=\omega(hg)\) on the Bernoulli product \((\Omega^\Gamma,\mu^\Gamma)\) of a standard probability space. Let \(A\) be a finite alphabet and \(F:A^d\to A\) any function. If a measurable map \(Z: \Omega^\Gamma\to A\) satisfies
\[
 Z(\omega)=F\big(Z(s_1\cdot\omega),\ldots,Z(s_d\cdot\omega)\big)
 \quad\text{almost surely},
 \tag{1}
\]
then \(Z\) is almost surely constant. Its possible constant values are exactly the states \(a\) with \(F(a,\ldots,a)=a\).

In particular the positive-generator directed Schreier graph of the binary Bernoulli shift of \(F_d\) admits no measurable kernel. A kernel is a set \(K\) with no arc between two members and with an outgoing arc into \(K\) from every vertex outside \(K\). Its indicator satisfies (1) with \(F=\operatorname{NOR}\), which has no constant fixed state. The binary product measure gives the free part full measure, so this answers Wang's Question 5.2 in the negative for \(d=2\) with respect to the usual fair Bernoulli measure. For \(d\ge2\) there is also a uniform positive lower bound on the error probability of every measurable attempted kernel, proved below. [Wang, Question 5.2](https://arxiv.org/pdf/2509.01948#page=6)

## Entropy on a directed star

For any finite-valued measurable label \(Y\) on a Bernoulli shift as above, write \(Y_g(\omega)=Y(g\cdot\omega)\). Let \(\rho\) be the law of \(Y_e\), and let \(\nu\) be the joint law on the directed star \((Y_e,Y_{s_1},\ldots,Y_{s_d})\). Then
\[
 H(\nu)\ge dH(\rho).
 \tag{2}
\]
Here \(H\) is Shannon entropy with natural logarithms. The proof below includes the finite-permutation count behind this inequality.

Take \(N\) vertices and \(d\) independent uniform permutations \(\pi_1,\ldots,\pi_d\). A labeling by the finite alphabet \(B\) of \(Y\) defines an empirical directed-star distribution \(\nu_N\) using \((v,\pi_1v,\ldots,\pi_dv)\). Each coordinate marginal equals the empirical vertex distribution \(\rho_N\), since each \(\pi_i\) is a permutation. For any empirical type \(\nu_0\) with these common marginals \(\rho_0\), the expected number of labelings of type \(\nu_0\) is exactly
\[
 \frac{\binom{N}{(N\nu_0(b))_{b\in B^{d+1}}}}
      {\binom{N}{(N\rho_0(a))_{a\in B}}^{\,d}}.
 \tag{3}
\]
To count, first place a prescribed entire star tuple at every vertex, with the given type. The root coordinates prescribe the vertex labels. For each \(i\), for every child label \(a\), the sources asking for label \(a\) and the targets carrying label \(a\) have the same size \(N\rho_0(a)\). The permissible permutations match these two sets bijectively, for a probability of \(\prod_a (N\rho_0(a))!/N!\), independently over \(i\). Each realized labeling contributes exactly one star tuple assignment. This gives (3).

The logarithm of (3) is \(N[H(\nu_0)-dH(\rho_0)]+O_{B,d}(\log(N+1))\), by the elementary uniform factorial estimate. The number of possible types is at most \((N+1)^{|B|^{d+1}}\). Consequently if \(H(\nu)-dH(\rho)<0\), continuity of entropy gives a neighborhood of \(\nu\) in which no empirical star type of any labeling occurs with probability tending to one.

Every neighborhood of the Bernoulli factor star law does contain an empirical star type with probability tending to one. First approximate \(Y\) by a finite-coordinate rule with probability of disagreement arbitrarily small. The star laws then differ in total variation by at most \(d+1\) times that disagreement probability, by stationarity and a union bound. On the random permutation graph, run the finite-coordinate rule at every vertex, using independent base labels and interpreting each reduced word in the generators by the corresponding permutation or inverse. For each fixed radius the proportion of vertices whose neighborhoods identify two distinct reduced words tends in probability to zero. This follows by revealing the finitely many required permutation values and inverses at a uniform random root: any new unforced value is uniform among at least \(N-O(1)\) unused vertices, and at most \(O(1)\) of these cause a collision. The constants depend on the radius and \(d\). Conditional on the permutations, on all tree-neighborhood roots the expected local star indicators match the cylinder rule's free-group star probabilities. The conditional variance of each empirical frequency is \(O(1/N)\), because each indicator depends only on independent base labels in a fixed-radius ball, and each ball meets at most a constant number of other such balls. The contribution of non-tree roots tends to zero. This proves empirical approximation and hence (2).

If \(Y_e\) is a deterministic function of \((Y_{s_1},\ldots,Y_{s_d})\), then \(H(\nu)\) is the entropy of the children. That entropy is at most \(dH(\rho)\). Equality in (2) therefore forces the children to be mutually independent, since the gap in subadditivity is the relative entropy from their joint law to the product of the marginals.

## Independence at every depth

Return to (1) and retain only the support \(A_0\) of the state distribution \(\rho\). A countable intersection of shifted conull sets gives a conull set on which the recurrence holds at every vertex. Write \(P_{\le k}\) for all positive words of length at most \(k\), including the identity, and consider the finite-valued factor \(V_k(\omega)=(Z_w(\omega))_{w\in P_{\le k}}\). It is a deterministic function of its \(d\) children \(V_k(s_i\cdot\omega)\). For a positive word \(w=u s_i\) of length at most \(k\) the child at \(s_i\) supplies the needed label \(Z_{u s_i}\), using a word \(u\) of length at most \(k-1\). The root state is recovered by applying \(F\) to the child roots. The entropy argument therefore makes these child patterns independent for every \(k\). In particular the states at all words of any fixed positive length \(k\) are jointly independent with law \(\rho\). Formally, the words at length \(k\) split into \(d\) independent groups by their last letter, and stationarity identifies each group's law with the length-\((k-1)\) law, so this follows by induction.

The same entropy argument applies to two copies of \(Z\) on any independent, identically distributed pair of base labels. With the recurrence applied to each component, the root pair is determined by the child pairs, so the \(d\) pairs of child states are mutually independent copies of the root-state pair.

## Noise forces an additive observable

Fix \(0<t<1\). For each \(g\), independently, keep the base label with probability \(t\) and replace it with a fresh independent base label otherwise. Denote the coupled fields by \(\omega,\omega'\), and the resulting root states by \(Z,Z'\). The operator \(T\) on the real space \(L^2(\rho)\) defined by
\[
 \langle h,Tf\rangle=\mathbb E[h(Z)f(Z')]
\]
is self-adjoint and takes constants to themselves. On \(L^2_0(\rho)\), its eigenvalues are in \((0,t]\) if this subspace is nonzero. Indeed for the centered pullback \(g=h\circ Z\), the usual orthogonal product decomposition into finite-coordinate components gives
\[
 \mathbb E[g(\omega)g(\omega')]=
 \sum_{\varnothing\ne S\subseteq\Gamma\text{ finite}}t^{|S|}\|g_S\|_2^2.
 \tag{4}
\]
For a finite-coordinate function this is the decomposition obtained by successively subtracting conditional means in each coordinate. Shared labels retain a centered component only if all of its coordinates are kept. The formula extends to \(L^2\) by density of finite-coordinate functions. The right side is positive for nonzero \(g\) and is at most \(t\|g\|_2^2\).

Suppose that \(Z\) is nonconstant. Let \(r\in(0,1)\) be the largest eigenvalue of \(T\) on \(L^2_0(\rho)\), and let \(E\) be its eigenspace. For \(h\in E\), define \(H_h(a_1,\ldots,a_d)=h(F(a_1,\ldots,a_d))\). The children have law \(\rho^{\otimes d}\), so \(H_h\) is centered with norm \(\|h\|_2\). The pair-space independence just proved gives
\[
 \langle H_h,T^{\otimes d} H_h\rangle
 =\langle h,Th\rangle=r\|h\|_2^2.
\]
The top eigenvalue on the centered subspace of the tensor product is \(r\). Its eigenspace consists of sums of one-coordinate functions from \(E\). This follows by taking a product eigenbasis of \(T\): every product of two or more nonconstant eigenvalues is at most \(r^2<r\), while constants have eigenvalue \(1\). Equality in the preceding display forces \(H_h\) to be in that top eigenspace. Thus
\[
 h(Z_e)=\sum_{i=1}^d h_i(Z_{s_i}),\qquad h_i\in E.
 \tag{5}
\]
The same identity holds almost surely at all translated vertices, for a basis of \(E\) and therefore for all \(h\in E\).

## Finite supports exclude additive propagation

Choose a nonzero \(h\in E\). Iterate (5) to express \(h(Z_e)=\sum_{|w|=k,\ w\in P_{\le k}}h_w(Z_w)\), with all \(h_w\in E\). The summands are independent and centered by depth-wise independence. Thus each has \(L^2\) norm at most \(\|h\|_2\).

There are at most \(|h(A_0)|-1\) nonzero summands at every depth. For independent real variables with finite supports \(B_1,\ldots,B_m\), the support of their sum is the sumset \(\sum_iB_i\). For finite nonempty \(B,C\subset\mathbb R\), listing both in order and following the increasing sums through the first list and then the second gives \(|B+C|\ge|B|+|C|-1\). Every nonzero centered summand has support of size at least two. Applying the sumset bound repeatedly to the support of \(h(Z_e)\) proves the claimed upper bound on the number of summands.

The Bernoulli shift is mixing as \(w\) leaves every finite subset of \(\Gamma\). For fixed cylinder functions, their relevant coordinates are disjoint after all but finitely many translations, and the general \(L^2\) statement follows by approximation. Applied to \(h(Z_e)\) and to a fixed finite orthonormal basis of \(E\) evaluated at \(Z_w\), this gives
\[
 \sup_{\substack{f\in E\\\|f\|_2\le\|h\|_2}}
 \big|\mathbb E[h(Z_e)f(Z_w)]\big|\ \longrightarrow\ 0
 \quad (|w|\to\infty).
\]
Taking the inner product of the depth-\(k\) expansion with \(h(Z_e)\), the left side is \(\|h\|_2^2>0\). The right side tends to zero, because the number of nonzero summands is uniformly bounded. This contradiction proves the theorem.

## A uniform error gap for measurable NOR rules

For every fixed \(d\ge2\), there is a number \(\delta_d>0\) such that every measurable binary mark \(Z\) on any of the Bernoulli shifts considered above violates the NOR rule at the root with probability at least \(\delta_d\). The mark need not be an independent set. This assertion rules out a sequence of measurable marks converging to a kernel in local success probability.

Let \(\delta\) denote the violation probability and \(p=\Pr(Z_e=1)\). Let \(p_d\in(0,1)\) be the unique solution of \(p_d=(1-p_d)^d\). The conditional root entropy given the children is at most \(h_2(\delta)\), where \(h_2\) is binary entropy. Indeed the error bit plus the deterministic NOR prediction specify the root. Inequality (2) bounds the relative entropy of the joint children law against the product of its marginals by this same quantity. Pinsker's inequality and the violation probability give
\[
 |p-(1-p)^d|\le\delta+\sqrt{h_2(\delta)/2}.
 \tag{6}
\]
Thus for a sequence \(\delta\to0\), \(p\to p_d\).

For two marks obtained by the noise coupling with parameter \(t\), put \(b(t)=\Pr(Z_e=Z'_e=1)\). It is continuous on \([0,1]\), by finite-coordinate approximation with an error bound independent of \(t\). It runs from \(b(0)=p^2\) to \(b(1)=p\). The chance that at least one coordinate violates NOR is at most \(2\delta\). The conditional entropy of the root pair given the child pairs is at most \(h_2(2\delta)+2\delta\log3\) for \(\delta\le1/4\): condition on the error event, after which at most three wrong outputs remain. Apply (2) to the pair process and use Pinsker again. Under independent child pairs, both predicted roots are one exactly when every child pair is \((0,0)\), of probability \((1-2p+b(t))^d\). Consequently, uniformly in \(t\),
\[
 \big|b(t)-(1-2p+b(t))^d\big|
 \le2\delta+\sqrt{[h_2(2\delta)+2\delta\log3]/2}.
 \tag{7}
\]
For a sequence \(\delta\to0\), choose \(t\) in each instance with \(b(t)=(p+p^2)/2\). In the limit, (7) gives a fixed point of \(b\mapsto(1-2p_d+b)^d\) strictly between \(p_d^2\) and \(p_d\). Those endpoints are fixed, and strict convexity on the interval rules out an intermediate fixed point. This proves a uniform positive gap.

## Comparison with prior work

The finite-permutation count is an instance of first-moment entropy methods for factor processes and random regular models. Our use is at equality, where a deterministic star forces independence of the children. Applying equality to coupled copies forces an additive component, and the finite supports and Bernoulli mixing exclude that component. It yields the full finite-alphabet rigidity theorem and the negative answer to the named measurable-kernel question, independently of the known quantitative coloring bounds. This is a written proof and has preliminary literature verification. [Backhausz–Szegedy, typical processes on random regular graphs](https://arxiv.org/abs/1406.4420) · [Backhausz–Gerencsér–Harangi, entropy inequalities for factors of IID](https://arxiv.org/abs/1706.04937) · [Wang, Borel kernels in Borel directed graphs](https://arxiv.org/abs/2509.01948)
