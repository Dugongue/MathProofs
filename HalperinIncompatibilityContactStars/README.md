# Crossovers of the Halperin, incompatibility and contact-star theorems

**Status:** written informal proofs, self-checked, not independently audited. "Entry n" or "#n" refers to a working list of thirty results in this repository; every source file is named in the text.

Five results. Each combines two published theorems from the MathProofs collection, or one of them with a Hexagon deposit, and proves a statement that neither source states. Repository files are cited as `Package/File.md`. "Read in source" means the cited statement was checked in the file or paper itself.

Notation used throughout:

- $c=\cos(\pi/9)$ and $\eta_*=(1+c)/3$.
- For a simply connected space $Y$ of finite type with finite-dimensional rational cohomology, $\rho(Y)$ is the degree of the first relation of $H^*(Y;\mathbb Q)$, presented on a basis of its indecomposables. Write $W_Y=H^+/(H^+)^2$. Then $\rho(Y)$ is the first degree $j$ with $\dim(\Lambda W_Y)^j>\dim H^j(Y;\mathbb Q)$, and $\rho(Y)=\infty$ when there is no such degree.

---

## Result 1. A Halperin-degree fibre cannot lower the extension threshold

**Theorem 1.** Let $F\to E\xrightarrow{\pi} B$ be a fibration of simply connected spaces, each of the homotopy type of a finite CW complex. Suppose $F$ is positively elliptic, with
$$
H^*(F;\mathbb Q)=\mathbb Q[x_1,\dots,x_n]/(f_1,\dots,f_n),\qquad \deg x_j=2w_j,\quad \deg f_i=2d_i ,
$$
where $f_1,\dots,f_n$ is a homogeneous regular sequence in $(x_1,\dots,x_n)^2$. Put $W=\max_j w_j$. Assume $d_i>(n-1)(W-1)$ for every $i$. Then the following hold.

1. The fibration is totally non-cohomologous to zero: $H^*(E;\mathbb Q)\cong H^*(B;\mathbb Q)\otimes H^*(F;\mathbb Q)$ as $H^*(B;\mathbb Q)$-modules.
2. $\rho(E)\ge\min(\rho(B),\rho(F))$, and $\rho(F)=2\min_i d_i$.
3. The extension problem $\mathrm{EXT}(E)$, restricted to pairs with $\operatorname{cd}(X,A)<\min(\rho(B),\rho(F))$, is decidable. Equivalently, the first undecidable source dimension for the target $E$ is at least the smaller of the first undecidable source dimensions for $B$ and for $F$.
4. The bound is attained by $E=B\times F$. It can be strict: $S^2\to\mathbb CP^3\to S^4$ satisfies the hypotheses and has $\rho(F)=4$, $\rho(B)=\rho(E)=8$. Without total non-homology the inequality fails. The principal $SU(2)$-bundle $S^3\to E\to\mathbb CP^2$ with $c_2$ a generator has $\rho(E)=4<\min(\rho(\mathbb CP^2),\rho(S^3))=\min(6,\infty)$. Its fibre is elliptic but not positively elliptic.

Parts 2 and 3 hold for every fibration whose fibre has the Halperin property, for example a homogeneous space $G/H$ of equal rank (Shiga–Tezuka). They hold for every positively elliptic fibre if Halperin's conjecture is true.

### Sources used

- **Optimal generalized Halperin theorem.** `WeightedDegreesAndDecision/OptimalGeneralizedHalperin.md`, Theorem: over a field of characteristic zero, a weighted Artinian quotient $P/(f_1,\dots,f_m)$ with all relation weights $d_i>(m-1)(W-1)$ has no nonzero derivation of negative weight. Read in source.
- **Meier's criterion.** Meier, *Rational universal fibrations and flag manifolds*, Math. Ann. 258 (1982), Theorem A, as cited in the file above: a positively elliptic $F$ has no nonzero negative-degree derivation of $H^*(F;\mathbb Q)$ if and only if every fibration with fibre $F$ over a simply connected base is totally non-cohomologous to zero. Not read in the original.
- **Theorem E.** Hexagon 2612.00484v2, Theorem E (`top:thm:E`) and Proposition `top:prop:firstrelation`, both read in source. For a simply connected finite simplicial complex $Y$ that is not a rational H-space, $\mathrm{EXT}(Y)$ is decidable on instances with $\operatorname{cd}(X,A)\le d_0(Y)$ and $\Sigma^0_1$-complete at $\dim X=\operatorname{cd}(X,A)=d_0(Y)+1$. The proposition gives $\rho(Y)=d_0(Y)+1$. If $Y$ is a rational H-space, which happens exactly when $\rho(Y)=\infty$, then $\mathrm{EXT}(Y)$ is decidable.

