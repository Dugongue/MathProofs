# Periodic pressure and finite dependence of Gibbs fields

## Results

Let $\mu$ be a stationary probability on $A^{\mathbb Z^d}$, where $A$ has $q$ letters. Use the sup norm. Assume $k$-dependence, meaning independence on any two sets at distance greater than $k$, and the finite-set Markov property of range $r\ge1$. Thus for each finite set the conditional law inside given its exterior depends only on the exterior sites within distance $r$. The ranges are integers. Write $S$ for the support of $\mu$ and $\sigma^v x(u)=x(u+v)$. All logarithms are natural.

**Theorem 1 (hidden Markov lines).** For every nonzero lattice vector $v$ and every finite window $W$, the process of words on $iv+W$, $i\in\mathbb Z$, is a function of a stationary finite-state Markov chain. This also holds for windows along powers of an infinite-order element of any countable group, under the corresponding invariant finite-neighborhood hypotheses.

For the next theorem let $d\ge2$. Fix the first coordinate as the axial direction. For $p\ge1$ let

$$
S_p=\{x\in S: \sigma^{p e_1}x=x\},\qquad
\phi_p=\sum_{j=0}^{p-1}\phi\circ\sigma^{j e_1}.
$$

Read $S_p$ transversely as a $\mathbb Z^{d-1}$-shift on the alphabet of $p$-letter columns. For an $s$-dimensional shift $Y$ put

$$
P_s(Y,f)=\sup_{\nu}\left(h_s(\nu)+\int f\,d\nu\right),
$$

where $\nu$ ranges over its invariant probabilities and $h_s$ is entropy per site. Write $h_{\rm top}(Y)=P_s(Y,0)$, equivalently the exponential growth rate in logarithmic units of its box word counts.

**Theorem 2 (periodic pressure).** If $b=\max_{a\in A}\mu(X_0=a)$, then for every $p\ge r$,

$$
h_{\rm top}(S_p)\ \ge\ \frac{p}{(k+1)^d}\log(1/b).
$$

Suppose in addition that $S$ is of finite type and $\mu$ is a Gibbs law on $S$ for a translation-invariant finite-range interaction with local log weight $\phi$. Then for **every** integer $p\ge1$,

$$
\boxed{\quad pP_d(S,\phi)\ \le\ P_{d-1}(S_p,\phi_p)+(r-p)_+\log q.\quad}
$$

