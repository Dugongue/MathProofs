# Every closed convex subset of the Hilbert cube as a fibre of one reversible Markov chain

## The theorem

Write \(Q=[0,1]^{\mathbb N}\), \(w_i=2^{-i-1}\) for \(i\ge0\), and \(d(x,x')=\sum_iw_i|x_i-x_i'|\). Write \(\mathcal P(S)\) for the countably additive probability laws on a countable discrete set, with total variation \(\|p-q\|_{\rm TV}=\frac12\sum_s|p(s)-q(s)|\). An observation is one entire output law \(Kp\) after one step of the chain.

**Theorem.** For every rational \(0<\delta<1\) there exist a countable computably numbered set \(S\), a computable full-support law \(\pi\), and one computable Markov kernel \(K\) on \(S\) with the following properties.

1. \(K\) is reversible with respect to \(\pi\), its operator on \(L^2(\pi)\) is positive semidefinite, and every entry satisfies \((1-\delta)\pi(t)\le K(t\mid s)\le(1+\delta)\pi(t)\). Its contraction coefficient in total variation is at most \(\delta\).
2. From a negative name of any closed convex \(C\subset Q\) one can compute \(y\in\mathcal P(S)\) such that the entire fibre \(\{p\in\mathcal P(S):Kp=y\}\) is affinely homeomorphic to \(C\). The maps in both directions are computable relative to the name. An empty input set gives an unattainable observation.
3. The affine encoding \(x\mapsto p_x\) satisfies
   \[
   \tfrac12d(x,x')\le\|p_x-p_{x'}\|_{\rm TV}\le\tfrac58d(x,x').
   \]
   These constants are uniform over inputs and over \(\delta\).

A negative name enumerates rational basic open sets whose union is the relative complement in \(Q\). Computability of laws refers to total variation, for instance approximation by finite rational distributions to any specified error. Different names for the same set may produce different observations.

## 1. Rational cuts

Fix a computable list of all rational finite-support inequalities \(c^h\cdot x\le b^h\) normalized by \(\sum_i|c_i^h|+|b^h|\le1\). Any rational affine inequality can be scaled into this list. A stream \(e_t\) emits one index or a blank per clock tick. Its set of solutions is the intersection of the emitted closed halfspaces in \(Q\).

Uniformly convert a negative name of a closed convex set to such a stream. For each candidate test whether the open strict halfspace \(c^h\cdot x<b^h\), together with the enumerated complement, covers \(Q\). This is semidecidable. Enumerate rational open cylinders inside the strict halfspace and test finite subcovers of the compact cube by subdivision in their finitely many coordinates. A genuine open cover admits a finite subcover and a sufficiently fine subdivision subordinate to it. Emit successful indices, dovetailing with blanks and buffering simultaneous successes. Every emitted cut contains \(C\). For \(x\notin C\) and nonempty \(C\), a finite projection of \(x\) lies outside the corresponding compact convex projection of \(C\), since a basic cylinder around \(x\) misses \(C\). Strict separation in that finite dimension, followed by rational approximation with smaller positive margin, gives a listed halfspace strictly containing \(C\) whose closure excludes \(x\). For empty \(C\), the test succeeds even for \(0\le-1\). Thus the intersection is exactly \(C\); no emptiness decision is required.

## 2. Store inequalities as expectations on a fixed alphabet

Let \(I\) contain one pair \(X_i^0,X_i^1\) per coordinate, one pair \(S_j^0,S_j^1\) per \(j=\langle t,h\rangle\) under a fixed computable bijection \(\mathbb N^2\to\mathbb N\), and a single filler state. Prescribe total masses
\[
\alpha_i=w_i/2,\qquad
a_j=\min(\{1\}\cup\{w_i:c_i^h\ne0\}),\qquad
\beta_j=2^{-j-3}a_j .
\]
The filler has residual mass \(1-\sum_i\alpha_i-\sum_j\beta_j\ge1/4\). The tails have effective geometric bounds. Write the masses on the superscript-one states as \(\alpha_i x_i\) and \(\beta_j z_j\). The remaining member of each pair receives its complement. Impose the equations
\[
c^h\cdot x+2z_j=B_j,\qquad
 B_j=\begin{cases} b^h & e_t=h,\\1&\text{otherwise}.\end{cases}
\]
Inactive rows accept every \(x\in Q\), since \(|c^h\cdot x|\le1\). On an active row feasibility is exactly \(c^h\cdot x\le b^h\). In both cases the unique possible slack is \(z_j=(B_j-c^h\cdot x)/2\); the lower bound \(c^h\cdot x\ge-1\) ensures \(z_j\le1\). This proves the full equivalence, even for inconsistent streams.

Here are the actual fixed functions \(f_k\) and requested expectations \(b_k\). Include the indicator of each pair with requested value its prescribed mass. For row \(j\), put the coefficient \(c_i^h/\alpha_i\) on \(X_i^1\) and \(2/\beta_j\) on \(S_j^1\), zero elsewhere, and divide the function and requested value \(B_j\) by
\[
H_j=1+\sum_i |c_i^h|/\alpha_i+2/\beta_j .
\]
Thus \(|f_k|,|b_k|\le1\), all functions are uniformly computable and independent of the name, and the requested expectations are computable from the name. On \(I\) the probability laws having all requested expectations are precisely the \(p_x\) above. The filler mass is fixed by normalization.

The map \(x\mapsto p_x\) is affine. In the TV distance between two such priors each pair contributes the absolute difference of its superscript-one masses. For each row \(j\),
\[
 |z_j(x)-z_j(x')|\le \frac12\sum_i|c_i^h|\,|x_i-x'_i|
 \le \frac{d(x,x')}{2a_j}.
\]
The coordinate contribution is exactly \(d/2\), and the sum of the slack contributions is at most \(d\sum_{j\ge0}2^{-j-4}=d/8\). This gives both metric bounds. Truncate paired masses using the geometric tails to compute \(p_x\) in TV. Recover \(x_i=p_x(X_i^1)/\alpha_i\) to any precision, and use the tail of \(w_i\) for recovery in \(d\).

## 3. A reversible kernel that reads all the expectations

The input and output alphabets must coincide, and new states used to read the equations could themselves carry input probability. The following extra equation determines their total contribution.

Adjoin to \(I\) an ordinary probe pair \(u_k^+,u_k^-\) for each ordinary feature, and two further states \(g_1,g_2\). Extend \(f_k\) by \(+1,-1\) at its own pair and zero at every other new state. Add \(f_*\) which is zero on \(I\), one on all ordinary probes and \(g_1\), and \(1/2\) on \(g_2\). Set \(b_*=0\). Number all states and features computably; choose geometric full-support probability weights \(\pi_s\) and \(\lambda_k\) on their respective numberings, including the extra feature. Write \(m_k=E_\pi f_k\), \(v_k=f_k-m_k\), and \(\theta=\delta/4\). Define
\[
 K(t\mid s)=\pi_t\left(1+\theta\sum_k\lambda_k v_k(t)v_k(s)\right),\qquad
 y(t)=\pi_t\left(1+\theta\sum_k\lambda_k v_k(t)(b_k-m_k)\right).
\]
The summands before weighting are bounded by \(4\). The displayed brackets lie in \([1-\delta,1+\delta]\), even if the requested expectations are inconsistent. Since \(E_\pi v_k=0\), both define normalized probability vectors. Their evaluation is uniformly effective by the geometric tails of \(\lambda\) and \(\pi\), and the bound by \((1+\delta)\pi\) permits output truncation in TV. In particular \(y\) is available without finding a prior.

Detailed balance follows by symmetry after multiplying by \(\pi_s\); stationarity follows by summing. The quadratic form on real \(L^2(\pi)\) is
\[
 (E_\pi u)^2+\theta\sum_k\lambda_k(E_\pi[uv_k])^2\ge0.
\]
For complex \(u\) use absolute squares. Absolute convergence follows from the uniform bounds and Cauchy–Schwarz. Subtracting the common law \((1-\delta)\pi\) from every row and dividing by \(\delta\) leaves a Markov kernel. Consequently TV distances contract by a factor at most \(\delta\).

For **any** prior \(p\) on the enlarged state space put \(D_k=E_p f_k-b_k\). Then
\[
 (Kp-y)(t)/\pi_t=\theta\sum_k\lambda_k v_k(t)D_k .
\]
Subtract the readings at \(u_k^+\) and \(u_k^-\). Every feature except \(k\) cancels, giving \(2\theta\lambda_kD_k\). Subtract the readings at \(g_1,g_2\) to get \(\theta\lambda_*D_*/2\). Equality of output and target therefore forces every \(D_k=0\). The equation \(E_pf_*=0\) puts all mass on \(I\), since off \(I\) the feature is at least \(1/2\). Section 2 recovers the unique \(x\) corresponding to this prior. Conversely \(p_x\) satisfies all features and hence \(Kp_x=y\). This proves the theorem.

## 4. What the fibres can be

**A square.** Set \(x_i=0\) for \(i\ge2\). The four corners yield four extreme priors and two distinct decompositions of the centre as the mean of opposite corners. Under an affine bijection extremality and these decompositions are preserved. Laws on a compact branch space have Dirac extreme points and unique representing distributions on those points. Thus the square fibre goes strictly beyond that family. A closed Euclidean disk also gives a fibre via any computable affine rescaling into the first two coordinates.

**A simplex with dense extreme priors.** Start from the segment as a finite probability simplex. At each extension retain copies of all previous vertices mapping to themselves and add one vertex mapping to a rational convex combination of old vertices. Schedule every pair consisting of a previously constructed level and a rational probability vector at that level, by a fair computable enumeration. At its turn use the retained vertex copies to lift that vector to the current level and add the prescribed vertex. Rational surjective affine bonding maps result. The inverse limit is defined in \(Q\) by computable finite rational equalities and simplex conditions. A new vertex lifts forever through its retained copies. The resulting thread is extreme because any nontrivial convex decomposition is forced to agree in all coordinates at and above its creation. Projections of these extreme threads contain every rational point at every finite level. Every basic inverse-limit neighborhood contains the inverse image of a neighborhood at its largest specified level around the point in question. Hence extreme points are dense. The classical inverse-limit theorem for finite-dimensional simplices gives a metrizable Choquet simplex. It is nontrivial because it projects onto the initial segment. By uniqueness it is the Poulsen simplex. Its image in one fibre has dense extreme points even in TV. See [finite simplex inverse systems](https://link.springer.com/article/10.1007/s13398-016-0339-6).

**All compact metrizable convex sets in Hausdorff locally convex spaces.** Continuous affine functionals separate points. The complement of the diagonal in the square of a compact metrizable set is second countable, so countably many functionals suffice: the open sets where each functional separates the pair cover it. Rescale each to take values in \([0,1]\) on the set and omit constants. These coordinates give a continuous affine injection; compactness makes it a homeomorphism onto its closed convex image. Singletons and the empty set are immediate. This consequence concerns abstract affine type. Effectivity requires a name for the image.

## 5. Exact computational cost of finding one prior

For this fixed \(K\), consider the multivalued inverse problem on the promised family of attainable observations constructed above. Its input is the output law \(y\) alone, named in TV. Its task is to produce any prior in the fibre, also in TV. This problem is Weihrauch-equivalent to closed choice on Cantor space (often denoted WKL). Here a reduction consists of computable pre- and postprocessing and a single use of the other choice problem.

For the upper bound, take the compact set \(P_0\) of laws on \(I\) with exactly the prescribed pair totals and filler mass, with no cut constraints. It is the computable continuous image of a Hilbert cube of independent splits: finite grids and the known uniform tails give effective total boundedness. More explicitly, a binary stream split into countably many subsequences provides binary expansions of every splitting coordinate. This gives a computable surjection from Cantor space onto \(P_0\) in TV. Equality \(Kp=y\) is effectively closed on that Cantor space since \(K\) is computable and \(y\) is supplied. Nonemptiness follows from the promise. Closed choice and evaluation give a prior.

For the lower bound, let a negative name describe a nonempty closed set \(A\) of binary sequences. In the cube of values \(q_s\) indexed by finite binary strings, impose \(q_{\varnothing}=1\), \(q_s=q_{s0}+q_{s1}\), and \(q_s=0\) whenever the cylinder \([s]\) misses \(A\). Disjointness of a cylinder from \(A\) is semidecidable by compactness from its negative name. The result is an effectively presented closed convex set relative to the input, and each path in \(A\) gives a unit flow in it. Encode this set by the theorem, ask for one prior, then read its coordinate flow. Starting from the root, dovetail positive tests on both children and choose one of positive mass. Every chosen cylinder meets \(A\). The nested cylinders give a point of \(A\) by closedness. This proves the lower bound. A nonempty computably closed binary path set with no computable member consequently gives a computable observation with no computable preimage. For example, take separators of two disjoint computably enumerable, computably inseparable sets of integers.

The conditioning parameter controls the *forward* TV contraction. All inverse statements here concern exact equality of output laws. The theorem supplies no positive observational tolerance for distinguishing different encoded sets.

## 6. Every finite observation time

The same kernel realizes the same prior fibre at every positive finite time. More precisely, for each constructed target \(y\) and every integer \(n\ge1\),
\[
 \{p:K^np=K^{n-1}y\}=\{p:Kp=y\}.
\]
This includes empty fibres. To see the reverse inclusion, write \(T\) for the self-adjoint operator on \(L^2(\pi)\) and \(V\) for the closed linear span of \(1\) and the centered features \(v_k\). The quadratic form in Section 3 gives \(\ker T=V^\perp\) because every coefficient is positive. Also \(T(V)\subseteq V\) and \(T\) is injective on \(V\). For an arbitrary prior, the density \(r=(Kp-y)/\pi\) is the uniformly convergent sum of centered features displayed in Section 3, hence belongs to \(V\). Detailed balance identifies forward propagation of a signed density with application of \(T\) to that density. Thus \(K^np=K^{n-1}y\) implies \(T^{n-1}r=0\); repeated injectivity on \(V\) gives \(r=0\). The other inclusion follows by iteration. In contrast, the limiting observation is \(\pi\) for every prior, since \(\|K^np-\pi\|_{\rm TV}\le\delta^n\). For an attainable target and a positive rational output tolerance, enumeration of finite rational priors and semidecision of strict output error below that tolerance finds an approximate solution. Approximating the output in this sense gives no bound on distance to a particular exact prior.

## Related setting

Effective realization of convex sets has a history in dynamics, including the problem of which simplices occur as invariant measures of computable systems. Here the operator is held fixed, the target law is varied, arbitrary compact convex shapes are allowed, and the metric estimates concern the priors in TV. This construction and its consequences are given as written proofs. See [Coronel, Frank, Hoyrup and Rojas on invariant measures](https://members.loria.fr/MHoyrup/simplices.pdf) for a related realization setting.