### Proof

*(1)* Give $x_j$ weight $w_j$. Then $H^*(F;\mathbb Q)$ is the weighted Artinian quotient of the Halperin theorem with $m=n$. A graded derivation of odd degree vanishes because $H^{\mathrm{odd}}(F;\mathbb Q)=0$. One of degree $-2s$ is a derivation of weight $-s$. By the Halperin theorem every negative-degree derivation is zero. Meier's criterion then gives total non-homology over the simply connected base $B$. The Leray–Hirsch theorem (rational coefficients, finite type, trivial local system because $\pi_1B=1$) gives the module isomorphism. Hence:

- $\pi^*$ is injective;
- the Poincaré series satisfy $P_E=P_BP_F$;
- for the fibre inclusion $i$, $\ker i^*=H^+(B)\cdot H^*(E)$.

For the last point, write $e=\sum_\alpha\pi^*(\beta_\alpha)\theta_\alpha$ in a Leray–Hirsch basis $\theta_\alpha$ lifting a basis $b_\alpha$ of $H^*(F)$. Since $i^*\pi^*$ kills $H^+(B)$, $i^*e$ is the sum of the degree-zero parts of the $\beta_\alpha$ times the $b_\alpha$.

*(2), indecomposables.* The ring surjection $i^*$ induces a surjection $W_E\to W_F$. Suppose $[e]\in W_E$ maps to zero. Then $i^*e=\sum u_kv_k$ with $u_k,v_k\in H^+(F)$. Lift $u_k,v_k$ to $\tilde u_k,\tilde v_k\in H^+(E)$. Then $e-\sum\tilde u_k\tilde v_k\in\ker i^*=H^+(B)H^*(E)$. Modulo decomposables this element lies in the image of $\pi^*H^+(B)$, and hence in the image of $W_B$. Therefore
$$
\dim W_E^j\le\dim W_B^j+\dim W_F^j\qquad\text{for every }j. \tag{1.1}
$$

*(2), induction.* Let $m=\min(\rho(B),\rho(F))$. Below degree $m$ the cohomology of $B$ and of $F$ is free on the indecomposables. So the coefficients of $P_BP_F$ and of the series of $\Lambda(W_B\oplus W_F)=\Lambda W_B\otimes\Lambda W_F$ agree in every degree $j<m$.

For a graded space $U$ concentrated in positive degrees and $j\ge1$, $(\Lambda U)^j=(\Lambda U^{<j})^j\oplus U^j$. Here $(\Lambda U^{<j})^j$ depends only on $\dim U^i$ for $i<j$.

We prove by induction on $j<m$ that $\dim W_E^j=\dim W_B^j+\dim W_F^j$ and $\dim H^j(E)=\dim(\Lambda W_E)^j$. Assume this below $j$, and let $L$ be the common dimension of $(\Lambda W_E^{<j})^j$ and $(\Lambda(W_B\oplus W_F)^{<j})^j$. The surjection $\Lambda W_E\to H^*(E)$ from Proposition `top:prop:firstrelation`, together with (1.1), gives
$$
\dim H^j(E)\le L+\dim W_E^j\le L+\dim W_B^j+\dim W_F^j=\dim\Lambda(W_B\oplus W_F)^j=(P_BP_F)_j=\dim H^j(E).
$$
All the inequalities are equalities, which completes the induction. Hence there is no relation in any degree below $m$, and $\rho(E)\ge m$.

For the second claim in (2), every nonzero element of $(f_1,\dots,f_n)$ has degree at least $2\min d_i$, and the $f_i$ are nonzero relations among indecomposables. So $\rho(F)=2\min_id_i$.

