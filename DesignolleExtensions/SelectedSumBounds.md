# Selected-sum bounds and rigidity for projective measurements

Written proofs. The quartic coercivity used in Theorem C is a previously kernel-checked input. The three statements below are new written endpoints of the present investigation and have not been independently Lean checked.

Let μ_{k,n}(t)=(1-n^{-1}\partial_t)^k t^n, and let λ_{k,n} be its largest zero. The positive zeros are real and simple, and λ_{k+1,n}>λ_{k,n}, by the logarithmic derivative on the interval above the largest zero. An outcome is allowed to be the zero projection. All Hilbert spaces in the norm bounds are finite-dimensional and nonzero.

## A. The sharp spectral comparison for tuples unbiased two orders below full

Let k ≥ 4 and n ≥ 2. Suppose that every (k−2)-subtuple of k n-outcome PVMs is algebraically (k−2)-fold unbiased, in the sense of Designolle–Farkas [Definition 1](https://arxiv.org/html/2609.20728v1#S3.SS1). Then the maximum norm of a selected sum is at least λ_{k,n}. Equality holds if and only if the entire tuple is algebraically k-fold unbiased. In particular the bound holds for every five-setting PVM tuple with three-fold unbiased subtriples, and equality exactly detects five-fold unbiasedness. The statement compares to the conjectured general bound on this specified class, with attainment whenever an algebraic k-UM exists.

### Residual word identity

Write u=1/n and ℓ=k−1. Remove one setting and let X_1,…,X_ℓ be the selected projectors in the remaining settings, with independent uniform labels. Set S=Σ_i X_i and let E_m be the sum of all ordered words of length m on distinct indices, with E_0=I, E_{ℓ+1}=0. Every E_m is self-adjoint and
`avg E_m = (ℓ)_m u^m I`, where (ℓ)_m is a falling factorial.

For every anchor i, put
`D_i = X_i Z_i X_i − (ℓ−1)!u^(ℓ−1) X_i`,
where Z_i sums the (ℓ−1)! ordered products on the indices other than i, and write D=Σ_i D_i. Heredity of algebraic unbiasedness gives the shorter anchored identities. Thus
```
S E_0 = E_1,
S E_m = E_(m+1) + Σ_(q=1)^m (ℓ−q)_(m−q) u^(m−q) E_q + 1_(m=ℓ) D.
```
Indeed, prepending an index either adds a distinct letter or encounters a repeated letter already in the word. If it encounters the letter in position p, the p−1 letters between the occurrences can be symmetrized. The anchored identity shrinks that interval, leaving q=m−p+1 letters, with (ℓ−q choose p−1) choices for the interval and (p−1)!u^(p−1) as its scalar. Only the encounter at p=m=ℓ uses the potentially missing relation, giving precisely D. Also averaging D_i in any one variable j≠i gives zero, since replacing that letter by uI invokes the order ℓ−1 relation with ℓ−1 choices for its position.

### Scalar resolvent for the word identity

Let M be the (ℓ+1)-dimensional matrix whose m-th column contains the coefficients of the identity without D. Its zeroth row is zero. On the positive-index block, rescale the basis to
`F_m=E_m /[(ℓ−1)_(m−1) u^(m−1)]` for m≥1, retaining F_0=I. Then the positive-index block is
`N=(I−U)^(−1)+uL`,
where U_{i,i+1}=1 and L_{i+1,i}=ℓ−i, with all other entries zero. The column at 0 is still e_1, and `avg F_m=ℓu I` for m≥1.

Define p_0=1 and p_1=t−1. The determinant of tI−N is p_ℓ, with recurrence
```
p_(m+1)=(t−1+um)p_m − tum p_(m−1).
```
For the determinant, multiply on the left by I−U to obtain a tridiagonal matrix with diagonal t−1+u(ℓ−i), and off-diagonals −t and −u(ℓ−i). Its trailing-minor recurrence gives the displayed formula. Equivalently the exponential generating series is exp(tz)(1−uz)^n, as is verified by differentiating in z. Therefore
`p_ℓ(t)=t^(ℓ−n)μ_{ℓ,n}(t)` as a polynomial, even when ℓ<n. In addition `p'_ℓ=ℓp_(ℓ−1)`, by differentiating in t. The spectral radius of M equals λ_{ℓ,n} because the eigenvalues are zero and the non-negative roots of p_ℓ.

For t>λ_{ℓ,n} write γ=(tI−M)^(−1)e_0 in the original E coordinates and Y_t=Σ_m γ_m E_m. All γ_m>0 because the convergent nonnegative geometric series contains a positive path from index 0 to every index. To compute its average, in the F basis define K=(tI−N)(I−U), and let ψ1=(1,…,1). Since ψ1(I−U)=e_1^T,
```
avg Y_t = [1/t + (ℓu/t) (K^(−1))_(1,1)] I .
```
The determinant of K is p_ℓ. Its first principal cofactor is h_{ℓ−1}=t p_{ℓ−1}−p_ℓ. In detail, the diagonal of K at q≥2 is t−1+u(ℓ−q+1), its upper diagonal is −t and its lower one is −u(ℓ−q). The trailing minors h_m therefore satisfy h_0=1, h_1=t−1+u, and
`h_m=(t−1+um)h_(m−1)−tu(m−1)h_(m−2)`.
Substitution of h_m=t p_m−p_(m+1) and the p-recurrence verifies the claim. Consequently
```
avg Y_t = [(1−ℓu)/t + u p'_ℓ(t)/p_ℓ(t)] I
        = u μ'_{ℓ,n}(t)/μ_{ℓ,n}(t) I .
```
At t=λ_{k,n}, the factor is 1 by the defining differential recursion for μ_{k,n}.

### Trace comparison and equality

Suppose all full selections are bounded above by tI with t=λ_{k,n}. If T is the omitted measurement, then tI−S≥T_a for every a, hence tI−S≥uI. Write H=[avg (tI−S)^(−1)]^(−1), the harmonic mean. The mean preserves the semidefinite order by two inversions, with a common positive regularizer for singular comparators, so H≥T_a. Compress by T_a and sum traces to give Tr H≥d. Strict inequality in the original bound would yield H≥T_a+δI and hence Tr H≥(1+δ)d.

For any self-adjoint Y of average I,
`Tr H ≤ avg Tr[Y(tI−S)Y]`. This follows by expanding the nonnegative expression `avg Tr[(Y−R)^*(tI−S)(Y−R)]` with R=(tI−S)^(−1)H, of average I. The word identity gives `(tI−S)Y_t=I−γ_ℓ D`. We obtain
```
avg Tr(Y_t D) = (γ_(ℓ−1)+2γ_ℓ) avg Σ_i Tr(D_i^2).
```
For m<ℓ−1 each word of E_m misses a non-anchor variable and vanishes after averaging its trace pairing with D_i. At m=ℓ−1 only Z_i survives, with X_i Z_i X_i=D_i+cX_i, and avg D_i=0. At m=ℓ, compress E_ℓ by X_i and divide its words by the position of i. End positions give 2X_i Z_i X_i. Each interior position and split of the other letters contributes the product of two shorter, fully symmetrized anchored sums, a scalar multiple of X_i by hypothesis. This proves the identity. The variational inequality is now
`Tr H ≤ d − γ_ℓ(γ_(ℓ−1)+2γ_ℓ) avg Σ_i Tr(D_i^2)`.
It rules out strict inequality in all full selections. At equality, every D_i vanishes in every residual selection, so all (k−1)-subtuples are algebraically unbiased.

To recover the top relation, carry out the following argument for each omitted setting T. Now D=0, so Y_t=(tI−S)^(−1). The upper bound `T_a ≤ tI−S` implies `T_a Y_t T_a≤T_a`, by conjugating with the inverse square root of tI−S and using `||Z^*Z||=||ZZ^*||`. Since avg Y_t=I, all these inequalities are equalities. For m<ℓ the compression T_a E_m T_a is a scalar multiple of T_a by the shorter unbiasedness identities, including m=0. The coefficient γ_ℓ>0 now forces T_a E_ℓ T_a to be constant across the selected residual labels, and its average is ℓ!u^ℓ T_a. This is the full k-fold relation.

Conversely, in an algebraic k-UM the residuals have D=0. To see tI−S>0 without assuming any comparison theorem, apply Cayley–Hamilton to the residual invariant word span. All polynomials (M^j e_0) evaluate to S^j, so p_ℓ(S)S=0 and λ_max(S)≤λ_{ℓ,n}<t. In the full algebraic tuple, every T_a E_m T_a is constant across residual labels, hence T_a Y_t T_a=T_a by averaging. The same compression criterion gives T_a+S≤tI. The proved lower bound gives equality.

### Strictly positive setting weights

The same result holds with arbitrary positive setting weights w_i. The comparison constant is the largest zero of
`mu_K(t) = prod_(i in K) (1 - (w_i/n) d/dt) t^n`,
where K is the full setting set. Equality again holds exactly for algebraic k-UMs. In particular, the tuples attaining the weighted spectral comparison are independent of the chosen strictly positive weights. The following proof uses the weighted simple-path polynomials, and recovers the unweighted result without the scalar Hessenberg calculation.

Fix the omitted setting of weight b>0. Call the residual set J, write `S=sum_(i in J) w_i X_i`, and use `w_A=prod_(i in A) w_i` with `w_empty=1`. For A contained in J put
```
p_A(t) = sum_(B subset A) (-1)^|B| (n)_(|B|) n^(-|B|) w_B t^(|A|-|B|)
       = t^(|A|-n) mu_A(t).
```
These are polynomials, even when the written power of t is negative. An application of the positive-weight differential factor to a real-rooted polynomial with nonnegative roots puts the new top root strictly above the old one: the logarithmic derivative decreases continuously from infinity to zero on that interval, and reaches n/b exactly once. The other new roots are nonnegative by interlacing in consecutive positive root intervals, with zeros of the remaining multiplicity retained. Thus if t denotes the full top root, then t is above the top root of every residual p_A, and `p_J(t)>0`.

Write u=1/n and c_m=(m-1)!u^(m-1). The scalar recurrence for any i in A is
```
p_A = (t-w_i) p_(A without i)
      - sum_(i in B subset A, |B|>=2) c_(|B|) w_B p_(A without B).
```
For a direct check, expand permutations of A with singleton weight t-w_i at vertex i and weight -u^(|B|-1)w_B for an oriented cycle on a block B of size >=2. Fix the subset of vertices contributing w rather than t. Its coefficient for cardinality m is `u^m sum_pi (-n)^cycles(pi)=(-1)^m(n)_m u^m`, by inserting the last vertex into an existing cycle or as a singleton. Alternatively group by the cycle containing i to get the recurrence above.

Let X_gamma be the product of the selected projections in an ordered list gamma of distinct indices, and also write gamma for its support when it occurs in a set expression. Define
```
Y_t = I/t + [1/(t p_J(t))] sum_(nonempty gamma) p_(J without gamma)(t) w_gamma X_gamma.
```
This is self-adjoint by reversing paths. Write D_i for the same unweighted anchored full-residual defect as above. Then
```
(tI-S) Y_t = I - [w_J/(t p_J(t))] sum_(i in J) w_i D_i.
```
To prove the formula, let W be the nonempty-path sum in Y_t, and expand (tI-S)W. Group terms by the final path V rooted at i. An incoming different letter should be prepended if it is new. If it first returns to i at a later position, it closes a cycle supported on i and a nonempty U outside V, followed by the rest of V. Sum the orders of this cycle before reducing it. If it repeats the first letter, account for idempotence by the coefficient t-w_i. With all proper cycles evaluated by hypothesis, the coefficient of w_V X_V is
```
(t-w_i) p_(J without V)
 - 1_(|V|>=2) p_(J without (V without i))
 - sum_(nonempty U subset J without V) c_(|U|+1) w_i w_U p_(J without (V union U)).
```
The scalar recurrence makes it zero unless V is the singleton (i), when it is p_J. A full residual cycle can occur only for such a singleton leftover path and U=J without i. This adds the unsimplified defect term -w_J w_i D_i. Therefore `(tI-S)W=p_J S-w_J sum_i w_i D_i`, proving the claim after including I/t.

To compute the mean, define `M_J=sum_(A subset J) |A|! u^|A| w_A p_(J without A)`. The average is `(M_J/(t p_J))I`. For a fixed support T of size m, the coefficient of its monomial in M_J is
`m! u^m sum_(s=0)^m (-1)^s binom(n,s) = (-1)^m (n-1)_m u^m`,
using Pascal's identity. It is the coefficient in `(1-|J|u)p_J + ut p_J'`; this identity includes m>=n with the usual zero binomial coefficients. Consequently `avg Y_t = u mu_J'(t)/mu_J(t) I=I/b`, since the full polynomial is `mu_J - bu mu_J'`.

Assume all full weighted selections are <=tI. Then tI-S>=bT_a for every omitted outcome, and >=buI after averaging. The same harmonic mean H as above satisfies Tr H>=bd, with a strict lower inequality if all full selections are strictly smaller than t. Apply the variational bound with the unit-mean test bY_t. When paired in trace with D_i, a path that misses a non-anchor variable vanishes on averaging. A path covering every non-anchor variable either omits the anchor or includes all indices. The former gives the squared defect with coefficient `(t-w_i)w_(J without i)/(t p_J)`; the latter gives twice the squared defect with coefficient `w_J/(t p_J)`, since the two endpoint positions survive and the interior positions factor by the shorter unbiasedness conditions. Hence
```
Tr H <= b d
  - b^2 w_J/(t p_J) sum_(i in J) w_i [(t+w_i) w_(J without i)/(t p_J)] avg Tr(D_i^2).
```
All coefficients of squares are strictly positive, proving the bound and forcing all residual D_i to vanish at equality. This works for every omitted setting independently. At equality Y_t=(tI-S)^(-1). Compression and the mean identity force `T_a Y_t T_a=T_a/b` pointwise. Every shorter path contribution grouped by support compresses to a scalar multiple of T_a by the known subtuple identities, and the coefficient on the remaining full path sum is `w_J/(t p_J)>0`. Its compressed value must therefore equal its scalar average, which is the full k-fold identity.

Conversely, if all cycles are algebraic, the path identity gives a right inverse to zI-S for every real z larger than the top residual root. Thus tI-S>0. In the full algebraic tuple all grouped compressions are fixed, and the mean gives `T_a Y_t T_a=T_a/b`. The projection compression criterion implies `S+bT_a<=tI`, proving equality in the comparison.



## B. Exact weighted selected-sum bound for binary settings and one arbitrary setting

Let A_1,…,A_r be the self-adjoint unitaries encoding r≥1 dichotomic PVMs, and let (Q_j)_{j=1}^n be one n-outcome PVM, n≥2. Let a_1,…,a_r,b be positive setting weights. Then the maximum over all choices of sign string σ and outcome j satisfies
```
max || Σ_i a_i (I+σ_i A_i)/2 + b Q_j ||
   ≥ [Σ_i a_i + b + sqrt(b²+Σ_i a_i²)]/2 .
```
The inequality is optimal over finite dimensions, with all Q outcomes nonzero if desired. Equality in any dimension holds exactly when the A_i pairwise anticommute and Q_j A_i Q_j=0 for every i,j.

Write B_σ=Σ_i a_iσ_i A_i/2 and h=Σ_i a_i²/4, and let L be the actual maximum in the theorem minus Σ_i a_i/2. Positivity of each selected sum means L=λ_max maximized over B_σ+bQ_j. Since antipodal signs occur and bQ_j≥0, ||B_σ||≤L; the uniform sign average of B_σ² equals hI. For t>L the compression criterion gives `bQ_j(tI−B_σ)^(−1)Q_j≤Q_j`. Pair opposite signs to get `bt Q_j avg(t²I−B_σ²)^(−1)Q_j≤Q_j`. Write X=B_σ² and m=t²−h>0. By the exact commutative-in-X inverse identity,
```
avg (t²I−X)^(−1) − I/m
  = avg [(X−hI)²(t²I−X)^(−1)]/m²
  ≥ avg (X−hI)² / (t²m²).
```
Any nonzero Q_j therefore gives bt/m≤1. Letting t decrease to L gives L≥(b+sqrt(b²+4h))/2. Moreover summing compressed traces over all j, using normalized trace τ, yields the dimension-independent estimate
```
(1/16) Σ_(i<l) a_i²a_l² ||A_i A_l+A_l A_i||_(2,τ)²
  ≤ L²(L²−h)²[1/(bL) − 1/(L²−h)] .
```
The sum of squares is the sign average of τ[(B_σ²−hI)²], by orthogonality of the characters σ_iσ_l. At equality the right side vanishes, so the operators anticommute. In this case B_σ²=hI and L>sqrt(h); the exact compression criterion at t=L reduces to `bQ_j B_σ Q_j≤0`, since L²−h=bL. Opposite signs therefore imply Q_j B_σ Q_j=0, and sign averaging against σ_i yields each Q_j A_i Q_j=0. Conversely these identities give the compression bound at the proposed L and prove equality.

For existence, take r+1 pairwise anticommuting self-adjoint unitaries on a finite-dimensional complex Clifford module. Such unitaries can be built using the usual tensor products of Pauli matrices. Use the first r for the binary measurements, and split the two eigenspaces of the last one into n nonzero mutually orthogonal subspaces after tensoring with a large enough identity. Every A_i exchanges the two eigenspaces, so all compressions vanish, as required. This extends the balanced dichotomic selected-sum case of [Designolle–Farkas Appendix D.2](https://arxiv.org/html/2609.20728v1#A4.SS2) to one unrestricted outcome count and arbitrary positive weights.

## C. Strict uniform ternary gaps for three and four settings

For each k∈{3,4} there exists ε_k>0, independent of dimension and outcome ranks, such that every k-tuple of ternary PVMs has a selected sum of norm at least λ_{k,3}+ε_k. The statement strengthens strict unattainability to a gap uniform even over increasing dimensions. An explicit numerical lower bound on ε_k is not extracted here.

### Three settings

Suppose triples of finite-dimensional ternary PVMs give maximum norms tending to λ=λ_{3,3}. Choose a free ultrafilter on the natural numbers. Form the unital C*-algebra of norm-bounded sequences of ambient matrices modulo the sequences whose normalized Hilbert–Schmidt norm tends to zero along the ultrafilter. This is a closed two-sided *-ideal since multiplication is norm bounded, involution is an isometry for the normalized Hilbert–Schmidt norm, and the Hilbert–Schmidt norm is bounded by operator norm. The quotient trace τ, given by the ultralimit of normalized traces, is faithful by definition. The PVM identities persist in the quotient. The selected sums are bounded above by λ I, since positive parts of any violation in the sequences tend to zero in operator norm.

The pair trace inequality of [Designolle–Farkas Appendix D.4, Lemma 12](https://arxiv.org/html/2609.20728v1#A4.SS4) applies in this tracial C*-algebra, with ordinary trace divided by dimension replaced by τ. To justify that transfer, their pair-defect identities use only projection multiplication and cyclicity of the trace, the polynomial-resolvent comparison uses continuous functional calculus on the bounded support, and the inverse-remainder bound uses a scalar lower spectral bound. Each residual λ I−S is at least I/3 by averaging the omitted setting, so there is no singular inverse in the argument. The coefficient of the pair-defect square is strictly positive and τ is faithful. On the other hand the harmonic mean H of the pair residuals dominates each omitted projection, giving τ(H)≥1. Thus all pair compression defects vanish.

For completeness the final triple rigidity argument also works in the quotient. For any fixed selected triple of pairwise MUM projections, identify their corners using the partial isometries supplied by the two-sided MUM identities with the first projection as anchor. The block Gram operator then has diagonal blocks I and off-diagonal blocks upper triangular entries 1/sqrt(3), 1/sqrt(3), and Ω/sqrt(3) for a unitary Ω in the anchored corner. More explicitly, if W is the row operator of these three isometries, the selected sum is WW*, the Gram operator W*W, and their nonzero spectra coincide in the rectangular matrices over the algebra. The Gram operator belongs to 3-by-3 matrices over the commutative C*-algebra generated by Ω. Evaluating at a spectral value exp(iθ) reduces to the scalar cubic computed in Theorem 13 of the same appendix, whose largest root is strictly increasing in cos θ. The upper bound at λ therefore implies Ω+Ω*≤(2/sqrt(3))I. Averaging the corresponding anchored compression P(QR+RQ)P over outcomes of Q and R gives exactly (2/9)P by completeness. All inequalities are consequently equalities, proving the algebraic ternary 3-UM identities in the quotient.

### Four settings and quantitative rigidity for every outcome count

Fix n≥2, let t_max be the largest selected four-sum norm, and put λ=λ_{4,n}. For any residual triple let S be its selected sum and τ the normalized trace. Put
`ω(t)=t[t³−3t²+3(n−1)t/n−(n−1)(n−2)/n²]`,
`G(t)=[ω(λ)−ω(t)]/(λ−t)`, `Y=G(S)/ω(λ)`, and `Φ=τ avg[ω(S)G(S)]`. The exact quartic proof gives avg Y=I and the coercive inequality
```
3 Σ + (λ+1)V/10 ≤ n³ Φ .
```
Here Σ is the sum of the normalized traces of squared pair compression defects, one orientation per pair, and V is the sum for all three of the squared anchored symmetrized cubic compression defects. This is the normalized-trace version of `quantitative_Phi` in the [original four-measurement Lean proof](https://github.com/Dugongue/FourProjectiveMeasurements/tree/cdaa832b29e345499cd8d8acacae806c1a42a562). Both pair orientations have equal summed trace squares by cyclicity. Thus Σ+V tending to zero makes every one of the two-sided pair and anchored ternary defects tend to zero.

The residuals t_max I−S are at least I/n by averaging the omitted measurement. Their harmonic mean H satisfies τ(H)≥1. Use the same test Y at λ in the variational inequality at t_max to obtain
```
1 ≤ τ(H)
  ≤ avg τ[Y(t_max I−S)Y]
  = 1 − Φ/ω(λ)² + (t_max−λ) avg τ(Y²).
```
The last identity uses (λI−S)G(S)=ω(λ)I−ω(S). The term avg τ(Y²) is at most max_{[0,3]} |G/ω(λ)|². Thus, for every n and every residual triple,
```
3 Σ + (λ+1)V/10 ≤ n³ max_(s in [0,3]) |G(s)|² (t_max−λ).
```
In particular, if ternary four-measurement maxima tended to λ_{4,3}, the defects would vanish in the same faithful tracial quotient. Hence an algebraic ternary 3-UM would exist.

### No ternary 3-UM in the quotient

Here is a dimension-free version of the obstruction from [Designolle–Farkas Appendix B](https://arxiv.org/html/2609.20728v1#A2). Its short proof works in any nonzero unital C*-algebra. Suppose that P,Q,R are ternary algebraic 3-UMs, with indices 0,1,2. All projections are nonzero by two-sided mutual unbiasedness. Use P_0 as the corner unit. Set `e_a=3P_a Q_0 P_0` and `f_b=sqrt(3) Q_b P_0`. The pair relations show `e_a^*e_a=f_b^*f_b=P_0`, `e_a e_a^*=P_a`, `f_b f_b^*=Q_b`. In coordinates via the e_a the block operator M=(sqrt(3)e_a^* f_b) is an operator Hadamard matrix: its entries are unitaries, MM*=M*M=3I, and its first row and column are I. The orthogonality equations with the first row and column force
```
M = [ I  I      I
      I  U     -I-U
      I -I-U    U ] .
```
Unitarity of U and −I−U yields U+U*=−I, U²+U+I=0, and U³=I, so M_ab=U^(ab).

For a fixed outcome R_c, set g=sqrt(3)R_c P_0, and V_a=sqrt(3)e_a^*g, unitaries in the corner. The blocks of Q_b and R_c in these coordinates are U^((a−a')b)/3 and V_a V_(a')*/3. The P-anchored cubic relations imply, for every b and row a,
```
Σ_(a'≠a) [W_(a') W_a* + W_a W_(a')*]=0,    W_a=U^(−ab)V_a .
```
The sum consists of two pair terms at each of three vertices. Subtracting the resulting equations implies every pair term is zero. With X=V_1 V_0*, Y=V_2 V_0* and Z=V_2 V_1*=YX*, the b=0 identities make X,Y,Z skew-adjoint. The b=1 identities then give U²X=XU, UY=YU² and UZU=U²ZU². The first one implies X*U=U²X*, so the second gives UZ=ZU. Substitution in the last yields ZU²=ZU, contradicting U²+U+I=0 by invertibility of Z and U. Thus the proposed quotient cannot exist. The infimum arguments above prove the two uniform positive gaps.

## Route and literature record

The unrestricted all-k claim of Theorem 9 in [Designolle–Farkas](https://arxiv.org/html/2609.20728v1#S5.SS1) remains a larger target. The selected route near the equality class replaces a higher-degree arbitrary-moment inequality with a single highest-cycle defect. The correctness test is the exact scalar resolvent average and positive squared-defect identity. Complete proof of positivity among lower-order interacting defects for unrestricted k≥5 would require a separate argument.

The other routes use sign symmetry where outcomes are binary, and the exact quartic trace coercivity where a known nonexistence theorem is stable under faithful tracial quotients. The weighted simple-path identity is related to the archived October 20 proof of algebraic-to-spectral equivalence and existence of the exact normalized parent. The new step here is the positive trace contribution of the highest cycle defects, which gives the comparison for tuples only known to be unbiased two orders below full. An October 20 archive note also extends the authors' ternary no-go to infinite-dimensional Hilbert spaces. The uniform selected-sum gaps add trace control and a limit argument. The weighted binary-plus-one norm criterion and equality use only the projection compression criterion and the exact resolvent identity. The gaps concern the selected-sum spectral optimization. Independently, the authors' numerical hierarchy and associated archived work on three-outcome marginal certificates concern generalized incompatibility robustness.