In particular a uniform Gibbs field of full support and finite dependence forces $h_{\rm top}(S_p)\ge p h_{\rm top}(S)$ for every $p\ge r$. These are finite-period inequalities. For a different use of strips in approximating pressure see [Marcus and Pavlov](https://arxiv.org/abs/1009.3063). The entropy assertion concerns periodicity in a specified direction. It does not by itself give simultaneous periods in all directions.

**Theorem 3 (exceptional Gibbs weights).** Fix any nonempty strongly irreducible shift of finite type $S$ on $\mathbb Z^d$, $d\ge1$, and fix finitely many finite interaction shapes. Use independent positive real weights for the patterns on these shapes, keeping the hard constraints of $S$ fixed. For each $k\ge0$ the weights admitting a stationary $k$-dependent Gibbs measure form a relatively Zariski-closed subset of the positive orthant, defined over $\mathbb Q$. On this set the Gibbs law is unique and all its cylinder probabilities are rational functions of the weights.

If $S$ has at least two points and one shape contains two sites differing by $e_1$, each of these algebraic subsets is proper. Consequently the weights admitting finite dependence lie in a countable union of proper algebraic sets. They are meagre and of Lebesgue measure zero. Along any line of perturbations multiplying the weight of disagreement on that edge by a positive scalar, with the other factors fixed, there are only finitely many exceptional scalars for any fixed $k$.

## 1. A Markov chain inside a tube

We use the support theorem in [Finite dependence, the Markov property and periodic lines](Lines.md), proved there by a finite-rank argument based on [Holroyd and Liggett, Lemma 14](https://arxiv.org/pdf/1403.2448#page=19). For each infinite-order element $v$ it gives a point $z$ of the support invariant under the action of $v$. This needs no Gibbs representation. We explain the proof of Theorem 1 in group notation.

Use left shifts on a countable group $G$. Suppose $EK\cap F=\varnothing$ implies independence on $E,F$, and the Markov boundary of a finite $E$ is contained in $ED\setminus E$, where $K,D$ are fixed symmetric finite neighborhoods of the identity. Form the tube

$$
U=\bigcup_{i\in\mathbb Z} v^i W K,
\qquad U_n=\bigcup_{|i|\le n}v^i W K.
$$

Condition on equality with $z$ on $U_nD\setminus U_n$. This finite event has positive probability, and the entire joint law of the observed words $v^i W$, $|i|\le n$, is unchanged by finite dependence. Pass to a weak limit along a subsequence of the conditional laws. The limit agrees with $z$ on $UD\setminus U$ because every site there eventually lies on the conditioned boundary. On $U$ the limit has the original conditional kernels on finite subsets with those lateral values pinned. Indeed for fixed finite $E\subset U$ and all sufficiently large $n$, the conditioning is exterior to $E$. The identities for integrating each indicator on $E$ against any exterior cylinder function using its Markov kernel are preserved. These are identities between expectations of finite-coordinate functions and pass to the limit. Boundary patterns of zero original probability cause no problem since the limits remain on the closed support. The observed words still have their original law.

Translate the limit by powers of $v$ and average over increasing integer intervals. Any subsequential limit is invariant under $v$ and retains the same kernels and the same observed law. The kernels on positive-probability boundary patterns are equivariant by stationarity of the original law, and $z$ is fixed by $v$.

Choose a finite set $J$ of representatives of the orbits in $U$ under powers of $v$. There are finitely many since each orbit meets $WK$. The layers $v^i J$ are disjoint. The possible differences $j-i$ for which $v^i JD$ meets $v^jJ$ are bounded, since $v^{j-i}\in JDJ^{-1}$. Group the layers into consecutive blocks of length larger than this bound. The resulting stationary finite-valued process is a nearest-neighbor Markov random field on the line by the finite-set kernels just proved. By [Chandgotia, Han, Marcus, Meyerovitch and Pavlov, Theorem 4.1](https://arxiv.org/pdf/1112.4240), it is a Markov chain.

To read individual times use the chain of a sufficiently wide fixed window of consecutive blocks, which is itself Markov. Include a phase cycling through the positions in a block, advancing the block chain only when the phase wraps. Its stationary law uses uniform phase independent of the stationary block window. The window can include all offsets needed for $W$. Each choice of starting phase gives the same observed law by invariance under $v$. This proves Theorem 1.

## 2. Keeping one shared layer in the trace

Take $W=[1,m]^{d-1}$ in the transverse coordinates. Observe the finite-alphabet process

$$
Y_i=X_{[ip,ip+p-1]\times W}.
$$

Write $P(u)$ for the probability of a word $u$ of this process. Use a matrix with rows indexed by nonempty words ending in $a$ and columns indexed by nonempty words starting in $c$, with entries

$$
R_{ua}(cw)=\mathbf1_{a=c}P(uaw).
$$

The row and column histories share the block at time zero. The real row space $V$ is the direct sum of the spaces $V_a$ spanned by rows ending in $a$, since these have disjoint coordinate supports.

For fixed $a$, the rank bound we need is

$$
\dim V_a\le D_m=q^{\max(p,r)(m+2k)^{d-1}-p|W|}.
\tag{1}
$$

For any finite submatrix enclose all observations in a rectangular tube with padding $k$ on every side, extending it further axially if necessary to include the separator below. Condition on one positive-probability pattern on the exterior $r$-boundary. All the joint probabilities of the observations are unchanged by finite dependence. The central separator consists of the layers $0,\ldots,\max(p,r)-1$ across the full padded transverse box. Under the fixed boundary condition the regions to its left and right are conditionally independent given the separator by the finite-set Markov property applied to the left region. The shared observation fixes $p|W|$ letters of the separator. Even if some positive-time observations also lie in it, the two history events factor given its values. Summing over the remaining separator letters gives a sum of at most $D_m$ rank-one matrices. The bound on all finite submatrices proves (1).

Define $T R_{ua}=\sum_c R_{uac}$. It is well defined because the $cw$ coordinate of this sum equals the $acw$ coordinate of the original row on $V_a$. The functional summing the single-letter coordinates gives $P(ua)$ on that row and is preserved by $T$. Also $T$ fixes $\sum_a R_a$ by stationarity. For sufficiently large $j$, finite dependence gives

$$
T^j R_{ua}=P(ua)\sum_c R_c.
$$

Indeed the histories then have a long unobserved gap. Thus $T$ acts nilpotently on the kernel of the functional and has trace one. Let $A_a$ be the diagonal block on $V_a$, and let $s_a$ be its spectral radius, zero for an absent block. We have

$$
1\le\sum_a(\dim V_a)s_a\le D_m\sum_a s_a.
\tag{2}
$$

Moreover,

$$
s_a\le\liminf_{n\to\infty}P(a^n)^{1/n}.
\tag{3}
$$

In fact $A_a^n R_{ua}=R_{ua^{n+1}}$. In a fixed basis of rows and a fixed finite set of columns detecting their linear combinations, all the entries before change of coordinates are bounded by $P(a^{n+1})$. Changing coordinates costs only a fixed factor, independent of $n$. Apply $s_a^n\le\|A_a^n\|$ and $P(a^{n+1})\le P(a^n)$. In particular every $a$ with $s_a>0$ repeats arbitrarily often on this window. By stationarity and compactness choose $z_a\in S$ agreeing with this repetition on $\mathbb Z\times W$.

## 3. The limiting transverse measure

Give the positive-radius words the probabilities $\lambda_a=s_a/\sum_c s_c$. Equations (1)–(2) give

$$
H(\lambda)\ge -\log D_m-\sum_a\lambda_a\log s_a.
\tag{4}
$$

Let $\nu_m$ be the average over the transverse shifts by $u\in W$ of $\sum_a\lambda_a\delta_{z_a}$. Pass to a weak limit $\nu$ along a subsequence. It is transversely invariant. On any fixed finite window the probability of failure of $p$-periodicity tends to zero, since all but a vanishing fraction of the transverse translates read inside $\mathbb Z\times W$. Hence $\nu$ is supported on $S_p$.

We have

$$
h_{d-1}(\nu)\ge\limsup \frac{H(\lambda)}{|W|}
\tag{5}
$$

along the chosen subsequence. Indeed let $B$ be a fixed transverse box containing zero. The translated intersections $W\cap(u+B)$ cover each site $|B|$ times. The entropy chain rule in a common order bounds $|B|H(\lambda)$ by the sum of their entropies under the lifted law on the first $p$ layers. Terms with $u\notin W$ cost $o(|W|)$ in total. Enlarge the other intersections to full translates of $B$ and apply concavity of entropy. After division and passage to the limit the bound is $H_\nu(X_{[0,p-1]\times B})/|B|$. Taking expanding boxes proves (5).

For any specified pattern on $N$ sites its probability is at most $b^{N/(k+1)^d}$ by using a largest residue class modulo $k+1$ and independence there. Thus (3) gives $-\log s_a\ge p|W|\log(1/b)/(k+1)^d$. For $p\ge r$, $\log D_m=o(|W|)$, proving the first part of Theorem 2.

## 4. Gibbs weights and pressure

Take finitely many interaction shapes and positive Boltzmann weights on their patterns. The sum of their logarithms at the origin is the local log weight $\phi$. In a finite volume the Gibbs kernel is proportional to the product over translates of the weights meeting that volume, with the exterior fixed and admissibility in $S$ imposed. The hard constraints are given by finitely many forbidden patterns up to translation.

The support of a $k$-dependent law is strongly irreducible. This means any two globally admissible finite patterns at distance greater than a fixed gap can be realized jointly, which follows here by independence and positivity. Compactness extends this to infinite domains. For a rectangular box $E$ write $\partial E$ for its unit-width boundary including both sides. Any fixed-width boundary has size $O(|\partial E|)$.

For $x\in S$ the Gibbs bound used here is

$$
\log\mu(X_E=x_E)
\le\sum_{u\in E}\phi(\sigma^u x)-|E|P_d(S,\phi)+O(|\partial E|).
\tag{6}
$$

For clarity, fix an admissible exterior. The logarithm of the numerator in its conditional kernel is bounded by the first sum plus boundary error, since interactions are bounded and local. To bound the denominator, take any invariant probability $\tau$ on $S$ and trim a fixed collar from $E$ wider than the irreducibility gap and the interaction radii. Each pattern on the trimmed box from $\tau$ can be realized with this exterior, choosing one filling per pattern. Their expected log weights are at least $|E|\int\phi\,d\tau-O(|\partial E|)$. The entropy of the chosen fillings is the entropy of the trimmed marginal, at least the trimmed volume times $h_d(\tau)$ by the entropy cover bound. The log sum of their weights is at least this entropy plus expected log weight by the finite log-sum inequality. All errors are uniform in $\tau$ and exterior. Take the supremum and integrate the conditional bound to obtain (6).

Apply (6) to $x=z_a$, $E=[0,np-1]\times W$. On the transverse interior each of the $n$ periods gives the same energy. The exceptional transverse collar costs $O(nm^{d-2})$ for fixed $p$. Dividing by $n$ and using (3) gives

$$
\log s_a\le \sum_{u\in W}\phi_p(\sigma^{(0,u)}z_a)
-p|W|P_d(S,\phi)+O(m^{d-2}).
$$

Insert this into (4), divide by $|W|$, and apply (5). Since $\log D_m/|W|\to(r-p)_+\log q$, we obtain

$$
h_{d-1}(\nu)+\int\phi_p\,d\nu\ge pP_d(S,\phi)-(r-p)_+\log q.
$$

This proves Theorem 2.

## 5. Equations for finite dependence

Now fix a nonempty strongly irreducible shift of finite type as in Theorem 3. Every choice of positive weights admits a stationary Gibbs law. Indeed take finite-volume laws with one fixed admissible exterior on expanding boxes. Any weak limit satisfies each finite-set kernel identity by locality and consistency. Translation averages and weak limits preserve these identities, giving a stationary law. Every Gibbs law has full support. To realize a prescribed admissible finite word take a volume with collar wider than the irreducibility gap. With any admissible exterior the word can be inserted by strong irreducibility and has positive conditional probability.

For each finite $E$ let $U$ be its closed $k$-neighborhood. For every admissible exterior boundary pattern of $U$, compute the Gibbs marginal on $E$ using the finite-volume kernel of $U$. Here the boundary thickness is a fixed integer large enough for the interactions and hard constraints. Impose equality of these marginals for all such boundaries. This is necessary for $k$-dependence, since all boundary sites lie farther than $k$ from $E$ and each admissible boundary has positive probability. Conversely if all these tests hold, the conditional law on $E$ given the exterior of $U$ is constant, giving independence from that exterior. The common marginals determine a unique law. These assertions first hold for finite tests and then for the generated sigma fields.

Every tested probability is a ratio of two polynomials with integer coefficients in the weights, with positive denominator. Clearing denominators gives polynomial equations over $\mathbb Q$. By the Hilbert basis theorem finitely many suffice. This is an existence assertion for a finite list and supplies no effective size bound.

## 6. Why the algebraic sets are proper

Fix all base weights. Multiply the weight by $t>0$ whenever the two designated neighbors disagree, using the indicated shape. Suppose the equations for one fixed $k$ hold for all $t$. Take a weak limit as $t\to\infty$ of the stationary $k$-dependent laws. The limit remains stationary and $k$-dependent. All initial Markov ranges can be chosen equal to the same $r$, determined by the shapes and forbidden patterns. The Markov property persists in the limit. Indeed, conditional independence of two finite tests given a finite boundary is expressed by cross-multiplied equalities of cylinder probabilities, which are closed even when a boundary probability vanishes. Apply this to each interior event and each exterior cylinder, then use the monotone class theorem.

By [the periodic line theorem](Lines.md) the support of the limit contains a configuration fixed by translation by $e_1$. Such a configuration has no disagreements in that direction. On the other hand $S$ admits a disagreeing edge. Otherwise each point is constant along each such line, contradicting strong irreducibility by prescribing two different available symbols far apart on one line. These symbols exist since $S$ has at least two points and is shift invariant.

Insert a disagreeing edge into the fixed configuration by strong irreducibility, keeping the configuration unchanged outside a large finite box. This finite modification increases the number of disagreements on the affected edges by at least one. Prescribe the original pattern on the box and a boundary wide enough to decide all touching interactions and hard constraints. On this boundary the conditional probability of the original interior is at most $C/t$ for $t\ge1$, by comparison with the modified interior in the same kernel. The constant depends only on the two finite patterns and base weights. Thus the original prescribed pattern has zero probability in the limit, contradicting membership in its support.

At least one polynomial equation therefore restricts to a nonzero polynomial in $t$, which has only finitely many roots. A proper real algebraic set is nowhere dense and has Lebesgue measure zero. Taking the union over integer $k$ proves Theorem 3.
