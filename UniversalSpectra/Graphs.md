# Integer sharpness versus transcendence at fixed Shannon capacity

For a finite simple graph $G$, a **model** below means one of the parameters

* $R(G)=\xi_f(\overline G)$, complex projective rank of the complement,
* $R(G)=\mathcal H_f(G;k)$, the fractional Haemers bound for a fixed field of characteristic different from two,
* $R(G)=\inf_k\mathcal H_f(G;k)$ over all fields, including characteristic two.

**Single-graph theorem.** Fix any nonempty finite list of models. There is a fixed positive integer $C$ such that even under the following promise it is impossible to semidecide the first alternative. The input is a connected graph of diameter two with
$$
 \alpha(G^{\boxtimes j})=C^j\quad(j\ge1),\qquad \Theta(G)=\vartheta(G)=C.
$$
Either every listed value equals $C$, or every listed value is transcendental and strictly greater than $C$.

In particular there is no semidecision of rationality, algebraicity, or equality to Shannon capacity for any one model even with this promise. Semidecision means halting with acceptance in the first case and never accepting in the second. The procedure may behave arbitrarily off the promise.

**Prescribed dependence theorem.** More generally fix any loopless matroid of positive rank representable over $\mathbb Q$. Use a tuple of graphs indexed by its ground set, with the same displayed invariants at every entry. The same impossibility holds between these alternatives:

1. Every value in every listed model equals $C$.
2. In each listed model the algebraic matroid over $\mathbb Q$ of the values is exactly the prescribed matroid, and every value is greater than $C$.

Here a set of indices is independent precisely when the corresponding numbers are algebraically independent. In particular the second alternative may require full algebraic independence of the whole tuple. The fixed integer can be any sufficiently large integer depending on the matroid and the number of models. The alternatives concern each model separately, with the same input graphs.

The proof uses a finite family of queries to a putative semidecider. This is important even for a single graph. A positive word-problem gap can absorb one transcendental factor. We do not assume that the gap is algebraic.

## 1. Complementary constants

We use the construction in [Algebraically independent projective ranks and fractional Haemers bounds](../TranscendentalGraphRanks/Proof.md), especially §§2, 4, 6 and 7. The following strengthening of its output will let us cancel the entire transcendental part of a baseline.

For arbitrarily many indices $i$ there are pairs of graphs $A_i,B_i$ and positive integers $N_i,N'_i$ such that in the projective and each individual characteristic-different-from-two model,
$$
 R(A_i)=a_i=N_i-\theta_i,\qquad
 R(B_i)=N'_i-(1-\theta_i).
$$
The $a_i$ are algebraically independent, $0<\theta_i<1$, and in each characteristic-two field the respective values are at least $N_i,N'_i$. Thus the sums $h_i=N_i+N'_i-1$ are integers with a simultaneous penalty of at least one in characteristic two.

Here are the details of the extra sign choice. Use distinct integers $c_i\ge3$ and the corresponding $\theta_i=(1+2\sum_{j\ge0} c_i^{-j}2^{-2^j})^{-1}$ of the cited proof. In its event graph, write $D$ for dimension, $b$ for the number of lists, $\delta$ for the sum of rank deficits of those lists and $e,f$ for the two events of the binary partition representing the readout sign. In the models with two invertible, the **absolute-value** estimate (2) of §4 and the ideal transfer of §7 give
$$
 |r_e-D\theta_i|\le K_0\delta .
$$
Indeed the transfer bounds the total ranks of the defining residuals by a constant times $\delta$ before (2) is applied. Since $0\le D-r_e-r_f\le\delta$, also $|r_f-D(1-\theta_i)|\le(K_0+1)\delta$. The same approximating packings in §7 give both target proportions in the limit. In characteristic two the parity argument gives $D\le K_2\delta$.

Choose an integer $K$ dominating $K_0+1,K_2$. Give the events weights $K$ times their list multiplicities, adding one to either $e$ or $f$. The normalized objectives are $Kb+(r_e-K\delta)/D$ and $Kb+(r_f-K\delta)/D$. Thus their suprema are $Kb+\theta_i$ and $Kb+1-\theta_i$ in the first set of models, and at most $Kb$ in characteristic two. Replace weights by independent copies as in §7, apply the layer lemma of §2 and take complements. The layer lemma subtracts the packing supremum from an integer. This proves the pair assertion, using §3 of the source for independence.

## 2. A common positive factor

Use the bounded word test and graph operations of [Undecidable transcendence-degree gaps at fixed Shannon capacity](../ExtremalCrossings/Capacity.md), sections on inputs and graph operations. For a word $w$ in a fixed finitely presented group with undecidable word problem we have an effective graph $W$ with a Lovász handle of cost three. In every individual field model and the projective model,
$$
 R(W)=3+d,\qquad 0\le d\le1 .
