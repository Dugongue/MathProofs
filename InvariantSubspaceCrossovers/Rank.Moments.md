# Exact tracial unbiasedness and sharp incompatibility in operator algebras

The tracial moment formula below extends the finite-dimensional spectral-heredity theorem to every unital complex \(C^*\)-algebra with a faithful tracial state. The sharp four-outcome visibility theorem then extends intrinsically to every unital \(C^*\)-algebra. Every infinite-dimensional simple unital AF algebra carries both results, and the visibility bound is sharp there.

## 1. Tracial moment characterization

Let \(A\) have a faithful tracial state \(\tau\), and let \(k,n\ge2\). For settings \(j\in[k]\), let \((P_{a|j})_{a=1}^n\) be projection partitions of \(1\) in \(A\). Write \(\alpha=1/n\) and pick outcomes independently and uniformly. For a fixed choice of outcomes abbreviate \(P_j=P_{a_j|j}\), define \(S_J(\mathbf t)=\sum_{j\in J} t_jP_j\), and set
\[
Q_J(x,\mathbf t)=\sum_{U\subseteq J}(-x)^{|U|}(n)_{|U|}\alpha^{|U|}\prod_{u\in U}t_u,
\qquad
B_{J,b}(\mathbf t)=-b\alpha[x^b]\log Q_J(x,\mathbf t).
\]
The falling factorial \((n)_s\) is zero for \(s>n\). For \(|J|\ge2\), anchor \(i\in J\), and the outcome selection on \(J\), let
\[
D_{J,i}
=\sum_{\substack{(i,j_1,\ldots,j_{|J|-1})\\
\text{ordering of }J}}
 P_iP_{j_1}\cdots P_{j_{|J|-1}}P_i
-(|J|-1)!\alpha^{|J|-1}P_i .
\]
Reversal makes this corner element self-adjoint. The following conditions are equivalent.

1. \(D_{J,i}=0\) for all subsets, anchors, and outcome selections.
2. For each full outcome selection and each \(b\ge1\), \(\tau(S_{[k]}(\mathbf1)^b)=B_{[k],b}(\mathbf1)\).
3. For each \(m=2,\ldots,k\), \(\mathbb E\,\tau(S_{[k]}(\mathbf1)^{2m})=B_{[k],2m}(\mathbf1)\).

The second condition describes a tracial spectral law, since the moment sequence determines the spectral distribution of a bounded self-adjoint element. Moreover, if all defects for subsets of size below \(m\) vanish, then for every choice \(i(J)\in J\) of anchors,
\[
\mathbb E\,\tau(S_{[k]}(\mathbf t)^{2m})-B_{[k],2m}(\mathbf t)
=m\sum_{|J|=m}\left(\prod_{j\in J}t_j^2\right)
 \mathbb E\,\tau(D_{J,i(J)}^2).
\tag{1}
\]

### Formal trace logarithm

Write \(E_J=\operatorname{diag}(P_j)_{j\in J}\), the identity of the corresponding corner of \(M_{|J|}(A)\). Let \(G_{ij}=P_iP_j\), \(T=\operatorname{diag}(t_jP_j)\), and \(L_J=E_J-xGT\). Its natural trace is \(\operatorname{Tr}_\tau B=\sum_j\tau(B_{jj})\). Everything admits a formal expansion at \(x=0\), with the appropriate corner identity as constant term. For any such series \(F\),
\[
(\operatorname{Tr}_\tau\log F)'=\operatorname{Tr}_\tau(F^{-1}F'),
\qquad
\operatorname{Tr}_\tau\log(FG)=\operatorname{Tr}_\tau\log F+\operatorname{Tr}_\tau\log G.
\tag{2}
\]
The first identity follows by expanding the formal logarithm and cyclically moving the differentiated factor. The second follows by differentiating both sides and cycling the trace, then using the zero constant terms. These identities also hold on any projection corner with its restricted trace.

For a row \(V=(P_j)_{j\in J}\), \(VV^*\) need not be the identity. Nevertheless \(VT V^*=S_J\), \(V^*V=G\), and cycling rectangular products gives \(\operatorname{Tr}_\tau((GT)^b)=\tau(S_J^b)\) for \(b\ge1\). Thus \(\operatorname{Tr}_\tau\log L_J=-\sum_{b\ge1}x^b\tau(S_J^b)/b\).

### Schur complement at the first uncontrolled order

