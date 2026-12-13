# Finding tensor transporters by intersecting contraction images

Fix $k=\mathbf F_q$. Use the covariant convention $S=(g_X\otimes g_Y\otimes g_Z)T$ for an ordinary transporter, with the three maps independently invertible. Write $G_T$ for the group of transporters from $T$ to itself.

**Theorem.** Let $T\in X\otimes Y\otimes Z$, with maximum dimension $n$. Suppose that over $k$ one has

$$
 T=\sum_{i=1}^h x_i\otimes y_i\otimes z_i+E,
 \qquad E\in X_E\otimes Y_E\otimes Z_E
$$

with each of the three indexed families independent, $n-h\le a$ and each error space of dimension at most $a$. Given the tensor and the bound $a$, one can find generators of $G_T$ and a transporter to any second tensor of the same format, or report that none exists. The deterministic Turing reduction to ordinary tensor isomorphism decision over $k$ has work, query count and query lengths bounded by

$$
 q^{O_q(a)}(n+1)^{O_q(1)} .
$$

It computes every attainable determinant triple and can produce a witness for any prescribed triple. The special linear case prescribes $(1,1,1)$. The error spaces can overlap the displayed families arbitrarily. No presentation or rank decomposition is supplied.

**Consequence for tensor rank.** Suppose all dimensions equal $n$, every flattening is injective and the tensor rank over $k$ is at most $n+r$. Choose an expansion with $n+s$ terms, $s\le r$. In each position choose $n$ indices forming a basis, possible by injectivity. Their three-way intersection omits at most $3s$ terms. Use the intersection for the independent families and the remaining terms for $E$. Thus $a=3r$ suffices. In particular $r=O(\log(n+1))$ gives a polynomial reduction for fixed $q$.