*(3)* The space $E$ is finitely dominated, and its Wall obstruction lies in $\tilde K_0(\mathbb Z)=0$, so $E$ is homotopy equivalent to a finite simplicial complex. If $\rho(E)=\infty$, Theorem E(1) applies. Otherwise Theorem E(2a) gives decidability for $\operatorname{cd}(X,A)\le\rho(E)-1$, which contains the range $\operatorname{cd}(X,A)\le m-1$.

*(4)* **Products.** For $B\times F$, $W=W_B\oplus W_F$ and $H=H(B)\otimes H(F)$. In degree $m$ the series of $H$ is a sum of nonnegative products. The term $h_B^{m}h_F^0$ (or $h_B^0h_F^m$) is strictly smaller than its free counterpart, and no other term is larger. So $\rho=m$.

**Twistor fibration.** $H^*(\mathbb CP^3)=\mathbb Q[x]/(x^4)$ gives $\rho=8$; $H^*(S^4)=\mathbb Q[y]/(y^2)$ gives $\rho=8$; $H^*(S^2)=\mathbb Q[x]/(x^2)$ gives $\rho=4$. The fibre $S^2$ satisfies the hypothesis with $n=1$, and $\mathbb CP^3\to S^2$ is onto in cohomology.

**The $SU(2)$-bundle.** In the Serre spectral sequence, $E_2=\mathbb Q[u]/(u^3)\otimes\Lambda(z)$ with $d_4z=u^2$. This leaves $H^*(E)$ with basis $1,u,uz$ in degrees $0,2,5$. The relation $u^2=0$ in degree 4 is the first one. $\square$

**Corollary 1.1 (towers).** Let $E_k\to E_{k-1}\to\cdots\to E_0$ be fibrations of simply connected finite complexes whose fibres $F_\ell$ all satisfy the hypothesis of Theorem 1. Then $\rho(E_k)\ge\min(\rho(E_0),\rho(F_1),\dots,\rho(F_k))$. Induct on $k$ with Theorem 1.

### Why new

Earlier work on this pairing proposed and killed the equality $\rho(E)=\min$, using the twistor example. No inequality was stated. The repository's fibration and threshold files (`FixedMapThreshold`, `ExtensionLiftingExamples`, `ManinExtensionComplexityAndFibrewise/FibrewiseLifting.md`, and the `ComplexityLens*` packages) treat lifting along a given fibration, not the threshold of a total space. Neither the Halperin file nor 2612.00484v2 mentions fibrations of targets.

### Weakest step

Meier's criterion is cited, not reread. The finiteness of $E$ uses the standard Wall-obstruction argument. The decidability conclusion inherits Theorem E exactly as deposited.

---

## Result 2. A norm criterion for maximal incompatibility

For a triple $A$ of four-outcome POVMs, $\eta^{\mathrm g}(A)$ is the generalized compatibility visibility. For a triple of projective measurements put
$$
\Lambda(A)=\max_{a,b,e}\lambda_{\max}(A_{a|1}+A_{b|2}+A_{e|3}).
$$

**Theorem 2.** Let $A$ be a triple of four-outcome POVMs on a nonzero finite-dimensional complex Hilbert space $H$.

1. $\eta^{\mathrm g}(A)=\eta_*$ if and only if there is a nonzero subspace $K$, reducing every effect, such that the restricted effects $A|_K$ are projections and $\Lambda(A|_K)\le 1+c$. In that case $\Lambda(A|_K)=1+c$ for a suitable such $K$.
2. If $A$ is projective, then $\eta_*\le\eta^{\mathrm g}(A)\le\Lambda(A)/3$. In particular every triple of four-outcome projective measurements, of arbitrary and possibly unequal ranks and with zero outcomes allowed, has a selected sum with top eigenvalue at least $1+\cos(\pi/9)$.
3. If $A$ is projective and $\Lambda(A)=1+c$, then $A$ has a nonzero reducing subspace on which it is an algebraic four-outcome three-fold unbiased triple (3-UM).

### Sources used