$$
For a nonidentity word $d=0$ except possibly in characteristic two. For an identity word $d$ has a positive lower bound uniform over models for that word. In individual models disjoint union adds, lexicographic product multiplies and join takes the maximum. The all-field infimum will be taken only after checking the formulas.

Let $s$ be the number of listed models, $r$ the matroid rank and $m=r+s$. Use $m$ pairs from §1. Choose an integer $M>3+\max_i|V(A_i)|$, and $H=M\max_i h_i$. For $1\le i\le m$ take the disjoint union
$$
 D_i=W[A_i]\ \sqcup\ (M-3)A_i\ \sqcup\ M B_i\ \sqcup\ E_{H-Mh_i}
$$
where a coefficient denotes disjoint copies, $E_j$ is edgeless of order $j$, and empty summands are dropped. For every individual model other than characteristic two,
$$
 R(D_i)=H+d a_i .
$$
In characteristic two the lower bound is $H+M$, because $R(W)\ge3$. This exceeds all the displayed values. The word-independent handle cost bound $M(|V(A_i)|+|V(B_i)|)+H-Mh_i$ follows by tensoring the handle for $W$ with separate coordinates for $A_i$, using separate coordinates on other vertices and combining summands orthogonally with squared handle weights proportional to their costs.

The all-field formula uses $d=\inf_{\operatorname{char} k\ne2}d_k$. Crucially, the same $d$ works for all $i$ and all nonnegative integral linear combinations of the values obtained by disjoint union. Indeed every summand is strictly more expensive in characteristic two and every other field gives the same affine formula in its one $d_k$ with nonnegative slope. Taking an infimum preserves that formula.

## 3. Prescribing the algebraic matroid

Represent the matroid by an $r$-row matrix $P$ with strictly positive integer entries. To do this, start with nonzero rational columns spanning $\mathbb Q^r$. Choose a rational linear functional missing their finitely many annihilating hyperplanes and reverse individual column signs to make all evaluations positive. Choose $r$ independent rational functionals in a small open neighborhood preserving these signs, apply the resulting change of basis and clear denominators. All column ranks are unchanged.

For each $r$-subset $I=\{i_1<\cdots<i_r\}$ of the $m$ indices, make one query tuple. For its column $j$ take $P_{\ell j}$ copies of $D_{i_\ell}$ for each $\ell$ in disjoint union. Add isolated vertices to make the constant term a common integer $B=H\max_j\sum_\ell P_{\ell j}$. Thus this graph $Q_{Ij}$ has, in every listed model,
$$
 R(Q_{Ij})=B+\sum_\ell P_{\ell j}d a_{i_\ell}.
$$

Choose a positive integer $U$ bounding the handle costs of all $Q_{Ij}$ independently of the word, using §2. Take any $C\ge B+25U$ and output
$$
 G_{Ij}=(Q_{Ij}\sqcup 10U C_5\sqcup E_{C-B-25U})\vee E_C .
$$
The pentagon $C_5$ has cost $\sqrt5$ and rank value $5/2$ in all individual models by the pentagon arguments in the cited gap proof. The first side of the join has cost at most $U+10U\sqrt5+C-B-25U\le C$. The handles of the two sides can share their handle axis with perpendicular parts in disjoint summands. The independent set $E_C$ and the tensor powers of this handle give all the asserted independence numbers and capacities. The join has diameter two since $C>1$. Its parameter is
$$
 R(G_{Ij})=C+\sum_\ell P_{\ell j}d a_{i_\ell},
$$
as the join never raises the value, including before taking the infimum over fields.

For an identity word fix a listed model and put $x_i=d a_i$. Since $d>0$, adjoining $d$ to the field generated by the $x_i$ recovers the $a_i$. Thus the $x_i$ have transcendence degree at least $m-1$. Delete at most one index to obtain an algebraically independent subfamily. Do this separately in all $s$ models. The union of the deleted indices has size at most $s$, leaving some common $r$-subset $I$ independent in each model.

On that tuple a collection of columns of rank $t$ gives values of transcendence degree exactly $t$. Indeed $t$ independent linear forms can be completed to an invertible rational change of variables on the independent inputs, and every other form is a rational linear combination of them. Translating by $C$ does not affect this argument. All values exceed $C$ by positivity. This proves the second alternative for at least one tuple.

For a nonidentity word every tuple satisfies the first alternative. Run the proposed semidecider on **all** the query tuples in parallel and accept the word when all have accepted. Nonidentity words are accepted. For an identity word at least one query is a promised negative, so the word cannot be accepted regardless of the other queries. This would enumerate the nonidentity words. The identity words are already enumerable by the finite presentation, contradicting undecidability. Taking the one-element rank-one matroid proves the single-graph theorem. $\square$

The proof is informal and depends on the cited graph constructions. It does not infer transcendence of Shannon capacity. That capacity is the known integer $C$ throughout.
