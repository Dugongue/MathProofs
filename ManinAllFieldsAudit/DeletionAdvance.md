# Exact rank strata and puncture costs on the same boundary input

One fixed locally finite simplicial pair has both the exact Cantor–Bendixson witness space and the exact finite splitting readout, for the **same** boundary map on each rank input. The intact degree fibre is homeomorphic to the requested derivative cylinder or exact rank stratum. Deleting any open four-simplex at stage \(k\) exposes exactly the \(k\)-th finite splitting test on the observed compact fibre. The optimum whole degree height is the maximum of the lag-test height and the rank-certificate prefix height. Its square root gives the global Lipschitz cost up to absolute constants.

## 1. The two inputs to a common stage

Write \(K\subseteq2^{\mathbb N}\) for the nonempty compact set in the intrinsic rational-ray coordinate. The observation gives its occupied-cylinder bits. A binary splitting system of height \(r\) labels the binary tree of height \(r\) by occupied cylinders, with empty root label and incompatible proper extensions at the children. For a word \(s\in\mathbb N^r\), write \(P_K(s)\) for existence of such a system with labels of length at most \(j+s_{j-1}\) at level \(j\). This is a finite query to the occupied cylinders and is monotone in the caps. Enumerate all nonempty \(s_i\) by increasing weight \(\sum_j(s_{ij}+1)\), with a fixed tie order, and put \(\beta_i=1-\mathbf1_{P_K(s_i)}\). For \(k\ge0\) define

\[
E_k(K)=\{H\in\mathbb N^{\mathbb N}:\text{ there is no }i<k
 \text{ with }\beta_i=1\text{ and }s_i\preceq H\}.
\]

Every \(|s_i|\le i+1\) and every coordinate of \(s_i\) is at most \(i\). Indeed all singleton words of smaller weight occur first. Thus \(E_k(K)\) is determined by its first \(k\) entries and it contains the tuple beginning with \(k\) and then zeros. Put

\[
L_k(K)=\min_{H\in E_k(K)}\max(1,\sup_j H_j).
\]

The value is computable from the first \(k\) tests, is nondecreasing in \(k\), and is at most \(\max(1,k)\).

The other input is a closed rank certificate tree \(T=T(K,W,s)\) computed from the same observed \(K\), a coded well-order \(W\), and an optional cylinder word \(s\). To recall its construction, add a greatest stage to \(W\) and assign each label \(a\) a hit table \(H_a(v)\) for the proposed derivative. Put \(E_a(v,m)=1\) exactly when there are \(m\) pairwise incompatible occupied subcylinders of \([v]\) in \(H_a\). Require

\[
H_a(v)=1 \quad\Longleftrightarrow\quad
K\cap[v]\ne\varnothing\ \ \text{and}\ \
\forall b<a\ \forall m\ge1\ E_b(v,m)=1 .
\]

Store the least numerical witness of each available finite family, and the least failed \((b,m)\) for each missing hit that needs such an explanation. Require zero at unused witness fields. Affirmative existential data and minimality are finite tests, and universal conditions are indexed by their individual finite tests. At a successor the displayed equivalence says that the preceding compact derivative has infinitely many points in the clopen cylinder. At a limit it says that the nested preceding derivatives meet that cylinder at every stage, which is equivalent by compactness to their intersection meeting it. A well-order therefore forces one entire table and one set of arithmetic auxiliaries, by induction. A binary path hitting every prefix in the last table and extending \(s\) parametrizes the certificate space homeomorphically. For a rank stratum, include a further successor table and the least prefix of the selected ray missing that table. This prefix length depends locally constantly on the ray in the stratum, so the homeomorphism still holds.

Compile the resulting closed tree to a sequence of bounded-width integer quadratic rows \(Q_i\). For self-contained arithmetic details, first adjoin an escape branch with initial tag \(1\) followed by a strictly decreasing natural sequence, using initial tag \(0\) for the original certificate tree. The escape has arbitrary finite length and no infinite path. Encode each hidden natural digit by flags \(b_j\) and clocks \(d_j\), with rows

\[
b_j(b_j-1)=0,\quad
(1-b_j)d_j=(1-b_j)d_{j+1}=0,\quad
b_j(d_j-4d_{j+1}-1)=0.
\]