- **Sharp universal incompatibility.** `SharpUniversalIncompatibility/SharpUniversalIncompatibility.md` and `EqualityAndMinimumDimension.md`, read in source:
  - $\eta^{\mathrm g}(A)\ge\eta_*$ for every triple;
  - $\eta^{\mathrm g}(A)=\eta_*$ if and only if the effects have a nonzero common reducing subspace on which they form an algebraic 3-UM;
  - compressing a parent to a reducing subspace gives a parent for the restriction;
  - the trace inequality $3\eta\dim H\le\sum\operatorname{Tr}[(P_a+Q_b+R_e)G_{abe}]$, from the Sharpness section.
- **Algebraic implies spectral.** Designolle–Farkas, Theorem 3, restated in `DesignolleExtensions/SpectralHeredity.md`, read in source: for an algebraic $k$-UM with $n$ outcomes of common rank $r$, every selected sum has characteristic polynomial $\mu_{k,n}^r$, where $\mu_{k,n}(t)=(1-n^{-1}\partial_t)^kt^n$ (`DesignolleExtensions/SelectedSumBounds.md`).

### Proof

**The constant.** $\mu_{3,4}(t)=t^4-3t^3+\tfrac94t^2-\tfrac38t=t\,(t^3-3t^2+\tfrac94t-\tfrac38)$. By the source, the largest root of the cubic is $1+c$, so $\lambda_{3,4}=1+c=3\eta_*$.

**(2), upper bound.** Let $(\eta,G)$ be feasible, so $\sum_{\mathbf j:j_x=a}G_{\mathbf j}\succeq\eta P_{a|x}$. Compressing by the projection $P_{a|x}$ and taking traces gives $\operatorname{Tr}\big(P_{a|x}\sum_{j_x=a}G_{\mathbf j}\big)\ge\eta\operatorname{Tr}P_{a|x}$. Sum over $x,a$. The right side becomes $3\eta\dim H$. The left side equals $\sum_{\mathbf j}\operatorname{Tr}[(P_{j_1|1}+P_{j_2|2}+P_{j_3|3})G_{\mathbf j}]\le\Lambda\sum_{\mathbf j}\operatorname{Tr}G_{\mathbf j}=\Lambda\dim H$. So $\eta\le\Lambda/3$.

**(2), lower bound.** This is the universal lower bound. Together, $\Lambda(A)\ge3\eta_*=1+c$.

**(1), forward direction.** Take $K$ from the equality theorem. On $K$ the triple is an algebraic 3-UM, so it is projective. Its outcome ranks are equal, say $r$, with $\dim K=4r$. By Designolle–Farkas, Theorem 3, every selected sum on $K$ has characteristic polynomial $\mu_{3,4}^r$, so its top eigenvalue is $1+c$.

**(1), reverse direction.** Compressing parents gives $\eta^{\mathrm g}(A)\le\eta^{\mathrm g}(A|_K)$. Part (2) applied on $K$ gives $\eta^{\mathrm g}(A|_K)\le\Lambda(A|_K)/3\le\eta_*$. With the universal lower bound, $\eta^{\mathrm g}(A)=\eta_*$.

**(3)** follows from (2) and the equality theorem. $\square$

### Why new

The equality theorem characterizes optimal triples by the defining polynomial identities. Part (1) replaces them by a single spectral-norm inequality on a projective block. The DF trace bound and the universal value had not been combined in the repository. Part (2) is a second proof of the four-outcome case of the three-setting selected-sum bound. That bound is already Lean-checked for arbitrary outcome numbers in the `FourProjectiveMeasurements` project. The novelty here is the derivation from the universal incompatibility value, not the bound.

### Weakest step

The universal lower bound is computer-assisted (an exact Gram certificate). Part (3) gives a 3-UM only on a reducing block. The Lean three-setting rigidity is stated for the whole space.

---

## Result 3. Exact maximal incompatibility is in P and C$_=$L-hard

**Problem $\mathrm{EXACT}_*$.** The input is a triple of four-outcome POVMs on $\mathbb C^d$ with entries in $\mathbb Q(i)$, given in binary. The question is whether $\eta^{\mathrm g}(A)=\eta_*$.

**Theorem 3.**

1. $\mathrm{EXACT}_*$ is decidable in deterministic polynomial time, although $\eta^{\mathrm g}(A)$ is the value of a semidefinite program and $\eta_*$ is irrational.
2. $\mathrm{EXACT}_*$ is $\mathrm C_=\mathrm L$-hard under logspace many-one reductions. Hardness holds already when the first two measurements form a fixed projective pair and the third is a noisy copy of a fixed projective measurement.

