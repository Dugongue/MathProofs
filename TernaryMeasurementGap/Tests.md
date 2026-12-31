# A finite set of marginal tests for the three-setting universal hierarchy

## Scope and attribution

We give a direct proof of the all-level upper bound for the three-setting selected-outcome hierarchy of [Designolle and Farkas, Appendix F](https://arxiv.org/abs/2609.20728v1). The bound and the graph-projection method are credited to the earlier trureturing work [Contextual gluing and selected-parent SOS dual bounds](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Quantum/Measurement/HigherUnbiased/ContextualCore.html) and [Exact local marginal geometry of the selected-parent hierarchy](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Quantum/Measurement/HigherUnbiased/LocalMarginalGeometry.html). Their descriptions also report a strict physical gap at three outcomes. No arithmetic certificate or formalization is used here.

The point of this version is to reduce the bound to a trace on one model triple and a single vector test per marginal. The vector tests use operators in dimension at most $4n^2$, independently of the word length. They do **not** test universal normalization, which is a separate algebraic identity throughout.

## 1. Statement

For $n\ge3$, write $s=1/n$. Let $x$ be the largest real root of
$$
 x^3-3s x-2s^2=0,\qquad \lambda=1+x .
$$
Let $P_a,Q_b,R_c$ be three projective measurements with $n$ outcomes each, allowing zero projections. Within one measurement the projections are pairwise orthogonal and sum to the identity. No commutation between different measurements is assumed.

At level $t$, take a polynomial $G$ in three self-adjoint idempotents, a sum of hermitian squares of polynomials of length at most $t$. Write $G_{abc}=G(P_a,Q_b,R_c)$. Require $\sum_{abc}G_{abc}=I$ in the universal projective-measurement algebra, and require each of
$$
 \sum_{bc}G_{abc}-\eta P_a,\quad
 \sum_{ac}G_{abc}-\eta Q_b,\quad
 \sum_{ab}G_{abc}-\eta R_c
$$
to be a sum of hermitian squares of words or linear combinations of words of length at most $t$ in the concrete outcome letters modulo the measurement relations. The level value is the supremum of $\eta$. This is the polynomial-identity formulation of Appendix F, with **no** requirement of individual normalization of monomials.

**Theorem.** At every level,
$$
 \chi^g_{3,t}(n)\le \frac{\lambda}{3}.
$$
Indeed for real-coefficient self-adjoint polynomials, after imposing universal normalization we need only $G\ge0$ at one triple of projections in dimension $n$, and nonnegativity of each of the three marginal residuals at one distinguished outcome on one specified unit vector, in three possibly different experiments. These tests are given below. The bound applies to every finite degree.

This is an upper bound on a class of rules for constructing parents. It is not an upper bound on what parents adapted to the entire experiment can achieve. The distinction is essential for the convergence question in [Designolle, Section VI.B](https://arxiv.org/abs/2509.10381v4).

## 2. The normalization identity

The hierarchy admits a real-coefficient optimum whenever it admits an optimum. Indeed the defining relations have real coefficients, and averaging a feasible polynomial with its coefficientwise conjugate preserves all the sum-of-squares constraints and the same value of $\eta$. We use real coefficients in the finite tests throughout.

Expand $G$ in reduced words in the three centered letters $A-sI,B-sI,C-sI$, where $A,B,C$ are the three input projections. Adjacent identical letters are eliminated by idempotence in the original variables. Every nonconstant word with nonzero coefficient has a **singleton**, a letter occurring exactly once. The constant coefficient is $n^{-3}$.

To see this, within each measurement take its mean-zero space, the span of $P_a-sI$ with the single relation that they sum to zero, and likewise for the other measurements. Products of these centered spaces with prescribed consecutive distinct settings form independent tensor spaces for distinct sequences of settings. For example identify each measurement algebra with the group algebra of the cyclic group of order $n$ by Fourier transform. Its mean-zero space is spanned by the nonidentity group elements, so the assertion follows from the reduced-word basis of the free product of three cyclic groups.

Summing a word over the outcome labels gives zero if it has a singleton. Otherwise, up to tensor permutation and powers of $n$ for absent settings, the sum is a tensor product of
$$
 \sum_a (P_a-sI)^{\otimes m}
$$
for the multiplicities $m\ge2$ and their analogues. Each is nonzero by evaluating at the first outcome in every tensor factor, giving $(1-s)^m+(n-1)(-s)^m\ne0$ for $n\ge3$. The identity now proves both assertions.

## 3. One trace test

Choose three unit vectors in $\mathbb C^n$ with pairwise overlaps of modulus $\sqrt{s}$ and oriented cyclic product
$$
 z=s^2+\mathrm i\,s^{3/2}\sqrt{1-s}.
$$
Such a Gram matrix exists since $|z|=s^{3/2}$, its order-two principal minors are $1-s$ and its determinant is $1-3s+2s^2>0$. Denote their ray projections by $A,B,C$. Use the unnormalized trace on the full $n$-dimensional space, including the orthogonal complement of the three vectors. The sum $S=A+B+C$ has norm $\lambda$ since its nonzero eigenvalues are those of the Gram matrix, whose characteristic polynomial at $1+u$ is $u^3-3su-2s^2$.

For every real polynomial $D$ in $B,C$,
$$
 \operatorname{Re}\operatorname{Tr}((A-sI)D)=0. \tag{1}
$$
In fact $BCB=sB$ and $CBC=sC$ reduce the check to $I,B,C,BC,CB$, where it follows from the pair overlaps and $\operatorname{Re}z=s^2$. This applies to all permutations. By cycling a singleton to the front of the trace, (1) gives
$$
 \operatorname{Tr}G(A,B,C)=n^{-2}. \tag{2}
$$
Here $G$ is self-adjoint, so taking real parts suffices. Similarly $\operatorname{Re}\operatorname{Tr}(A W)=0$ for any centered word $W$ having a singleton other than the first setting.

## 4. A marginal experiment

Take two rank-one orthonormal-basis measurements $Q_b,R_c$ on $\mathbb C^n$ with $\operatorname{Tr}(Q_b R_c)=s$ for every $b,c$, for instance the coordinate and Fourier bases. On the real Hilbert space $H=M_n(\mathbb C)$ with inner product
$$
 (U,V)=\operatorname{Re}\operatorname{Tr}(U^*V)/n
$$
these projections act by left multiplication. Use the same actions on the two copies in $H\oplus H$, denoting them by $Q_b,R_c$ again. The vector $\psi=(I,0)$ is unit. Let $P$ be the orthogonal projection onto the orthogonal sum of $\mathbb R\psi$ and
$$
 \{(\sqrt{2s}\,T,\sqrt{1-2s}\,T):T^*=-T\}.
$$
Complete $P$ to a measurement with $I-P$ and zero outcomes. If necessary complexify the whole real space, of real dimension $4n^2$, preserving these real vector tests.

Fix $Q=Q_b,R=R_c$. Hermitian matrices are orthogonal to skew-Hermitian matrices for the real inner product, so
$$
 P Q\psi=P R\psi=s\psi,\qquad
 P(QR+RQ)\psi=2s^2\psi .
$$
The normalized squared Hilbert-Schmidt norm of the matrix commutator is $2s(s-s^2)$ by $QRQ=sQ$ on the original space. The graph projection thus gives
$$
 \|P[Q,R]\psi\|^2=2s\cdot 2s(s-s^2)=4(\operatorname{Im}z)^2.
$$
This vector is orthogonal to $\psi$.

For any real polynomial $D$ in two letters put $\ell(D)=\operatorname{Tr}(A D(B,C))$. The map sending $1$ to $\psi$ and $\mathrm i$ to $P[Q,R]\psi/(2\operatorname{Im}z)$ is a real isometry $J$ from the complex plane into the test space. Choose the orientation of $z$ so that $\operatorname{Tr}(ABC)=z$, reversing the sign in $J$ for the opposite orientation. Then
$$
 P D(Q,R)\psi=J(\ell(D)),\qquad
 (\psi,D(Q,R)\psi)=\operatorname{Re}\ell(D).
$$
Indeed the five spanning elements used in (1) also span the real algebra of $Q,R$, with the same reduction rules. Taking real inner products gives
$$
 (\psi,D(Q,R)P E(Q,R)\psi)
 =\operatorname{Re}\operatorname{Tr}(A D(B,C) A E(B,C)) \tag{3}
$$
by the rank-one property of $A$. It follows by subtraction that (3) also holds with the two inner projections replaced by their centered versions $P-sI$ and $A-sI$.

## 5. Assembly

Evaluate the first marginal on $\psi$. In the average over $b,c$, all centered words having a singleton among the last two settings vanish. Their counterparts in the real trace against $A$ vanish by (1). Every remaining nonconstant term has exactly one occurrence of the first setting by Section 2, so (3) applies term by term. The constant contributes equally. Consequently
$$
 \eta\le \sum_{b,c}(\psi,G(P,Q_b,R_c)\psi)
       = n^2\operatorname{Tr}(A G(A,B,C)).
$$
Permuting the test gives the two other inequalities. Add them and use (2) and positivity at the model triple:
$$
 3\eta\le n^2\operatorname{Tr}(S G(A,B,C))
       \le n^2\lambda\operatorname{Tr}G(A,B,C)=\lambda .
$$
This proves the theorem. In particular no limiting moment representation is needed for this upper direction.

## 6. Extension to arbitrary Borel rules in one fixed dimension

There is a stronger statement with no degree, sum-of-squares, or even polynomial assumption. It requires normalization only on the actual projective measurements of a single finite dimension.

**Theorem.** Put
$$
 d_0=2n^2,\qquad n\ge3 .
$$
In any one dimension $d\ge d_0$, let $K$ be a Borel function of three orthogonal projections (meaning each is self-adjoint and idempotent, with no relations imposed between the three), with positive semidefinite matrix values. Suppose that for every triple of $n$-outcome projective measurements, the $n^3$ effects
$$
 K(P_a,Q_b,R_c)
$$
sum to the identity and have each marginal dominating $\eta$ times its designated projection. It even suffices to require this for **one prescribed list of ranks per setting**, where each list sums to $d$ and every rank is at least $2n$. Then
$$
 \eta\le\lambda/3.
$$
This holds in both real and complex Hilbert spaces. The rule may depend on the dimension and need not respect unitary conjugation or direct sums. For example, the dimension threshold here is $18$ when $n=3$.

In particular equal-rank measurements alone suffice whenever $n$ divides $d$. For $n=3,d=18$ only decompositions into three six-dimensional blocks are needed. The bound also permits a separate function at each output tuple, still depending only on the projections selected there.

It suffices to prove the result on the real space of dimension $d_0$ for equal ranks $r=2n$. In the complex case restrict to real projections and take real parts of the effects, preserving all inequalities on real vectors. For larger dimensions extend each measurement by a fixed decomposition of the orthogonal complement with block ranks equal to the prescribed ranks minus $r$. Compress the output to the smaller space. This produces a possibly label-dependent rule on equal-rank measurements. Relabeling such inputs and undoing the same relabeling on the outputs preserves feasibility. Averaging over independent uniform relabelings gives a single function at all output labels.

## 7. A decomposition from normalization

In this section every decomposition has $n$ blocks of rank $r$. Write $V$ for the real symmetric matrices in dimension $d_0$. We claim that a bounded Borel rule with the normalization in Section 6 has a decomposition
$$
 K(A,B,C)=n^{-3} I+L_1(B,C)[A-sI]
             +L_2(A,C)[B-sI]+L_3(A,B)[C-sI], \tag{4}
$$
where the $L_i$ are bounded Borel functions into the linear maps $V\to V$. Boundedness of $K$ follows here from positivity and normalization, since every rank-$r$ projection can be completed to an equal-rank decomposition.

We recall the [equal-rank frame argument](../MeasurementLimitsAndSubrank/Selected.md) to justify the change of domain. In one variable every bounded real function $f$ on rank-$r$ projections with zero sum on each such decomposition is $L(P-sI)$ for a linear functional $L$. Identify subspaces with their projections. Given rays $x,y$, the difference $f(A\oplus x)-f(A\oplus y)$ is independent of the $(r-1)$-plane $A$ perpendicular to both. Indeed if the rays are perpendicular, for two choices $A,A'$ take a common auxiliary $(r-1)$-plane perpendicular to both choices and both rays, possible since $d_0\ge3r$. Swapping the two rays between $A$ and this auxiliary plane and completing the remaining blocks equates the two differences, and likewise for $A'$. For general rays compare both with a ray perpendicular to the rays and both choices of $A$.

These differences telescope around triples by choosing one common $A$, so they are $g(x)-g(y)$ for a bounded ray function $g$. Replacing basis rays of an auxiliary perpendicular $r$-plane one by one by those of a given $r$-plane shows that the basis sum of $g$ on the latter is well defined and differs from $f$ by the same constant on perpendicular planes. Any two planes have a common perpendicular $r$-plane, so adjust $g$ by a constant to make the sums equal $f$. Grouping orthonormal bases into $n$ blocks gives zero sum for $g$ on every basis. By [Gleason's theorem](https://doi.org/10.1512/iumj.1957.6.56050), after shifting to a nonnegative function and undoing the shift, $g$ is a traceless quadratic form. This proves the claim, also componentwise for matrix values.

Choose finitely many rank-$r$ projections whose centered versions form a basis of the traceless subspace of $V$. Indeed their span contains the difference of any two ray projections by adjoining the same perpendicular $(r-1)$-plane, and such differences span by diagonalization. Extend linear maps from that subspace by zero on scalars. Let $T$ interpolate a function's values there by a linear function of the centered input. This is a bounded projection onto the one-variable zero-sum space, using only finitely many evaluations. The three slot operators $T_i$ commute, with $D_i=1-T_i$. For $F=K-n^{-3}I$, summing in slots two and three against arbitrary measurements leaves a zero-sum function in the first slot. Thus applying $D_1$ leaves zero after those two sums. Repeating with slots two and three shows $D_3D_2D_1 F=0$. Expanding
$$
 F=T_1F+T_2D_1 F+T_3D_2D_1 F
$$
gives (4).

Average both the rule and the decomposition by orthogonal conjugation, conjugating the input and undoing that conjugation on the output. All terms are bounded Borel functions, so these integrals exist and the averaged decomposition is equivariant term by term. Averaging preserves the hypotheses. From now on use this averaged rule and these equivariant maps.

Recall $r=d_0/n$. Call a pair $B,C$ standard here if both are projections of rank $r$ with $BCB=sB$ and $CBC=sC$. They act on their joint span as
$$
 B=\begin{pmatrix}1&0\\0&0\end{pmatrix}\otimes I_r,\qquad
 C=\begin{pmatrix}s&\sqrt{s(1-s)}\\\sqrt{s(1-s)}&1-s\end{pmatrix}\otimes I_r
$$
and vanish on the complement, in a suitable orthonormal basis. To obtain the second block of basis vectors apply $(C-sI)/\sqrt{s(1-s)}$ to the first block in the range of $B$. Consequently all standard pairs are orthogonally conjugate, and their real unital algebra consists of all two-by-two blocks of scalar multiples of $I_r$, together with an independent scalar on the complement. Indeed multiplication by $B$ and $I-B$ extracts the off-diagonal matrix units from $C$ up to a nonzero scalar, giving all matrix units on the span.

For such pairs, every equivariant term $L_1(B,C)[X]$ is a linear combination of
$$
 D X E,\qquad \operatorname{Tr}(D X) E, \tag{5}
$$
where $D,E$ are real polynomials in $B,C$. The same coefficients and polynomials work for all standard pairs by conjugation. The assertion holds also for the other two slots with the corresponding variables.

Here are details of the invariant-tensor assertion in (5). Extend from symmetric $X$ to general matrices by symmetrizing the input. The stabilizer contains independent orthogonal transformations on the multiplicity space of dimension $r$ (acting identically on its two copies) and on the complement of dimension $d_0-2r$. Fix the copy or complement of each of the four matrix indices, two input and two output. Invariance allows only pairings of indices in like spaces. Indeed coordinate sign changes require each coordinate to occur evenly. For two indices in each space, permutations give a multiple of the two Kronecker deltas. For four indices in one space there are three two-pair patterns, constant on each by permutations. The all-equal coefficient is their sum, as seen by evaluating the invariant four-linear form on four copies of $(e_1+e_2)/\sqrt2$ and comparing with four copies of $e_1$. Thus it too is represented by the three pairings. Pairing input with input gives a trace term, and pairing input with output gives a multiplication term, possibly on $X^{\mathsf T}=X$. The copy choices are effected by the indicated matrix units and the complement projection. This proves (5).

## 8. Matching the trace and vector tests

Use the triple of Section 3, now realified (view complex matrices as real operators) and repeated $n$ times. Denote it by $A,B,C$. It has real dimension $d_0$, each rank is $r=2n$ and every pair is standard. For any real polynomial $D$ in $B,C$,
$$
 \operatorname{Tr}((A-sI)D)=0,\qquad
 r^{-1}\operatorname{Tr}(A D)=\operatorname{Re}\ell(D), \tag{6}
$$
where $\ell$ always refers to the original complex triple. This follows by taking the real part of the complex trace and multiplying by $2n$. The analogous statements hold cyclically.

To match both kinds of terms in (5), use a mixture of tests in a **single** copy of the real Hilbert space $H=M_n(\mathbb C)$ of Section 4. Keep $\psi=I$ and the left actions of $Q_b,R_c$. Each such pair is standard. Within the real vector space of skew-Hermitian matrices let
$$
 T=\operatorname{span}_{\mathbb R}\{\mathrm iQ_b,\mathrm iR_c:1\le b,c\le n\},
 \qquad U=T^\perp\cap\{\text{skew-Hermitian matrices}\}.
$$
Here the symbols in the span are the original complex matrices. The two diagonal spaces in $T$ have orthogonal traceless parts since $\operatorname{Tr}(Q_b R_c)=s$. Consequently $\dim T=2n-1$, $\dim U=(n-1)^2$. Each commutator $[Q_b,R_c]$ belongs to $U$ by cyclicity and commutation within each measurement.

Let $\Pi$ denote orthogonal projection onto the indicated space and set
$$
 M=\Pi_{\mathbb R\psi}+2s\Pi_U+\frac{3-2s}{2n-1}\Pi_T.
$$
This positive contraction has trace $1+2s(n-1)^2+3-2s=2n=r$ and fixes $\psi$. Write $M$ as the expectation of a random rank-$r$ projection $P$ fixing $\psi$. In an eigenbasis containing $\psi$, its remaining eigenvalues lie in the unit cube with sum $r-1$. This slice has only integral vertices since two fractional entries would admit opposite perturbations and one fractional entry is impossible. A convex combination of vertices gives the desired distribution, fixed before the choice of labels $b,c$. Complete each $P$ by $n-1$ orthogonal rank-$r$ blocks.

For each pair $Q=Q_b,R=R_c$ of left actions and every pair of real polynomials $D,E$, the following identities hold:
$$
 \begin{aligned}
 (\psi,D(Q,R)(M-sI)E(Q,R)\psi)
 &= r^{-1}\operatorname{Tr}(A D(B,C)(A-sI)E(B,C)),\\
 \operatorname{Tr}((M-sI)D(Q,R))&=0. \tag{7}
 \end{aligned}
$$

For the first line, $M^{1/2}$ maps $I$ to itself, annihilates traceless Hermitian matrices and multiplies $[Q_b,R_c]$ by $\sqrt{2s}$. Hence the real Gram matrix of the five vectors $M^{1/2}D(Q,R)\psi$ for $D=1,Q,R,QR,RQ$ is precisely the Gram matrix of the five vectors $P D(Q,R)\psi$ in the doubled-space construction of Section 4 with its original graph projection. This follows directly by splitting $QR$ into its Hermitian and skew-Hermitian parts. Thus the uncentered formula follows from (3) and realification. The subtracted term agrees by the second identity for $\ell$ in Section 4 applied to $DE$.

For the trace identity let $W$ be the complex matrix obtained by evaluating $D$ on the original pair, and put $\tau(W)=\operatorname{Re}\operatorname{Tr}W/n$. The normalized real trace of left multiplication by $W$ on $H$ equals $\tau(W)$. Its trace against each of $\Pi_{\mathbb R\psi},\Pi_T,\Pi_U$ is the dimension of that space times $\tau(W)$. To see this, in each case a real orthonormal basis $F_j$ of the indicated space satisfies $\sum_j F_jF_j^*=(\dim\text{ space})I$. This is immediate on the line, and on either skew diagonal space use the basis $\mathrm i\sqrt{n}\,Q_b$ or $\mathrm i\sqrt{n}\,R_c$. For $T$, add these two identities and subtract the shared line of $\mathrm iI$ by orthogonality of the traceless parts. On the entire skew-Hermitian space the identity follows from unitary conjugation invariance and trace. Subtract the identity for $T$ to get that for $U$. This proves the asserted trace evaluations by cyclicity, so $\operatorname{Tr}(M D(Q,R))=r\tau(W)$, as required.

## 9. Applying the decomposition

At the realified model, (4), (5) and (6) give
$$
 \operatorname{Tr}K(A,B,C)=d_0/n^3,
$$
because each trace term vanishes and each multiplication term has trace zero by cyclicity. In $\operatorname{Tr}(A K(A,B,C))$, the terms centered at $B$ or $C$ vanish in the same manner, since $A$ belongs to the algebra of the remaining pair in each case. The terms centered at $A$ are given by (5).

In the marginal experiment, average $(\psi,K(P,Q_b,R_c)\psi)$ over $b,c$ and over the random choice of $P$. The terms centered at $Q_b$ or $R_c$ vanish by summation. For the terms centered at $P$, take the expectation by linearity, replacing $P$ by $M$, and use the same coefficients in (5) as at the model. Every trace term vanishes on both sides by (6) and (7), and every multiplication term agrees by the first line of (7). The constant agrees as well. Thus
$$
 \eta\le\mathbb E_P\sum_{b,c}(\psi,K(P,Q_b,R_c)\psi)
       =\frac{n^2}{r}\operatorname{Tr}(A K(A,B,C)).
$$
The other two marginal experiments yield the corresponding bounds for $B,C$. Summing and using $A+B+C\le\lambda I$ now gives
$$
 3\eta\le\frac{n^2}{r}\lambda\,\frac{d_0}{n^3}=\lambda .
$$
This proves the fixed-dimension Borel theorem. In particular, granting a rule the ambient dimension and arbitrary Borel operations on its three selected projections cannot exceed this bound once $d\ge d_0$.

**Consequence for three outcomes.** Combining this with [the level-three parent](Parent.md) and [the strict improvement](Finite.md), even in the single dimension 18 with only rank-six blocks, the optimal universal Borel rule using just the selected projections has value exactly $\lambda/3$. Allowing the parent to use all the blocks gives strictly greater visibility uniformly over these inputs. In particular this loss persists even if arbitrary Borel processing replaces polynomials. The same conclusion holds for any prescribed rank lists covered by Section 6 when $n=3$.
