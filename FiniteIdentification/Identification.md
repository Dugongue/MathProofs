# A finite test for global identification in hierarchical causal models

Even with binary subunits, a hierarchical model can draw a continuously distributed treatment probability. Bounding the number of subunit categories does not bound the number of distinct population types.

We give a **terminating global identification test without any bound on the support of the observable law**. It works for finite alphabets when all subunits are observed and the usual within-unit positivity holds. Unit variables may be hidden. More generally the observed subunits need only contain their own subunit parents. The test handles arbitrary exact algebraic policy tables, unit interventions, finite lists of regimes, and specified positivity requirements. It gives a counterexample on a negative decision and a code for a Borel functional on a positive decision. We also give a finite test for uniform stability in total variation.

This addresses a finite-alphabet case of [ProofAtlas 485](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The distinction between **global** identification and uniqueness at one fixed observational law is essential.

## 1. Model and scope

Use [Weinstein and Blei, §§5, 6, 8](https://www.jmlr.org/papers/volume27/25-0899/25-0899.pdf) and the limiting experiment of [Zhenyu Sun, §§2–4 and §6](https://aixiv.online/html/2612.10717v1). Sun gives a general infinitary separation method and a finite test with an a priori observational support bound. We remove that bound under the observability hypothesis below. The new step compresses a **pair** of models while changing their common observable law.

Fix a finite acyclic graph with unit vertices $U$ and subunit vertices $S$. Write $a_v$ for the vector of unit parent values of $v$, and $J_v$ for its subunit parent set. Use finite nonempty state spaces $E_v$ and put $E_H=\prod_{v\in H}E_v$. Retain unit values and a running joint law $Q$ on the subunits visited so far, initially mass one on the empty tuple. In a topological order use fresh independent randomness at each natural vertex.

* At $v\in S$, draw a table $b_v$ from an arbitrary law $\nu_{v,a_v}$ on the product of simplices of stochastic tables $b_v(y\mid s_{J_v})$. Extend $Q$ by multiplying by this table.
* At $w\in U$, draw a value with law $K_w(\cdot\mid a_w,Q_{J_w})$ for a Borel kernel $K_w$. Keep $Q$ unchanged.

In any of a finite list of regimes replace designated tables or unit values by specified constants. All other mechanisms are common to all regimes. Thus a unit mechanism **must** agree whenever its unit parents and its parent marginal agree, even on different histories and in different regimes.

The observed law is
$$
 O=\mathcal L(X_{U_o},Q_{S_o})
$$
in the natural regime. We allow prescribed positivity of parent configurations under $Q_{J_v}$, and of finitely many assignments at each node under the natural mechanism, almost surely at the inputs reached in observation. A positive assignment at a subunit node requires positive mass on the entire prescribed table. Let $\ell_v$ count these assignments.

Assume
$$
 v\in S_o\quad\Longrightarrow\quad
 J_v\subset S_o,\qquad Q_{J_v}(s)>0\quad(s\in E_{J_v})\quad\text{almost surely in observation}.
 \tag{1}
$$
Then $b_v$ for each $v\in S_o$ can be read from the observation by taking conditional probabilities in $Q_{S_o}$. Indeed later extensions preserve earlier marginals. Conversely the list of these tables determines $Q_{S_o}$ by multiplication, since every observed subunit has only observed subunit parents. No independence of these random tables under the observational law is asserted.

Take as query a law of a specified Borel function of $(X_U,Q)$ in a prescribed regime, or a fixed linear combination of bounded expectations across regimes. For the finite decision use functions with semialgebraic graphs and real algebraic data, including node events, full laws, real-valued outcomes and policy contrasts. Global identification means equality of answers in every pair of admissible models having equal $O$.

## 2. Statement

Write
$$
 d_v=|E_{\operatorname{pa}_U(v)}|,\qquad
 N=|E_{U_o}|\prod_{v\in S_o}(2d_v-1+\ell_v).
 \tag{2}
$$

**Theorem 1.** If global identification fails, two rival models exist with a common observed law supported on at most $N$ points. At each observed subunit $v$ both models together need only $2d_v-1+\ell_v$ distinct natural tables. This holds both in the limiting experiment and with the finite-sample mechanism convergence requirement of Weinstein and Blei. In particular there is a finite decision for global identification under (1) and the stated algebraic input convention.

The support bound is a conclusion about *some* disagreement. It does not replace an arbitrary supplied observation by a finite law while preserving its entire identified set.

### Simultaneous quadrature with one objective

One source of the argument is [the GLn split-mean proof, theorem `quad`](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/ArtinConjecture/GaloisFields/LFunctions/SplitMean/FiniteQuadrature.lean). For functions invariant under right multiplication by a common identity neighborhood on a compact group, evaluation of *all* the functions at a point gives a locally constant vector. Compactness makes its range finite. Giving one representative of each fibre the mass of the fibre integrates the entire class. Here the range can be infinite. We use the linear visibility criterion of *Foundations of the geometry of partially observed laws* on this range. A functional which vanishes on the observation kernel factors through the observation map. Indeed the induced value on the image is independent of the preimage, so it defines a linear functional there. A functional not vanishing on the kernel can be increased in one of the two directions of a kernel perturbation.

**Lemma 2.** Let $\lambda$ be a finite positive measure. Let $f$ be a bounded Borel vector with nonnegative entries adding to a fixed positive constant. Let $r$ be the dimension of the span of its values on a specified conull set, and $g$ a bounded Borel real function. A positive quadrature on at most $r$ points of that set integrates $f$ exactly and gives $g$ at least its original integral. It may in addition leave prescribed atoms unchanged at a cost of one point per atom.

**Proof.** Remove and reserve the atoms. If mass remains, normalize it. The mean of $(f,g)$ is in the convex hull of its range on the remaining conull set. It belongs to the closed convex hull by separation. If it is on the relative boundary, a supporting affine inequality is tight almost surely since its slack has mean zero. Restrict to the hyperplane and repeat in smaller dimension. A relative interior point of the closure lies in the convex hull, as seen by approximating a small surrounding simplex.

Take a finite convex representation. If there are more than $r$ points, the matrix with columns the $f$ values has nonzero kernel. Every kernel vector has sum zero by the constant-sum condition. By the criterion above, either every such perturbation fixes the objective or one can increase it. Choose a nonzero direction of nondecrease. Move until a positive weight vanishes, maintaining nonnegativity of all weights. Iterate and undo the normalization. $\square$

## 3. Compress one observed table

Take two models $i=1,2$ with the same observation. Choose a signed discrepancy $\Delta>0$ by subtracting their answers in the appropriate order. For law queries first choose a single measurable event witnessing a difference and subtract its two probabilities.

Fix $v\in S_o$, abbreviate $d=d_v$, and suppress the vertex on the table laws $\nu_{ia}$. With
$$
 \lambda=\frac1{2d}\sum_{i,a}\nu_{ia},
 \qquad f_{ia}=\frac{d\nu_{ia}}{d\lambda}
$$
use nonnegative versions summing to $2d$. Write $p_{ia}$ for the observational probability of unit parent tuple $a$. It is determined before drawing the table. Since the two observational laws agree and the table is readable,
$$
 \sum_a p_{1a} f_{1a}(b)=\sum_a p_{2a} f_{2a}(b)
 \quad\lambda\text{-almost everywhere}.
 \tag{3}
$$
This nontrivial homogeneous relation cuts the span dimension to at most $2d-1$.

For a fixed table $b$, force it at $v$ but otherwise keep the observational regime. Write $H_{ia}(b,\cdot)$ for the resulting **subprobability** law of the observation restricted to the event that the unit parent tuple at $v$ is $a$. Thus its mass is $p_{ia}$, with no division by a vanishing probability. Put
$$
 D_i(b,\cdot)=\sum_a f_{ia}(b) H_{ia}(b,\cdot).
$$
These are Borel kernels of finite measures. In the natural regime the joint law of table and observation is precisely $\lambda(db)D_i(b,do)$. Its two versions coincide, because the table is the same deterministic readout of the observation in both models. Hence
$$
 D_1(b,\cdot)=D_2(b,\cdot)
 \quad\text{on a single conull set of }b .
 \tag{4}
$$
To see simultaneous equality use a countable generating algebra of the observation space.

Shrink that set so that (3) holds and all the natural almost sure requirements hold on sections of positive weight. More explicitly, whenever $f_{ia}(b)>0$, every null failure event in observation has zero mass in the forced experiment restricted to $a$, for the finite list of requirements imposed here. This follows by integrating nonnegative failure probabilities. Assignment positivity at $v$ itself will be maintained by preserving its prescribed atoms.

With $v$ natural in an intervention regime, the same forcing and restriction give its target expectation by integrating
$$
 \sum_a f_{ia}(b)\,
 \mathbb E_{i,\text{regime with }b\text{ forced}}
 [\mathbf1_{\{a_v=a\}}\cdot\text{target test}]
$$
against $\lambda$. Regimes already replacing $v$ contribute constants. Thus $\Delta=c+\int g\,d\lambda$ with bounded real $g$. All other mechanisms stay fixed.

Use Lemma 2 on the specified conull set, reserving the positive $\lambda$-atoms from the list of $\ell_v$ assignments. Denote the resulting measure by $\lambda'$. Replace just the table laws at $v$ by
$$
 \nu'_{ia}(db)=f_{ia}(b)\lambda'(db).
 \tag{5}
$$
They are probabilities by exact quadrature. Their required assignment masses are unchanged, since reserved atoms keep their weights and prescribed points of zero $\lambda$-mass can be excluded. The other positivity requirements survive by the section condition. The two new observational laws coincide by (4), and the discrepancy is still positive. All responses at later unit nodes still use the same parent marginals as inputs under the unchanged rule.

Apply this step successively to each observed subunit. Later steps never enlarge an earlier table menu. By (1) the observation now has support bounded by (2). The proof used no discreteness hypothesis on any original $\nu_{ia}$.

## 4. A finite decision and valid lifts

For clarity we detail the remaining finite reduction. This step uses Sun's finite-support argument, with room to spare in the seed bound.

Represent each mechanism by an independent uniform seed using inverse distribution functions on a Borel copy of its output space in $[0,1]$. Replace the seeds individually in topological order, separately for the two models. At a node the preceding seeds now have finite support. Consequently there are only finitely many possible natural inputs over the regimes. For each distinct such input draw an output independently from its prescribed kernel, using the resulting vector as one seed. A single regime reads only one coordinate, so every regime law is preserved. In particular the input of a unit node is exactly $(a_w,Q_{J_w})$, even when several histories have that input.

For each prescribed positive assignment use an indicator that **all** observationally reached input coordinates in this vector give that assignment. Each such indicator has positive expectation by the finite product rule. For each fixed vector integrate out the other seeds and record

* probabilities of all but one of the at most $N$ observational atoms,
* the model's contribution to the chosen scalar discrepancy,
* the at most $\ell_v$ indicators at this node.

Restrict to a conull set of vectors on which observation stays in the old support and the remaining positivity requirements hold almost surely. This uses Fubini for the later mechanisms, which are still unchanged. Require also that natural outputs of previously restricted table menus lie in those menus. By the convex hull argument of Lemma 2 and Carathéodory, positive weights on at most $N+1+\ell_v$ vectors preserve all recorded expectations. The assignment indicators guarantee original mechanism positivity at every reached input. The earlier input law is unchanged. This proves the needed simultaneous finite bound.

**Finite test.** Quantify two such finite mechanisms over the reals. Use positive seed weights summing to one and enumerate all tuples of seed indices in each regime. Use unit values and simplex coordinates for node outputs. For equal seed indices at a natural node impose equal outputs whenever the inputs are equal, comparing occurrences also between regimes. The running law and every parent marginal are finite products and sums. Impose replacement values, observational positivity using the positive path weights and sums of seed weights, and equality of the total observational masses at all points in the union of the two lists. Require differing query answers. For law queries it suffices to compare the masses at the union of the finite target lists. The separating event in §3 never needs to be supplied.

This is a finite real closed field sentence with algebraic coefficients. Quantifier elimination decides it and the semialgebraic sample point theorem supplies finite witnesses when true. Every consistent assignment extends to Borel functions by arbitrary defaults at unvisited inputs. An empty model class may also be detected separately by the same compression with one model and zero objective, using §3 with two identical copies.

**Lifts.** The finite mechanisms just obtained admit finite-sample unit mechanisms even when the input marginal must be estimated from the parent rows. Fix the unit parent value $a$ and list the distinct visited parent marginals $m_1,\ldots,m_k$ with prescribed response laws $P_1,\ldots,P_k$. Given $n$ parent rows, select the nearest $m_j$ to the empirical marginal in Euclidean distance, breaking ties by index. Return the mixture
$$
 (1-\epsilon_n)P_j+\epsilon_n\,\operatorname{Unif}(E_w),
 \qquad \epsilon_n=(n+1)^{-1}.
$$
At a true listed marginal the probability of choosing incorrectly is $O(n^{-1})$ by the variance of empirical frequencies and the positive minimum separation, or zero for one candidate. The relative entropy from the correct law to this mixture is at most $-\log(1-\epsilon_n)$ on success and at most $\log(|E_w|/\epsilon_n)$ on failure. Hence the expected relative entropy tends to zero, also averaged over the finitely many reached inputs. Empty lists use a constant response. This proves the convergence in [Weinstein and Blei, Definition 5 and Theorem 6](https://www.jmlr.org/papers/volume27/25-0899/25-0899.pdf) in the specified regimes. If convergence is desired at every input, instead interpolate the $P_j$ by a continuous simplex-valued map equal to $P_j$ on disjoint small closed neighborhoods of $m_j$, constant off slightly larger disjoint neighborhoods and linear in the intervening radial distances. Use this map on the empirical marginal with the same uniform smoothing. For any true marginal $m$, on empirical error at most $n^{-1/4}$ the Lipschitz error is $O(n^{-1/4})$, so each coordinate positive at $m$ converges uniformly on that event and its entropy contribution tends to zero. The remaining event has probability $O(n^{-1/2})$ and the same logarithmic bound. Both rules are permutation invariant.

Thus even if the given rivals were required to have convergent finite-sample mechanisms, we may pass to the larger limiting class for compression and then return to convergent witnesses. Identification and nonidentification agree between these classes globally under (1).

## 5. Returning a functional

The finite test answers a question about the whole graph and query. It must still provide a formula for arbitrarily distributed observations on an affirmative decision. We spell out how to attach the separation construction of [Sun, §3](https://aixiv.online/html/2612.10717v1) here.

For a finite table simplex the space of probability measures is standard Borel, so use the $\nu_{v,a}$ themselves as parameters. To code a unit kernel into a finite simplex use an infinite sequence of simple functions from a countable family on its input space. Take their pointwise limit wherever it exists and a fixed default elsewhere. This evaluation is jointly Borel in the sequence and the input. The family may use a countable generating algebra and rational simplex values. It is dense in $L^1$ for every input probability by a monotone class argument.

To represent any given model in the experiments of interest, mix the input laws to each unit node from observation and every regime with strictly positive weights. Approximate its kernel in this mixture with summable $L^1$ errors. The limit agrees almost surely in every regime. Induction in the node order now gives the same regime laws, including the inputs reached only by intervention. Conversely every code defines Borel kernels. Integration against Borel kernels is Borel, first for indicators of rectangles then by monotone classes. Thus the regime laws, the almost sure constraints and the answer are Borel in these parameters.

For each bit of a fixed standard Borel encoding of the answer consider the two sets of observation codes compatible with bit one and bit zero. Each is a projection of a Borel relation. They are disjoint by the finite decision. Here is the resulting formula explicitly as a recursion. Use binary observation codes. Write each side as the projection of a closed set of observation codes and auxiliary sequences of natural numbers. The standard closed-set representation can be obtained along a Borel description by carrying representations of both a set and its complement. A countable union chooses one index, a countable intersection carries all witnesses, and cylinder tests start the induction.

Take the two trees of finite prefixes of these closed representations, pairing nodes at equal depths. Stop a pair with distinct observation prefixes and return the cylinder on the left prefix. Otherwise return the union over left children of the intersection over right children of the recursively returned sets. Empty unions and intersections have their usual values. The recursion is well founded since an infinite branch would have a common observation. By induction each returned set contains all left continuations and no right continuation. At the roots this gives the desired bit using countable Boolean operations on the observation alone. Decode the resulting bits, with an arbitrary default off the code range.

Equivalently one may use trees specified by forbidden cylinders, retaining any prefix for which no listed prohibition has yet been detected. This avoids any need to decide whether a prefix extends to a branch. For algebraic node queries the construction has a finite description using the fixed Borel operations just given. The decision terminates by §4. Evaluation of the returned Borel formula at an arbitrary infinite input is an infinitary operation.

## 6. Exact robustness in total variation

Write $T_i$ for the answer. Use total variation distance for law queries and absolute difference for scalar queries. Define, with value zero for empty classes,
$$
 \omega(t)=\sup\{\operatorname{dist}(T_1,T_2):
 \operatorname{TV}(O_1,O_2)\le t\},\qquad 0\le t\le1.
$$

**Theorem 3.** Under (1) the graph of $\omega$ is semialgebraic for the algebraic queries of §1. One can decide whether $\lim_{t\downarrow0}\omega(t)=0$. If it is zero, $\omega(t)\le C t^\alpha$ for some $C<\infty$ and $\alpha>0$.

**Proof.** Start with any two models. In §3 drop (3) and (4). Since $b$ is a common measurable readout of the observation in each model, passing to the joint law of $(b,o)$ preserves total variation distance. Hence
$$
 \operatorname{TV}(O_1,O_2)=
 \int h(b)\,d\lambda(b),\qquad
 h(b)=\tfrac12|D_1(b,\cdot)-D_2(b,\cdot)|(\text{whole space}),
 \tag{6}
$$
where bars denote variation of a signed measure, including unequal masses. Indeed the variation norm in each section is the supremum of integrals against simple sign functions from a countable generating algebra, by approximation in $L^1(D_1+D_2)$. This makes the norm Borel, and choosing the first function within any fixed tolerance gives the reverse inequality to the triangle inequality after integration. The readout continues to hold on the selected sections by the positivity check.

Include $h$ as one extra exact coordinate with the $2d$ densities in Lemma 2. Its proof only needs a linear combination of coordinates equal to a positive constant, still supplied by the densities. This preserves the distance in (6) exactly. Use the signed target difference as objective, choosing a maximizing event for a law discrepancy by Hahn decomposition. After replacement the target distance is at least as large. Repeating and applying §4 gives finite witnesses with each observation supported on at most
$$
 |E_{U_o}|\prod_{v\in S_o}(2d_v+1+\ell_v)
$$
points, preserving the original observational distance and never reducing the target distance. Conversely the finite witnesses are genuine models. This proves equality of the two suprema without assuming attainment.

In the finite system both distances are semialgebraic by summing over the two finite lists and grouping equal outputs. The least upper bound is definable in the real field, as is the limit condition. The power estimate follows by one-variable semialgebraic growth at zero and boundedness. $\square$

For instance setting a binary unit treatment to one with positive natural probability identifies the response law in the two-node unconfounded graph by conditioning. Two deterministic response rules agreeing at zero can have target distance one while the natural probability of one tends to zero. Thus $\omega(0)=0$ can coexist with $\omega(t)=1$ for every $t>0$.

## Boundary of the result

The argument uses a finite list of possible unit inputs at each observed table and its common observational readout. If hidden subunits are parents of observed subunits, or if part of a table cannot be read because a parent configuration is missing, equality of observations need not imply (4). No finite test is claimed here in those cases, for arbitrary infinite unit alphabets, or for uniqueness at an arbitrary fixed observational law.