Flags are an initial string of ones followed by zeros. An infinite ticking run would make \(3d_0+1\ne0\) divisible by every power of four. The number \(a\) of initial ones gives unique clock values, starting at \((4^a-1)/3\). Use flag indicators for equality to a specified digit and finite chains of binary multiplication gates for the product of indicators on each forbidden prefix, multiplying the last indicator by its supplied forbidden-prefix bit. This gives precisely the intended closed tree branches. Every finite collection of rows is satisfiable by a decreasing escape longer than any tested prefix, padding its later digits by zeros to evaluate all clocks and gates. Distribute infinitely reused variables through adjacent equality-copy chains, with one occurrence per copy. Then every variable occurs in finitely many rows, with computable incidence. All gate outputs, copies and clocks are unique for each intact certificate. The pins are bits and units.

Write \(R_k\) for the minimum degree height for the first \(k\) of these **unwrapped** rows with all the original pins. Include one in the height. This is a computable, finite, nondecreasing function of the input and \(k\): try successive finite boxes on the variables of the first \(k\) rows, fill unrelated free coordinates by zero, and use the finite escape witness for termination. This computation does not require the rank audit or an oracle for the derivative.

## 2. Finite lag copies and the exact stage assembly

Use one finite tester for each \(n\ge1\), checking that its first \(n\) hidden degrees \(H_{n,j}\ge0\) avoid all \(s_i\) with \(i<n\) and \(\beta_i=1\). Its test rows are placed at stage \(n-1\), and its fixing rows at stage \(n\). Here “fixing” means choosing one canonical satisfying degree vector in this finite tester, of minimum height \(L_n\), and requiring that vector in stage \(n\). The canonical vector is found by finite box search over the first \(n\) caps and the finite test auxiliaries, using a fixed tie order.

For the required exact height of this tester, a forbidden word test chooses one discrepant coordinate using Boolean selectors whose sum is the forbidden bit. At a selected coordinate, divide the product of its selector and its cap by two successively, through the fixed bits of the target numeral. Binary remainder rows are \(q_j=2q_{j+1}+r_j\), \(r_j(r_j-1)=0\). To test whether the final nonnegative quotient is nonzero use a Boolean \(\epsilon\), \(q=\epsilon+\sum v_\ell^2\), and \((1-\epsilon)q=0\). The OR of the lower-bit mismatches and \(\epsilon\) must hold on a selected coordinate. The test is exact, and all chosen auxiliaries have height at most \(\max(1,\max H_{n,j})\): divisions decrease, sums of selectors are at most one, and square witnesses can be chosen with magnitude at most the square root of their argument. Target numerals enter only through their bits. Give each \(H_{n,j}\) an unconditional four-square nonnegativity certificate in both stages \(n-1\) and \(n\), with the same witness variables. Include those witnesses when fixing the canonical vector.

All \(n\)-th fixing targets have magnitude at most \(L_n\le\max(1,n)\). Supply their sign and magnitude as boundary bits of fixed widths for that \(n\). Convert them to prescribed degree values by guarded Horner chains, separately for positive and negative parts. Both chain outputs and their difference stay within the prescribed height when active. When inactive, all Horner outputs are zero and the chain is wholly neutral.

For an exact infinite named projection also include tail spheres \(H_{n,j}\) for every \(j\ge n\), and use only tails when \(n=0\). Their nonnegativity is duplicated unconditionally in stages \(j,j+1\). At stage \(j\) require \(c_{j+1}H_{n,j}=0\) for all \(n\le j\). Thus the tails are zero in the intact case. For a cut at \(k\) they can take any nonnegative values in monitor \(k\). At each stage only finitely many such tail requirements occur.

