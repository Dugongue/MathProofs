# A uniform deletion-channel bound and nine related problem reviews

## 154. Binary deletion capacity

For the channel with independently deleted bits, define

$$
c_1=\sum_{l\ge 1}2^{-l-1}l\log_2 l-1-\log_2 e.
$$

**Lower bound.** For every $0<d<1$, in bits per input bit,

$$
C_{\rm del}(d)\ \ge\ 1+d\log_2 d+c_1d+\frac{d^2}{12}.
$$

This strengthens a proposed lower estimate with quadratic coefficient $-2.311$. The argument below uses a finite rational inequality check. The point is an explicit uniform remainder. The asymptotic second-order result of [Kanoria and Montanari](https://arxiv.org/abs/1104.5546) is much sharper near zero. No optimality or priority is asserted.

### Information from three successive runs

For this proof use natural logarithms, $q=1-d$, and binary entropy $h$ in nats. Take independent fair input bits $X$, deletion mask $D$, and output $Y$. Conditional on length, the output is uniform. Thus

$$
I(X;Y) = H(|Y|)+nq\ln 2-nh(d)+H(D\mid X,Y).
$$

The limiting information rate is achievable by the deletion-channel coding theorem of Dobrushin, as used in [Kanoria and Montanari](https://arxiv.org/abs/1104.5546). Conditional on the input, let $K_i$ count deletions in run $i$ of length $l_i$. Each compatible placement within a run is equally likely. Given the entire count vector, the last entropy splits into the expected sum of $\ln\binom{l_i}{K_i}$ plus the entropy of the count vector conditional on input and output.

Use the chain rule on that vector in increasing run order. In the term for $K_i$, additionally reveal all counts except $K_i,K_{i+2}$. This decreases entropy. If run $i+1$ disappeared, the output from the three runs is constant in symbol, and the revealed counts determine the length of that substring. Hence the output reveals exactly $K_i+K_{i+2}$ about the pair. For flanking lengths $a,b$ the mean residual entropy on this event is

$$
H_a+H_b-H_{a+b},\qquad H_l=H(\mathrm{Bin}(l,d)).
$$

Use zero on all other events. Overlapping triples are allowed because each estimates a separate chain-rule term. Limiting run lengths are independent with mass $2^{-l}$ on $l\ge1$, and the run density is $1/2$. These averages follow from the strong law applied to the geometric runs, splitting triples by index modulo three. The end runs give vanishing normalized error since the largest run is $o(n)$ almost surely, and the total entropy bounds divided by $n$ are bounded by a constant. The middle run disappears with mean probability $t=d/(2-d)$.

Set $J_l=\mathbb E\ln\binom{l}{K}$ for $K\sim\mathrm{Bin}(l,d)$. Since $H_l=lh(d)-J_l$, the resulting lower bound on capacity in nats is

$$
q\ln2-h(d)+B+\frac{t}{2}\sum_{l\ge1}(l-3)2^{-l}J_l,\qquad
 B=\frac12\sum_{l\ge1}2^{-l}J_l.
$$

Indeed, the sum of two independent geometric lengths has mass $(l-1)2^{-l}$.

### Reducing the bound to one integral

Write $L(z)=\sum_{j\ge1}z^j\ln j$, $G(x)=L(x/(1+x))$, $A=G'(1)$ and $M=A-dG'(d)-qG'(q)$. For $x=z/(1-z)$,

$$
\sum_{l\ge1}J_lz^l=\frac{G(x)-G(dx)-G(qx)}{1-z}.
$$

This follows by expanding the three log factorials, using $\sum_l z^l\ln(l!)=L(z)/(1-z)$ and the binomial theorem for the two thinned lengths. Evaluation at $z=1/2$ gives $B=G(1)-G(d)-G(q)$. Applying $z\,d/dz-3$ there gives $4(M-B)$.

The excess in nats over the first-order expression is therefore

$$
q\ln q+d+B-dA+2t(M-B).
$$

The identity $\ln j=\int_0^1(1-r^{j-1})/(-\ln r)\,dr$ gives
$G(x)=\int_0^1 w(a)x^2/(1+ax)\,da$ with $w(a)=a/[-\ln(1-a)]$ and continuous endpoint values. Differentiation is justified by boundedness of the rational integrand and its derivative for $0\le x\le1$. Substitution and collection of terms give

$$
\frac{dA-B-2t(M-B)}{d^2}=\int_0^1 w(a)(P-Q)\,da,
$$

where

$$
U=1+a+a^2dq,\quad
 P=\frac{(2+a)(1+a+a^2q)}{(1+a)^2U},\quad
 Q=\frac{2q[2+2a-(a^4+4a^3+2a^2)dq]}{(2-d)(1+a)^2U^2}.
$$

### Finite certificate

For $0<d\le15/32$, $(q\ln q+d)/d^2$ is at least
$S(d)=1/2+d/6+d^2/12+d^3/20$ by the positive series. Also

$$
w(a)=\int_0^1(1-a)^s\,ds\le (2-a+4\sqrt{1-a})/6
$$

by Simpson's rule with nonnegative fourth derivative, with the endpoints obtained by limits. The following rational bounds specify the entire finite calculation for reproducibility.

Take $N=512$, $T=10^8$. For each $0\le j<240$ put $x=j/N$, $y=(j+1)/N$. For each $0\le i<N$ put $u=i/N$, $v=(i+1)/N$. Use

$$
U_- = 1+u+u^2x(1-x),\quad U_+=1+v+v^2y(1-y),
$$



$$
P_+=\frac{(2+v)(1+v+v^2(1-x))}{(1+u)^2U_-},\qquad
 Q_-=\frac{2(1-y)[2+2u-(v^4+4v^3+2v^2)y(1-y)]}
 {(2-y)(1+v)^2U_+^2}.
$$

On this rectangle, $P\le P_+$ and $Q\ge Q_-$ by monotonicity of $d(1-d)$ and $(1-d)/(2-d)$ in opposite directions. The square bracket is positive since $7/4<2$. Define

$$
b_{ij}=(2N-i+4+4\lfloor\sqrt{N(N-i)}\rfloor)
 \max(0,1+\lfloor TP_+\rfloor-\lfloor TQ_-\rfloor).
$$

Thus $b_{ij}/(6NT)$ bounds the integrand from above. Summing integers in each column gives

$$
\min_{0\le j<240}\left[S(j/N)-\frac{\sum_{i=0}^{511} b_{ij}}{6N^2T}\right]
 =\frac{12290321867003}{209715200000000}
 >\frac{7}{120}>\frac{\ln2}{12}.
$$

The minimizing column is $239$. Only integer division and integer square roots are needed. This proves the claim on the stated interval.

For $d\ge15/32$ the proposed right side is convex and negative at both endpoints $15/32$ and $1$. For example, $c_1<-1.12$ follows by retaining the first twelve terms and using $\log_2 l\le l$ on the tail (the resulting sum is below $1.307$, and $\log_2 e>1.44$). Here $\log_2(15/32)<-1.09$ suffices. Nonnegativity of capacity finishes the proof.

**Scope.** The proposed converse with coefficient $25$ requires both a small-deletion pressure estimate and a finite chain of bounds. The details needed to certify these and the higher-order optimizing-source expansions are unavailable. A cross-ratio test on run lengths must also condition on the initial symbol when the two alternating laws differ. None of those claims is used above. Exact capacity at arbitrary deletion probability is unresolved here.

## 170. Binary symmetric channel

For crossover probability $0<p<1/2$, write $z=2\sqrt{p(1-p)}$, $L=\log_2(1/z)$, $h_2$ for binary entropy in bits, and $M=\lceil2^{nR}\rceil$ with $0<R<1$. Distinguish the decoding error exponent from the exponent of a weighted sum of pair counts.

**Operational constraint.** If $\bar\delta(R)$ is the limsup of the best relative minimum distance at size $M$, then

$$
L\bar\delta(R)-R\le E(R,p)\le L\bar\delta(R).
$$

A pair at distance $w$ has pairwise error at most $z^w$ by the square-root likelihood bound, giving the lower bound by a union bound. For the other direction keep the half or more of messages with individual error at most twice the average. For any pair retained, the sum of their errors is at least the overlap of the two output laws, hence at least $\sqrt{p/(1-p)}\,z^w/(w+1)$ by the central binomial term. Puncture $\lceil1/R\rceil$ coordinates. Either the original retained minimum distance was at most that constant, or puncturing keeps all messages distinct at rate at least $R$ and changes the minimum distance by at most that constant. This proves the upper bound after taking limsups. In particular $E(R,p)/L$ recovers $\bar\delta(R)$ as $p\downarrow0$, with error at most $R/L$. This implication does not require any conjecture on the rate-distance tradeoff.

### A direct proof for the linear program

Let $K_i(w)$ be the coefficient of $u^i$ in $(1-u)^w(1+u)^{n-w}$. Minimize $\sum_{w=1}^n B_w z^w$ over $B_w\ge0$, $B_0=1$, $\sum B_w=M$, $\sum B_w K_i(w)\ge0$ for all $i$. Denote the limsup of minus the base-two logarithm of this minimum divided by $n$ by $e_{\rm LP}$. Put

$$
D(s)=\tfrac12-\sqrt{s(1-s)},\quad
 \delta=D(h_2^{-1}(R)),\quad b=z/(1+z),\quad
 F(x)=1-h_2(x)+Lx,
$$

using the smaller inverse. Then

$$
e_{\rm LP}\le F(\max\{\delta,b\})-R,
 \qquad\text{with equality if }\delta\le b.
$$

Here is a coefficient estimate combined with the [spectral approach to Delsarte bounds](https://arxiv.org/abs/cs/0512025). Choose $0<s<1/2$ with $h_2(s)<R$ and $D(s)\ge b$. Set $m=\lfloor ns\rfloor$, $\psi_i=K_i/\sqrt{\binom ni}$, orthonormal for weights $2^{-n}\binom nw$. Indeed $K_i$ is the sum of the Boolean characters of weight $i$, evaluated at any vector of weight $w$. Products have nonnegative coefficients in this basis by symmetric difference of character supports.

Multiplication by $n-2w$ compressed to degrees $0,\ldots,m$ has zero diagonal and successive off-diagonals $\sqrt{(i+1)(n-i)}$ by counting single-bit changes in supports. Its largest eigenvalue $\lambda$ satisfies $\lambda/n\to2\sqrt{s(1-s)}$ by the maximum row sum and the Rayleigh quotient of a constant vector on the last $\lfloor\sqrt n\rfloor$ indices, zero elsewhere. Take a nonnegative unit eigenvector and let $f$ be its expansion in the basis. Then

$$
g=(n-2w-\lambda+1)f^2=f(f+c\psi_{m+1}),\qquad c\ge0.
$$

Hence $g$ has nonnegative coefficients and constant coefficient one. Consequently $\sum B_wg(w)\ge M$. The term at zero is $o(M)$ since $f(0)^2\le\sum_{i\le m}\binom ni$.

For $x=w/n\le D(s)$ and $0<i\le m$, take the coefficient circle of radius $r=\sqrt{(i/n)/(1-i/n)}$. The maximum modulus of the generating polynomial occurs on the positive real axis. Indeed its squared modulus is $(1+r^2-2rv)^w(1+r^2+2rv)^{n-w}$ for $v$ the cosine of the argument. Its log is increasing up to $v=1$ because $x\le D(i/n)$. Cauchy's estimate and $\binom ni\ge2^{nh_2(i/n)}/(n+1)$ now give, with $a=D(i/n)$,

$$
\psi_i(w)^2\le (n+1)2^n(1-a)^{n-w}a^w.
$$

The inequality also holds at $i=0$. After division by $z^w$, this upper bound increases with $w$ since $a\ge b$. At $w=nD(s)$, allowing a real argument in the bound, its largest value over $a$ occurs at $a=D(s)$, giving $(n+1)2^{nF(D(s))}$.

The only additional positive values of $g$ can have $D(s)<x\le D(s)+o(1)$. There use $\psi_i(w)^2\le 2^n/\binom nw$ by orthogonality. By Cauchy–Schwarz, $f(w)^2\le\sum_{i\le m}\psi_i(w)^2$. Thus uniformly $g(w)\le z^w2^{nF(D(s))+o(n)}$. The inequality for $\sum B_wg(w)$ proves the cap by sending $D(s)$ down to $\max\{\delta,b\}$.

Finally the expected distribution of a uniformly selected size-$M$ subset of the cube is feasible by character orthogonality (the transformed counts are sums of squares). Its weighted sum equals $(M-1)((1+z)^n-1)/(2^n-1)$. This proves the equality assertion since $F(b)=1-\log_2(1+z)$.

**Limit.** A lower bound on a sum of pairwise error estimates cannot by itself lower-bound the probability of their union. This calculation verifies the proposed cap in the region $\delta\ge b$ for the stated relaxation and evaluates the complementary region. It supplies neither a reverse union estimate nor an exact reliability function. Extrapolations of small linear programs and the stronger claimed equivalence with a particular rate-distance conjecture are unnecessary here.

## 110. NP and existential real feasibility

**Two counting corrections.** Consider [Hamm, Meijer, Miltzow and Patro, Definitions 1 and 12 and Lemmas 6–7](https://arxiv.org/pdf/2502.09279). The distinctions below concern the stated intermediate estimates. They do not decide whether the main separations admit other proofs.

1. With unbounded finite control, machines of common time $T=O(n)$ can distinguish all $2^n$ sign patterns of $n$ reals (positive versus nonpositive). Store the pattern in the state and write a final bit given by any truth table on these patterns. Padding gives the same time on every input. Distinct tables give different tapes on some input. Thus $2^{2^n}$ behaviors are possible, exceeding $4860^T$. Counting one execution at a time cannot bound this equivalence relation.
2. For two blocks of length $n$, let $i(v)$ be the first positive coordinate of $v$, defaulting to $1$. For every $c\in\{0,\ldots,2^n-1\}^n$ consider
   $\exists u\,\forall v\ [u_{i(v)}=c_{i(v)}]$.
   At the size in question, a machine can hardwire the $n$ binary strings in its finite control. Scan $v$, move to the chosen coordinate of $u$, generate the chosen integer by $n$ doublings and bit additions on adjacent work cells, subtract and test zero. All head trips, including returning the output, cost $O(n)$ with an absolute constant. One can reject other binary lengths after a length check. The universal sample sets of Lemma 7 must serve all these machines. The first set must be nonempty by the always-accepting machine. The second set must realize every index $j$, by applying the claim separately to $\exists u\,\forall v\,[i(v)\ne j]$. Hence the first set must contain every $c$, requiring $2^{n^2}$ elements against the stated $2^{O(n)}$ for linear time.

**A separate implication.** For polynomial-time real machines with one existential witness block, rational input constants of polynomial description, and only binary oracle queries of polynomial length, $\mathrm{NP}=\exists\mathbb R$ implies equality of the corresponding relativizations for every binary oracle. Guess the discrete transcript including branches, query strings and answers. Check the answers directly. A single polynomial-size existential real formula enforces every real step, using intermediate variables, nonzero guards for division and sign constraints. Under the assumed equality its feasibility has an NP certificate. The reverse simulation uses Boolean witnesses. The empty oracle supplies the converse to the universal statement. This argument needs no bound on the number of inequivalent machines. It does not extend automatically across alternating real blocks. Neither a counting-hierarchy upper bound nor a parity test that needs isolated roots supplies the missing NP certificates.

## 87. Exact edit distance

For two length-$n$ strings in the deterministic equality-query model, answer every comparison of distinct positions by inequality. At offset $a$ in the cross-comparison grid, $n-|a|$ pairs lie on that diagonal. If $|a|+1$ of them are unqueried, make those pairs equal and leave all other letters distinct. These identifications are disjoint. The distance drops below $n$ by shifting $|a|$ places, matching these pairs, substituting all other aligned letters, and compensating at the end. Thus at least

$$
\sum_{a=1-n}^{n-1}\max(0,n-2|a|)=\lceil n^2/2\rceil
$$

queries are required. Conversely one may ignore offsets $2|a|\ge n$, since reaching one and returning already costs at least the trivial distance bound. The remaining grid has $n^2-\lfloor n/2\rfloor(\lfloor n/2\rfloor+1)$ entries. These checks validate the restricted quadratic bounds. The prescribed word RAM allows indexing by symbol and can detect the all-distinct case in linear time. The [Backurs–Indyk reduction](https://arxiv.org/pdf/1412.0348) starts from Orthogonal Vectors. A change to a SAT hypothesis alone would leave that reduction intact. Neither the query bounds nor finite timing fits settle the RAM question.

## 72. Frege proof size

**A limitation on degree arguments.** For an unsatisfiable CNF on $N$ variables work in the Boolean quotient over a field. For every assignment $\alpha$, its indicator $e_\alpha$ is the product of the $N$ matching literals. Choose a clause falsified by $\alpha$. Its falsification indicator divides $e_\alpha$, and multiplication by the remaining literals never exceeds degree $N$. Any linear evaluation defined through degree $N$ whose kernel contains the clause indicators and remains closed under variable multiplication within this degree therefore kills every $e_\alpha$. It kills $1=\sum_\alpha e_\alpha$ as well. This elementary obstruction is independent of the target vector space.

A proof that requires $(C\log S)^d<N$ at size $S=N^{\Theta(1)}$ thus has usable depth at most $O(\log N/\log\log N)$. An upper estimate on degree growth alone gives no lower estimate on actual growth. Proof-dependent checks can also drop the kernel-closure hypothesis. The calculation does not preclude other approaches or yield a superpolynomial Frege lower bound.

## 174. Qubit depolarization

The convention $\mathcal D_p(\rho)=(1-p)\rho+pI/2$ has total nonidentity Pauli probability $3p/4$. Thus $p=1/3$ corresponds to Pauli probability $1/4$. For a direct verification of zero capacity above this threshold, let $P=(I+\mathrm{SWAP})/2$. The completely positive map $\rho\mapsto(2/3)P(\rho\otimes I)P$ has each marginal $(2/3)\rho+I/6$ on density matrices by expansion. In particular it preserves trace. Additional local depolarization on each output realizes every $p\in[1/3,1]$. A vanishing-error transmission code at positive rate would allow the same decoder on both outputs to transmit entanglement with the same reference, contradicting monogamy. Indeed an almost pure maximally entangled marginal forces the joint state close to a product with the other output by purification. See also [Cerf on cloning and Pauli channels](https://arxiv.org/abs/quant-ph/9803058).

For the low-noise proposals the reported replica inequalities require their full tensor-power hypotheses. Positivity on the symmetric part at one copy need not survive tensoring. For example $A=I+tJ$, with $J$ the real planar quarter-turn, has symmetric part $I$. The symmetric part of $A\otimes A$ is $I+t^2J\otimes J$, with least eigenvalue $1-t^2$. This invalidates such a shortcut. The numerical thresholds and exclusions for particular chains do not certify exact capacity on the remaining interval.

## 141. Curves and the Brauer–Manin obstruction

**A trace criterion in arbitrary extension degree.** Let $K/k$ be a finite extension of number fields, $C/K$ a smooth projective geometrically connected curve of genus at least two, and $f:C\to A_K$ a morphism to the base change of an abelian variety over $k$. Suppose $A(k)$ and its Tate–Shafarevich group over $k$ are finite. Consider the map

$$
\operatorname{Res}_{K/k} C\longrightarrow A
$$

given over an algebraic closure by summing the conjugates of $f$. If each fiber over $A(k)$ is finite, the Brauer–Manin set on $C$ equals $C(K)$ after taking connected components at infinity.

In fact, by [Stoll, Corollary 7.3 and Theorem 8.2](https://arxiv.org/pdf/math/0606465), a surviving adelic point passes finite abelian descent, and confinement of its finite coordinates to a fixed finite subscheme implies rationality. For each $m$, apply descent to the pullback of multiplication by $m$ along $f$. The local Kummer classes of the image come from one global class in $H^1(K,A[m])$. Corestricting gives a class over $k$ whose local values are the Kummer classes of the local sums of traces, by compatibility of corestriction with the connecting map and localization.

Let $e$ annihilate the Tate–Shafarevich group over $k$. For $m=en$, the global corestricted class has locally trivial image in $H^1(k,A)$. Applying multiplication by $e$ from $A[en]$ to $A[n]$ therefore yields a global Kummer class of a point of $A(k)$, still matching the traces modulo $n$ at every place. Along factorial $n$ a fixed point recurs infinitely often by finiteness. It equals the trace at each finite place since the local point group is profinite. The adelic tuple thus lies locally in one finite fiber. Project this fiber after base change to $K$ onto the factor $C$ corresponding to the identity embedding. Its finite image contains every finite local coordinate, so Stoll's theorem applies.

For a quadratic extension, nonconstant $f$ and conjugate image curves which never coincide after reflection and translation imply the fiber condition by finite intersection. The criterion allows positive rank after extension, but requires suitable descent data and a finite fiber. Individual genus-two descent counts and proposed lists of rational points cannot be verified from counts alone. A curve already lacking a local point cannot demonstrate a nontrivial Brauer–Manin obstruction.

## 66. Sections of the arithmetic fundamental group

Here is the exact connection needed to transfer a curve result. Assume every section under consideration, **also on its finite étale neighborhoods**, is induced locally by points at all places. Assume the Hasse principle of problem 141 holds for all those curves. Then each section is geometric.

Indeed, a locally geometric section gives local points passing finite abelian descent. For each finite abelian torsor, pull its cocycle back along the section. Twisting by the resulting global class supplies local lifts because each local section comes from the chosen local point. By [Stoll, Corollary 7.3](https://arxiv.org/pdf/math/0606465) the tuple is Brauer–Manin orthogonal. Each geometrically connected finite étale neighborhood thus has a rational point, since its genus remains at least two.

For clarity let $\Delta$ be the geometric fundamental group and $s$ the section. Take the neighborhoods associated to $U s(G_K)$ for invariant open normal subgroups $U$ cofinal in $\Delta$ (characteristic subgroups suffice by topological finite generation). Their sets of images in the finite set $C(K)$ have the finite intersection property. For a common point, the condition of lifting means its section is conjugate to $s$ modulo $U$ by a geometric element. The corresponding closed sets of conjugators in the compact group $\Delta$ have a common element. This proves surjectivity. Injectivity follows also by mapping into the Jacobian with a rational base point and applying the Kummer maps at every level to the difference of two points, using finite generation of the Mordell–Weil group.

The local hypothesis is substantial. A section of a complete curve cannot simply be assumed to lift across punctures. The reported formal resolution has not been independently replayed or checked for statement fidelity here. For the descent framework see [Harari and Stix](https://arxiv.org/abs/1005.1302).

## 106. Rationally connected varieties

**Cubic-surface reduction.** Suppose a smooth cubic surface over a number field carries a geometrically defined conic pencil with Galois-invariant fiber class $F$. On the geometric surface $F^2=0$ and $K\cdot F=-2$. Put $E=-K-F$. Then $E^2=K\cdot E=-1$. Riemann–Roch gives $\chi(\mathcal O(E))=1$, while $(K-E)\cdot F=-4$ and nefness of $F$ rule out sections of $K-E$. Thus $E$ is effective by duality. Its anticanonical degree is one, so in the cubic embedding it is a line. Negative self-intersection makes this line unique in its class. It descends by Galois invariance, and contracting it gives a degree-four del Pezzo surface with a rational point (ampleness follows by intersecting the pullback of the new anticanonical divisor with strict transforms).

This descent avoids assuming the pencil has a rational fiber. The argument depends on anticanonical ampleness. On a general conic bundle an effective divisor of the same intersection numbers may be reducible. A classification based only on these numbers, or one extended to all rationally connected varieties, would need additional input. No general density conclusion follows.

## 136. Palis density

**Conditional category obstruction.** In any open region where infinitely many distinct periodic sinks occur residually, the finite-attractor, full-basin property is meager. A sink has an open basin of positive volume. Any closed invariant attracting set whose basin meets it must contain the sink orbit, by taking the forward limit set. A set with a dense orbit can contain at most one such sink. Indeed the dense orbit must enter each of the disjoint open basins it meets, and basin membership is invariant in both directions. This works for a dense full orbit as well as a dense forward orbit. Infinitely many sinks therefore defeat every finite collection.

A meager set can be dense, so this does not decide the required density in either function space. The argument needs actual sinks, and one cannot replace hyperbolicity by mere attraction in perturbation arguments without proving persistence. For example the scalar field $-x^3$ has a sink at zero while $-x^3+\varepsilon x$ has a source there even under arbitrarily small smooth perturbations on a compact interval. The reported surface-flow and higher-dimensional reductions are not needed for this conclusion.
