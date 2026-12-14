# Exact matching formulas and hardness gaps for border subrank

## 1. Scope and statements

Write $U_r=\sum_{i=1}^r e_i^{\otimes d}$, with order $d$ understood. The ordinary subrank $Q(T)$ over a field $K$ is the largest $r$ obtainable as $U_r$ by separate linear maps on the modes of $T$. Geometric border subrank $\underline Q$ allows the Zariski closure of those images over an algebraic closure. Write $\widetilde Q$ for the limit of $Q(T^{\otimes n})^{1/n}$ under grouped Kronecker powers. This exists by supermultiplicativity, with value zero for the zero tensor. Each of these quantities is at most the smallest mode size $N$.

**Gap theorem.** For some constant $\delta>0$, the following distinctions are NP-hard under deterministic polynomial many-one reductions on binary entries. They persist under the promise $\widetilde Q=N$.

* In every fixed order $d\ge4$ and over every field, distinguish $Q=N$ from $\underline Q\le(1-\delta)N$. In particular this covers ordinary and geometric border subrank over $\mathbf C$.
* In order three in characteristic two, distinguish $\underline Q=N$ from $\underline Q\le(1-\delta)N$. This holds on tight tensors. In this second result the yes conclusion is a degeneration.

Both reductions give **exact** formulas for the whole optimum, and yield NP-complete threshold problems on the respective explicitly generated families with the underlying hypergraph supplied. There is no assertion of membership in NP for general tensors. In particular a polynomial scheme approximating the indicated numerical invariant to arbitrary constant relative accuracy would imply P = NP.