There is one common signal \(c_i\), with \(c_0=1\), and a residual \(c_{i+1}-c_i\) at stage \(i\). Use the outgoing signal \(c_{i+1}\) throughout. Stage \(i\) enforces the rank row \(Q_i\), the test of monitor \(i+1\), and the fixing of monitor \(i\) only when this signal is one. For any quadratic row, homogenize it with a unit and present a private copy \(v'=c_{i+1}v\) of each input, including that unit. Test the homogeneous row on the copies. If the signal is one, this gives the exact row and copies of the same height. If it is zero, the row and all its copied data are identically zero, even with arbitrary original values. This bilinear input gating avoids computing a possibly large quadratic residual at an inactive stage. Equalities to fixing values are implemented as \(c_{i+1}v\) equal to the signed output of the gated Horner chain. All templates have bounded arity and coefficients.

Wrap each entire finite stage in the following critical equations for its residuals \(F_j\):

\[
w_j=1+2F_j,\qquad 2u_j=w_j(w_j-1),\qquad p_j=\prod_{\ell\le j}w_\ell,
\qquad s_j=\sum_{\ell\le j}u_\ell,\qquad p_{\rm last}s_{\rm last}=0.
\]

The products and sums are binary chains. An intact stage forces residual zero, since every \(w_j\) is odd, and \(w(w-1)/2\) is nonnegative and vanishes only at \(0,1\). Its new coordinates are unique. For a deleted \(w_j\) row put its \(w_j=0\). For a deleted \(u_j\) row choose it to cancel the other terms. For a deleted product row set its output to zero, and for a deleted sum row set its output to minus the remaining summands. A deleted last row needs no adjustment. If the only nonzero residual is \(-1\), all these repairs use auxiliary values of absolute value at most one, since the undisturbed triangular values are zero except for one single one.

## 3. Exact fibres and exact puncture costs

In the intact system the signal is constantly one, every rank row is imposed, and every lag monitor is fixed to its computed integer vector with zero tail. Their certificates, fixing chains, input copies, and critical-stage coordinates are therefore unique. For the fixed input \(K,W,s\), they depend continuously on the original rank degree tuple, since new rank-input copies are coordinate copies and all lag data are constant on that fibre. Projection onto the original rank tuple and this extension map are inverse continuous maps in the product topology. Thus the exact homeomorphisms to the derivative cylinder and rank stratum hold on the merged pair. The perfect-kernel projection is also retained if the initial closed rank tree uses splitting-system witnesses for that query.

Now delete one row in stage \(k\). Every earlier stage is intact, so it enforces the first \(k\) rank rows and the test of monitor \(k\) if \(k>0\). The monitor's fixing rows are at the hole. The unconditional duplicated nonnegativity still holds, including for the tails. Consequently the prescribed stream of monitor \(k\) belongs to \(E_k(K)\), and every puncture extension has degree height at least \(\max\{R_k,L_k(K)\}\).

Conversely choose any \(H\in E_k(K)\) and any assignment to the rank variables meeting the first \(k\) rows. Take \(c_i=1\) for \(i\le k\) and zero thereafter. Give monitor \(k\) the stream \(H\), with genuine test auxiliaries for its first \(k\) entries. Give each earlier monitor its canonical fixed vector and zero tail. In the later monitors set all their data zero. Copies of inactive tests and all inactive fixing-chain values are zero, even for an arbitrary prescribed stream in monitor \(k\). The tail rows of monitor \(k\) use outgoing signals that have already become zero. Unconditionally duplicated nonnegativity is always satisfied, by choosing four-square witnesses. Stage \(k\) now has only the signal residual \(-1\), so the height-one repair works for whichever row is removed. All other stages are intact. This proves that the joint projected space is exactly the product of \(E_k(K)\) and the solutions of the first \(k\) rank rows, with the original pins.

In particular, for any prescribed \(H\in E_k(K)\), the exact minimum whole degree height is

\[
\max(1,R_k,\sup_j H_j).
\]

The lower bound follows from the two projections. For the upper bound choose a rank prefix minimizer. Every earlier monitor costs \(L_n\le L_k\le\max(1,\sup_j H_j)\), every active gated copy has its original height, and the repair costs at most one. This gives the exact optimum \(\max(R_k,L_k)\) when the stream is not prescribed. If a passing finite prefix \(h\) of monitor \(k\) is fixed, the least next degree remains the least lag cutoff capped by the number of tests \(h^\frown v\) before \(k\): those tested \(v\)'s are an initial interval by the weight order, and any longer forbidden word can be evaded by one sufficiently large next unspecified coordinate. Hence the finite readout refers to this very \(K\), without including the rank certificate cost in that named degree.

The intact height infimum is \(\sup_k\max(R_k,L_k)\), with value \(\infty\) if there is no bounded solution. For the direction involving bounded \(R_k\), the finite boxes of possible rank tuples have the finite intersection property. A diagonal choice supplies a full rank tuple of the same bound. All fixed monitors have height exactly \(L_n\).

The same construction can also preserve every strict rational localization. Add a replicated switch \(u_i\) with equality \(u_{i+1}=u_i\) at stage \(i\). In stage zero require

\[
u_0(u_0-1)=0,\qquad d=1+u_0+\sum_{\ell=1}^{4}z_\ell^2,\qquad p=dv,\qquad
u_0(p-1)=0,\qquad (1-u_0)v=(1-u_0)z_\ell=0 .
\]

Use \(c_{i+1}(1-u_i)\) as the rank-row guard, with its own gate, and leave the lag guards unchanged. An intact stage zero forces \(u_0=0\) integrally, since if \(u_0=1\) then \(d\ge2\) and \(dv=1\). Thus all integral spectral lower bounds from intact earlier stages still hold. The integral construction always takes \(u_i=0,v=z_\ell=0,d=1,p=0\); those values cost only one, and the sole residual \(-1\) at the cut remains the signal residual. For an inverted prime \(\ell\), take \(u_i=1\), \(v=1/\ell\) and four integer squares summing to \(\ell-2\), while every lag monitor uses its fixed integral data. This switches off all rank rows and leaves a full solution. By nilpotent localization, \(\pi_2,\pi_3\) of the localized sphere are the localized integers with the same Whitehead-square coefficient two. The rows therefore produce actual extensions over each localized target. [Hilton, Mislin and Roitberg](https://doi.org/10.1112/plms/s3-26.4.693)

## 4. Realization by one locally finite simplicial pair

Realize each row by the Whitehead attachment \(\sum c_{ab}[\iota_a,\iota_b]\) corresponding to its homogeneous quadratic \(\sum c_{ab}d_a d_b\). In the fixed \(S^2\) the composite is this coefficient times the Whitehead square, twice a generator of \(\pi_3(S^2)\). Thus a whole row block fills precisely when its degree row holds. Keep the wedge sites on a connected spine, with private edges for based attaching maps, and one marked unit sphere per row. Each stage is finite. Each variable has finite incidence: rank inputs use the equality-copy chains, finite monitors occupy two adjacent stages, and a tail and its square witnesses occupy at most two adjacent stages. There are only finitely many coefficient, arity, and repeated-variable templates. Use PL mapping cylinders, product collars and ball caps with compatible template triangulations. The open interior of each four-simplex belongs to a unique embedded row-ball interior. Removing one permits radial retraction of the surviving ball away from a point in the missing open simplex. After composing with the attaching map and taking relative PL approximation fixing the attaching base, this supplies exactly the one relaxed row. [Čadek, Krčál, Matoušek, Vokřínek and Wagner](https://arxiv.org/abs/1302.2370) · [Whitehead, §10](https://doi.org/10.1112/plms/s2-45.1.243) · [Cohen, §4](https://annals.math.princeton.edu/1967/85-2/p03)

Use regular Euclidean unit simplices and their length metric, also on each punctured subcomplex. The absolute degree of a restriction to a named unit-scale sphere is bounded by a fixed multiple of the square of its Lipschitz constant, by the area inequality. Conversely a degree-\(d\) map of a fixed sphere has Lipschitz bound \(O(\sqrt{1+|d|})\), using a square grid of scaled based degree-one disk maps. Compose these with the fixed retractions on mapping cylinders and punctured blocks. For an intact row, fill the attaching map in the product collar by the linear Lipschitz nullhomotopy theorem for \(S^3\to S^2\), then fill the cap constantly. All template constants are uniform. Piecewise paths give the global estimate in the induced length metric. Thus the optimum puncture Lipschitz constant is comparable to \(\sqrt{\max(R_k,L_k)}\), with constants independent of the observation, order code, stage and removed simplex. This is a written quantitative comparison for the merged construction. [Berdnikov, Theorem 1.1](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/topo.12239)
