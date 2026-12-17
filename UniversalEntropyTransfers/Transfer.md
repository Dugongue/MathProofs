# Balanced simulation on quantum entropy vectors

## Statement and inputs

This note proves the simulation used in [Images](Images.md) and [Sections](Sections.md). Its inputs are the finite instruction template and finite models of [Ruiyang Chen, *Universal linear images of entropy and rank cones*, Lemma 2 and §§2.1–2.4](https://arxiv.org/pdf/2612.24922v1) and the spectral path technique of [Xuyang Peng, *Nonpolyhedrality of the quantum entropy cone*, §§5–8](https://hexagonmath.org/pdf/2612.02058v1). We give the quantum extension here. It needs uniform estimates at all stack lengths and comparisons in **both** directions when groups of positions split.

Let $h$ be a finite quantum entropy vector in bits on registers $N$, with $h(\varnothing)=0$. Write $h(A\mid B)=h(AB)-h(B)$ and $I_h(A;B\mid C)=h(A\mid C)-h(A\mid BC)$ on disjoint sets. A balanced form annihilates every modular function $\mu(D)=\sum_{a\in D}\ell_a$. Put
$$
 \ell_a=h(a\mid N\setminus a),\qquad \widehat h=h-\mu .
$$
By strong subadditivity $\widehat h$ is a polymatroid, a normalized monotone submodular function. Each coordinate is balanced in $h$. This is tightening as in Peng, Lemma 4. A polymatroid alone need not admit the required extensions. We construct those extensions before subtracting the modular terms.

**Simulation theorem.** Fix a finite table as in Chen's Lemma 2. There are effectively specified balanced integer forms $\delta,F_*,Z_s$ on a fixed number of parties. The first two are nonnegative. For each vector of the closed quantum entropy cone there are simultaneous potentials $\phi$ in $[0,F_*]$ on all configurations on the integer line. The designated empty controls at site zero have values $Z_s$ up to $K\delta$. For every instruction
$$
 \sum_{\rm source}\phi\le\sum_{\rm target}\phi+K(r+1)^2\delta ,
$$
where $r$ is one plus the maximum absolute position occupied before or after, and $K$ is effective and depends only on the table. The same error bounds the excess of one-sided entry over two-sided entry. A terminal test has no target. At zero defect the empty values are exact, and Chen's finite witnesses still work.

## 1. A centered path estimate

Fix a list $V=U_0U_1E$ partitioned into two site lists and an edge list. Juxtaposition means union. Sites on a path alternate in type. Each edge carries a copy of $E$. A tile is an edge with its endpoints. Read its labels by type regardless of orientation. Give each label a separate twin. Write $V^*$ for the doubled list and $\pi$ for forgetting twins and repetitions.

Partition $N$ into nonempty fibers $R_x$ of physical registers, one fiber per original label. Use
$$
 f(A)=\widehat h\left(\bigcup_{x\in A} R_x\right),\qquad
 e=\sum_x\sum_{a\in R_x}\left(\widehat h(R_x)-\widehat h(a)\right).
$$
Then $0\le f(\pi D)-\widehat h(D)\le e$ for any register set $D$. Complete each nonempty fiber from one of its present registers and apply diminishing returns. On duplicated classical variables with at least two copies each, $\mu=0$ and $e=0$.

**Path lemma.** Put $R=|N|$, $C_0=1000(R+1)^2$. With the registers below, for each $L\ge1$ there is a normalized submodular function $g$ on doubled output labels of a path of $L$ edges. Put $F=f(V)$ and $p_i=f(U_i)$. Then
$$
 g(\mathrm{all})\ge LF-\sum_{v\ \mathrm{internal}}p_{\mathrm{type}(v)}-C_0Le .
$$
For any vertex-disjoint tiles and disjoint lists $A_j,B_j$ within each selected doubled tile $j$,
$$
 g\left(\bigcup_j A_j\ \middle|\ \bigcup_j B_j\right)
 \le\sum_j[f(\pi(A_jB_j))-f(\pi B_j)]+C_0Le . \tag{1}
$$

### Registers and filters

For each of the two orientations allocate a separate bank of registers in the input. For each ordered pair $A,B$ of disjoint subsets of $V^*$ allocate one fresh data register for every name in $AB$ in that bank. Include also one control register per doubled site name per bank. The control registers at an endpoint form its control port. The full port includes all data there as well. A name and its twin are distinct names but their registers belong to the same original label. This fixes $R$ independently of path length.

Use independent copies of the appropriate bank marginal at the tiles, in tensor power $n$, choosing the bank by the left endpoint type. Incident ports at an internal site thus belong to opposite banks. Use as correlated reference their joint marginal **in the original input**. The actual tests act across independent tiles.

Let $P_D$ denote the spectral typical projection of the reference marginal on $D$, retaining eigenvalues in $2^{-n(h(D)\pm n^{-1/4})}$. Its probability tends to one by the variance bound. Its rank is at most $2^{nh(D)+o(n)}$, it lies below $2^{nh(D)+o(n)}\rho_D^{\otimes n}$, and the typical part of the state has norm at most $2^{-nh(D)+o(n)}$. Any fixed product of projections typical on one reference succeeds there with probability tending to one. Telescope the product against the identity on a purification. Take all rates at fixed path length.

Perform these contractions in order.

1. Project the whole bank at each tile onto its typical space.
2. For each data list apply $W_{A,B}=(1_A\otimes P_B)P_{AB}$ on that list's own registers. The lists use disjoint physical systems.
3. At each internal site with control ports $C,D$ apply $P_{CD}(P_C\otimes P_D)$. Call the product of these tests $J$. It commutes with all data tests.
4. Group all registers of each doubled output name at each position into $Z$, including controls. At an internal site these registers come from both tiles. Apply $H_Z=P_Z(\bigotimes_{a\in Z}P_a)$ and output this group as one system. Use the appropriate joint reference for $P_Z$. Edge and endpoint groups involve just one bank.

Write $p$ for success of all tests and $p_{\rm ctrl}$ for success of $J$ alone on the independent input. Then
$$
 \liminf n^{-1}\log_2 p\ge-\sum_v I_h(X_v;Y_v),\qquad
 \limsup n^{-1}\log_2 p_{\rm ctrl}\le-\sum_v I_h(C_v;D_v), \tag{2}
$$
where sums are over internal sites, $X_v,Y_v$ are their full ports and $C_v,D_v$ the controls. Each mutual information differs from $p_{\mathrm{type}(v)}$ by at most $3e$. Thus the upper logarithmic rate of $p_{\rm ctrl}/p$ is at most $6Le$.

For the second inequality trace from the last tile backwards. On a fresh control $D$ with marginal $\omega_D=\rho_D^{\otimes n}$, the induced effect on $C$ is bounded by
$$
 \|P_D\omega_D P_D\|_\infty\, P_C(\operatorname{Tr}_D P_{CD})P_C.
$$
Cycle the operators on $D$ inside its partial trace. The norm has upper rate $-h(D)+h(CD)-h(C)$ by typicality. Replace the effect by this scalar bound times the identity and iterate.

For clarity we give the varying-reference version of Peng's Proposition 11. Say that an operator has lower rate $r$ on $Z$ if it dominates $2^{nr-o(n)}G$ for a projection of $\omega_Z$-mass $1-o(1)$. A positive operator within trace norm $o(1)$ of $\omega_Z$ has lower rate $-h(Z)$. Its part below the spectral threshold $2^{-n(h(Z)+2n^{-1/4})}$ has trace bounded by its mass outside $P_Z$ plus threshold times typical rank. Both tend to zero. Transfer the complementary mass to $\omega_Z$ by trace norm.

Absorb the bank and data projections and the final filters on unshared positions into each tile. Its filtered state is within trace norm $o(1)$ of the original bank power by the purification argument. At an internal site let $A$ be the control test followed by all group filters there. It succeeds with probability $1-o(1)$ on the correlated reference $\omega_{XY}$. An incoming operator $T_X$ of lower rate $r$ yields
$$
 B_Y=\operatorname{Tr}_X[A^\dagger A(T_X\otimes1_Y)]
$$
of lower rate $r+h(XY)-h(Y)$. Indeed the map is positive. Replace $T_X$ by its high-mass projection $G_X$ after factoring out the lower scalar. For the resulting $B'_Y$ let $D$ project onto eigenvalues below $\lambda=2^{n(h(XY)-h(Y)-4n^{-1/4})}$. On a purification $\psi$ of the correlated reference,
$$
 \|A(G_X\otimes DP_Y)P_{XY}\psi\|^2
 \le 2^{-n(h(XY)-n^{-1/4})}
 \operatorname{Tr}(P_Y D B'_Y D P_Y)\le2^{-2n^{3/4}} .
$$
With the identity in place of $D$ the norm tends to one. Subtract, drop contractions $A,G_X$ for an upper bound, and use $P_Y P_{XY}\psi=\psi+o(1)$. Hence $1-D$ has mass tending to one on $\omega_Y$.

Passing through the next filtered tile turns an effect of lower rate $r'$ on $Y$ into an operator of lower rate $r'-h(X')$ on the outgoing port $X'$. Inserting its high-mass projection into the partial trace gives an operator below the outgoing marginal with trace loss $o(1)$, so the spectral observation applies. Start with the first outgoing marginal of lower rate $-h(X)$. At the last tile just evaluate the high-mass projection. The changes sum to $\sum_v(h(X_vY_v)-h(X_v)-h(Y_v))$, proving (2), including varying port references. One tile alone has success tending to one.

### Paying once for disjoint tests

Take a subsequential limit of the output entropy vectors divided by $n$. These are bounded by log dimensions per copy. Subtract from each output group the sum of the $\ell_a$ of its physical slots, counting each occurrence separately, and extend the subtraction additively to sets of groups. This gives $g$. Strong subadditivity survives. Initial typical projections bound the unnormalized output norm by $2^{-n\sum_j h(\mathrm{bank}_j)+o(n)}$. Dividing by $p$ and using the min-entropy lower bound proves the first assertion of the path lemma since each bank contains every label, so its entropy after subtraction is at least $F-e$. The port comparisons above use cancellation of modular terms from mutual information.

For (1) we recall two estimates of Peng, Lemmas 9 and 10. With $v=MuM^\dagger/p$ of trace one on $XY$, $u\ge0$,
$$
 S_v(X\mid Y)\le\log_2\|\operatorname{Tr}_X MM^\dagger\|_\infty+
                    \log_2(\operatorname{Tr}u/p).
$$
Indeed take the supporting tangent of the concave conditional entropy at the normalized $D=MM^\dagger$ on its support. The bound is $\operatorname{Tr}v_Y\log_2 D_Y-\operatorname{Tr}v\log_2 D$. For the second term apply Jensen to $D^+$ on the support, then use $M^\dagger D^+ M\le1$. If $X=X_1X_2,Y=Y_1Y_2$, $W$ acts on $X_1Y_1$ and $M=(K_X\otimes K_Y)W$ with contractions $K_X,K_Y$, then
$$
 \|\operatorname{Tr}_X MM^\dagger\|_\infty\le
 \|\operatorname{Tr}_{X_2} K_X^\dagger K_X\|_\infty
 \|\operatorname{Tr}_{X_1}WW^\dagger\|_\infty .
$$
Cycle $K_X$ inside the trace and bound its reduced effect by its norm times the identity, using positivity of the partial trace map with that effect.

Take as $W$ the product of the one chosen test per selected tile. Its registers occupy one slot per chosen name because the tiles are disjoint. Take as $K_X,K_Y$ the final group filters on the chosen outputs. These form the last operations $M$ on those outputs. All other data tests precede $W$ by disjointness, $J$ commutes past the data, and unselected group filters avoid the chosen slots. Thus the trace of the earlier state $u$ reduced to these groups is at most $p_{\rm ctrl}$. Indeed after moving $J$ just after the initial projections, the projected input is dominated by the unprojected one, and all remaining earlier operations are contractions.

Typicality bounds the partial trace norm for one data test at upper rate $h(AB)-h(B)$ on its physical slots. Insert the joint state bound for $P_{AB}$ and sandwich its partial trace by $P_B$. In a final group with chosen slot $a$, the effect $H_Z^\dagger H_Z$ traced over the other slots has norm at upper rate $h(Z)-h(a)$ by the same argument, discarding the other singleton projections within the trace. After subtracting $\mu(Z\setminus a)$ this last rate is at most $e$ since all slots share a label. The data rate after subtracting the modular terms of the selected $A$ slots is at most the desired difference plus $2e$. Together the two subtractions account for exactly the centering on the conditioned outputs $X$. Norms multiply, and (2) charges the normalization once. There are at most $R$ chosen names per tile, so $C_0$ suffices.

## 2. Recovering monotonicity on main names

Put $q=|V|$ and $I=f(U_0)+f(U_1)-f(U_0U_1)\ge0$. Use one main name from each twin pair. For any subset $A$ of main names and any disjoint conditioning set $J$ of main names,
$$
 g(A\mid J)\ge g(\mathrm{all})-g(\mathrm{all}\setminus A)\ge -6 C_0 L(e+I).
$$
For the second inequality the complement still contains every original label at every position. Add its surviving site names first, in two batches. Assign each site its right edge, or the left edge at the last site, combine assignments on one edge and color edges alternately. By (1) and subadditivity of $f$ this costs at most $\sum_v p_{\mathrm{type}(v)}+2C_0Le$. Add the edge lists conditioned on surviving endpoints in two batches, costing at most $L(F-p_0-p_1+I)+2C_0Le$. Subtract from the total lower bound. This argument does not require weak monotonicity of the centered function.

Take an interval of $m\ge2$ sites and $a$ disjoint translates by even shifts. Make each main variable stand for all its translates. Write $G$ for the restriction of $g$ to these groups divided by $a$. Put $H=C_0 L(e+I)/a$. Then
$$
 P(A)=G(A)+6|A|H
$$
is a polymatroid. For every subset $A$ of a single tile,
$$
 |P(A)-f(A)|\le(20+6q)H. \tag{3}
$$
For sets involving edge names the identification uses the type convention. To see this and to estimate larger sets, rewrite the total lower bound as
$$
 g(\mathrm{all})\ge \sum_v p_{\mathrm{type}(v)}
      + L(F-p_0-p_1)-C_0Le ,
$$
where $p_i=f(U_i)$ denotes a site entropy.

Start with the $a$ tiles carrying the specified subset. Complete them, including twins, by (1) at cost at most $a(F-f(A))+C_0Le$. Add the remaining sites with both names at cost at most the sum of their $p_i$ plus $2C_0Le$. To justify the two batches, assign each such site its right incident edge, using the left edge at the last site. Color edges alternately, combining any two assignments to one edge into a single test. Its bound is no larger than the sum of site bounds by subadditivity. Finally add all remaining edge registers conditioned on sites in two alternating batches, at cost at most $(L-a)(F-p_0-p_1+I)+2C_0Le$. Strong subadditivity permits dropping the other conditions in each batch. Subtracting these costs gives $G(A)\ge f(A)-6H$. The upper estimate follows directly from (1). This proves (3).

For the lists $B_i$ of frames in site $U_i$ used below, the total correlation of individual grouped frames in the interval satisfies
$$
 \operatorname{TC}_P(\text{frames})
 \le\sum_{v\ \mathrm{in\ window}}
 \left(\sum_{X\in B_i}f(X)-f(B_i)\right)+(10+2q)mH, \tag{4}
$$
with $i$ the type at $v$. Start with all main frames in the $a$ intervals. Complete each of the $m$ positions across its translates at cost $a(p_i-f(B_i))+C_0Le$ by (1). A site can be tested on either incident tile inside its interval. Add the remaining sites in two batches and all edge lists in two more as above. Subtraction gives a lower bound $\sum_v f(B_i)-(m+5)H$ on grouped frame entropy. Use (1) on individual grouped frames for the opposite estimate. The modular adjustment cancels from total correlation. This proves (4) without a Markov hypothesis.


## 3. Costs on one interval

Use **all** the labels, guards, masks and defect tests of Chen, §§2.1–2.2, including both directed links on a tile and all cyclic placements. Site packets $U_i$ contain three frames $B_i=(X_i^c)_{c=0,1,2}$, their state and digit readouts, auxiliary readouts and site masks. The other labels go in $E$. Evaluate Chen's defect $\Delta$ on $f$. It includes $I$, both frame total correlations, the costs of recovering readouts from their frame, and the cost of recovering each link from its two frames. Set
$$
 \delta=e+\Delta(f),\qquad F_*=\sum_{i,c} f(X_i^c).
$$
The terms of $\Delta$ are conditional entropies and mutual informations, expanding total correlations by the chain rule. All are nonnegative here.

At head $h_0$, a stack on side $i=\pm1$ has digit of depth $d$ at $h_0+id$, including the bottom. In each column $c$ let $E^c_x$ be the evidence of configuration $x$ consisting of the state readout at the head, all active digit readouts and the directed links to successive digits. One-sided evidence uses just the right side. For any set function $P$ write
$$
 \psi_P(x)=\sum_c P(X_{h_0}^c\mid E^c_x).
$$
Define $Z_s$ by this formula on $f$ at the designated empty stacks at site zero.

Let $b_0$ exceed the sum of absolute coefficients of the expanded local tests, including each individual defect and the empty and single-site potentials. Take $C_1=100(1+q)(1+b_0)C_0$, $D=C_1(L/a)\delta$. Then on the repaired window all individual local costs are at most $D$, by (3), and frame total correlation is at most $2mD$, by (4). Empty potentials differ from their designated values by at most $D$. On this window Chen's estimate gives
$$
 \sum_s\psi_P(x_s)\le\sum_j\psi_P(y_j)+4096mD. \tag{5}
$$

We detail why the estimate applies. Only the local tests and the frame total correlation bound enter [Chen, §2.3](https://arxiv.org/pdf/2612.24922v1#page=7). In a placement with $k$ sources and $l$ targets, let $X$ be the source head frames, $X_I$ their columns of frames, $E_s$ the joint source evidence. Each evidence costs at most $3mD$ given its own column by the readout and directed link tests. The sum of source conditional entropies exceeds $P(X\mid E_s)$ by at most $(2+3k)mD$. The difference is the total correlation of the augmented head blocks minus that of the evidence. Enlarge each augmented block to include its column, then charge the frame correlation and evidence costs.

Use the joint central masks and the positive-depth masks outside the central block. These form a tuple $G_s$ of masks on disjoint blocks. In each block the masks have mutual information at most $D$ with the source frames and cost at most $D$ given the full frames. Enlarging the blocks before charging their correlation gives $I_P(G_s;X_I)\le4mD$. Hence $I_P(G_s;X\mid E_s)\le(4+3k)mD$. The decoder recovers $X$ from $E_s,G_s$ and the destination heads at cost $D$. This includes a terminal test with no destination.

From $E_s,G_s$ recover the source auxiliary readouts along old links for at most $kmD$, then the masks at an exposed first positive digit by the pop tests for at most $lD$. The root, stationary, push, empty-pop and tail tests now give all destination evidence at cost at most $3lmD$. In particular a promoted bottom uses the tail test, and a stationary first edge uses its separate stationary test. Thus the sum of target conditional entropies pays for the sources up to $(7+7k+4l)mD$. Sum over three cyclic placements. This proves (5) since $k+l\le3$. At entry the only extra readout is the left bottom, costing at most $3D$ over the columns.

For raw grouped potentials $\psi_G$ the modular repair contributes exactly $18H$ per configuration. Thus (5), the entry comparison, the empty comparison and the bounds $0\le\psi_P\le F_*+D$ all hold for raw potentials with additive error at most $10^4mD$ each. All conditional expressions here use disjoint head and evidence names.

## 4. Comparing resolutions in either direction

Fix a finite horizon of configurations, including the instructions to be tested. For a configuration let $r$ be one plus the largest absolute occupied position, including its head. Let $b=b(r)$ be the smallest power of two at least $8(r+1)$. Take $J$ a sufficiently large multiple of the largest spacing in use. Choose a path with $L\le2J$ edges containing the starts $0,\ldots,J-1$ and all required translated intervals with padding. Type zero is at zero. Here $J$ may be arbitrarily large.

Use the even starts and group them by residue modulo $b$. Each class has $a=J/b$ starts. Use the raw potential on these grouped translates, then average over the $b/2$ classes. At a common spacing the inequalities in §3 pass to this average, since the occupied union fits a disjoint window, padded to at least two sites. We must compare this value with the value at spacing $2b$ whenever that spacing is needed.

For a single class make a paired interval containing the configuration and its translate by $b$, of length $m\le2b$. Translate the pair at spacing $2b$ using $a/2$ starts. On the paired window $D=C_1(2L/a)\delta$. In one column write $X_i,E_i$ for the two head and evidence groups. The increase from the coarse grouping to the mean of its two children is half of
$$
 P(X_1\mid E_1)+P(X_2\mid E_2)-P(X_1X_2\mid E_1E_2)
 = I_P(X_1E_1;X_2E_2)-I_P(E_1;E_2).
$$
Indeed $P$ uses divisor $a/2$, and its modular correction cancels in this identity. The increase is nonnegative. It is at most $4mD$ by adding the frames in each of the two disjoint copies, using (4) and charging at most $3mD$ per evidence given those frames. This upper estimate is essential when a refined **destination** has to be converted back. Summing over columns and averaging costs at most $100 C_1 b^2\delta$.

For a legal instruction the radii change by at most one. The two spacings are equal or differ by a factor of two. Use the larger spacing for (5), compare each participating configuration with its own spacing, and use $L/a\le 2b$ at spacing $b$. The length at common spacing is at most $2r+3$, with $r$ now the larger radius. Clamp each averaged value to $[0,F_*]$ using the bounds in §3. With at most three slots, $b<16(r+1)$, all errors are covered by $K=10^{10}C_1$ in the statement. This includes the empty comparisons and the entry rule.

The inequalities pass to finite conic combinations by adding the potentials with the same coefficients. For a limit vector take approximants on increasing finite horizons exhausting the countable system of configurations and instructions. The bounds by $F_*$ permit a diagonal subsequence. Each fixed inequality survives, proving the simulation theorem. For the finite witnesses use Chen's Lemma 2, duplicating every variable throughout its fiber. All the added defects then vanish. This completes the transfer.
