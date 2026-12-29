# Log-convex interpolation with entanglement, an infinite cube and a magic-square obstruction

All graphs are finite. Write $\vartheta_\alpha$ for the Petz–Rényi points of [Mghirbi and Douglas](https://arxiv.org/abs/2610.20775) and $O_p$ for the Hermitian points of [Li](https://arxiv.org/abs/2612.15316). Thus $\vartheta_0=\vartheta$ is the Lovász number and $\vartheta_2=\Sigma$ is the unrounded simulation cost. Use natural logarithms.

**Theorem.**

**1.** The closed convex hull of the logarithmic probabilistic refinements of

$$
 \{\vartheta_\alpha:0\le\alpha\le2\}\ \cup
 \{O_p:1\le p<\infty\}
$$

consists entirely of refinements of entanglement-assisted spectral points. Each refinement obeys a data-processing inequality for the probability transition matrix of **every** entanglement-assisted cohomomorphism.

**2.** No $\vartheta_\alpha$ with $0<\alpha<2$ lies on the probabilistic interpolation segment between $\vartheta$ and $\Sigma$.

**3.** The entanglement-assisted spectrum contains a copy of the Hilbert cube of pairwise incomparable points, distinguishable already on vertex-transitive graphs. For each finite list of at least two distinct points in this cube there is a connected graph on which their equal-weight interpolant strictly improves **all** the listed upper bounds.

This proves convexity for the displayed families in the sense of part 1 and resolves the interior-order question in Mghirbi and Douglas, §8 (“Convexity”). Convexity of the entire assisted spectrum and exact low-order pentagon values remain open. The topology throughout is pointwise convergence.

## 1. The one-letter formulas

A spectral point is normalized to one on a single vertex, additive for disjoint unions, multiplicative for strong products and monotone for cohomomorphisms. We use the entanglement-assisted preorder when specified. Write $F_f(G,P)$ for [Vrana's logarithmic probabilistic refinement](https://arxiv.org/abs/1903.01857) of an ordinary spectral point $f$. This is the limiting normalized log value on the induced graphs of type classes in strong powers, along any types converging to the input law $P$. It is continuous and concave in $P$, and $\log f(G)=\max_P F_f(G,P)$ for $G$ nonempty. On vertex-transitive graphs the uniform law maximizes it. Vrana's Theorems 1.1 and 1.2 imply that convex combinations are again logarithmic refinements, with the indicated maximum rule. Set $f(\varnothing)=0$.

For the two families we claim

$$
 F_f(G,P)=\inf\sum_x P(x)\log(1/t_x). \tag{1}
$$

Here are the witnesses supplying the weights $t_x$. Matrices have unrestricted finite dimension. Write $x\perp x'$ for distinct nonadjacent vertices.

* For $\vartheta_\alpha$, take a faithful state $\sigma$ and projections $Q_x$ orthogonal on $x\perp x'$. Put $s=1-\alpha$ and

$$
 t_x=\operatorname{Tr} K_s(\sigma,Q_x),\quad
 K_s(\sigma,Q)=(Q\sigma^sQ|_{\operatorname{ran}Q})^{1/s},
 \qquad K_0(\sigma,Q)=\exp(Q\log(\sigma)Q|_{\operatorname{ran}Q}).
$$

Equivalently $\log(1/t_x)$ is the least Petz divergence $D_\alpha(\rho_x\Vert\sigma)$ for a state on that range by Mghirbi–Douglas, Proposition 3.1.
* For $O_p$, take $S=S^*$ with $\operatorname{Tr}|S|^p=1$, and projections satisfying $Q_x S Q_{x'}=0$ on $x\perp x'$. Put $t_x=\operatorname{Tr}|Q_x S Q_x|^p$.

In both cases require positive weights for positive input masses. Zero projections elsewhere are allowed and zero masses contribute zero cost. By the cited projection formulas, $\log f(G)$ is the infimum of the largest cost. Tensor products multiply weights. Direct sums with proportions $a_i$ mix them linearly, scaling each center by $a_i$ in the first case and each $S_i$ by $a_i^{1/p}$ in the second. Thus one can make all weights positive at arbitrarily small cost by mixing in a uniform diagonal witness.

Denote the right side of (1) by $L(G,P)$. It adds under products with independent inputs. Tensoring gives one direction. For the other, given a product witness, let $R_x$ project onto the span of the ranges of all $Q_{xy}$ in row $x$. These $R_x$ satisfy the first graph's constraints. Write $u_x$ for their weights. In each relevant row the child witness with projections $Q_{xy}$ on that span has weights $t_{xy}/u_x$. Indeed in the first case use center $K_s(\sigma,R_x)/u_x$ and compress again, exactly the nesting identity of Mghirbi–Douglas, Lemma 3.6. In the second case use $R_x S R_x/u_x^{1/p}$. Averaging the sum of the parent and child log costs proves the claim.

On a type class, the tensor power of any fixed positive witness has constant log cost per coordinate given by its type average. This proves $F_f\le L$. Conversely choose a near-optimal maximum-cost witness on each type class of length $n$. Extend by zero projections outside the class and mix by the probabilities of the types of $P^{\otimes n}$. For the random type $T$ this gives

$$
 n L(G,P)\le H(T)+
 \mathbb E\log f(G^{\boxtimes n}[\text{type }T])+o(1).
$$

The entropy of the type is at most $|V(G)|\log(n+1)$. The normalized log value is bounded by $\log |V(G)|$ and converges in probability to $F_f(G,P)$ by concentration of the type and the type limit. This proves (1).

## 2. Pulling back weights through a shared state

An assisted cohomomorphism $G\le_* H$ consists of positive semidefinite $A_{xy}$ with $\sum_y A_{xy}=\omega$ a fixed density matrix and

$$
 A_{xy}A_{x'y'}=0\quad\text{if }x\perp x'\text{ and }y\not\perp y'.
$$

Here $y\not\perp y'$ includes equality. Restrict to the support of $\omega$. Put $W_{xy}=\operatorname{Tr}A_{xy}$. We show that any positive weights $t_y$ of a witness on $H$ give a witness on $G$ with weights at least $w_x=\sum_y W_{xy}t_y$.

For the Rényi case take minimizing states $\rho_y$ as above and use center $\omega\otimes\sigma$ and output states

$$
 \rho'_x=\sum_y \frac{t_y}{w_x} A_{xy}\otimes\rho_y .
$$

These are normalized and supported on orthogonal subspaces on forbidden pairs. To estimate the divergence, keep the classical index $y$ in both arguments, with center blocks $A_{xy}\otimes\sigma$. The divergence before forgetting the index is exactly $-\log w_x$. Indeed for $\alpha\ne1$ the moment is

$$
 \sum_y W_{xy}(t_y/w_x)^\alpha t_y^{1-\alpha}=w_x^{1-\alpha}.
$$

At order one take the limit with the chosen states fixed, using their order-one divergences in the derivative. At order zero use the support projection. Petz data processing for $0\le\alpha\le2$ on forgetting the index proves the assertion by taking support projections for the new states.

For Li's witnesses the following weighted version of his strip argument extends the simultaneous code inequalities of *Prescribing finite zero-error gains with and without entanglement*. Put $E_{xy}=\omega^{-1/2}A_{xy}\omega^{-1/2}$, $L_{xy}=\omega^{-1/(2p)}A_{xy}\omega^{-1/(2p)}$ and $T=S\otimes\omega^{1/p}$. Let $R_x$ project onto the span of the ranges of $Q_y\otimes L_{xy}$. Then $R_xTR_{x'}=0$ on forbidden pairs, since either $Q_y S Q_{y'}=0$ or $L_{xy}\omega^{1/p}L_{x'y'}=0$.

Let $D_y=Q_y S Q_y$, $J_y=\operatorname{sign}D_y$, and $1/q=1-1/p$. On the strip $0\le\Re z\le1$ form

$$
 Y_x(z)=\sum_y J_y|D_y|^{pz}\otimes\omega^{z/2} E_{xy}\omega^{z/2},
$$

using zero powers on the kernel in the sense of setting the entire analytic family to zero there. On the imaginary boundary the operator norm is at most one. Up to outside unitaries the sum is a compression of a direct sum of contractions by the isometry stacking $I\otimes E_{xy}^{1/2}$. On the other boundary its trace norm is at most $\sum_y t_y W_{xy}=w_x$ by the triangle inequality. Schatten interpolation gives $\|Y_x(1/q)\|_q\le w_x^{1/q}$, including $p=1$ directly at the boundary. This operator is supported in $R_x$, and

$$
 \operatorname{Tr} T Y_x(1/q)=\sum_y t_y W_{xy}=w_x.
$$

Hölder therefore gives $\|R_x T R_x\|_p^p\ge w_x$, as required.

By (1) and Jensen's inequality, every refinement in the theorem satisfies

$$
 F(G,P)\le F(H,PW). \tag{2}
$$

This persists under convex combinations and pointwise limits. For clarity, at each fixed graph all refinements have a common continuity modulus. Splitting a law as a mixture gives the weighted average as a lower bound and adds at most the mixing entropy to it as an upper bound, by Vrana's refinement properties (or by direct sums in (1)). Splitting two laws at their common part gives modulus $h(d)+d\log |V(G)|$ at total variation $d$, with $h$ binary entropy. Thus limits are continuous and still obey Vrana's defining properties. Maximizing (2) proves assisted monotonicity, proving part 1.

## 3. A second-order test on the magic square

Use the 24-vertex magic-square graph of Mghirbi–Douglas, §6.2. A context is a row or column of a three-by-three square. Its vertices are the four sign assignments of prescribed product, positive except for the final column where it is negative. Two distinct vertices are nonadjacent if in the same context or if they disagree on a shared cell.

Fix a cell $a$. Give each context containing $a$ mass $r/2$ and each other context mass $(1-r)/4$, for fixed $0<r<1$. Within a context containing $a$, give outcome $v$ probability $(1+\epsilon v(a))/4$. In other contexts take the uniform distribution. Call this law $P$ and abbreviate the refinement on it by $F_\alpha$.

For every fixed $0\le\alpha\le2$ we have

$$
 F_\alpha\le \log4-
 \frac{r^2}{2(r+(1-r)\alpha)}\,\epsilon^2+o(\epsilon^2).
 \tag{3}
$$

At both endpoints equality holds to this order.

For the upper bound use the usual two-qubit square, where neighboring symbols in one entry mean tensor product and $X,Y,Z$ are Pauli matrices,

$$
 \begin{pmatrix}
 ZI&IZ&ZZ\\
 IX&XI&XX\\
 ZX&XZ&YY
 \end{pmatrix}.
$$

The context eigenprojections have rank one and the required orthogonalities. Let $A$ be the observable of $a$ and use $\sigma=(I+tA)/4$. In the two containing contexts the weights are $(1+t v(a))/4$. In the other four they are

$$
 \frac14\left(\frac{(1+t)^s+(1-t)^s}{2}\right)^{1/s}
 =\frac14(1-\alpha t^2/2+o(t^2)),
$$

with the geometric mean at $s=0$. Indeed every such context contains a cell anticommuting with $A$. By (1) the cost is

$$
 \log4-r\epsilon t+(r+(1-r)\alpha)t^2/2+o(\epsilon^2)
$$

for $t=O(\epsilon)$. Minimize this quadratic. At $\alpha=0$, weights in each context sum to at most one, giving the matching conditional entropy lower bound.

We prove the more delicate lower bound at $\alpha=2$. All estimates below are uniform in dimension with $r$ fixed. Take any witness of cost at most $\log4$ (a flat one exists). Write $P_v$ for the projections, $\phi(B)=\operatorname{Tr}\sigma B$ and

$$
 h_v=\operatorname{Tr}(P_v\sigma^{-1}P_v|_{\operatorname{ran}P_v})^{-1},
 \qquad \delta_c=1-\sum_{v\in c}h_v .
$$

The inverse in this formula, extended by zero, is the greatest $0\le T\le\sigma$ supported on $P_v$. Indeed conjugate by $\sigma^{-1/2}$, take the projection onto $\sigma^{-1/2}\operatorname{ran}P_v$, and conjugate back by $\sigma^{1/2}$. In particular $h_v\le\phi(P_v)$. The analogous inverse for the sum of any set of orthogonal projections has trace at least the sum of their individual weights. Its diagonal compression to each summand dominates that summand's shorted operator by maximality.

The cost in each context equals the conditional entropy, plus the relative entropy to the normalized weights, plus $-\log(1-\delta_c)$. As the weighted conditional entropy is $\log4-r\epsilon^2/2+o(\epsilon^2)$, each $\delta_c=O(\epsilon^2)$ and each $h_v=1/4+O(|\epsilon|)$ by Pinsker. Also $\phi(P_v)-h_v=O(\epsilon^2)$.

### Propagation of defects

Let $D_c=I-\sum_{v\in c}P_v$. For any fixed-length words $U,V$ in these projections,

$$
 |\phi(U D_c V)|=O(\epsilon^2). \tag{4}
$$

Here is a proof retaining the quadratic error. Put $B=\sigma^{1/2}$. For any one $P=P_v$ let $T$ be its shorted operator and $E=B^{-1}TB^{-1}$, a projection. Then $PBE=BE$ and

$$
 \|P B-B E\|_2^2=\phi(P)-h_v=O(\epsilon^2)
$$

in Hilbert–Schmidt norm. Hence $VB$ equals $B$ times a product of contractions up to $O(|\epsilon|)$ in that norm. Since $\|D_c B\|_2=O(|\epsilon|)$, we have $\|D_c V B\|_2=O(|\epsilon|)$ and likewise for $U^*$. Cauchy–Schwarz proves (4).

For a shared cell, its positive-sign projections $P,Q$ in contexts $c,d$ satisfy

$$
 P-Q=P D_d-D_c Q
$$

by the exact opposite-sign zeros. The same holds for negative signs. Thus inside the expectation of any fixed polynomial we may interchange the two versions of a cell observable (positive projection minus negative projection) at error $O(\epsilon^2)$. Context multiplication, commutation and squaring identities also hold there up to $O(\epsilon^2)$, since within each context the only defect is $D_c$. All these statements apply to boundedly many algebraic rewrites inside the expectation, without assuming cyclicity of $\phi$.

In particular cells in different rows and columns anticommute in this sense. To see this permute the rows and columns so the two cells occupy the off-diagonal positions $b,d$ in a top-left square $\left(\begin{smallmatrix}a'&b\\d&e\end{smallmatrix}\right)$. Eliminating the remaining entries by the row and column products gives

$$
 (a'd)(be)=-(a'b)(de)
$$

because the product of all prescribed signs is negative. Multiplying by $a'$ on the left and $e$ on the right gives the claim, again within any fixed word.

Let $A$ now denote a cell observable at $a$ of the arbitrary witness, and $t=\phi(A)=O(|\epsilon|)$. In a context $c$ missing $a$, choose an anticommuting cell and write its sign projections as $P_+,P_-$. Then

$$
 \phi(P_\pm A P_\pm)=O(\epsilon^2)
$$

by moving that cell observable through $A$, or expanding $P_\pm=(I-D_c\pm(P_+-P_-))/2$. For each sign take its shorted operator $T_\pm$ and put $d_\pm=\phi(P_\pm)-\operatorname{Tr}T_\pm$. We have $d_++d_-\le\delta_c$ by the trace comparison above. Cauchy–Schwarz with positive density $\sigma-T_+$ gives

$$
 |\phi(P_+ A P_-)|\le\sqrt{d_+\,\phi(P_-)}
$$

since $T_+$ contributes zero and $\|A\|\le1$. Bound the reversed term with $\sigma-T_-$. Their absolute values sum to at most $\sqrt{\delta_c}$. Expanding $I=P_++P_-+D_c$ and using (4) therefore gives

$$
 |t|\le\sqrt{\delta_c}+O(\epsilon^2),\qquad
 \delta_c\ge t^2-O(|\epsilon|^3). \tag{5}
$$

In either containing context the normalized weights have sign bias $t+O(\epsilon^2)$ by (4), shared-cell replacement and the trace deficits. Their cross entropy against the specified conditional probabilities is at least

$$
 \log4-\epsilon t+t^2/2+o(\epsilon^2)
$$

by grouping according to sign (within each sign the target is uniform). Unnormalized weights can only increase this cost. In each other context (5) gives cost at least $\log4+t^2-o(\epsilon^2)$. The total is at least

$$
 \log4-r\epsilon t+(2-r)t^2/2-o(\epsilon^2).
$$

Minimizing proves matching equality in (3) at order two.

### Excluding every interior order

If the weight on $\Sigma$ in an interpolation giving $\vartheta_\alpha$ were $\lambda$, uniqueness of the refinement and (3) would imply

$$
 \lambda\le \frac{\alpha(2-r)}{2(r+(1-r)\alpha)}
$$

by subtracting the order-zero cost and dividing by the order-two gap, then letting $\epsilon$ tend to zero. Sending $r$ up to one gives $\lambda\le\alpha/2$. On the vertex-transitive pentagon the interpolation is log-affine. Mghirbi–Douglas, Theorems 5.2 and 5.5, give $\vartheta_0(C_5)=\sqrt5$, $\Sigma(C_5)=5/2$ and

$$
 \lambda=\frac{\log(\vartheta_\alpha(C_5)/\sqrt5)}
 {\log((5/2)/\sqrt5)}
 \ge
 \begin{cases}
 \alpha/(1-\alpha)&0<\alpha<1/2,\\
 1&1/2\le\alpha<2 .
 \end{cases}
$$

Both bounds contradict $\lambda\le\alpha/2$. This proves part 2.

## 4. Two sources of infinite dimension

In fact **either family separately** gives the cube in part 3. Let $v_f$ denote $\log f$ restricted to nonempty vertex-transitive graphs.

### The Rényi points

For any fixed $0<\alpha\le1/2$ we prove

$$
 \limsup_{\epsilon\to0}\frac{\log4-F_\alpha}{\epsilon^2}
 \le C_\alpha r^2 \qquad (0<r\le1/2)
 \tag{6}
$$

on the biased square above. Again take a witness of cost at most $\log4$. Define $\delta_c$ using the order-$\alpha$ weights. Put $\beta=\alpha/(1-\alpha)$ and $B=\sqrt{\sigma}$. For an outcome projection $P_v=Q$ write $a=\phi(Q)$, $b=\operatorname{Tr}[(QBQ)^2]$. Then

$$
 t_v\le a^{1-\beta} b^\beta\le (1-\beta)a+\beta b .
$$

Indeed in an eigenbasis of the compression of $\sigma^{1-\alpha}$, log-convexity of each diagonal moment between powers $1/2$ and $1$, followed by raising to $1/(1-\alpha)$ and summing by Hölder, gives the first inequality. The sum of squared diagonal entries of the compression of $B$ is at most $b$.

Thus the same entropy argument gives deficits $O(\epsilon^2)$, the weights differ from $\phi(Q)$ by $O(\epsilon^2)$ and

$$
 \|[Q,B]\|_2^2=2(a-b)\le 2\delta_c/\beta.
$$

This commutator estimate gives (4) directly by moving $B$ through a word. Hence the same anticommutation argument bounds the diagonal terms by $O(\epsilon^2)$. For the off-diagonal terms use

$$
 |\phi(P_+ A P_-)|\le\|P_-\sigma P_+\|_1
 \le \|[P_-,\sigma]\|_1\le 2\|[P_-,B]\|_2
 \le 4\sqrt{2\delta_c/\beta},
$$

since $P_-$ is the sum of two outcome projections. Therefore $\delta_c\ge\beta t^2/128-O(|\epsilon|^3)$ in each context missing $a$. The argument following (5) gives cost at least

$$
 \log4-r\epsilon t+\left(r/2+(1-r)\beta/128\right)t^2-o(\epsilon^2).
$$

The little-oh may depend on $r$. Minimizing for fixed $r$ gives (6) with $C_\alpha=64/\beta$.

If the vectors $v_{\vartheta_\alpha}$ for $0<\alpha\le1/2$ spanned a finite-dimensional space, that space would be closed for pointwise convergence. It would contain $v_\vartheta$ by right continuity at zero, which also follows by fixing near-optimal witnesses. Any such finite linear identity holds for the refinements as well, since induced graphs of type classes are vertex-transitive under coordinate permutations. The coefficients expressing order zero would sum to one by evaluation on an edgeless graph of order two. But (6) bounds the corresponding absolute linear combination of $\log4-F_\alpha$ after division by $\epsilon^2$ and passage to the limit by $O(r^2)$, whereas order zero gives $r/2$. Sending $r$ to zero is a contradiction.

### The Hermitian points

Here the same finite-span argument works with an entirely different obstruction. By *Two continuous paths of graph bounds meet at the minimum Holevo capacity*, $O_p\to\vartheta_1$ pointwise as $p\to\infty$. By the binary cube lemma in *Prescribing finite zero-error gains with and without entanglement*, for all large $n$ there are vertex-transitive graphs on $N=2^n$ vertices with $\vartheta\ge N^{1/3}$ and Hermitian fitting matrices $M$ of polynomial rank in $n$, bounded entries, diagonal one and zeros on distinct nonadjacent pairs. Here fix the lemma's exponent loss at $1/6$. In its translation-invariant construction $(|M|)_{xx}=\operatorname{Tr}|M|/N$ is polynomially bounded by Cauchy–Schwarz. Use $S=\operatorname{sign}(M)/(\operatorname{rank}M)^{1/p}$ with projections onto $|M|^{1/2}e_x$. This gives

$$
 O_p\le(\operatorname{rank}M)\big(\operatorname{Tr}|M|/N\big)^p .
$$

Thus for every fixed finite $p$ we have $\log O_p\le C_p\log n$, whereas $\log\vartheta_1\ge (\log N)/3$. No finite linear combination of the former vectors can equal the limit. Even without the exact limit theorem, the lower limit in Li, Proposition 18, suffices. Pass along integer exponents to a pointwise convergent subsequence by diagonal compactness, using $1\le O_p(G)\le |V(G)|$ on each nonempty graph. Every such limit dominates $\vartheta$, which gives the same contradiction. This proves infinite dimension here as well.

### An incomparable cube

Work in either closed convex hull of refinements. Enumerate the nonempty vertex-transitive graphs $H_j$, $j\ge1$, and use the strictly positive linear functional on their log values

$$
 \ell(v)=\sum_{j\ge1}\frac{2^{-j}v(H_j)}{1+\log|V(H_j)|}.
$$

It is continuous on the bounded coordinate box $0\le v(H_j)\le\log|V(H_j)|$. The convex image in these coordinates has infinite affine dimension by the preceding arguments. Hence there are pairs of refinements $A_k,B_k$ whose coordinate differences $d_k=v_{A_k}-v_{B_k}$ have $\ell(d_k)=0$, vanish on all previously selected coordinates and are nonzero on a fresh selected coordinate $H_{j_k}$. Here $v_A$ denotes evaluation of a refinement at uniform laws. Indeed finitely many linear constraints leave a nonzero vector in the span of differences. Splitting its affine relation into positive and negative parts and normalizing realizes a scalar multiple as a difference of convex combinations.

Map $(u_k)\in[0,1]^{\mathbb N}$ to the point with refinement

$$
 \sum_{k\ge1}2^{-k}\big(u_k A_k+(1-u_k)B_k\big).
$$

This belongs to the closed hull since truncations may assign the leftover weight to any fixed member. Convergence is uniform in input laws for each graph by the log order bound. Taking maxima therefore gives a continuous map into the spectrum. The first differing coordinate of two sequences distinguishes their images at the associated selected graph. Compactness gives a topological embedding. All images have equal $\ell$, so two distinct ones must differ in both directions.

Finally take distinct points $f_1,\ldots,f_m$ of the cube, $m\ge2$, with equal-weight interpolant $g$. For each $i$, $\ell(v_{f_i}-v_g)=0$. For each $i$ with nonzero difference, the strictly positive series weights in $\ell$ give

$$
 \sum_j \frac{2^{-j}}{1+\log|V(H_j)|}
 \left(\frac{f_i(H_j)}{g(H_j)}-1\right)>0
$$

by $e^x-1\ge x$ with strictness somewhere, allowing positive infinity. A common finite truncation works for all these indices. Approximating the coefficients divided by $g(H_j)$ by rationals and clearing denominators gives a disjoint union on which all those $f_i$ strictly exceed $g$.

There is one qualification to handle. A listed point may itself equal the barycenter. To ensure strict improvement for every finite list, restrict the cube just constructed to the closed subset with parameters

$$
 u_{2k-1}=z_k,\qquad u_{2k}=z_k^2,\qquad 0\le z_k\le1 .
$$

This is still a Hilbert cube. On this subset no member of a nonconstant finite list can equal the mean in the vertex-transitive log coordinates, by injectivity on the original cube and strict convexity of the square in any varying coordinate. Thus the disjoint union works for every index in the stated cube. Adding a universal vertex makes the graph connected and changes no spectral value, since that vertex can be sent to any old vertex by an ordinary cohomomorphism and inclusion gives the reverse comparison. This proves part 3. $\square$