[Wigderson and Zuiddam, pp. 27–28](https://www.math.ias.edu/~avi/PUBLICATIONS/Wigderson_Zuiddam_Final_2025.pdf#page=27) discuss the complexity of ordinary three-tensor subrank. Our target here is the further difficulty of surviving arbitrary degeneration. This note does not establish hardness for **complex order-three** border subrank and does not count ordinary three-tensor subrank as a fresh result. For the geometric definition and background see [Biaggi, Chang, Draisma and Rupniewski](https://arxiv.org/abs/2402.10674). No priority claim is made.

## 2. A polynomial obstruction

For a tensor $A$ of order $d$ and side $r$ put
$$
 D(A)=\sum_{\sigma_2,\ldots,\sigma_d\in S_r}
 \left(\prod_{j=2}^d \operatorname{sgn}\sigma_j\right)
 \prod_{a=1}^r A_{a,\sigma_2(a),\ldots,\sigma_d(a)}.
$$
Thus $D(U_r)=1$. For even $d$ this is Cayley's first, or combinatorial, hyperdeterminant. We use the displayed integral form, which requires no division by $r!$. See also [the alternating formula](https://arxiv.org/abs/2512.03093). For odd $d$ use the displayed polynomial only in characteristic two.

Suppose $T=\sum_{s\in E}v_{1s}\otimes\cdots\otimes v_{ds}$ with a specified list of factors. For any linear maps $L_j$ to $r$ coordinates,
$$
 D((\bigotimes_j L_j)T)
 =\sum_{\substack{F\subset E\\ |F|=r}}\ \prod_{j=1}^d
 \det[ L_j v_{js}]_{s\in F}. \tag{1}
$$
To prove this, expand by choosing a summand $s_a$ at each first coordinate $a$. Summing the permutations in modes $2$ through $d$ gives their determinants with columns in the chosen order. Repeated choices vanish. Fix an order on the surviving set $F$. Permuting the choices from that order contributes the sign to the power $d-1$, which equals the sign for even $d$ and also in characteristic two. Summing the first-mode entries with those signs gives exactly the remaining determinant.

Consequently $\underline Q(T)$ is bounded by the largest size of a sublist independent in **every** mode. Indeed absence of such a sublist makes (1) zero on the entire image and its closure. Independence is unchanged on field extension.

**Exact linear matroid intersection formula.** If one mode has independent vectors on all of $E$, equality holds for both $Q$ and $\underline Q$. Use that mode to select the common independent sublist, annihilating the other terms. In each mode send the selected independent vectors to a corresponding standard basis. Thus any odd number of represented matroids on a common ground set can be encoded by adjoining a mode of independent labels. In characteristic two the parity restriction on the number of matroids disappears. This formula persists under all Kronecker powers by taking word lists.

The parity qualification matters. The order-three tensor supported with coefficient one on $000,011,101,110$ has matching number one. Away from characteristic two it is half the sum of the cubes of $e_0+e_1$ and $e_0-e_1$ and has subrank two.

## 3. An edge label and a three-mode replacement

Let $H\subset A\times B\times C$ be a tripartite hypergraph with $m$ edges and matching number $\nu(H)$.

**Four modes or more.** Use
$$
 T_d(H)=\sum_{e=(a,b,c)\in H} e_a\otimes e_b\otimes e_c\otimes e_e^{\otimes(d-3)} .
$$
Then over any field
$$
 Q(T_d(H))=\underline Q(T_d(H))=\nu(H). \tag{2}
$$
For order four this is §2. For higher order keep a matching by selecting the corresponding labels in every extra mode. For the upper bound contract all modes after the fourth at the output against the all-ones covector. The resulting four-tensor is a restriction of the labelled four-tensor with possibly reweighted edges, since each extra contraction contributes one scalar per edge. These scalars can be absorbed in the fourth map. The contraction is regular and takes $U_r$ to $U_r$ of order four, proving the bound even on the closure. This reasoning also applies to the linear matroid formula with repeated labels.

**Three modes.** To each edge $e=(a,b,c)$ give eight private vertices $v_e,h_e,q_e$ in the first class, $u_e,z_e$ in the second, $p_e,g_e,w_e$ in the third. Keep the original vertices. Suppress the index $e$ in the following five new triples, written in order.
$$
 (a,u,p),\quad(v,u,g),\quad(v,b,w),\quad(h,z,w),\quad(q,z,c). \tag{3}
$$
Let $P(H)$ have entries one on these triples, zero elsewhere. In characteristic two
$$
 \underline Q(P(H))=2m+\nu(H). \tag{4}
$$

Inside each group the conflict graph is a five-vertex path. The only way to take three is to take positions $1,3,5$. Groups taking three therefore give a matching in $H$. Conversely a matching gives three in each chosen group and positions $2,4$ in every other group. This proves that the matching number of the new support is $2m+\nu(H)$. Formula (1) in characteristic two gives the upper bound.

For the lower bound keep only vertices of this new matching by coordinate projection. In chosen groups the unwanted edges disappear since $g,h$ are absent. In other groups edges $1,5$ disappear since $p,q$ are absent. Edge $3$ may remain. On each unchosen group scale $v,w$ by $t$ and $g,h$ by $t^{-1}$. Edges $2,4$ stay unchanged while every unwanted surviving edge has factor $t^2$. At zero the result is the chosen matching tensor, equivalent to the unit tensor after relabelling. This is a valid degeneration over the algebraic closure, even over a finite ground field. The lower bound uses no characteristic assumption.

The support in (3) is tight in the sense of injective integer weights on each mode adding to zero on each triple. Assign independent formal weights to $a,b,c$ for the original vertices and to $u,z,v$ for each group. The remaining weights are
$$
 p=-a-u,\quad g=-v-u,\quad w=-v-b,\quad h=-z+v+b,\quad q=-z-c.
$$
Within any mode these are distinct linear forms. Specialize at integer weights avoiding the finitely many equality hyperplanes, for example successive powers of ten.

## 4. Regularization and a promised gap

For nonempty $H$, write $H_i(\pi)$ for the entropy in bits of the $i$th vertex marginal of a probability distribution $\pi$ on the edges, $i=1,2,3$. In every field,
$$
 \widetilde Q(T_d(H))=2^{\max_\pi\min_i H_i(\pi)}. \tag{5}
$$
The finite formula (2) applies to each power, with edges the words of length $n$ in $H$. Group these words by empirical distribution $\pi$. There are at most $(n+1)^m$ types. For each type the coordinate vertex words have type class sizes $N_i$ with $\log_2 N_i=nH_i(\pi)+O(\log n)$ by multinomial estimates for fixed $H$. A matching of this type has size at most $\min_i N_i$. Conversely, if $L$ is the number of edge words of the given type, each vertex word in class $i$ has degree $L/N_i$, by permutations of the $n$ positions. A greedy matching has size at least $1/(\sum_i 1/N_i)\ge\min_i N_i/3$ by deleting incident edges. Summing the upper bounds and taking types tending to an optimizer for the lower bounds proves (5).

Assume each original vertex class has $n$ elements. A fractional perfect matching consists of nonnegative numbers $x_e$ with sum one at each vertex. Their total is $n$. Formula (5) shows $\widetilde Q(T_d)=n$ precisely when there is such a matching, via $\pi_e=x_e/n$. In particular then $m\ge n$ and the minimum mode size is $n$.

For $P(H)$ the corresponding minimum size is $N=2m+n$. In a group (3) put masses $x_e$ on positions $1,3,5$ and $1-x_e$ on $2,4$. Their total over all groups is $N$. Each vertex has mass at most one by the displayed incidence list. Dividing by $N$ gives each marginal entropy at least $\log_2 N$, since no atom exceeds $1/N$. By [Strassen's theorem on tight triples, Lemma 5.1, as recalled here](https://pure.uva.nl/ws/files/63847365/1709.07851.pdf#page=32), the asymptotic induced matching number of the tight support is at least $N$. Induced matchings in powers give restrictions by coordinate projections, valid over every field. Thus $\widetilde Q(P(H))=N$. This argument uses the tight-triple theorem only in order three.

**Hardness transfer.** Use [Petrank's gap theorem](https://doi.org/10.1007/BF01202286), in the [bounded-occurrence form stated in Theorem 5 here](https://link.springer.com/article/10.1007/s00224-020-10025-6). With $n$ vertices in each class and at most five occurrences of each vertex, it is NP-hard to distinguish $\nu(H)=n$ from $\nu(H)\le(1-\epsilon)n$ for some $\epsilon>0$. In particular $m\le5n$. We can require fractional perfect matchings. Test this by rational linear programming and replace any failing instance by the fixed no instance on two vertices in each class with edges $000,011,101,110$. Giving each edge weight $1/2$ is fractionally perfect there, and $\nu=1$. Replace $\epsilon$ by $\min(\epsilon,1/2)$.

Apply (2) with $N=n$ or (4) with $N=2m+n\le11n$. In both cases $\delta=\epsilon/11$ works, and the asymptotic promise holds on both sides. All constructions have polynomial dense size for fixed order. A matching is a polynomial certificate on either explicitly generated family via the exact formulas. This proves the gap theorem.

## 5. Consequences and boundaries

* Every nonzero edge coefficient in (2) may be changed independently. The obstruction survives by (1), and diagonal rescaling in the label mode removes the weights. The analogue in (4) also holds, since after the degeneration the selected coefficients can be rescaled separately. Adding zero padding in any mode leaves all values unchanged by projection and inclusion. Padding to a cube need not retain the minimum-size promise.
* For $d\ge4$, direct sum with $U_k$ adds $k$ to both one-copy values in (2), and grouped tensor product with $U_k$ multiplies both by $k$. These are disjoint unions with isolated triples and with $k$ copies of $H$, respectively. In (4) disjoint copies of the whole construction likewise multiply the border value by $k$. More generally (1) in characteristic two gives the direct-sum upper bound for (4) with added isolated triples, attained by the same degeneration. Thus borrowing a unit tensor and requiring its return does not eliminate the gap in these families.
* In the language of entanglement conversion, the same reductions distinguish extraction of a given unit tensor by local linear maps from impossibility even in the closure in four or more parties over $\mathbf C$. This is the same mathematical decision problem under a different interpretation.
* The fractional test is inexpensive on the labelled family; the one-copy optimum retains constant-factor hardness even at the largest possible regularized value. The methods do not prove hardness of asymptotic subrank. The parity example in §2 rules out invoking the same matching obstruction on arbitrary complex order-three input.

[Check.py](Check.py) checks (1) by direct expansion in small formats, exhausts the combinatorial identity (4) on all supports of a binary cube by an independent matching calculation, and checks every selected degeneration in those examples. These finite tests do not establish the complexity lower bounds.
