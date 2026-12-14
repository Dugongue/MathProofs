# Linear energy amplification with few sampled tests

## 1. What is proved

The [quantum PCP conjecture, Conjecture 1.3](https://arxiv.org/pdf/1309.7495#page=4) asks for QMA hardness with constant normalized energy gap **and constant locality**. This note addresses amplification. Locality remains an obstruction. The object of the estimates is the actual expected energy minimized over all states, including entanglement across repeated copies.

Let $h_1,\ldots,h_m$ be Hermitian effects $0\preceq h_i\preceq I$, with mean $H$ and smallest eigenvalue $e$. Take $t\ge1$ registers of the same size. A word $s=(s_1,\ldots,s_t)$ specifies a binary measurement on each register with effect $h_{s_j}$ for outcome one on register $j$. The local measurements commute across registers. The input effects acting on **one** register need not commute. A test is the effect of accepting a specified set of counts of ones. For projector inputs every such test is a projector. For example the effect for a positive count is
$$
 G_s=I-\bigotimes_{j=1}^t (I-h_{s_j}).
$$
All tests below give energy penalties, so a low count should cost little. Write $\lambda(A)$ for the smallest eigenvalue.

**Theorem 1.** For every $m,t$ there is a deterministic algorithm, polynomial in $m,t$, producing a rational distribution on at most $64(1+t(m-1))$ words independent of the effects and their dimensions. The **same** distribution has all the following guarantees.

1. For the positive-count test $G=\mathbb E G_s$,
$$
 \frac{te}{te+27}\ \le\ \lambda(G)\ \le\ \min(3te,1).
 \tag{1}
$$
2. For $0\le a< b\le1$, $\theta=(a+b)/2$, let $G$ instead be the mean of the tests for a count strictly greater than $t\theta$. Then
$$
 e\le a\quad\Longrightarrow\quad \lambda(G)\le\frac{12a(1-a)}{t(b-a)^2},\qquad
 e\ge b\quad\Longrightarrow\quad \lambda(G)\ge1-\frac{12b(1-b)}{t(b-a)^2}.
 \tag{2}
$$
3. If each input effect is $k$-local, the terms use at most $tk$ sites each. The weighted mean can be represented by a uniform mean of at most twice the number of words of norm-at-most-one effects with all energies rescaled by one common known factor in $[1/2,1]$. For projectors and uniform weights directly there is an alternative using $O(m\max(m,t))$ samples for power-of-two $m$.

All size statements count tests described by lists of their factors and the count predicate. Dense $tk$-site matrices may take exponential space. When $t$ is polynomial in the input size the tests still have polynomial circuit descriptions for explicitly measurable input effects. The point of (1) is the full linear gain up to constant energy. For small $te$ this order is optimal for this positive-count template by its upper bound. At high baselines (2) amplifies even when the YES energy is large. For example the choice $t\ge 12/(b-a)^2$ makes both errors at most $1/4$.

**Theorem 2.** On the particular layer-preserving expander construction of [Bergamaschi, Metger, Vidick and Zhang, Definition 1.9](https://arxiv.org/pdf/2510.01333#page=8), with fixed number of commuting layers, fixed positive lower bound on layer weights and a uniform absolute spectral expansion bound, the soundness is $\Omega(\min(te,1))$. Section 5 proves this directly for their original distribution of tests. Their Theorem 1.2 gives a different dependence on $t$ and Appendix A already supplies a one-shot streaming construction. We do not claim the first streaming quantum PCP. The second-moment estimates below also give an option to use only linearly many weighted tests within each layer.

## 2. A classical sampling condition

Let $v_s\in\mathbb R^{tm}$ be the concatenation of the $t$ unit coordinate vectors indicated by $s$. Denote by $\mathbb E_0$ the average over a uniform independent word. The condition we use is
$$
 \tfrac13 M\preceq \mathbb E v_s v_s^t\preceq 3 M,\qquad
 M=\mathbb E_0 v_s v_s^t. \tag{3}
$$
Here and throughout, transposition of real vectors is indicated by a superscript $t$. In particular each marginal probability lies between $1/(3m)$ and $3/m$. The rank of $M$ is $r=1+t(m-1)$ since the common sum of the entries within any block is one and differences generate all the zero-sum directions separately. Thus $r$ is a support lower bound for condition (3), not necessarily for every energy guarantee.

For a fixed word let $Z_s=\sum_j h_{s_j}^{(j)}$ be the conditional mean count operator, with superscript denoting the register. Let $W_s$ be the conditional second moment operator of the **measured** count. The joint effect $M_{s,c}$ for count $c$ is a sum, over outcomes of that count, of products of the individual $h$ and $I-h$ on their respective registers. Thus
$$
 \sum_c M_{s,c}=I,\qquad Z_s=\sum_c c M_{s,c},\qquad W_s=\sum_c c^2 M_{s,c}
 =Z_s^2+\sum_j (h_{s_j}-h_{s_j}^2)^{(j)}.
$$
Put $S=\sum_j H^{(j)}$, $B=\mathbb E Z_s$, $W=\mathbb E W_s$. We have
$$
 \tfrac13 S\preceq B\preceq3S,\qquad
 W-B^2\preceq W-BS-SB+S^2
 \preceq 3\left(S-\sum_j(H^{(j)})^2\right)
 \preceq3(S-S^2/t).
 \tag{4}
$$
The first comparison in the chain adds the positive square $(B-S)^2$. For the second, apply (3) to the Hilbert-space-valued linear function of $v_s$ given by $(Z_s-S)\psi$ for each vector $\psi$. Constants are linear in the word indicators since the first block sums to one. The squared norm has at most three times its independent expectation, by expanding in an orthonormal basis. Add the remaining positive correction $W_s-Z_s^2$, controlled by the marginal bounds. Under independent sampling all off-register covariances vanish, giving the middle expression. The final comparison follows by summing the squares $(H^{(j)}-S/t)^2$. In particular nothing here assumes that $B$ commutes with $S$.

A useful simpler option is a pairwise independent word. It gives (3) with equality and factors one in (4) in place of three. For $m\ge2$ a power of two, work in a binary extension field of size $q$ the least power of two at least $\max(m,t)$. Take $t$ distinct field elements $a_j$ and a surjective binary-linear map $L$ onto the $\log_2 m$-bit labels. Choose $u$ uniform on the field and $b$ independently uniform on the labels, using $s_j=L(a_j u)+b$. Each pair has uniform difference independent of the first coordinate. This uses $mq$ words and can be implemented by exhaustive construction of the field in polynomial time in $q$. For $m=1$ take the lone word.

## 3. Returning from operator moments to energy

For positive count, the matrix
$$
 \begin{pmatrix}G&B\\ B&W\end{pmatrix}
$$
is positive semidefinite by summing the positive matrices with scalar blocks $(1,c)^t(1,c)$ tensored with each weighted effect for $c>0$. From (4), $W\preceq B^2+9B$. Taking a Schur complement with that larger lower block, when $e>0$ we obtain
$$
 G\succeq B(B+9I)^{-1}.
$$
Its smallest eigenvalue is at least $te/(te+27)$ since $B\succeq S/3$. At zero the lower bound is automatic. For the upper bound use $G\preceq B\preceq 3S$ on a tensor power of a ground state, together with $G\preceq I$.

For a general count threshold consider the isometry $J$ taking $\psi$ to the direct sum of $\sqrt{\Pr(s)}M_{s,c}^{1/2}\psi$ over all $s,c$, and let $C$ be multiplication by $c$ there. Then
$$
 (JS-CJ)^*(JS-CJ)=W-BS-SB+S^2\preceq 3(S-S^2/t).
$$
For $e\le a$, apply this to the tensor power of a ground state. It has $S$-eigenvalue $te$ and the high-count components cost at least $t^2(\theta-e)^2$ per unit squared norm. This gives the first bound of (2), since $u(1-u)/(\theta-u)^2$ is increasing for $0\le u<\theta$.

For $e\ge b$ let $F$ be $J$ projected to the low-count components $c\le t\theta$. Its squared norm is $1-\lambda(G)$. If nonzero take a unit top right singular vector $\psi$ and the corresponding unit left vector $\phi=F\psi/\|F\|$. Put $u=\langle\psi,S\psi\rangle/t\ge b$. By the singular vector equations
$$
 t(u-\theta)\|F\|
 \le |\langle\phi,(FS-CF)\psi\rangle|
 \le \sqrt{3tu(1-u)} .
$$
The second inequality uses the preceding operator bound and $\langle S^2\rangle\ge\langle S\rangle^2$. The ratio $u(1-u)/(u-\theta)^2$ is decreasing for $\theta<u\le1$, proving (2). For the unweighted version of the test count in Theorem 1, split each probability $p_s>0$ into $\lceil Np_s\rceil$ equal pieces with $N$ the original support size. Give each piece the original effect multiplied by $Np_s/\lceil Np_s\rceil\le1$. The number $N'$ of terms lies between $N$ and $2N$, and their uniform mean is $N/N'$ times the original mean.

## 4. Obtaining the sampler with a linear number of words

We spell out how to apply the two-barrier method of [Batson, Spielman and Srivastava, Theorem 3.1](https://arxiv.org/pdf/0808.0163#page=5) to the word distribution. The exponentially many words need never be enumerated. Keep the first block of $v_s$ and the first $m-1$ coordinates of every other block, obtaining $x_s$ in dimension $r$. This loses no information even linearly, since each deleted coordinate is the first block sum minus the retained sum of its own block. Put $D=\mathbb E_0 x_sx_s^t$, which is rational positive definite by the dimension calculation in §2. Write $y_s=D^{-1/2}x_s$ for the whitened vectors, so $\mathbb E_0 y_sy_s^t=I_r$.

Initialize $A=0$, $u=16r$, $l=-16r$. Maintain $lI\prec A\prec uI$ and both potentials
$$
 \Phi_u(A)=\operatorname{tr}(uI-A)^{-1},\qquad
 \Psi_l(A)=\operatorname{tr}(A-lI)^{-1}
$$
at most $1/16$. At a step set $u'=u+4/3$, $l'=l+1$, $P=u'I-A$ and $R=A-l'I$. Both are positive definite since the current eigenvalues are at distance at least 16 from the barriers. For a vector $y$ define
$$
 U(y)=\frac{y^t P^{-2}y}{\Phi_u(A)-\Phi_{u'}(A)}+y^tP^{-1}y,\qquad
 L(y)=\frac{y^t R^{-2}y}{\Psi_{l'}(A)-\Psi_l(A)}-y^tR^{-1}y .
$$
If $U(y)\le z\le L(y)$ for a nonzero $y$, then $A'=A+yy^t/z$ obeys the invariants at $u',l'$. Indeed $z>y^tP^{-1}y$ ensures the upper inequality, the lower is immediate, and the rank-one inverse formula changes the two shifted potentials by
$$
 \frac{y^t P^{-2}y}{z-y^tP^{-1}y},\qquad
 -\frac{y^t R^{-2}y}{z+y^tR^{-1}y},
$$
respectively. Substitution proves the stated bounds.

Average over independent words. For the upper fraction the mean numerator is $\operatorname{tr}P^{-2}$, while its denominator is at least $(4/3)\operatorname{tr}P^{-2}$ by comparing each eigenvalue. The lower fraction has mean at least one by the corresponding reverse comparison. The new lower potential before insertion is at most $1/15$ since distances shrink by at most a factor $16/15$ in reciprocal units. Thus
$$
 \mathbb E_0 U\le 3/4+1/16,\qquad \mathbb E_0 L\ge1-1/15.
$$
A word with $L-U>1/10$ can be chosen by conditional expectation one letter at a time. The score is a quadratic form in the retained indicators and its conditional mean uses only pair probabilities. Choose $z$ on the positive mesh of step $1/64$ in the resulting interval.

Make $64r$ steps. The final eigenvalues lie between $48r$ and $(16+256/3)r<102r$. Set the weight of each selected occurrence proportional to $1/z$. Conjugating back by $D^{1/2}$ and reinstating deleted coordinates gives the unnormalized covariance between $48r M$ and $102r M$. The total mass is between $48r$ and $102r$ by testing the first block sum, so normalization proves (3).

For bit complexity store $A_0=D^{1/2} A D^{1/2}$ as the sum of $x_s x_s^t/z$. The two resolvents reduce to inversion of $u'D-A_0$ or $A_0-l'D$ with rational entries. For instance $y^tP^{-2}y=x^t(u'D-A_0)^{-1}D(u'D-A_0)^{-1}x$, and the traces of first powers have one inserted $D$ by cyclicity. Each $\|y_s\|^2=r$ because coordinate permutations of each letter preserve the distribution, act transitively by invertible linear transformations on the retained vectors and preserve their covariance, and the mean squared norm is $r$. Hence $U(y)\le r\mathbb E_0 U<r$ by the positive matrix defining that form. Choose the first mesh point at or above $U$. All $z$ have numerators of $O(\log(r+1))$ bits, so summing $64r$ terms has polynomial bit length. The inverse computations and score comparisons consequently also have polynomial bit cost by determinant bounds. This proves Theorem 1.

## 5. Keeping the original commuting layers

Here the amplification keeps a common layer index across all $t$ positions of a word, as in the cited construction. Let $H=\sum_{i=1}^g w_i H_i$, each $H_i$ a uniform average of commuting projections, with positive weights summing to one. Write $w_*=\min_i w_i$. Within layer $i$ sample a stationary walk of $t$ letters on its terms, with uniform stationary distribution and operator norm at most $\rho<1$ on the mean-zero subspace for each transition. Let $G_i$ be its average positive-count test on $t$ disjoint copies. Define $\kappa=(1+\rho)/(1-\rho)$.

First put $S_i=\sum_j H_i^{(j)}$. We have
$$
 G_i\succeq S_i(S_i+\kappa I)^{-1}
 \succeq \frac{1}{1+\kappa}\big(I-(I-H_i)^{\otimes t}\big).
 \tag{5}
$$
For the first comparison the word mean count operator is exactly $S_i$. For the second moment, for a fixed unit vector $\psi$ use functions of a letter
$$
 f_j(a)=(h_{i,a}^{(j)}-H_i^{(j)})\psi ,
$$
where $h_{i,a}$ is term $a$ in layer $i$. They have mean zero and squared mean norm $v_j=\langle\psi,(H_i^{(j)}-(H_i^{(j)})^2)\psi\rangle$. The absolute cross expectation of their inner product at positions $j<l$ is at most $\rho^{l-j}\sqrt{v_jv_l}$ by the Markov property and Cauchy–Schwarz in the space of vector-valued functions. Thus the second moment minus $S_i^2$ is bounded as a quadratic form by $\kappa S_i$, on summing the geometric series and using $2\sqrt{v_jv_l}\le v_j+v_l$. Apply the block argument in §3, adding $\eta I$ to the lower block and letting $\eta$ decrease to zero for singular $S_i$. For the second comparison diagonalize the individual copies of the mean. If the corresponding eigenvalues are $x_j$ with sum $s$, then
$$
 1-\prod_j(1-x_j)\le\min(s,1)\le(1+\kappa)s/(s+\kappa).
$$
The proof of (5) actually needs no within-layer commutation. Commutation is useful if the output tests in a layer must commute with one another.

For clarity we prove the needed sequential comparison for arbitrary positive contractions $D_i$, $1\le i\le g$. For a unit vector $\psi$ put $v_0=\psi,\ v_i=D_i v_{i-1}$ and $L=1-\|v_g\|^2$. Then
$$
 \sum_i\|(I-D_i)^{1/2}\psi\|^2\le 2(1+g^2)L,\qquad
 L\le4\sum_i\|(I-D_i)^{1/2}\psi\|^2.
 \tag{6}
$$
Indeed the sum of $\|(I-D_i)^{1/2}v_{i-1}\|^2$ is at most $L$ since $I-D_i\preceq I-D_i^2$. The squared step lengths sum to at most $L$ too. Hence $\|\psi-v_{i-1}\|^2\le gL$ by telescoping, proving the first bound. For the second, $L\le 2\operatorname{Re}\langle\psi,\psi-v_g\rangle$. Expand the latter by telescoping and use Cauchy–Schwarz on the two lists $(I-D_i)^{1/2}\psi$ and $(I-D_i)^{1/2}v_{i-1}$. Dividing by $\sqrt L$ when positive proves (6).

With $C_i=I-H_i$ the first inequality gives
$$
 \|C_g\cdots C_1\|^2\le1-e/[2(1+g^2)].
$$
Now take $D_i=C_i^{\otimes t}$ in the second inequality. Their product is the tensor power of the original product. Consequently, by (5),
$$
 \frac{w_*}{4(1+\kappa)}
 \left[1-\left(1-\frac{e}{2(1+g^2)}\right)^t\right]
 \le\lambda\!\left(\sum_i w_i G_i\right)
 \le\min(te,1).
 \tag{7}
$$
The upper bound uses the tensor power of a ground state and the union bound. This proves Theorem 2 for every positive $t$, with no assumption on $t$ relative to the instance size.

The same comparison with a linear support bound follows on applying §4 separately in each layer. The operator estimate in §3 then gives $G_i\succeq S_i(S_i+27I)^{-1}$ by order reversal of inversion and $B\succeq S_i/3$. Replace $\kappa$ by 27 in (7) and the upper bound by $\min(3te,1)$.



## 6. What a local replacement would have to accomplish

The usual inverse-polynomial-promise local Hamiltonian problem is QMA-complete. Choose the standard normalized formulation with efficiently implementable effects, subtracting a scalar and rescaling individual terms into $[0,I]$ if needed. See [Kitaev, Shen and Vyalyi, Chapter 14](https://doi.org/10.1090/gsm/047) and [Kempe, Kitaev and Regev](https://arxiv.org/abs/quant-ph/0406180). Applying (2) with $t=\lceil 12/(b-a)^2\rceil$ gives the following precise alternative target.

* Use the weighted tests in Theorem 1. The sets of words and weights depend only on $m,t$. A random test measures **one** effect per register with no adaptivity. The only classical operation on the outcomes is a common threshold. Distinguishing energy at most $1/4$ from at least $3/4$ for these inputs is QMA-hard. It is in QMA since the weight distribution of polynomial support can be sampled to any prescribed inverse-polynomial error using polynomially many random bits and all measurements can be implemented to the needed accuracy. For example approximate cumulative probabilities on a dyadic grid, and budget the measurement error additively over the polynomially many positions.
* A polynomial-time reduction from just this promise family to constant-locality, bounded-norm local Hamiltonians retaining any constant normalized gap would prove the quantum PCP conjecture. Conversely, under the conjecture such a many-one reduction exists by membership in QMA, using the same reduction convention. This equivalence is a reformulation. The missing mathematical construction is a local replacement. In particular the sampler never converts the threshold predicate itself to a constant-locality term.

We record a bound showing why some natural attempts to preserve the unknown witness during that replacement fail. Allow a completely general physical encoding with arbitrary auxiliary states. Write the would-be output energy as $K=\sum_b p_b K_b$ with $p_b\ge0$ summing to one, $0\preceq K_b\preceq I$, and $K_b$ supported on at most $q$ sites. For a designated logical input $z$ let $E(z)$ denote the infimum of this energy over all its allowed physical realizations. In the following condition the allowed realizations include any extra proof or ancilla degrees of freedom.

**Local change bound.** Fix a base input $z$ and alternatives $z_1,\ldots,z_t$. Suppose that from every approximate optimizer for $z$ we can produce allowed realizations for each $z_j$ whose reduced states on every tested support disjoint from $D_j$ have trace distance at most $\eta$ from the base realization. Trace distance means one half of the trace norm. If a physical site lies in at most $L$ of the change sets $D_j$, then
$$
 \min_j E(z_j)\le E(z)+\eta+qL/t .
$$
Indeed the change of a test expectation is bounded by one on intersecting supports and by $\eta$ otherwise. Each support intersects at most $qL$ sets. Average first over $j$ and then over $b$, and let the optimization error tend to zero. The argument works even if the sets depend on the particular optimizer.

In particular consider replacing a single OR on $t$ ordinary bits by a normalized local energy with an arbitrary optimized auxiliary proof, requiring a constant energy difference on the zero word versus **each** single flip. If the designated bits are retained, changing one and keeping the proof gives $L=1$ and $\eta=0$. This rules out that replacement for constant $q$. If the designated bits and an arbitrary proof are first encoded by a fixed depth-$h$ circuit of gates of fan-in at most $d$ on disjoint supports per layer, with each gate using at most $d$ sites, take the forward light cone of the changed bit. The backward cone of any site has at most $d^h$ input bits. Keeping the same auxiliary input state gives $L\le d^h$ and $\eta=0$ even for an entangled auxiliary state. Here the designated input is a specified basis string, tensor an arbitrary proof. The identical argument applies to the threshold of §6 on a string at the boundary, with $t$ in the denominator replaced by the number of bits that can be flipped to cross it. For the stated low-to-high test specifically use the zero bits of a string of weight $\lfloor t\theta\rfloor$.

This is an obstruction to preserving the energy distinction for each input word. Quantum PCP is a decision reduction about the minimum. A transform allowed to redesign the witness, globally encode constraints or redistribute the rejection mechanism need not satisfy the hypothesis.

## 7. A warning about translating channel hardness

The classical graph-to-channel construction for mixed-unitary hardness exploits a common classical assignment across many repeated checks. The Hamiltonian obtained by directly promoting the color labels to computational-basis registers has an explicit classical certificate for low energy. More generally, suppose that after a fixed efficiently generated unitary change of basis all local tests become diagonal in a common product basis, and the diagonal energy at a supplied string can be estimated to within one third of the promised gap in deterministic polynomial time. Then the energy decision is in NP. A minimizing basis string is a certificate since every state's energy is a convex combination of the diagonal entries. QMA-hardness via this restricted route would imply QMA = NP. This argument makes no assumption that general local Hamiltonians have such a basis.

The amplification arguments above instead work on arbitrary quantum inputs, and their operator inequalities control all entangled witnesses. This solves a different part of the problem from reducing locality. No full solution of #31 is asserted. The [finite checks](Check.py) exercise exact sampler construction, noncommuting projections and a small limitation example. The incidence factor is attained on $t$ cyclic translates of a length-$q$ window, each penalizing any nonzero word on the window. Every single flip then costs exactly $q/t$.



## 8. Exponentially small error with few random bits

The threshold result has a further consequence. For $0\le a<b\le1$ take $t=\lceil96/(b-a)^2\rceil$ and any positive integer $L$. Use $tL$ registers. A test uses the same local measurements as before, followed by $L$ block thresholds from (2) and one majority vote, with ties counted as high energy. There is a distribution using
$$
 \log_2(1+t(m-1))+O(1)+O(L)
$$
uniform random bits whose minimum energy is at most $2^{-L/2}$ when $e\le a$ and at least $1-2^{-L/2}$ when $e\ge b$. In particular inverse-polynomial error needs only polynomially many tests when $m,t$ are polynomial. Sampling a test takes polynomial time in $m,t,L$ given the block threshold. This statement uses exact input measurements.

**Preparation.** In each block the error in (2) is at most $1/32$. Round the $N$ weights to multiples of $1/Q$ with $Q$ the smallest power of four at least $64N$. Round down and distribute the remaining units to different entries. Total variation changes by at most $N/Q$. Hence the error is at most $1/16$. Index the resulting multiset by a square grid of $Q$ vertices.

Use a stationary expander walk on those vertices, one vertex per block. Write $P$ for the transition matrix and $\Pi$ for uniform averaging. We require $\|P-\Pi\|\le1/16$ and constant bits per transition. For example, use the eight-regular Margulis graph on the square grid with modular arithmetic, as in [Hoory, Linial and Wigderson, §8](https://webusers.imj-prg.fr/~julien.marche/Ref_GL_GT/LinialHooryWigderson_expander_survey.pdf#page=65). Make the walk half lazy and take a sufficiently large fixed power. This gives the required norm bound by the constant spectral gap, with a power of two choices per step.

**Joint-error bound.** On the high-energy side let $A_v$ be the effect of a low vote on one block at vertex $v$. Its uniform mean is bounded above by $\delta I$ with $\delta=1/16$. On the low-energy side use the scalar probability of a high vote at $v$ on a tensor power of a ground state. This also has mean at most $\delta$. Use a product across blocks in this second case only.

For any $j$ selected blocks, the joint error effect averaged over the walk has norm at most
$$
 \delta(\delta+1/16)^{j-1}.
$$
To see this, introduce a label register with isometry $U$ appending the uniform unit vector. Write $D_i$ for the block diagonal operator with entries $\sqrt{A_v}$ acting on selected block $i$ and controlled by this label. Thus $\|D_i U\|\le\sqrt\delta$. Suppress identities on the physical registers. For any separation $d\ge1$,
$$
 \|D_i P^d D_{i+1}\|
 \le \|D_i U U^* D_{i+1}\|+\|P^d-\Pi\|
 \le \delta+1/16 .
$$
Sandwich the product of these $j-1$ factors between $U^*D_1$ and $D_jU$. Expanding in label coordinates gives exactly the mean of the product of the $j$ error effects on their separate blocks, with the appropriate transition probabilities between selected times. This proves the joint bound, also for one selected block. The operator estimate covers an arbitrary entangled input on the high-energy side.

An erroneous majority requires at least $\lceil L/2\rceil$ errors. A union bound over at most $2^L$ subsets gives error at most $2^L(1/8)^{\lceil L/2\rceil}\le2^{-L/2}$. For the operator version apply the union bound to the simultaneous output distribution on any state. Each sampled test still has locality up to $ktL$. Exponential suppression of error leaves the locality problem in §6 intact.