Set \(c_s=(s-1)!\alpha^{s-1}\). The scalar recursion, with \(t_U=\prod_{j\in U}t_j\), is
\[
Q_J=(1-xt_i)Q_{J\setminus\{i\}}
-\sum_{\substack{i\in U\subseteq J\\|U|\ge2}}
   x^{|U|}t_U c_{|U|}Q_{J\setminus U}.
\tag{3}
\]
Indeed, expand the permutation sum with singleton weights \(1-xt_j\) and weights \(-x^s\alpha^{s-1}t_U\) for each specified nontrivial cycle on \(U\) of size \(s\). Grouping by the cycle containing \(i\) gives (3). To identify the same sum with the definition of \(Q_J\), the coefficient on a fixed support of size \(s\) is \(\sum_{\pi\in S_s}(-1)^{\ell(\pi)}\alpha^{s-\ell(\pi)}\), where \(\ell(\pi)\) counts cycles. The cycle-count generating polynomial is \(y(y+1)\cdots(y+s-1)\), by inserting the last element into an existing cycle or making it a singleton. The coefficient is therefore \((-1)^s(n)_s\alpha^s\).

When all cycle defects vanish on subsets of a set \(J\), block inversion gives
\[
(L_J^{-1})_{ij}
=\frac1{Q_J}\sum_{\gamma:i\to j\ \mathrm{simple}}
Q_{J\setminus\gamma}\,x^{|\gamma|-1}
\left(\prod_{v\in\gamma\setminus\{i\}}t_v\right)
 P_i\cdots P_j.
\tag{4}
\]
Here simple paths use distinct vertices, \(|\gamma|\) counts vertices, and the singleton path at \(i=j\) contributes \(P_i\). For the induction, use the first row block inverse with anchor \(i\). Substituting (4) for the complementary inverse into its Schur complement closes each complementary path into a simple cycle at \(i\). The result, when only proper-subset identities are assumed and \(m=|J|\ge2\), is precisely
\[
S_i=\frac{Q_JP_i-x^m t_JD_{J,i}}{Q_{J\setminus\{i\}}}.
\tag{5}
\]
Thus when \(D_{J,i}=0\), the diagonal inverse is \(Q_{J\setminus\{i\}}P_i/Q_J\). The off-diagonal part of the first row inverse prepends \(i\) to each complementary path and cancels its denominator \(Q_{J\setminus\{i\}}\). This proves (4), starting from a singleton.

The block factorization of \(L_J\) across \(i\) and its complement has two unipotent triangular factors and diagonal blocks \(S_i\), \(L_{J\setminus\{i\}}\). The triangular factors have trace logarithm zero. By (2) and (5), and writing \(D=D_{J,i}\),
\[
\operatorname{Tr}_\tau\log L_J
 =\operatorname{Tr}_\tau\log L_{J\setminus\{i\}}
 +\tau(P_i)\log\!\frac{Q_J}{Q_{J\setminus\{i\}}}
 -\sum_{r\ge1}\frac{\tau(D^r)}{r}
    \left(\frac{x^mt_J}{Q_J}\right)^r .
\tag{6}
\]
On a singleton, the first term is zero and the trace logarithm is \(\tau(P_i)\log Q_{\{i\}}\). Since \(\mathbb E\,\tau(P_i)=\alpha\), under all identities on a set its mean trace logarithm is \(\alpha\log Q_J\) by induction. If only proper-subset identities are assumed, conditioning on the anchor outcome and successively averaging all other projections gives \(\mathbb E D=0\), since the average of each nonanchor projection is \(\alpha 1\). Thus the \(r=1\) term in (6) vanishes after averaging, and the \(x^{2m}\) coefficient of the remaining terms is exactly \(-t_J^2\mathbb E\,\tau(D^2)/2\). Equating coefficients proves
\[
\mathbb E\,\tau(S_J^{2m})-B_{J,2m}
=m t_J^2\mathbb E\,\tau(D^2)
\quad (|J|=m).
\tag{7}
\]

### Lifting to every setting

