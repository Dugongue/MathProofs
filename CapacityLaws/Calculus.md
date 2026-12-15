# A chain rule for zero-error capacity

Consider a finite tree. An input follows a path from its root to a leaf. A graph at each internal node tells which choices of the next branch are confusable. Two paths are compared at the first choice where they differ. What is the optimal rate for a prescribed distribution on leaves? How does the answer change if a single unknown channel state governs the whole transmission?

The law below uses one common spectral point throughout the tree. It applies with arbitrary finite graphs at the nodes. It also yields a simultaneous optimality result for channels with partially shared input coordinates. In that setting conditional independence maximizes the rate for every state at once when the tag law and the individual slot marginals are given.

## 1. Which spectral points obey substitution?

All graphs are finite, simple and nonempty. Write $XY$ for strong product, $B[G_i]$ for substitution at the vertices $i$ of $B$, and $E_m$ for the independent graph on $m$ vertices. Substitution uses the graph $G_i$ within a tag and the base graph $B$ between distinct tags. A spectral point $f$ is normalized at one vertex, additive on disjoint unions, multiplicative on strong products and monotone under maps preserving distinct nonadjacent pairs.

Write $\mathcal M$ for the pointwise closure of the minimal spectral points, ordered by their values on all graphs. We use two consequences of [Powers, Theorems 3 and 5](Powers.md),

$$
\Theta(X)=\min_{f\in\mathcal M} f(X),\qquad
f(X)=\lim_j\frac{\Theta(XZ_j)}{\Theta(Z_j)}\quad(f\in\mathcal M)
$$

