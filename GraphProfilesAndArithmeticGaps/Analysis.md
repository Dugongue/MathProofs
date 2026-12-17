# A computable orbit realizing every mixture under Liouville sampling

Let $K$ be any nonempty closed subset of the countable unit cube whose complement is a union of basic rational open boxes indexed by a $\Sigma^0_2$ set. Boxes involve finitely many coordinates. No convexity or computable point is assumed.

**Theorem.** Uniformly from that description one can compute a word $z$ on the alphabet $\{0,1\}^{\mathbb N}$, meaning that its individual bits are decidable. Write $X$ for its one-sided shift orbit closure.

1. The shift-invariant Borel probabilities on $X$ form a simplex affinely homeomorphic to $\mathcal P(K)$, the Borel probability laws on $K$ with their weak topology. Its ergodic laws $P_x$ are indexed homeomorphically by $x\in K$. Under $P_x$ the means of the bits at time zero are exactly $x$.
2. Every invariant law is a subsequential limit of empirical measures of **prefixes of this same word**. Along the same subsequence, retaining only times with positive Liouville sign, or only times with negative sign, gives the very same limit after normalization.
3. For any fixed nonzero integral bilinear pairing, one finite system of equations in that pairing suffices to read every bit. Only three integer parameters vary, the description index, bit index and time.