Set \(M_{J,b}=\mathbb E\,\tau(S_J^b)\). For \(b\ge2\) and \(j\in J\), both \(M\) and \(B\) satisfy the singleton identity
\[
[t_j^1] M_{J,b}=b\alpha M_{J\setminus\{j\},b-1},
\qquad
[t_j^1] B_{J,b}=b\alpha B_{J\setminus\{j\},b-1}.
\tag{8}
\]
For \(M\), expand the power and use trace cyclicity plus \(\mathbb E P_j=\alpha 1\). For \(B\), write \(Q_0=Q_{J\setminus\{j\}}\). The falling-factorial recursion gives \(Q_J=Q_0-t_jx(Q_0-\alpha x Q_0')\), where the derivative is in \(x\). Taking the coefficient of \(t_j\) in \(\log Q_J\) and then of \(x^b\) yields (8). Both polynomials agree at degree one and restricting them to any support amounts to deleting the missing settings.

For each monomial of degree \(2m\), remove singleton variables using (8). If any singleton was removed, the remaining degree is less than \(2m\) and all remaining exponents are at least two, so support size is at most \(m-1\). The coefficients then agree by (6) for a set with all cycle identities, or by the degree-one identity if deletion reached that degree. If there was no singleton, support is at most \(m\). At size \(m\) every exponent is two and (7) gives the coefficient. This proves (1).

Taking all weights equal to 1, the equalities in condition 3 inductively give \(\tau(D_{J,i}^2)=0\) for every outcome and anchor, because faithful traces are positive and the anchors in (1) can be chosen arbitrarily. Faithfulness yields condition 1. Under condition 1, both anchored pair identities on two different settings give \(\tau(P_iP_j)=\alpha\tau(P_i)=\alpha\tau(P_j)\). Thus all individual projection traces equal one another by using a second setting for comparisons, and equal \(\alpha\) by completeness. Now unfold (6) without averaging, using \(D=0\) and these common traces to obtain \(\operatorname{Tr}_\tau\log L_J=\alpha\log Q_J\) at each selection. This gives condition 2, which immediately implies 3.

The finite-dimensional argument used characteristic determinants in matrix spaces with fixed equal ranks. Formula (2) extends its content to projection corners without ranks or determinants. Formula (1) also remains a quantitative identity in any tracial state, while the conclusion from vanishing to equality as operators uses faithfulness. Sources are the [finite-dimensional spectral-heredity proof](https://github.com/Dugongue/MathProofs/blob/0b06963d7327763d8f9e40bfe9bf0b2761188441/DesignolleExtensions/SpectralHeredity.md) and [Designolle–Farkas](https://arxiv.org/abs/2609.20728).

## 2. Sharp four-outcome visibility in every simple infinite-dimensional AF algebra

For a triple of four-outcome POVMs \(E_{a|j}\) in a unital complex \(C^*\)-algebra \(A\), call \(\eta\) feasible if \(A\) contains positive effects \(G_{abc}\) summing to \(1\), with every marginal at least \(\eta E_{a|j}\). The exact endpoint
\[
\eta_*=\frac{1+\cos(\pi/9)}{3}
\]
is feasible in every unital \(A\). It is the smallest optimal visibility of a triple in each infinite-dimensional unital simple AF algebra. More generally sharpness holds whenever \(A\) contains a copy of \(M_8(\mathbb C)\), with any support projection.

For projective measurements, the existing [degree-six certificate and proof](https://github.com/Dugongue/MathProofs/tree/0b06963d7327763d8f9e40bfe9bf0b2761188441/DesignolleExtensions/PriorSharpTriple) gives a parent and marginal residuals as scalar Gram sums of squares. Its polynomial identities only use the projection, orthogonality, and completeness equations. A positive scalar Gram matrix factors as \(B^*B\), so substituting projections from any \(A\) gives positive sums of adjoint squares in \(A\). The same coefficient identities enforce normalization and domination.

For POVMs, perform the dilation over \(A\). For one measurement write \(v=(E_{1|j}^{1/2},\ldots,E_{4|j}^{1/2})^\mathsf T\), so \(v^*v=1\), and form
\[
U_j=\begin{pmatrix}0&v^*\\v&1-vv^*\end{pmatrix}\in M_5(A).
\]
Block multiplication gives \(U_j^*=U_j\) and \(U_j^2=1\). Partition the last four coordinate projections into distinct outcomes and add the first coordinate projection to outcome 1. Conjugate the resulting four projections by \(U_j\). Their common compression to the first coordinate recovers the effects of the \(j\)-th POVM because the first column of \(U_j\) is \((0,v)^\mathsf T\). All three projective measurements use the same matrix algebra and compression. Apply the Gram certificate there. Compressing its positive normalized parent to the first coordinate gives the asserted parent inside \(A\).

For sharpness, let \(e_{ij}\) be matrix units of a copy of \(M_8(\mathbb C)\subseteq A\), supported on \(p=\sum_i e_{ii}\). Place the published eight-dimensional Hadamard–Clifford extremal triple in this copy, and put the complement \(1-p\) into the first outcome of each measurement. An internal parent compresses to a parent in \(pAp\). Let \(\varphi\) be a state on \(e_{11}Ae_{11}\). The positive unital map
\[
pAp\longrightarrow M_8(\mathbb C),\qquad
y\longmapsto (\varphi(e_{1i} y e_{j1}))_{ij}
\]
is the identity on the displayed matrix-unit coordinates. It is positive because evaluating the scalar output quadratic form on \((z_i)\) gives \(\varphi(w^* y w)\) for \(w=\sum_j z_j e_{j1}\). It sends the compressed parent to a parent for the matrix extremizer. The finite-dimensional selected-sum trace inequality for that extremizer gives \(\eta\le\eta_*\). The AF multiplicity argument in the companion theorem guarantees a matrix summand of size at least 8 in a sufficiently late stage, hence a copy of \(M_8(\mathbb C)\) with a suitable support projection.

A simple unital AF algebra also has a faithful tracial state. Compatible finite-stage traces exist by compactness, and the null ideal of the induced trace vanishes by simplicity. Thus both results hold in every algebra furnished with a quasinilpotent transitive single generator in the companion proof. Every effect produced in either theorem lies in its generated \(C^*\)-algebra and is consequently a norm limit of \(*\)-polynomials in that single operator. The AF-specific combination uses the finite-stage representation to get internal sharpness and the single-generator result to keep the measurements and parents in the same operator algebra.


## 3. Robust simultaneous moment tests

There is a constant \(C_{k,n}\), independent of the algebra or its representation, with the following property. If the absolute deviations in condition 3 are at most \(0\le\epsilon\le1\), then every anchored defect satisfies
\[
\|D_{J,i}\|_{2,\tau}:=\tau(D_{J,i}^2)^{1/2}
   \le C_{k,n}\epsilon^{\,1/2^{k-1}}.
\tag{9}
\]
The lower-order defects need not vanish exactly.

Let \(\mathcal F\) be the unital complex \(*\)-algebra of noncommutative polynomials in the projection symbols modulo their projection-partition relations. For a fixed \(m\), let \(I_{<m}\) be its two-sided ideal generated by all the defects for subsets of sizes \(2,\ldots,m-1\), with all anchors and outcomes. Let \([\mathcal F,\mathcal F]\) denote the linear span of commutators. Formula (1), with all \(t_i=1\), can be run in \(\mathcal F/I_{<m}\) with its universal trace into the vector-space quotient by commutators. Every step in the derivation is algebraic with a cyclic linear trace: formal logarithms only require division by positive integers, the formal inverses have unit constant term in their corners, outcome averaging is a finite sum, and scalar benchmarks then multiply the universal trace of \(1\). In particular the discrepancy polynomial
\[
F_m=\mathbb E S_{[k]}(\mathbf 1)^{2m}
-B_{[k],2m}(\mathbf1)1
-m\sum_{|J|=m}\mathbb E D_{J,i(J)}^2
\]
lies in \(I_{<m}+[\mathcal F,\mathcal F]\). Indeed the commutators in the quotient lift to commutators in \(\mathcal F\), and any remaining difference lies in \(I_{<m}\). Thus in \(\mathcal F\) it is a finite sum of terms \(aDb\) with lower-order defects \(D\), plus commutators.

Evaluate at the given projections in \(A\). Commutators have trace zero, and each term is bounded by \(|\tau(aDb)|\le\|a\|\|b\|\|D\|_{2,\tau}\) by tracial Cauchy–Schwarz. The evaluated norms of the fixed polynomials \(a,b\) are bounded by the sums of absolute coefficients of chosen word representatives since every projection is a contraction. Taking the maximum of these finite bounds over the finite choices of anchor families gives a constant \(K_{k,n,m}\) such that
\[
|\tau(F_m)|\le K_{k,n,m}\delta_{m-1},
\]
where \(\delta_j\) is the largest \(2\)-norm of any defect of size at most \(j\), and \(\delta_1=0\). For a given size-\(m\) defect, use its anchor in the sum. Every term of the sum is nonnegative, and the given outcome tuple participates with probability \(n^{-m}\). The assumed moment error therefore yields
\[
\|D_{J,i}\|_{2,\tau}^2
\le \frac{n^m}{m}\bigl(\epsilon+K_{k,n,m}\delta_{m-1}\bigr).
\]
Induction gives \(\delta_m\le C_{k,n,m}\epsilon^{1/2^{m-1}}\), because \(0\le\epsilon\le1\). This proves (9). The exponent is an upper bound from this proof and its optimality is unsettled.

## Evidence and attribution

The tracial moment formula is a written proof extending the portfolio's spectral-heredity theorem. The visibility argument is a written extension of the existing exact finite Gram certificate and uses Designolle and Farkas's extremal triple for sharpness. The extensions here have no Lean certificates. Related literature includes [Designolle's universal SOS framework](https://arxiv.org/abs/2509.10381) and [Designolle–Farkas's higher-order unbiasedness and incompatibility](https://arxiv.org/abs/2609.20728).

The optional exact arithmetic replay enumerates every selection of the eight-dimensional four-setting design from Appendix C, checks every pair and triple defect, and verifies the first uncontrolled moment with each anchor. The normalized eighth-moment discrepancy is \(3/1024\) at unit weights and \(27/256\) at signed weights \((1,2,-1,3)\). A four-setting test with unequal and zero outcome ranks gives weighted fourth-moment discrepancy \(15/16\), also equal to the predicted weighted defect sum. These are finite regression checks of the formula, in addition to the general written proof.