### Sources used

- **Equality theorem.** `SharpUniversalIncompatibility/EqualityAndMinimumDimension.md`, read in source, with the definition of algebraic $k$-UM from Designolle–Farkas, Definition 1. For four outcomes, an algebraic 3-UM is a triple of PVMs with
  - $P_{a|x}P_{b|y}P_{a|x}=P_{a|x}/4$ for $x\ne y$;
  - $P_{a|x}(P_{b|y}P_{e|z}+P_{e|z}P_{b|y})P_{a|x}=P_{a|x}/8$ for $\{x,y,z\}=\{1,2,3\}$.
- **An explicit four-outcome 3-UM with Gaussian-rational entries.** The $\alpha=0$ member of the family in `SharpUniversalIncompatibility/InequivalentExtremizers.md`. It lives on $\mathbb C^4\otimes\mathbb C^2$. $P$ is the coordinate PVM, and the outcome isometries of $Q,R$ are column blocks of $H/2$ and $(H_{ac}E_a)/2$, with entries in $\tfrac12\mathbb Z[i]$. Call it $(P,Q,R)$ on $\mathbb C^8$.
- **Singularity is complete.** Deciding whether an integer matrix is singular is $\mathrm C_=\mathrm L$-complete under logspace reductions (Allender–Beals–Ogihara, *The complexity of matrix rank and feasible systems of linear equations*, Comput. Complexity 8 (1999)). This is the same exact-equality phenomenon behind the $\mathrm C_=\mathrm L$-completeness of equality of rational stationary sources (`QuantumMemoryComplexity/Equality.md`).

### Proof of (1)

Let $\mathcal R$ be the following finite list of Hermitian matrix polynomials in the effects:

- $A_{a|x}^2-A_{a|x}$;
- $4A_{a|x}A_{b|y}A_{a|x}-A_{a|x}$ for $x\neq y$;
- $8A_{a|x}(A_{b|y}A_{e|z}+A_{e|z}A_{b|y})A_{a|x}-A_{a|x}$ for $\{x,y,z\}=\{1,2,3\}$.

A subspace $K$ reducing all effects satisfies $R(A)|_K=R(A|_K)$ for each $R\in\mathcal R$. So $A|_K$ is an algebraic 3-UM if and only if every $R(A)$ vanishes on $K$, since completeness of the restricted POVMs is automatic. By the equality theorem, $\eta^{\mathrm g}(A)=\eta_*$ if and only if some nonzero reducing $K$ lies in $N=\bigcap_{R}\ker R(A)$.

Let $\mathcal A$ be the unital algebra generated by the twelve Hermitian effects. Let $M$ be the smallest $\mathcal A$-invariant subspace containing $N^\perp=\sum_R\operatorname{ran}R(A)$. Then:

- $M^\perp$ is invariant, because the generators are Hermitian, and it is contained in $N$;
- if $K\subseteq N$ is invariant, then $K^\perp$ is invariant and contains $N^\perp$, so $K^\perp\supseteq M$.

Hence $M^\perp$ is the largest reducing subspace inside $N$, and $\eta^{\mathrm g}(A)=\eta_*$ if and only if $\dim M<d$.

Compute $M$ as follows. Set $M_0=N^\perp$ and $M_{t+1}=M_t+\sum_gg\,M_t$ over the twelve generators $g$. The chain stabilizes after at most $d$ steps. Keep each $M_t$ in reduced row echelon form. Then $M_t$ is the span of vectors $wR(A)e_i$ with words $w$ of length at most $t\le d$. These vectors have entries of bit length polynomial in the input. The echelon entries are ratios of minors of a matrix of such vectors, so they also have polynomial bit length. Each step is Gaussian elimination over $\mathbb Q(i)$, so the procedure runs in polynomial time.

### Proof of (2)