The sign conclusion uses the moving-orbit estimate (5.3) of Stefan Ringer, [*Gelfond's problem for polynomials and Sarnak's conjecture for morphic sequences*](https://hexagonmath.org/pdf/2612.02705v1), Theorem D. We take that preprint estimate as an input. The construction and classification of the simplex are independent of it. We work in ZFC.

For example, one can take $K$ to be the binary sequences $x$ satisfying $x_e=1-b$ whenever program $e$ on input $e$ halts with binary output $b$. This class is nonempty by coordinatewise choice and has no computable element by diagonalization. Every ergodic law of the computable orbit then has a noncomputable vector of means, even though each is seen by both sign samples.

## A schedule that approximates laws

Expand each box index condition into witnesses, so copy $j$ is in force unless a computable search eventually refutes it. Use dummy empty boxes if necessary. At level $s\ge1$ partition the first $d_s\ge s$ coordinates into closed grid cells of side $1/s$, allowing shared endpoints, where $d_s$ covers all supports of the first $s$ copies. Leave later coordinates free. Use the lower corner with zero tail as representative.

Consider every ordered list of $s$ cells with repetitions. Emit the list once all copies among the first $s$ that contain a whole cell of the list have been refuted. Containment is decidable by the rational endpoints. Dovetail all levels and emit each list once. Cells meeting $K$ always pass eventually. Hence the stream is infinite and its levels tend to infinity.

Every cluster point of representatives from successively later lists belongs to $K$. Indeed, if a limit lay in a permanent open box, the whole corresponding cell would eventually lie there on the finitely many relevant coordinates. Conversely, at each level we can round any $s$ points of $K$ to cells meeting $K$. It follows that the uniform empirical laws of the lists of representatives have exactly $\mathcal P(K)$ as their cluster set. For the reverse inclusion, approximate a given law by finite atomic laws on finer finite nets, then round the weights with sufficiently large denominators $s$ and repeat the cells accordingly.

For emitted list number $b\ge1$, with previous total length $H$, give each entry a consecutive block of length $b(H+1)$. The old prefix has proportion at most $1/b$ at the end of this list. Block lengths tend to infinity, so an arbitrary interval of length $L$ meets $o(L)$ blocks uniformly in its start. Indeed, beyond the first finitely many blocks all lengths exceed any fixed $M$, giving at most $2+L/M$ further pieces.

## Coding the laws and recovering the parameter

For a 2-adic integer $u$ with digits $u_j$ in increasing order of significance put
$$
r(u)=\sum_{j\ge0}u_j2^{-j-1}.
$$
At time $n\ge1$ in a block with representative $y$, write $z_i(n)=1_{r(n)<y_i}$. This is decidable since $r(n)$ is a finite binary fraction. For any cube point $x$, let $P_x$ be the law of the word with bits $1_{r(U+h)<x_i}$ at times $h\ge0$, with $U$ Haar uniform on the 2-adic integers. This law is stationary. It is ergodic since addition by one acts transitively on each finite quotient and functions of these quotients are dense in $L^2$. The means are $x_i$ since $r(U)$ is uniform on the unit interval. A coupling using the same $U$ bounds the change of a cylinder probability by the sum of the threshold changes over the bits tested. Thus $x\mapsto P_x$ is continuous.

Here is the uniform estimate needed for changing parameters. Round every threshold down to a multiple of $1/Q$, $Q=2^k$. For integer times the rounded test is periodic modulo $Q$, and the change is confined to at most one residue per test. For Haar inputs this holds up to a null set of binary expansion ambiguities. A cylinder testing $m$ bits with time offsets at most $h$ consequently has count on $L$ consecutive starts within one block differing from $L P_y(C)$ by at most
$$
2mL/Q+m+Q+h.
$$
The periodic count costs at most $Q$ in endpoint error and the last $h$ starts can cross a boundary. Summing and taking first $L$ large and then $Q$ large gives vanishing normalized error uniformly on all long intervals, using the corresponding piece lengths as weights.

At list endpoints this proves attainment of every mixture $\int P_x\,d\nu(x)$ for $\nu\in\mathcal P(K)$, including support on $X$. Conversely, every long interval average approaches the compact convex set of these mixtures in the weak topology. Indeed the representatives approach $K$ uniformly in the tail, the initial segment has negligible weight and the estimate applies to each fixed cylinder. This remains true for averages starting at any point of $X$ by continuity and orbit density, using a metric given by a summable weighted sum of absolute cylinder differences. Integrating these averages against an invariant probability preserves the distance bound by convexity and recovers that probability. This proves exhaustion.

The limiting time averages of the individual bits recover $x$ almost surely under $P_x$ by ergodicity, simultaneously on all coordinates. Their joint law under a mixture therefore recovers $\nu$. Compactness now gives the claimed affine homeomorphism and the extreme points correspond exactly to point masses.

## Uniform cancellation even with changing probes

In fact for every continuous $F$ on $X$, every morphic word $w$ with shift orbit closure $Y$, every continuous $G$ on $Y$, and every partition of $[1,N]$ into $o(N)$ integer intervals, we have
$$
\sum_{I=[a,b]}\sup_{v\in Y}
\left|\sum_{n\in I}u(n) F(T^{n-1}z)G(T^{n-a}v)\right|=o(N)
$$
for $u$ either Möbius or Liouville, where $T$ denotes the respective shift. Only one multiplicative weight occurs.

We detail why a residue decoration of a morphic word is morphic. Write the word as an output morphism applied to a fixed point generated by a prolongable substitution $\sigma$. For each letter $c$ the output lengths of $\sigma^j(c)$ modulo $Q$, taken together as a vector, are eventually periodic by finite matrix iteration. Pass to a power $\tau$ of $\sigma$ and absorb sufficiently many initial iterations into the output $g$ so that $|g(\tau c)|\equiv |g(c)|\pmod Q$ for every letter. Decorate each letter by the residue of its starting output position. Expand a decorated letter by $\tau$, carrying the residue forward by the output lengths of the successive letters. The congruence ensures consistency at every level, and the initial marked letter at residue zero is still prolongable. Emitting $g(c)$ with consecutive residues gives the desired decorated word. Each point of $Y$ thus has a lift to the decorated orbit closure by compactness.

Approximate $F$ uniformly by a finite table of cylinder values. Refine the given partition by the coding blocks, still with $o(N)$ pieces. Except for boundedly many boundary positions per piece and at most $m(N/Q+o(N))$ rounding exceptions for a table on $m$ bits, its rounded value is a bounded function of $n$ modulo $Q$ on each piece. The total error divided by $N$ is therefore arbitrarily small for sufficiently fine approximation and large fixed $Q$.

On a refined piece starting at $a'$, lift $T^{a'-a}v$ to the decorated system. Each absolute residue condition there becomes one of $Q$ possible conditions on the current decorated symbol, according to the starting phase. Expand the table by residues and use the triangle inequality. The result is bounded by a fixed multiple, depending on the table and $Q$, of the sum of the moving-orbit bounds (5.3) for the $Q$ continuous observables given by $G$ on the projected word times one residue indicator, with dilation one. Those bounds are $o(N)$, uniformly in the separate choices of lifts. This proves the estimate.