This addresses a promised class of [Chen, Grochow, Qiao, Tang and Zhang's Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). It does not decide the rank promise. Its bound can grow exponentially on general tensors.

## An invariant for search

For $v\in Y$ let $p_T(v)$ be the probability that the image of the contraction $T_\lambda:Z^*\to Y$ contains $v$, under uniform $\lambda\in X^*$. Then $p_S(g_Yv)=p_T(v)$ by change of variables. This identity holds even though our eventual samples depend on the displayed coordinates.

All but at most $4qa$ of the $y_i$ have $p_T(y_i)\ge 1/4$. Indeed put $\xi_i=\lambda(x_i)$, independently uniform, and call an index erased if $\xi_i=0$. Extend the $z_i$ to a basis of $Z$. On $Z_E$ let $w_i$ be the restriction of the coordinate functional at $z_i$. Scan in order, maintaining the span of $w_j$ at earlier erased indices. Count a trial whenever $w_i$ is outside that span, before testing $\xi_i$. Each trial increases the dimension with probability $1/q$ and there are at most $a$ increases. Thus the expected number of trials is at most $qa$. At most $4qa$ indices have trial probability greater than $1/4$.

Whenever $i$ is active and is not a trial, a linear combination of the $i$th coordinate functional and earlier erased coordinate functionals kills $Z_E$ and has coefficient one at $i$. Applying it to the contraction gives $\xi_i y_i$. This event has probability at least $1-1/q-1/4\ge1/4$ outside the exceptions. The argument applies cyclically to all positions. The scans involving hidden coordinates here and below are used only for analysis.

## Estimating membership in a slice image

Let $k=\mathbf F_q$ and
$$
 T=\sum_{i=1}^{h} x_i\otimes y_i\otimes z_i+E\in X\otimes Y\otimes Z
$$
with each of the three lists independent. Suppose $E\in X_E\otimes Y_E\otimes Z_E$ for subspaces of dimensions at most $a$. For $\lambda\in X^*$ let $T_\lambda:Z^*\to Y$ be the contraction, and define
$$
 p_T(v)=\Pr_{\lambda\ \mathrm{uniform}}\,[\,v\in\operatorname{im}T_\lambda\,].
$$

**Lemma.** For $0<\varepsilon\le1$ put
$$
 m=\left\lceil 8q(a+2+\log(8/\varepsilon))\right\rceil,\qquad
 D=a+2m,\qquad \eta=\tfrac14\varepsilon q^{-D}.
$$
Here $\log$ is natural. On any $\eta$-biased sample of $X^*$, the fraction of contractions whose images contain $v$ differs from $p_T(v)$ by at most $\varepsilon$, simultaneously for every $v\in Y$. Bias means that every nontrivial additive character has expectation of modulus at most $\eta$. Only the tensor and the sample are required to compute these fractions. The decomposition is used in the proof.

**Proof.** Choose bases of $Y,Z$ extending the respective lists. For $\phi\in Z^*$ let $t_i=\phi(z_i)$, let $t'$ collect the remaining coordinates and let $s\in k^{\dim Z_E}$ represent the restriction to $Z_E$. Then
$$
 s=\sum_{i=1}^h w_i t_i+W't'
$$
for fixed columns $w_i$ and a matrix $W'$. Write $v_i$ for the first $h$ coordinates of $v$ and $v'$ for the rest.

Reading $\lambda$ on a basis of $X_E$ determines the matrix $C_\lambda$ of the contracted error from $Z_E^*$ to $Y_E$. Write $b_i$ and $B'$ for the rows of the fixed coordinate inclusion of $Y_E$ in $Y$. Put $\xi_i=\lambda(x_i)$. The condition $T_\lambda\phi=v$ is
$$
 v_i=\xi_i t_i+b_i C_\lambda s,\qquad
 v'=B' C_\lambda s .
$$
Call $i$ erased if $\xi_i=0$. Two scans suffice. Each scan proceeds in index order and keeps a span initially zero. A vector already in this span is skipped. Otherwise query $\xi_i$, and add the vector to the span if the answer is zero. Answers already known can be reused, but count every query within its own scan. Each scan uses only its own answers to decide where to query.

* The first scan uses the vectors $(v_i,b_i)$. The result spans all such vectors at erased indices. Testing $v_i=b_i C_\lambda s$ on this span enforces every erased equation.
* The second scan uses the columns $w_i$. Its final space $W$ is the span of all erased columns. For every $i$ with $w_i\notin W$ the value $\xi_i$ has been queried and is nonzero.

At active indices the value of $t_i$ is forced. The erased $t_i$ are free, contributing exactly $W$ in the equation for $s$. Thus in addition to the erased equations and the equation for $v'$, impose just
$$
 s-\sum_{i:w_i\notin W}
 w_i\,\frac{v_i-b_i C_\lambda s}{\xi_i}
 \ \in\ W+\operatorname{im} W' .
$$
All these conditions are linear in $s$ with known coefficients. They are necessary and sufficient, so consistency decides the event.

Truncate each scan after $m$ queries, flagging overflow only if another query is needed. Under uniform $\lambda$ the $\xi_i$ are independent and uniform. Analyzed separately, each scan queries distinct indices selected solely by its preceding answers. Its sequence of answers, padded after termination by independent draws, is therefore uniform. This argument does not condition on the earlier reading of $\lambda$ on $X_E$. Each zero answer increases the maintained dimension by one, and the final dimension is at most $a+1$. The chance of overflow for either particular scan is at most
$$
 \Pr[\operatorname{Bin}(m,1/q)\le a+1]\le \exp(-m/(8q))\le\varepsilon/8
$$
by the lower-tail Chernoff bound. Thus the union has probability at most $\varepsilon/4$.

The truncated test that rejects on overflow and the overflow flag itself are two events of one adaptive tree of depth at most $D$ over $k$. Every leaf is empty or an affine subspace defined by the linear answers on its path. A codimension-$c$ affine subspace has probability within $\eta$ of its uniform probability on the sample, by expressing its indicator as a sum of $q^c$ additive characters with coefficient magnitudes $q^{-c}$. There are at most $q^D$ leaves. Both event probabilities therefore change by at most $q^D\eta=\varepsilon/4$. Returning to the actual untruncated membership event costs at most the overflow probability in each distribution, at most $\varepsilon/4$ and $\varepsilon/2$ respectively. Adding the three errors proves the lemma. This is a deterministic comparison for each tree on the same sample, so no union bound over $v$ is needed. $\square$

## A deterministic family of short walks

**Lemma.** Fix $0<\delta\le1$, let $\Omega$ be a nonempty finite seed set and let $m\ge1$. There is an explicit list of sequences of seeds, of length
$$
 t=4\lceil1/\delta\rceil\lceil\log_2(2m+2)\rceil,
$$
with the following property. If $A\subseteq\Omega$ and $B_1,\ldots,B_m\subseteq A$ satisfy
$$
 \frac{|A\setminus B_j|}{|\Omega|}\ge\delta
 \quad(1\le j\le m),
$$
then some sequence stays in $A$ throughout and visits each $A\setminus B_j$ more than $\delta^2 t/32$ times. The list is independent of these sets. It has size at most $|\Omega|^2(m+1)^{O_\delta(1)}$ and takes polynomial time in this bound to enumerate. Repeated seeds count with multiplicity.

**Construction.** Index vertices by $(\mathbf Z/s)^2$ for $s=|\Omega|$, identifying their first coordinate with a seed. Thus every seed has the same number of preimages. When $|\Omega|$ is a square one may use $s=\sqrt{|\Omega|}$ and any bijection instead. Pull the sets back to the vertices without changing their densities.

Use the eight permutations given by
$$
 (x,y)\mapsto(x+2y+c,y),\qquad
 (x,y)\mapsto(x,y+2x+c),\qquad c\in\{0,1\},
$$
and their inverses, counting multiplicity. For their average transition matrix $P$, the largest eigenvalue on the orthogonal complement of the constants is at most $5\sqrt2/8$ by [Hoory, Linial and Wigderson, Construction 8.1 and Theorem 8.2](https://webusers.imj-prg.fr/~julien.marche/Ref_GL_GT/LinialHooryWigderson_expander_survey.pdf#page=65). The one-vertex case is immediate.

Take $Q=((I+P)/2)^l$, choosing a constant integer $l$ so that
$((1+5\sqrt2/8)/2)^l\le\delta/4$.
This is a symmetric positive semidefinite transition matrix, and its distance in operator norm from the averaging projection $\Pi$ is at most $\lambda=\delta/4$. Enumerate all starting vertices and all walks of $t-1$ transitions by $Q$, reporting the seed at each of the $t$ vertices. Each transition uses $l$ choices among sixteen possibilities, including eight stays, giving the asserted bound.

**Proof of coverage.** Use the uniform inner product on vertices and start the walk uniformly. Write $D_U$ for multiplication by the indicator $\mathbf1_U$ of a set. Put $\mu=|A|/|\Omega|$ in seed notation. The probability of staying in $A$ is
$$
 \langle \mathbf1_A,(D_A Q D_A)^{t-1}\mathbf1_A\rangle
 \ \ge\ \mu^t .
$$
Indeed $Q-\Pi$ is positive semidefinite, so $\langle\mathbf1_A,Q\mathbf1_A\rangle\ge\mu^2$. Apply Jensen's inequality to the spectral measure of $D_A Q D_A$ at the unit vector $\mathbf1_A/\sqrt\mu$.

For a set $B$ of density $\beta$, the probability of visiting $B$ at each of any $u\ge1$ specified times is at most
$$
 \beta(\beta+\lambda)^{u-1}\le(\beta+\lambda)^u.
$$
For every gap $g\ge1$ between specified times,
$\|D_B Q^g D_B\|\le\|D_B\Pi D_B\|+\lambda=\beta+\lambda$.
Multiply these bounds in the inner product with $\mathbf1_B$ at both ends, using stationarity at the first specified time.

Fix $B=B_j$, so $\beta\le\mu-\delta$, and put $\eta=\delta^2/32$, $z=\delta/4$. Staying in $A$ but visiting $A\setminus B$ at most $\eta t$ times has probability at most
$$
 \sum_{r\le\eta t}\binom tr(\beta+\lambda)^{t-r}
 \ \le\ z^{-\eta t}(\beta+\lambda+z)^t
 \ \le\ \mu^t e^{-\delta t/4}.
$$
For the last inequality use $\beta+\lambda+z\le\mu-\delta/2\le\mu e^{-\delta/2}$ and $\eta\log(4/\delta)\le\delta/4$. Summing over $j$ gives less than $\mu^t$ by the choice of $t$, proving coverage. $\square$

## Listing by intersections

Assume $n\ge1$ since the zero format is immediate. Use the estimation lemma with $\varepsilon=1/64$. Decrease its bias bound further if necessary so that $\eta\le 1/(8q^2 n)$. An explicit multiset of samples has size $q^{O_q(a)}(n+1)^{O_q(1)}$. Take an extension $K/k$ of smallest degree with $|K|\ge n/\eta$ and enumerate all pairs $s,t\in K$. In coordinates use

$$
 \lambda_j=\operatorname{Tr}_{K/k}(s t^{j-1}),\qquad 1\le j\le\dim X.
$$

By nondegeneracy of the trace pairing, every nontrivial additive character averages to zero over $s$ unless $t$ is a root of a fixed nonzero polynomial of degree less than $n$. This proves the bias bound. The extension can be built by enumerating polynomials and testing trial factors in time polynomial in $|K|$. Let $\widehat p$ denote the observed fraction and let $\Omega$ be the set of sample indices.

We give a deterministic list $L_Y$ containing **every** $v$ with $\widehat p(v)\ge c=1/8$. Fix such a $v$, and let $A$ be the set of sample indices witnessing membership. Let $D_i$ be the indices erasing $i$. Call $i$ exceptional if

$$
 \Pr_\Omega[A\cap D_i]<\delta=c/(2q).
$$

There are at most $K_0=\lceil 8q^2/c^2\rceil$ exceptional indices. Indeed let $J$ be their set and $H=\sum_{i\in J}(\mathbf1_{D_i}-1/q)$. The single and pair erasure probabilities differ from $1/q$ and $1/q^2$ by at most $\eta$ by independence under the uniform law and the affine subspace bound. Hence $\mathbf E_\Omega H^2\le |J|+3\eta |J|^2\le2|J|$. Also $\mathbf E_\Omega[\mathbf1_A H]\le-|J|c/(2q)$. Cauchy–Schwarz gives the claim.

Apply the walk lemma with $m=n$, taking $B_i=A\setminus D_i$ at nonexceptional indices and using the empty set to fill unused slots. Thus some walk stays in $A$ and erases each nonexceptional index at least $\rho t$ times, where $t$ is its length and $\rho=\delta^2/32$. For each enumerated walk form

$$
 U=\bigcap_{\lambda\ \mathrm{on\ the\ walk}}\operatorname{im} T_\lambda .
$$

Keep every vector of $U$ whenever $\dim U\le a+K_0+\lceil a/\rho\rceil$. The algorithm needs neither $v$ nor the hidden sets to run this enumeration.

For the guaranteed walk $v\in U$. To bound its dimension, extend the $y_i$ to a basis of $Y$. From the first $h$ coordinate functionals choose a maximal subfamily independent on $U$, indexed by $I$. At each step the projection of $U$ to the erased coordinates has dimension at most $a$, since only the contracted error can contribute there and its rank is at most $a$. Thus at most $a$ indices of $I$ are erased in that step. Counting erasures gives $|I\setminus J|\rho t\le at$. The remaining coordinates add at most $n-h\le a$ to the dimension. This proves the cutoff and hence the listing claim.

## From lists to generators

Test ordinary equivalence before searching for a transporter. If it fails, perform the stabilizer computation on the source alone. Otherwise the target inherits the promise. For each position take a basis of the span of the source list members with $\widehat p\ge 3/16$. Their codimension is at most $e=(1+4q)a$, by the bound on $p_T(y_i)$ and the estimation error. Every transporter takes every selected vector into the corresponding full target list, since the two estimates differ by at most $2/64$. This last assertion holds for every automorphism as well. The lists themselves need not be invariant.

Use the marked ordinary queries of [Finding low-rank slices](LowRankSlices.md), in the section on transporter search. They can prescribe images of vectors, subspaces and vectors modulo matched subspaces. Choose the images of the selected basis vectors one at a time from the full target lists, retaining an image exactly when a transporter exists with all accumulated prescriptions. There is always a successful choice. Once these images are fixed, the image of every subspace of the selected span is known. For each additional basis vector try its at most $q^e$ images modulo this span, then refine through a complete descending flag in the span with at most $q$ choices at each step. This yields all three matrices.

For generators use the same sequence of marks on the source compared to itself. At each step prescribe the identity on all earlier marks. For every attainable image of the next mark, complete one automorphism by the preceding procedure. These elements generate $G_T$. Indeed one can successively cancel the action of any automorphism on each mark by composing on the left with the inverse of the chosen representative. Previous marks stay fixed, including the subspaces needed for each quotient. The final pointwise stabilizer is trivial.

The enumerations, list calculations and searches have the stated cost by the dimension cutoff, sample size and walk bound. The determinant image is obtained by closing the generator triples under multiplication in $(k^\times)^3$. Recording a witness for each product and composing with one transporter gives a witness for every attainable triple. This proves the theorem. $\square$

## Image probabilities with noise confined to one mode

The sampling statement has a variant with **only** $E\in X\otimes Y\otimes Z_E$, where $\dim Z_E\le a$. There is no dimension restriction on the error in the contraction mode $X$ or the output mode $Y$. With the same independent leading vectors and the same definition of $p_T(v)$, put
$$
 m=\left\lceil16q(a+2+\log(8/\varepsilon))\right\rceil,\qquad
 D=2(a+1)m,\qquad
 \eta=\tfrac14\varepsilon q^{-D}
$$
for $0<\varepsilon\le1$. Then every $\eta$-biased sample approximates all $p_T(v)$ to within $\varepsilon$. In particular for fixed $q$ and fixed accuracy this requires inverse bias at most $q^{O_q((a+1)^2)}$.

**Proof.** Use bases extending the leading vectors as in the previous lemma. The relation for the restriction $s$ of $\phi$ to $Z_E$ remains
$$
 s=\sum_{i=1}^h w_i t_i+W't'.
$$
Now the error in output coordinate $i$ is $C_i(\lambda)s$, with $C_i(\lambda)$ a row of at most $a$ linear forms in $\lambda$. Set $\xi_i=\lambda(x_i)$ for $1\le i\le h$ and set $\xi_i=0$ identically for all remaining output coordinates. We must impose
$$
 \xi_i=0\quad\Longrightarrow\quad C_i(\lambda)s=v_i
$$
in all output coordinates, as well as the equations on the active coordinates and the relation defining $s$.

The first scan is now adaptive. Maintain the affine space $L$ of $\lambda$ consistent with answers read in this scan and the affine space $S$ of $s$ satisfying the erased equations imposed so far. Initially these are the full spaces. Reject if $S$ is empty. Otherwise, whenever possible, choose an index $i$ and a witness $s_0\in S$ such that for some $\lambda_0\in L$ one has
$$
 \xi_i(\lambda_0)=0,\qquad C_i(\lambda_0)s_0\ne v_i.
$$
Use fixed tie breaking. This is a decision tree for proving the sampling estimate, so no search for hidden coordinates is needed by the algorithm. Read $\xi_i$ and the entire row $C_i(\lambda)$, restricting $L$ accordingly. If $\xi_i=0$, impose the resulting equation on $S$. Once no witness exists, every possible remaining $s$ satisfies all erased equations at the actual input.

Under uniform input, conditional on previous answers the distribution of $\lambda$ is uniform on $L$. Thus $\xi_i=0$ with probability at least $1/q$. Within that affine slice the displayed inequality for the fixed $s_0$ holds with probability at least $1-1/q$, since the affine function is not identically zero there. With conditional probability at least $1/(2q)$ the scan therefore removes $s_0$, either strictly decreasing the dimension of $S$ or making it empty. There can be at most $a+1$ such successes. Truncate after $m$ steps. By comparison with $\operatorname{Bin}(m,1/(2q))$, the probability of needing a further step is at most $\exp(-m/(16q))\le\varepsilon/8$. For this comparison extend the success sequence by successes after termination. At each step the conditional success probability is at least $1/(2q)$, so a coupling using fresh uniform random numbers at each step dominates the independent Bernoulli sequence.

Independently of these choices, run the previous scan for the erased span $W$ of the $w_i$ with $1\le i\le h$, truncating after $m$ queries of $\xi_i$. In particular the artificial zeros in the additional output coordinates do not enter this scan. Its overflow probability is at most $\varepsilon/8$. For every queried index with $\xi_i\ne0$ read also $C_i(\lambda)$. As before, every $i$ with $w_i\notin W$ was queried and is active. In addition to $s\in S$, the exact remaining condition is
$$
 s-\sum_{i:w_i\notin W}w_i
 \frac{v_i-C_i(\lambda)s}{\xi_i}
 \ \in\ W+\operatorname{im}W' .
$$

Together the scans read at most $D$ field-valued linear answers. Their union overflow probability under the uniform measure is at most $\varepsilon/4$. Applying the same affine-leaf estimate to the truncated acceptance event and to overflow gives errors at most $q^D\eta=\varepsilon/4$ each. This again gives error at most $\varepsilon$ for actual membership. $\square$

## A larger error space

**Corollary.** Retain the independent families of the theorem, but require only

$$
 E\in X\otimes Y\otimes Z_E,\quad \dim Z_E\le a,\qquad
 \max(\dim X,\dim Y)-h\le a .
$$

The same conclusions hold with cost $q^{O_q(a^2)}(n+1)^{O_q(1)}$. In particular $a=O(\sqrt{\log(n+1)})$ gives polynomial cost.

Use the preceding variant of the estimation lemma. Recover the maps in $X,Y$ only, contracting in the other of these two positions and using $Z^*$ as the domain of each contracted matrix. The trial argument uses only the bound on $\dim Z_E$. The projection to erased coordinates has dimension at most $a$ at each step since the error factors through $Z_E^*$. It can vary with the step. Hence the walk and flag arguments work without change for these two positions, at the stated increased sample cost.

The maps in $X,Y$ force the map on the support $Z_0\subseteq Z$, the image of the flattening $F_T:(X\otimes Y)^*\to Z$. Indeed

$$
 g_Z F_T=F_S ((g_X\otimes g_Y)^*)^{-1}.
$$

Since the marks admit an extension, this determines an isomorphism of the two supports. Any invertible extension works. For stabilizer generation, after these marks the remaining group acts identically on $X,Y,Z_0$. Relative to a complement of $Z_0$ it is generated by elementary shears to $Z_0$ and by the general linear group on the complement. Use a field basis over the prime field for the shear coefficients, and elementary row operations on the complement. Appending these generators completes the chain. $\square$
