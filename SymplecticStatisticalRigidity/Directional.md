# Directional uncertainty and oriented Gaussian probes

This gives exact linear and nonlinear statements for individual covariance areas in [Dinov, Problem 4.11](https://arxiv.org/html/2607.07851v1#S4.SS4). Write $E_1,\ldots,E_n$ for the ordered coordinate two-planes, $J=\bigoplus_{j=1}^n\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$, and
$$
 u_j(C)=\sqrt{\det C_{jj}}
$$
for the directional area of a positive definite covariance. The labeled statistic is $j\mapsto u_j$. The unlabeled statistic is its multiset. Work throughout with absolute volume preservation.

## Exact linear rigidity and the optimal number of probes

Let $S\in GL(2n,\mathbb R)$ satisfy $|\det S|=1$. Use the baseline $D_0=I$ and any finite list of block-scalar covariances $D_\ell=\bigoplus_i t_{\ell i}I_2$, with $t_{\ell i}>0$. For each coordinate plane define its signature $q_i=(\log t_{\ell i})_\ell$, omitting the baseline. A signature class is the sum of the input planes with one common signature.

**Theorem.** Every simultaneous unlabeled preserver, and only those preservers, has the form $S=P O$, where $P$ is positive definite block diagonal with $\det P_{jj}=1$, and $O$ is orthogonal and sends every input signature class to the sum of equally many entire output coordinate planes. In the labeled case these output planes must carry the same prescribed signature as the input class. In the unlabeled case they can be any allocation of the classes, with their multiplicities unchanged. Inside each class the orthogonal isometry is arbitrary. If all signatures are distinct, the unlabeled group is
$$
 \{B\in GL(2,\mathbb R):|\det B|=1\}^{\,n}\rtimes\mathfrak S_n ,
$$
and the labeled group is its product subgroup with the permutation fixed to the identity.

**Proof.** The product of the prescribed areas of each probe equals $\sqrt{\det D_\ell}$. For a preservation witness the determinant of $S D_\ell S^T$ is $\det D_\ell$. The equality case in Fischer's determinant inequality makes every transformed covariance block diagonal. In particular $P=(SS^T)^{1/2}$ is positive definite block diagonal. Its block determinants are one, and $O=P^{-1}S$ is orthogonal. [Fischer inequality and equality case](https://arxiv.org/html/2607.07851v1#S3.SS4)

Each output plane is invariant for all $O D_\ell O^T$. The common spectral decomposition of these commuting symmetric matrices restricts on each output plane to an orthogonal decomposition into either one two-dimensional joint eigenspace or two one-dimensional joint eigenspaces. Thus every output plane receives two slots with signatures $a_j,b_j$, counted with multiplicity. Across the $n$ planes, the multiset of slots is the multiset of input signatures taken twice. Since $P$ has block determinant one, the vector of log-areas on output plane $j$ is $(a_j+b_j)/2$. Under either preservation hypothesis, each individual probe preserves the sum of squares of the log-areas. Therefore
$$
 \sum_i\|q_i\|^2
 =\sum_j\left\|\frac{a_j+b_j}{2}\right\|^2
 =\sum_i\|q_i\|^2-\frac14\sum_j\|a_j-b_j\|^2.
$$
Hence the two slots at every output plane have identical signatures. The restrictions for labeled measurements now follow immediately. In the unlabeled case every allocation of full signature classes maintains each probe's area multiset. This also proves sufficiency.

Accordingly, $I$ and one $D_1$ with pairwise distinct positive $t_{1i}$ give the full directional classification for $n\geq2$. There is no spacing or genericity requirement on these scalars besides distinctness. One positive definite covariance $D$ cannot suffice: every matrix $D^{1/2} O D^{-1/2}$ with $O\in SO(2n)$ preserves that covariance, and this connected group includes plane-mixing matrices. For $n=1$, the absolute volume condition already gives directional area preservation. Within the orientation-preserving ambient group impose $\prod_j\det B_j=1$, since permuting two-dimensional blocks has positive determinant.

The extracted class of a finite suite with repeated signatures need not be closed under multiplication, even with labels. It consists of the arbitrary class allocations just described. If one asks instead for preservation of the directional areas for every positive definite covariance, the necessary group follows from the two special probes and is sufficient because each output marginal covariance is $B_j C_{\pi(j),\pi(j)} B_j^T$. Using only the unlabeled scalar $\sum_j(\log u_j)^2$ at the anisotropic probe suffices for the Jensen step once both Fischer equalities and the baseline normalization have been established.

## General block-scalar suites without an isotropic baseline

An exact classification is still available. Write $D_0=\bigoplus_i t_{0i}I_2$, and put $p_i=\log t_{0i}$ and $q_i=(\log(t_{\ell i}/t_{0i}))_\ell$. Write
$$
 S=P O D_0^{-1/2},\qquad P=(S D_0 S^T)^{1/2}.
$$
The Fischer equalities give the block-diagonal $P$, and $O$ is orthogonal. Let $h_j=\log\det P_{jj}$. Each output plane again receives two slots $a_j,b_j$ from the joint-signature decomposition of the normalized $D_0^{-1/2}D_\ell D_0^{-1/2}$. The exact output conditions are that the multi-indexed entries
$$
 h_j,\qquad h_j+(a_{j,\ell}+b_{j,\ell})/2
$$
match the input values $p_j$, $p_j+q_{j,\ell}$ with labels, or as a separate multiset for every probe in the unlabeled case. Slot counts must agree with the joint-signature dimensions. Conversely every such assignment is realizable by orthogonal identification of the assigned subspaces and a positive definite block $P_{jj}$ of the specified determinant. The baseline equation guarantees $|\det S|=1$.

In the labeled case $h_j=p_j$ and the earlier Jensen equality applies to the normalized signatures. In the unlabeled case two profiles can fail even when the ratios distinguish all the planes. In two DOF take profiles $(1,2)$ and $(2,1)$. Keep the baseline output covariances equal to the input and let $O$ put one coordinate line from each input plane into each output plane. The quotients $2$ and $1/2$ give geometric mean $1$, so the output profile of the second probe also equals $(1,2)$, which is compatible with its unlabeled measurement. More generally, the isotropic-baseline Jensen argument still works if every input log-profile has the same ordering as the baseline. The usual rearrangement inequality then minimizes $\sum_j(\log t_{\ell j}-p_j)^2$ among all pairings of the two profiles. Jensen in the output slots gives the reverse weak inequality. Equality enforces identical signatures for both slots in every output plane.

## Relation to symplectic invariance

For a block-monomial preserver, write its nonzero blocks as $B_j=S_{j,\pi(j)}$ and $\epsilon_j=\det B_j\in\{1,-1\}$. Its induced skew form is $S J S^T=\bigoplus_j \epsilon_j J_2$. Mixed signs pass every directional area test, even on general positive definite covariances. They fail preservation of the whole symplectic spectrum, whose linear preserver group is symplectic or antisymplectic. Conversely an orthogonal symplectic mixing of modes generally changes the directional areas of a block-scalar covariance with distinct entries. Hence the directional and full-spectrum requirements define incomparable linear invariance classes before additional restrictions. Their intersection consists exactly of block-monomial maps with all the signs equal, with the permutation omitted in the labeled case. [Full-spectrum preserver proof](https://github.com/Dugongue/MathProofs/blob/main/SymplecticSpectrumPreservers/Proof.md)

If the ambient restriction is $\det S=1$ rather than absolute volume, mixed signs are still possible when $n\geq3$. At $n=2$ the signs in a directional preserver of positive orientation must be both positive or both negative. Global antisymplectic ambiguity always survives in even $n$ under positive orientation.

## One correlated probe synchronizes the signs

After the two directional probes with distinct signatures, put $K=S^T J S=\bigoplus_j\eta_j J_2$, with $\eta_j\in\{\pm1\}$ indexed by the input blocks. A single additional covariance distinguishes a common sign from mixed signs by either of two different scalar statistics.

For the quadratic statistic $Q(C)=\sum_j\nu_j(C)^2$, take $C=M\otimes I_2$, where $M$ is positive definite. The changes under $S$ satisfy
$$
 Q(C)-Q(S C S^T)=4\sum_{\{i,j\}:\,\eta_i\ne\eta_j}M_{ij}^2 .
$$
Indeed $Q(S C S^T)=-\tfrac12\operatorname{tr}(KC KC)=\sum_{i,j}M_{ij}^2\eta_i\eta_j$. A connected graph of nonzero off-diagonal entries makes the difference zero exactly for a common sign. For example $M=I+\mathbf1\mathbf1^T$ gives deficit $4k(n-k)$ when $k$ signs are negative.

For minimum symplectic eigenvalue alone, use $C=(I-\alpha\mathbf1\mathbf1^T)\otimes I_2$, with $0<\alpha<1/n$. Put $t=1-\alpha n$. The ordinary minimum eigenspace of $C$ is the collective two-plane $L=\{\mathbf1\otimes v:v\in\mathbb R^2\}$. For any orthogonal skew complex structure $K$, the minimum symplectic eigenvalue with respect to $K$ is the reciprocal of $\|C^{-1/2}K C^{-1/2}\|$. This follows by inverting $C^{1/2}K C^{1/2}$, whose singular values are the symplectic eigenvalues counted twice. The norm is at most $t^{-1}$, and equality forces a unit attaining vector $v$ and $Kv$ both in $L$, by equality at each of the two factors $C^{-1/2}$. Conversely $K(L)=L$ gives equality. Since $v,Kv$ span a two-plane, equality is equivalent to $K(L)=L$, which for the block signs means that every $\eta_j$ is equal. Thus the same single capacity value also repairs the sign ambiguity after the directional tests.

## Three scalar static probes are optimal for absolute volume

For $n\geq2$, among maps with $|\det S|=1$, the following three covariances characterize $S^T J S=\pm J$ using only the scalar $Q$ at each:
$$
 I,\qquad D=\bigoplus_j t_jI_2\quad (t_j>0\ \text{pairwise distinct}),\qquad
 (I+\mathbf1\mathbf1^T)\otimes I_2 .
$$
The same family therefore characterizes preservation using the whole symplectic spectrum.

First, $Q(SS^T)=Q(I)=n$ and the product of the squared symplectic eigenvalues is $\det(SS^T)=1$. Equality in the arithmetic–geometric mean inequality makes all these eigenvalues one. Put $\Sigma=SS^T$. The matrix $J\Sigma$ is similar to a real skew matrix and hence diagonalizable over $\mathbb C$. Its eigenvalues are all $\pm i$, so $(J\Sigma)^2=-I$ and $\Sigma J\Sigma=J$. Its positive square root $P=\Sigma^{1/2}$ is symplectic as well, since $J^{-1}\Sigma J=\Sigma^{-1}$ implies $J^{-1}PJ=P^{-1}$. Factor $S=P O$ with $O$ orthogonal. Then $K=S^TJS=O^TJO$ is orthogonal as well as skew.

Let $d_a$ be the ordered diagonal entries of $D$ in the $2n$ real coordinates. Orthogonality of $K$ gives
$$
 Q(D)-Q(S D S^T)
 =\frac14\sum_{a,b}(d_a-d_b)^2 k_{ab}^2 .
$$
In fact $Q(S D S^T)=\frac12\sum_{a,b}d_a d_b k_{ab}^2$, and the sum of squares along every row and every column of $K$ is one. Vanishing forces all entries between distinct coordinate two-planes to be zero. Each remaining block of $K$ is an orthogonal skew two-by-two matrix, hence a local sign times $J_2$. This argument constrains the induced skew form and does not require $S$ to preserve the directional decomposition. The final correlated probe uses the sign-deficit identity above.

Two positive definite covariance probes cannot achieve this for any static covariance-only statistic. Given any two such covariances $C_0,C_1$, orthogonally diagonalize $C_0^{-1/2}C_1 C_0^{-1/2}$ and reflect one eigenvector. Conjugating this reflection back by $C_0^{1/2}$ gives an involution preserving both covariances exactly by congruence. It has determinant minus one and cannot be symplectic. It cannot be antisymplectic either, since both eigenspaces of an antisymplectic involution are isotropic and must consequently both have dimension $n$. One of the reflection's eigenspaces has dimension $2n-1>n$.

For the restriction $\det S=1$ and $n\geq3$, two arbitrary covariance probes still cannot suffice. In the simultaneous eigen-coordinates obtained from the whitening, all even diagonal sign changes preserve both covariances. Let $J'$ be the transformed nondegenerate skew form. If every even sign change preserved $J'$ up to global sign, all nonzero entries of $J'$ would have to transform by the same character $\epsilon_a\epsilon_b$. The characters of distinct unordered pairs remain distinct on the even-sign subgroup when $2n\geq6$, since the pair-index symmetric difference is nonempty and has at most four elements. To separate them, flip one coordinate in that difference and one outside it. Nondegeneracy requires more than one nonzero pair, giving the desired contradiction.

For $\det S=1$ and $n=2$, $I,D$ already suffice. They give two local signs, whose product equals $\det S$ by the Pfaffian congruence identity. Thus both signs agree. One covariance is insufficient even in this case. Its stabilizer contains a conjugate of $SO(4)$, which is connected. If the entire conjugate preserved the skew form up to global sign, it would preserve it exactly by continuity from the identity. But no nonzero skew form is invariant under $SO(4)$. In orthogonal coordinates, an even sign change flipping one coordinate of any specified entry and one coordinate outside that entry changes the entry's sign. For $n=1$ the absolute volume assumption already gives the answer.

## One calibrated antisymmetric lag

Let $X$ be a centered random state with covariance $I$, let $Z$ be independent and centered with covariance $I$, and define
$$
 Y=bJX+\sqrt{1-b^2}\,Z,\qquad 0<b<1.
$$
This is a nondegenerate joint Gaussian pair when $X,Z$ are standard Gaussian. Each marginal has covariance $I$, and the skew cross-covariance is $K=\frac12(\mathbb E[YX^T]-\mathbb E[XY^T])=bJ$. If the same linear coordinate map $S$ is applied to both measurements, the new skew cross-covariance is $S K S^T$. Therefore preservation of this single signed matrix statistic is exactly $S J S^T=J$, with no need to assume volume preservation. Allowing a simultaneous reversal of the time orientation gives exactly $S J S^T=\pm J$.

An actual stationary Hamiltonian Gaussian construction uses $Y=e^{\tau J}X$. Then $K=\sin(\tau)J$, and any lag with $\sin(\tau)\ne0$ gives the same conclusion. Equality here refers to the skew part of the lag covariance. Requiring the entire one-time covariance or joint law would impose additional constraints.

In the directionally restricted group, a blockwise calibrated lag $K_\ell=\bigoplus_j k_{\ell j}J_2$ reads exactly $\epsilon_j k_{\ell,\pi(j)}$ on block $j$. This formula describes every degeneracy. For example, identically zero coefficients across all lags leave the sign of an unobserved block unconstrained. A single equal positive coefficient on every block detects all local sign flips. Distinct positive coefficient signatures in labeled lag data also determine the permutation. A single marginal Gaussian cannot distinguish clockwise and counterclockwise stationarity. The signed statistic is consistently estimable from paired observations with a calibrated time and coordinate orientation by averaging their skew outer products. This assertion requires paired observations of the two-time law.

### Local limits for differentiable coordinate maps

A local nonlinear analogue of the signed lag uses pairs $x+\varepsilon X,x+\varepsilon Y$ near every $x$, with bounded centered probes having skew cross-covariance $bJ$. Such probes can be built by the same linear formula with independent bounded isotropic inputs $X,Z$. After applying a differentiable map $f$, divide the skew cross-covariance by $\varepsilon^2$ and take its limit. Differentiability gives $b\,Df(x)J Df(x)^T$ by uniformity on the bounded probe support. Equality of all these local limiting statistics is exactly the pointwise symplectic condition. Gaussian input supports require a covariance integrability hypothesis to justify the same limit. Under a fixed directional block-monomial restriction, only the scalar sum of the signed within-block skew cross-covariances at one common nonzero positive calibration is needed to make every sign positive.