Reduce singularity of an integer $m\times m$ matrix $M$. Put $Z=M^{\mathsf T}M$, $\delta=1/(1+\sum_{ij}M_{ij}^2)$ and $S=\delta Z$, so that $0\preceq S\prec I$. On $\mathbb C^8\otimes\mathbb C^m$ define the instance
$$
A_{a|1}=P_a\otimes I,\qquad A_{b|2}=Q_b\otimes I,\qquad
A_{e|3}=R_e\otimes(I-S)+\tfrac14 I_8\otimes S .
$$
Each $A_{e|3}$ is a sum of tensor products of positive semidefinite matrices, and $\sum_eA_{e|3}=I\otimes(I-S)+I\otimes S=I$. Thus the instance is a POVM triple with entries in $\mathbb Q(i)$. Its entries are integer sums of products of input entries, so it is computable in logspace.

**If $M$ is singular,** pick $0\ne v\in\ker Z$. The subspace $K=\mathbb C^8\otimes v$ is invariant under every effect, because $A_{e|3}$ acts on it as $R_e\otimes1$. On $K$ the triple is $(P,Q,R)$, an algebraic 3-UM. So $\eta^{\mathrm g}=\eta_*$ by the equality theorem.

**If $M$ is nonsingular,** suppose $K\ne0$ reduces all effects and $A_{e|3}^2=A_{e|3}$ on $K$ for every $e$. A direct expansion gives
$$
A_{e|3}^2-A_{e|3}=-\tfrac12R_e\otimes(I-S)S+I\otimes\big(\tfrac1{16}S^2-\tfrac14S\big).
$$
Summing over $e$ gives $\sum_e(A_{e|3}^2-A_{e|3})=-\tfrac34\,I\otimes S(2I-S)$. This operator vanishes on $K$. Since $0\preceq S\prec I$, $\ker S(2I-S)=\ker S=\ker Z=0$, so $K=0$, a contradiction. Hence no reducing subspace carries an algebraic 3-UM, and $\eta^{\mathrm g}>\eta_*$.

So $M$ is singular if and only if the instance is a yes-instance. $\square$

**Small cases.** For $m=1$ and $M=(0)$ the instance is $(P,Q,R)$ itself, a yes-instance. For $M=(1)$, $S=\tfrac12$ and $A_{e|3}=\tfrac12R_e+\tfrac18I$, with eigenvalues $\tfrac58,\tfrac18$. It is not projective on any subspace, so this is a no-instance.

### Why new

The repository's complexity results for measurements and sources concern equality of stationary sources and unitary similarity. No decision result for incompatibility visibility or its extremizers was found by searching for incompatibility or visibility together with complexity terms. The point is that the universal equality theorem turns an SDP-valued question into a linear-algebra one, and that the exact-equality hardness of $\mathrm C_=\mathrm L$ survives in it.

### Weakest step

The exact class is open. Membership in $\mathrm C_=\mathrm L$ is not shown, because the invariant-subspace closure is not obviously a single rank test. The hardness uses the standard completeness of singularity.

---

## Result 4. Families whose every triple is maximally incompatible

Let $N(d)$ be the largest number of four-outcome POVMs on $\mathbb C^d$ such that every triple of them has $\eta^{\mathrm g}=\eta_*$. Write $\infty$ if there is no largest.

**Theorem 4.**

1. $N(d)=0$ for $d\le7$. Equivalently, no triple attains $\eta_*$ there.
2. For every $N\ge3$ there are $N$ four-outcome PVMs on $\mathbb C^{8\binom N3}$ all of whose triples attain $\eta_*$. In particular $\sup_dN(d)=\infty$.
3. In dimension $8$, every member of such a family with $N\ge3$ is a rank-two PVM, any two members are unbiased, and every triple is an algebraic 3-UM on all of $\mathbb C^8$. Moreover $4\le N(8)\le21$.

### Sources used

- **Minimum dimension and the converse.** `SharpUniversalIncompatibility/EqualityAndMinimumDimension.md`, read in source: an optimal triple has a reducing 3-UM block of dimension $4r$ with $r\ge2$; every $d\le7$ has minimum $>\eta_*$; and the converse (a reducing 3-UM block implies $\eta_*$).
- **Four settings.** Designolle–Farkas, Appendix C, as cited in `DesignolleExtensions/TripleWiseMaximum.md`, read in that file: four four-outcome PVMs of rank two on $\mathbb C^8$ every triple of which is an algebraic 3-UM. The appendix itself was not read.

### Proof

**(1)** is the dimension statement of the equality theorem.