for a sequence depending on $f$ but independent of $X$. In particular equality of capacities in all parallel tests implies equality at every $f\in\mathcal M$. This is the only spectral input needed. For background see [Zuiddam on the spectrum](https://arxiv.org/abs/1807.00169) and [Vrana on probabilistic refinement](https://arxiv.org/abs/1903.01857).

**Theorem 1 (substitution at a common point).** For $f\in\mathcal M$, the function $m\mapsto f(B[E_{m_i}])$ on positive integer vectors has a unique continuous positively homogeneous extension $N_{f,B}$ to nonnegative real vectors. It is increasing in the weak sense, subadditive and satisfies

$$
\max_i x_i\le N_{f,B}(x)\le\sum_i x_i,\qquad
f(B[G_i])=N_{f,B}\big((f(G_i))_i\big).
\tag{1}
$$

The same evaluation holds with any shared comparisons allowed in [Substitution, Section 1](Substitution.md) when the $G_i$ are the slot products there.

**Proof.** Uniform scaling by a positive integer $k$ multiplies the value by $k$, by the common-factor law in [Substitution, Section 5](Substitution.md) with $Y=E_k$. Hence division defines the rational extension. Monotonicity and the bounds follow from induced subgraphs and order. Splitting the copies over each vertex into two groups gives a distinction-preserving map into the disjoint union of the two blowups. This proves subadditivity and gives the Lipschitz bound with constant one for the sum norm, by comparison to the coordinatewise maximum and adding arbitrarily small positive rational slack. Thus the extension exists. Zero entries may equivalently be deleted, by splitting off all copies over those entries and passing to the limit.

For a vector of nonnegative integer counts $c$ with sum $n$, let $P_c$ be the graph on tag words of that type induced in $B^n$. The corresponding part of $B[G_i]^n$ has the same capacity in all parallel tests as $P_c\prod_i G_i^{c_i}$ by [Substitution, Theorem 2](Substitution.md). Thus its exact value at $f$ is $f(P_c)\prod_i f(G_i)^{c_i}$. For $x_i=f(G_i)$ put

$$
A_n(x)=\max_{\sum c_i=n} f(P_c)\prod_i x_i^{c_i}.
$$

The value on the full power is at least the largest part value and at most their sum, since mapping into their disjoint union preserves distinctions. Hence

$$
A_n(x)\le f(B[G_i])^n\le (n+1)^{|V(B)|} A_n(x).
\tag{2}
$$

For integer $x$ apply (2) to independent fibers. By homogeneity and continuity the same bounds hold for $N_{f,B}(x)^n$ at all $x$. Taking roots proves (1). The shared version follows from [Substitution, Theorem 3](Substitution.md). $\square$

For an edgeless base $N_{f,B}$ is the sum. For a complete base it is the maximum, since copy indices map the blowup to the largest independent fiber while preserving distinctions. Equal fibers yield lexicographic multiplicativity at every point of $\mathcal M$. For arbitrary $B$, (1) can be iterated in any finite tree, followed by one minimum at the root. In particular the worst ratio over all parallel tests of two such trees is the maximum of their evaluation ratio over $\mathcal M$. The upper bound follows by choosing a minimizer for the denominator with its test, and the reverse follows by the ratio limits above.

## 2. Fixed distributions

For a probability vector $p$ on a graph $B$ define

$$
H_f(B,p)=\inf_{x>0}
  \left(\log N_{f,B}(x)-\sum_i p_i\log x_i\right).
$$

This is concave and upper semicontinuous in $p$ and lies between zero and the ordinary entropy of $p$, by the two bounds in (1). All logs are natural.

For a finite nonempty family of graphs $B_s$ on the same alphabet, a common code must distinguish every pair in every state $s$, with different distinguishing positions allowed. Write $h_S(p)$ for the largest limiting log rate at distributions tending to $p$. Precisely, take the limsup over lengths of the best log code size per letter within a $\delta$ neighborhood of $p$, then decrease $\delta$ to zero. Restricting to a single type at each length has no effect because the number of types is polynomial.

**Lemma.** For all such families,

$$
h_S(p)=\min_s\inf_{f\in\mathcal M} H_f(B_s,p).
\tag{3}
$$

**Proof.** Let $W_S(x)$ be the exponential growth rate of the maximum sum of word weights on a common code, with letter weights $x_i>0$ multiplied along a word. Type partition and concatenation give

$$
\log W_S(x)=\max_p\big(h_S(p)+p\cdot\log x\big).
$$

Indeed one type carries at least a polynomial fraction of the weight. Take a converging subsequence of these types for the upper bound and use realizing single-type sequences for the lower. The profile is upper semicontinuous by diagonal selection and concave by concatenating in prescribed proportions. Thus it is recovered by taking the infimum of $\log W_S(x)-p\cdot\log x$ over positive $x$, by separation of its closed hypograph. This holds also on the boundary.

For one state [States, Lemma 2](States.md) gives $W_s(m)=\Theta(B_s[E_{m_i}])$ for positive integers. Homogeneity and continuity in log weights give $W_s(x)=\min_{f\in\mathcal M} N_{f,B_s}(x)$. Interchange the two infima to obtain the one-state formula. For several states the same lemma, using the Gargano–Körner–Vaccaro family theorem, gives the identical weighted maximum with $\min_s h_{\{s\}}(p)$ in place of $h_S(p)$. That minimum is again concave and upper semicontinuous, so inversion gives (3). $\square$

**Theorem 2 (chain rule).** For a joint law $P(i,j)=p_i q_i(j)$ on the vertices of $B[G_i]$,

$$
H_f(B[G_i],P)=H_f(B,p)+\sum_i p_i H_f(G_i,q_i).
\tag{4}
$$

Terms at zero mass are omitted. In a finite rooted tree with graph $B_{s,v}$ on the children of node $v$ in state $s$, write $P(v)$ for the probability of reaching it and $P_v$ for the conditional branch law. The common-code log rate at leaf law $P$ is exactly

$$
\boxed{\displaystyle
h_S(P)=\min_s\inf_{f\in\mathcal M}
   \sum_{v\ {\rm internal}} P(v)H_f(B_{s,v},P_v).}
\tag{5}
$$

The unrestricted rate is the maximum over $P$.

**Proof.** Blowing up the leaves commutes with substitution by definition. Apply (1) first to positive integer weights, then use homogeneity and continuity to get

$$
N_{f,B[G_i]}((x_{ij}))=
 N_{f,B}\big((N_{f,G_i}(x_{i,\cdot}))_i\big).
$$

Write each row as $t_i y_i$ where $N_{f,G_i}(y_i)=1$. The outer infimum in the definition of $H_f$ now involves just the arbitrary positive scales $t_i$. Each other infimum uses just one normalized row and gives its conditional term, since normalizing leaves the defining difference unchanged. This proves (4). Iterate and apply (3). The maximum follows at unit weights. $\square$

## 3. One optimal coupling for every state

Fix tags $i$ and sets of active slots $S_i$. Let the alphabet of slot $r$ be $A_r$. Each state $s$ specifies a graph $B_s$ on tags and a graph $X_{s,r}$ on each $A_r$. Within a tag use strong-product confusability in the slots. Across tags each state may use any graph between the two extremes in [Substitution](Substitution.md). Thus distinct nonconfusable tags always distinguish. Confusable distinct tags may distinguish only if some shared slot distinguishes. Write $F_s$ for these graphs.

Fix a tag law $p$, and write $\lambda_r=\sum_{i:r\in S_i}p_i$. Prescribe a law $q_r$ for each slot **conditional on its being active**, averaged across the tags that use it. A joint law $P$ with these marginals may have arbitrary dependencies. Define a particular law by

$$
P^*(i,(a_r)_{r\in S_i})=p_i\prod_{r\in S_i}q_r(a_r).
$$

**Theorem 3.** Simultaneously for every allowed state and every $f\in\mathcal M$,

$$
H_f(F_s,P)\le H_f(F_s,P^*)
 = H_f(B_s,p)+\sum_r\lambda_r H_f(X_{s,r},q_r).
\tag{6}
$$

Consequently the optimal common-code log rate with these marginals is

$$
\min_s\inf_{f\in\mathcal M}
  \left(H_f(B_s,p)+\sum_r\lambda_r H_f(X_{s,r},q_r)\right).
\tag{7}
$$

The unrestricted rate is the maximum of (7) over $p$ and the $q_r$. In particular the entire family may simultaneously discard all comparisons across distinct tags that depend on the payloads, with no loss of common-code capacity. Any constraints expressed in the prescribed marginals in the limit are preserved.

**Proof.** Fix $s,f$ and omit $s$. For the upper bound use factored positive weights

$$
w(i,a)=u_i\prod_{r\in S_i}v_r(a_r).
$$

We claim

$$
N_{f,F}(w)\le N_{f,B}\left(\left(u_i\prod_{r\in S_i}N_{f,X_r}(v_r)\right)_i\right).
\tag{8}
$$

First take positive integers. Realize each copy index as a tuple of a tag copy index and the active slot copy indices. Compare in the expanded shared graph whose base is $B[E_{u_i}]$ and whose slot graphs are $X_r[E_{v_r(a)}:a\in A_r]$. Use all shared comparisons. Any pair distinguished in the independent blowup of $F$ is distinguished here. Indeed two copies of the same input differ in a copy index, and a distinction between original inputs survives in the tags or in an active slot common to both. Evaluate the expanded graph by (1) and merge the independent tag copies using the identity in the proof of (4). This gives (8). For real weights, first clear denominators in $u$ and in each $v_r$, compensating the scaling of slot $r$ by dividing $u_i$ at all tags using it. A final common multiplier on $u$ clears the remaining denominators and cancels by homogeneity. Pass to limits.

In the definition of $H_f(F,P)$ restrict to these weights. The expected log weight is $p\cdot\log u+\sum_r\lambda_r q_r\cdot\log v_r$. In (8) the vector of arguments on the right can range freely for fixed slot weights, by varying $u$. Thus separate infima give the right side of (6) as an upper bound.

For the reverse bound order the slots at each tag and use a tree with the tag at the root followed by one slot at a time, comparing at the first difference. Every distinction in that tree is a distinction in $F$. This remains true upon independent blowup, hence its $H_f$ is at most that of $F$. At $P^*$ the tree chain rule has exactly the right side of (6), since the law at each occurrence of slot $r$ is $q_r$. This proves equality. Apply (3) and then maximize over laws. $\square$

**Example.** Suppose every tag uses every slot. For parallel channels subject to the same fixed state, a globally optimal common code can be sought among input laws with independent coordinates. In the one-state two-channel case this gives

$$
\log\Theta(XY)
=\max_{p,q}\inf_{f\in\mathcal M}
  \big(H_f(X,p)+H_f(Y,q)\big).
$$

A failure of multiplicativity therefore does not require correlation in the limiting input law. The common spectral point in the infimum still couples the channels. The assertion concerns empirical input distributions of good codes and does not impose a Cartesian product form on their message sets.

## 4. How many channel states can matter?

**Theorem 4.** In the setting of Theorem 3, a subfamily of at most

$$
D=|I|+\sum_r (|A_r|-1)
$$

states has the same common-code capacity as the whole family. The same bound holds for any fixed additive reward on the tag and the active slot letters, and with any fixed nonempty compact convex constraint on their marginal frequencies. The preserving subfamily may depend on the reward and constraint.

For a single tag with all slots active on parallel alphabets of sizes $d_1,\ldots,d_l$ this gives $1+\sum_r(d_r-1)$, even when the joint alphabet has size $\prod_r d_r$. **The parallel bound is sharp whenever the $d_r\ge3$ are pairwise coprime**, already for deterministic states without rewards or constraints.

**Proof of the bound.** Use variables $p_i$ and $z_{ra}=\lambda_r q_r(a)$, all nonnegative. The equations

$$
\sum_i p_i=1,\qquad
\sum_{a\in A_r}z_{ra}=\sum_{i:r\in S_i}p_i
$$

leave affine dimension at most $D-1$. Every feasible point is realized by the law in Theorem 3. At such a point the best rate for state $s$ is the infimum over $f$ in (6). It is concave since each term $\lambda_r H_f(X_{s,r},z_r/\lambda_r)$ is the perspective of a concave function, with value zero at $\lambda_r=0$. This follows directly by taking mixing weights proportional to the two contributing masses. Infima preserve concavity, and upper semicontinuity holds also at zero mass by boundedness. An additive reward contributes the same affine function to all these rates.

Let $t$ be the maximum of the minimum of the rewarded rates on the permitted domain. For each state take the convex set in that domain where its rewarded rate is strictly above $t$. Their intersection is empty by Theorem 3. At most $D$ already have empty intersection. Indeed in a minimal empty family of $m>D$ such sets, choose for each set a point in all the others. An affine dependence of the $m$ points gives two convex combinations on disjoint nonempty index sets with the same value. For every set at least one combination uses only points in it, a contradiction. The selected subfamily therefore preserves $t$. Restrictions and rewards here refer to limiting distributions.

**Proof of sharpness.** Use a single tag and all slots active. Partition the unit interval at every point $j/d_r$ with $0<j<d_r$. Pairwise coprimality makes these internal cuts distinct, so there are exactly $D$ intervals of positive length. Ignore endpoints. On each interval $J$ the vector

$$
i_r(J)=1+\lfloor d_r x\rfloor,\qquad x\in J,
$$

is constant. State $J$ reports, for every slot $r$, just the bit indicating whether its letter is $i_r(J)$. Its optimal log rate for marginals $q_r$ equals

$$
g_J(q)=\sum_r H_2(q_r(i_r(J))),
$$

where $H_2$ is binary entropy. Indeed the output entropy bounds the rate by counting output types, and the product input law gives independent output bits. At a fixed input type every output pattern of the corresponding output type has a preimage of that input type by permutation, so choosing one preimage per pattern attains the entropy rate.

At uniform marginals the rates all equal $t_0=\sum_r H_2(1/d_r)$. Their weighted average with weights $|J|$ never exceeds $t_0$, by concavity since each letter in slot $r$ is selected with total weight $1/d_r$. Thus the common optimum is $t_0$ by Theorem 3.

Consider perturbations $\delta_r(i)$ with $\sum_i\delta_r(i)=0$. The derivatives at uniform marginals form the step function

$$
u_J=\sum_r \log(d_r-1)\,\delta_r(i_r(J)).
$$

Its integral is zero. The map from perturbations to such functions is injective. At each cut only one slot changes, so vanishing jumps force all successive values in that slot to be equal, since $\log(d_r-1)>0$. The zero-sum conditions then force every perturbation to vanish. Both spaces have dimension $D-1$, so every zero-integral step function on these intervals occurs. Delete any state and take the function equal to one on all remaining intervals, with the omitted interval balancing the integral. A sufficiently small positive perturbation in this direction strictly improves every remaining rate. Thus every state is needed. $\square$

## 5. Choosing the order from earlier letters

**Theorem 5.** Fix finite alphabets $A_r$ with nonnegative integer quotas $b_r$. In each state $s$ a use of kind $r$ has graph $X_{s,r}$ on $A_r$. In one round, a deterministic rule chooses which kind to use next from the preceding input letters and their kinds. All letters of the chosen alphabet are allowed. Every path ends with exactly $b_r$ uses of each kind. The rule is the same in every state.

Number the occurrences of each kind along a path. Between two paths, in each state impose only the following requirements.

* If the letters at their first different step distinguish, the paths distinguish.
* Any distinction must be witnessed by some kind and occurrence number whose two letters distinguish.

Then the common-code capacity of the round is exactly that of the ordinary parallel family

$$
Y_s=\prod_r X_{s,r}^{b_r}.
$$

This equality persists if the same additional parallel channel, with graph possibly depending on the state, is adjoined on both sides. It also holds for rates constrained by the aggregate letter frequencies of each kind in the limit.

**Proof.** Listing the letters by kind and occurrence number gives a bijection from paths to parallel inputs. To invert it, simulate the rule, taking the next unused letter of the requested kind. The quotas guarantee success. By the second requirement this sends common codes to parallel common codes and preserves frequencies.

For the other direction, fix the desired marginal law $q_r$ averaged over occurrences of kind $r$ with $b_r>0$. For any joint law on the parallel inputs, let $q_{r,j}$ be its individual marginals. Apply (6) with one tag and a separate slot for every occurrence. For every $s,f$ the parallel entropy is bounded by

$$
\sum_{r,j} H_f(X_{s,r},q_{r,j})
\le \sum_{r:b_r>0} b_r H_f(X_{s,r},q_r)
$$

by concavity. On the decision tree choose law $q_r$ whenever kind $r$ is requested. For the graph comparing at the first difference, the chain rule (4) gives precisely the last expression. Indeed the sum of the visitation probabilities over nodes of kind $r$ is the expected number of such uses, which equals $b_r$. The first requirement preserves every distinction of this tree. Taking (3) proves the claim. An extra parallel channel can be requested first as a new kind of quota one. $\square$

The order may change from branch to branch. No output feedback is assumed. The path is the input symbol for one round, and the unknown state stays fixed over all rounds. The theorem does not permit a choice of the channel budget based on the past.