Taking $G=1$ and one interval gives zero Liouville correlation for every continuous observable, including the constant one. Since the sign indicators are $(1\pm\lambda(n))/2$, each sign has density one half and the normalized sampled averages differ from the original averages by $o(1)$. This concerns a single sign at the sampling time. It gives no assertion of independence for strings of signs.

## A fixed bilinear reader

The pairing construction follows the arithmetic interpretation in [Manin’s bilinear systems problem](https://hexagonmath.org/pdf/2612.00484v1). We include the parameter argument. The set of triples $(e,i,n)$ for which the preceding algorithm emits bit one is computably enumerable, allowing partial computation for invalid descriptions. By Davis–Putnam–Robinson–Matiyasevich it has a polynomial existential description over the integers, using four squares for nonnegativity. For any fixed nonzero pairing $B$ of finite free integral lattices, we claim the same set is described by finitely many equations
$$
\sum_{p,q}a_{jpq} B(u_p,v_q)=b_j+e c_j+i d_j+n f_j
$$
with integral unknown vectors and fixed coefficients and output vectors.

Pass to the free quotients by the two saturated radicals, writing $\beta$ for the induced pairing. Quotient solutions lift. Choose bases $E_p,F_q$ and impose the frame equations $\beta(AE_p,DF_q)=\beta(E_p,F_q)$ on unknown columns. Both maps are rationally invertible by the zero radicals. The injection $u\mapsto\beta(u,-)$ has a rational left inverse of fixed denominator $M$. Since $\beta(A^{-k}u,-)=\beta(u,D^k(-))$, the matrices $MA^{-k}$ are integral for all positive $k$. Determinants force $|\det A|=1$, and likewise for $D$. We can therefore normalize all variables by the inverse frame.

Form the adjoint ring of pairs $(L,R)$ satisfying $\beta(Lu,v)=\beta(u,Rv)$, multiplying in reverse order on the right. Both projections are injective. To represent elements of its center $C$, impose the adjoint identities on columns and also
$$
\beta(LE_p,R'F_q)=\beta(L'E_p,RF_q)
$$
for each fixed additive basis pair $(L',R')$ of the ring. Moving the right operators to the left says exactly that $L$ commutes with $L'$. All fixed input vectors are linear combinations of frame columns. Addition is tested by pairing column sums with the right frame. The product $Z=XY$ is tested by $\beta(L_Y E_p,R_X F_q)=\beta(L_Z E_p,F_q)$. Fixed constants and parameter multiples of the identity are fixed by their pairings against the frame, giving precisely the allowed right sides.

The commutative ring $C$ is free of finite positive additive rank. Modulo a maximal ideal of $C\otimes\mathbb Q$ its image is an order in a number field, since its elements are integral and span the field. Equations in this order lift to $C$ by writing residuals as combinations of finitely many kernel generators. Equations in the full ring of integers reduce to the order by writing unknowns in an integral basis with coefficients in the order and clearing fixed denominators after expansion. This parametrization is surjective because ordinary integers belong to the order. By [Koymans and Pagano, Theorem 1.2](https://arxiv.org/abs/2412.01768), ordinary integers are Diophantine in that ring of integers. Hence the polynomial description transfers with all three parameters unchanged. This gives a fixed reader for each pairing, without requiring an algorithm to find the number-field definition.