**(2)** For each triple $\tau=\{x,y,z\}$ of settings take a copy $H_\tau=\mathbb C^8$. Let $x,y,z$ act on it as the three measurements of a fixed 3-UM triple, and let every other setting act as the first of them. Put $H=\bigoplus_\tau H_\tau$. Each setting is a direct sum of PVMs. Each triple $\tau$ has the reducing 3-UM block $H_\tau$, so it attains $\eta_*$ by the converse.

**(3)** Let $N\ge3$. Each member lies in some triple attaining $\eta_*$. That triple has a reducing 3-UM block of dimension $4r\ge8$, which must be all of $\mathbb C^8$. So every member is projective of rank two, and every triple is a 3-UM on $\mathbb C^8$. In particular $P_aQ_bP_a=P_a/4$ for any two members $P,Q$.

For the upper bound, put $p_a=P_a-I/4$. Then $\operatorname{Tr}(P_aQ_b)=\operatorname{Tr}(P_aQ_bP_a)=\tfrac12$, so
$$
\operatorname{Tr}(p_aq_b)=\tfrac12-\tfrac12-\tfrac12+\tfrac12=0 .
$$
The traceless Hermitian matrices $p_1,p_2,p_3$ of one member are linearly independent: a relation $\sum\alpha_aP_a=\lambda I$, multiplied by $P_b$, forces all $\alpha_b=\lambda$, and then $\alpha_4=\lambda$ too. Hence the members span pairwise orthogonal three-dimensional subspaces of the $63$-dimensional real space of traceless Hermitian $8\times8$ matrices, and $3N\le63$.

The lower bound is the Designolle–Farkas four-setting example. $\square$

### Why new

`DesignolleExtensions/TripleWiseMaximum.md` proves that exactly four settings are possible through one prescribed real Hadamard pair when every triple is unbiased on the whole space. Theorem 4 instead asks for every triple to attain the universal incompatibility minimum, which only requires a reducing block. The answer is unbounded in general. In the minimal dimension the problem collapses to the unbiased setting with the bound $21$.

### Weakest step

The gap $4\le N(8)\le21$ is wide. Whether $N(d)$ is finite for each fixed $d\ge9$ is open.

---

## Result 5. Exact sum-of-squares degree on two contact stars

Let $n\ge1$ and $r\ge s\ge n$. Let $T_1,T_2\subset\mathbb R$ be disjoint with $|T_1|=r$ and $|T_2|=s$. Identify a monic real polynomial $z^n+c_1z^{n-1}+\dots+c_n$ with $(c_1,\dots,c_n)\in\mathbb R^n$. Let $X\subset\mathbb R^n$ be the set of monic polynomials whose $n$ roots form an $n$-subset of $T_1$ or of $T_2$. Then $|X|=\binom rn+\binom sn$. Put
$$
\rho=r+s-2n+1 .
$$
For $f\colon X\to[0,\infty)$ let $e(f)$ be the least $e$ such that $f=\sum_jg_j^2$ on $X$ with real polynomials $g_j$ of degree at most $e$.

**Theorem 5.**

1. $e(f)\le\rho$ for every nonnegative $f$, and one square suffices.
2. For every $x\in X$ and all polynomials $g_j$ of degree at most $\rho-1$ that vanish on $X\setminus\{x\}$, $g_j(x)=0$. Hence $e(\delta_x)=\rho$ for every point indicator, and $\max_fe(f)=\rho$.
3. For $f_\varepsilon=\varepsilon+\delta_x$: $\lceil\rho/2\rceil\le e(f_\varepsilon)\le\rho$ for every $\varepsilon>0$; $e(f_\varepsilon)$ is nonincreasing in $\varepsilon$; and $e(f_\varepsilon)=\rho$ for all $0<\varepsilon<\varepsilon_0(X,x)$. Thus the Putinar degree on this finite variety stays bounded as $\varepsilon\to0$, but jumps to its exact maximum. This contrasts with the $\Omega(\varepsilon^{-1/4})$ growth at transverse corners.
4. Degree-$d$ hypersurfaces shatter $X$ (every subset of $X$ is $X\cap V(g)$ with $\deg g\le d$) if and only if $d\ge\rho$.

### Sources used

- **Two contact stars.** `HexagonGeometryAndProofs/TwoContactStars.md`, read in source, over any field, here $\mathbb R$:
  - the Hilbert function $H(d)=\binom rn+\binom sn-\binom{\max(r+s-d-n,0)}{n}$ for disjoint root sets;
  - at $d_*=r+s-2n$ the evaluation functionals on forms of degree $d_*$ satisfy exactly one linear relation, and every coefficient of it is nonzero.

  With leading coefficient $1$, forms of degree $j$ evaluated at the monic points give exactly the restrictions $F_j$ of polynomials of degree at most $j$ in $(c_1,\dots,c_n)$, and $F_j\subseteq F_{j+1}$.
- **Corner growth, for the contrast in (3).** `HexagonResearchExtensions/TransversalPutinar.md`, read in its crosswalk statement only: transverse corners force $\Omega(\varepsilon^{-1/4})$ degree for the product-plus-$\varepsilon$ certificate.

### Proof

Let $\ell=\sum_{y\in X}c_y\,\mathrm{ev}_y$ be the relation, with every $c_y\neq0$ and $\ell(F_{d_*})=0$.

**(1)** $H(d)=|X|$ exactly when $r+s-d-n<n$, that is $d\ge\rho$. So $F_\rho=\mathbb R^X$, and $\sqrt f\in F_\rho$.

**(2)** If $g$ has degree at most $d_*=\rho-1$ and vanishes on $X\setminus\{x\}$, then $0=\ell(g)=c_xg(x)$, so $g(x)=0$. If $\delta_x=\sum g_j^2$ on $X$, each $g_j$ vanishes on $X\setminus\{x\}$ and some $g_j(x)\neq0$, so some $\deg g_j\ge\rho$. Combine with (1).

**(3), lower bound.** Since $1\in F_0$, $\ell(1)=0$ and $\ell(f_\varepsilon)=c_x\ne0$. If $2e\le d_*$, then $\ell(\sum g_j^2)=0$ whenever $\deg g_j\le e$. Hence $2e\ge\rho$.

**(3), monotonicity.** Adding the square of a constant shows that $e(f_\varepsilon)$ is nonincreasing.

**(3), the jump.** Let $\Sigma_e=\{\sum v_j^2:v_j\in F_e\}\subseteq\mathbb R^X$, with pointwise squares. It is the image of the cone of positive semidefinite forms $G$ on $F_e^*$ under the linear map $G\mapsto(G(\mathrm{ev}_y,\mathrm{ev}_y))_y$. A positive semidefinite $G$ in the kernel satisfies $G\,\mathrm{ev}_y=0$ for all $y$. The $\mathrm{ev}_y$ span $F_e^*$, so $G=0$. A closed cone meeting the kernel only at $0$ has closed image, so $\Sigma_e$ is closed. If $f_{\varepsilon_k}\in\Sigma_e$ along $\varepsilon_k\to0$, then $\delta_x\in\Sigma_e$, and $e\ge\rho$ by (2).

**(4)** For $d\ge\rho$ take $g=\mathbf 1_{X\setminus Y}\in F_\rho$. For $d<\rho$ the set $Y=X\setminus\{x\}$ is not cut out, by (2). $\square$

**Small cases.** For $n=1$, $X$ is $r+s$ points on a line and $\rho=r+s-1$, the classical interpolation and separator degree. For $n=2$, $T_1=\{0,1,2\}$ and $T_2=\{3,4\}$, the four points are $(-1,0),(-2,0),(-3,2),(-7,12)$. No three of them are collinear, so no line separates a point and $\rho=2$, as stated.

### Why new

The general principle is standard for finite sets: a Cayley–Bacharach relation with full support forces the separator degree, and annihilating functionals bound sum-of-squares degree. Compare Blekherman, *Positive Gorenstein ideals*, Proc. AMS 143 (2015). The exact value on contact-star configurations, for all disjoint arrangements and not only the Gorenstein ones ($r\in\{s,s+1\}$), uses the full-support relation of the two-star theorem. No sum-of-squares or Putinar statement on contact stars appears in the repository.

### Weakest step

Everything rests on the nonvanishing of every coefficient of the top relation in the two-star theorem. The analogous three-star statement would need the same property for general three-star arrangements, which is not proved.
