# Four subspaces and arbitrarily large intervals of determinant comparisons

We exhibit an explicit family of **candidate** degrees over the single tensor field $\mathbf F_3$. It contains a coordinatewise product of as many chains of any finite lengths as desired, with exact order in a specified linear model. The forward arrows are unconditional deterministic polynomial-time many-one reductions. The converse statements have an access restriction. We make no claim of unconditional separation of complexity classes.

Write $P_j$ for comparison of explicit covariant three-tensors by three independent linear maps, requiring determinant one on the first $j$ maps. Write $\wedge$ for conjunction on independent inputs. The interval here is
$$
 P_2\ \le_m^p\ P_2\wedge P_1\ \le_m^p\ C_{\mathbf h}\ \le_m^p\ P_3 .
$$
The zero index gives $P_2\wedge P_1$. The nonzero indices use simultaneous signs on many named spaces. Their number is unbounded even though only **three** final bits are tested.

Our ingredients are the *One three-tensor carrying three arbitrary determinant characters*, *Determinant correction by operator spaces*, *What collapses in the upper determinant interval*, and the classical idea of encoding an operator by four subspaces. For background on the latter see [Bernstein, Gel'fand and Ponomarev](https://www.mathnet.ru/links/7a1b419de5e8fa90b7c9fbe6aa65decf/rm4860_eng.pdf). We prove the linear algebra used here directly.

## 1. Comparisons with several signs

All sign arithmetic in this note is over $k=\mathbf F_2$, identifying a negative determinant with one. An input slot is a pair of explicit systems of tensors of order at most three on named spaces over $\mathbf F_3$. Comparisons use a single map on each name throughout. Record a list of determinant signs of a common comparison, allowing linear combinations. Its profile in a specified space $E$ is empty or $x+H$ where $H$ is the corresponding source automorphism image. The systems in different slots are independent.

Fix a three-dimensional space $V$ of final answers. A slot has a subspace $\mathcal P\le\operatorname{Hom}_k(E,V)$ and a distinguished $L\in\mathcal P$. Its contribution is
$$
 Lx+\mathcal P H,\qquad \mathcal P H=\sum_{A\in\mathcal P} A(H).
$$
The decision requires every slot to be nonempty and zero to belong to the sum of contributions. This is well-defined because $L\in\mathcal P$. It is an actual $P_3$ instance after reduction. Use one relative comparison for $L$ and independent source self-comparisons for a basis of $\mathcal P$. Use disjoint names across these copies and the three-character construction to realize the sum. This uses only the presented tensors, never the unknown $x$ or $H$.

A **plain** slot on a subspace of $V$ uses its inclusion for $L$ and the span of the inclusion for $\mathcal P$. Take
$$
 V=\{z\in k^4:z_0+z_1+z_2+z_3=0\},
 \quad U=\{z\in V:z_0=0\},\qquad e=(1,1,1,1).
$$
Every problem in our family contains plain slots on $U$ and $ke$. These are equivalent together to $P_2\wedge P_1$ by the same encoding, since $V=U\oplus ke$. One may set every other slot identically zero by a comparison of fixed marked lines. In particular $P_2\wedge P_1$ reduces to every member.

All abstract profiles in any one slot are attainable. Use freely scaling independent lines to realize the subgroup as the image of the map on their signs. To shift by $x$, add lines with prescribed changes fixed by marked vectors. One can equally record just individual signs using named product spaces of lines with multiplication identifications. Thus a high-dimensional slot refers to many determinants on one simultaneous comparison. It has no promise of a supplied basis of attainable signs.

## 2. The index and the four subspaces

For each integer $d\ge2$ choose one monic irreducible polynomial $p_d$ over $k$ of degree $d$. Existence follows, for example, from a generator of $\mathbf F_{2^d}^{\times}$ having degree $d$. These are fixed choices for the definitions. The index $\mathbf h=(h_d)_{d\ge2}$ is any finitely supported list of nonnegative integers. For each $h=h_d>0$ include one extra slot as follows.

Write $R_h=k[t]/(p_d^h)$ for this degree, $T_h$ for multiplication by $t$, and $E_h=R_h^2$ as a vector space over $k$. In it put
$$
 K_0=R_h\oplus0,\qquad K_1=0\oplus R_h,\qquad
 K_2=\{(u,u)\},\qquad K_3=\{(u,T_hu)\}.
$$
Every two are complementary since $T_h$ and $I-T_h$ are invertible. Let $f_i$ be the coordinate functionals on $V$. Use
$$
 \mathcal P_h=\{A:E_h\to V:f_i A(K_i)=0\text{ for }0\le i\le3\}.
$$
Thus the four coordinates of $A$ are forms $b_i\in K_i^\perp$ with sum zero. Any two forms can be prescribed independently because the other two annihilators are complementary and determine a unique completion.

For $L_h$ prescribe $b_1=0$ and $b_0(u,v)=\lambda_h(v)$ where $\lambda_h$ is the coefficient of $t^{dh-1}$ in the representative of degree less than $dh$. In particular it is nonzero on $p_d^{h-1}R_h$, by using $p_d^{h-1}t^{d-1}$. The four-subspace slot is now fully specified.

For nonzero $v$ we have
$$
 \mathcal P_h v=
 \begin{cases}
  \ker f_i & v\in K_i,\\
  V & v\notin\bigcup_i K_i.
 \end{cases}
 \tag{1}
$$
Indeed $f_i$ kills the evaluated space exactly on $K_i$. A sum $f_i+f_j$ can kill it only on $K_i\cap K_j=0$, by the independent prescription. These exhaust the nonzero forms on $V$. In particular no nonzero vector in such a slot produces only a line of direction freedom.

## 3. Unconditional forward comparisons

**Theorem 1.** If $h_d\le h'_d$ for every $d$, then $C_{\mathbf h}\le_m^p C_{\mathbf h'}$.

For a height increase $h\le s$ use the injection
$$
 J:R_h\to R_s,\qquad u\longmapsto p_d^{s-h}u .
$$
Apply it to both coordinates, denoting this map by $J$ also. It intertwines multiplication by $t$ and pulls back each of the four distinguished subspaces exactly. The coefficient choices give $\lambda_s(Ju)=\lambda_h(u)$ by monicity. The uniqueness of completion from the first two forms yields $L_sJ=L_h$. By (1), $\mathcal P_s JH=\mathcal P_h H$ for every $H$. Thus changing the recorded list of signs to the one obtained by $J$ preserves the full contribution. Use zero slots for new degrees.

There is a useful redundancy rule. Any positive number of independent slots of the same degree, possibly at different heights, can be replaced by one slot at their maximum height. Transport all of them to that height, combine their systems with disjoint names, and use the **sum** of their recorded sign lists. The new direction is the sum of their directions, so its corrected contribution is exactly the required sum. Conversely keep one largest slot and set the others to zero. This proves equivalence, including for polynomially long lists of bounded-height repeats.

## 4. Which reductions are ruled out

Use the following model on nonempty profiles. Each target slot receives a fixed affine combination of independent relative copies of any source slots, plus independent linear images of their directions and a fixed slack subspace. The target slots use independent copies. One may even take a finite disjunction of branches of this kind, with the same target problem. Require equality of verdicts on all abstract source profiles. This model is closed under composition by substitution, since the direction of a sum is the sum of the directions. We use it to study automatic reductions by mixing signs. It excludes arbitrary processing of the tensor entries.

**Theorem 2.** A reduction of $C_{\mathbf h}$ to $C_{\mathbf h'}$ in this model implies $h_d\le h'_d$ for every $d$. Moreover a reduction from $C_{\mathbf h}$ back to itself factoring through intermediate profile slots of dimension at most $b$ requires
$$
 b\ge\max_d 2d h_d .
 \tag{2}
$$
The second assertion uses the same affine preprocessing rule on both sides of the intermediate problem, whose acceptance predicate can be arbitrary on its profiles.

### Offset rigidity

Take a branch accepting the list of singleton zero profiles. On arbitrary singleton inputs write the source offset map as
$$
 F(x)=\sum_i L_i x_i\in V.
$$
It is onto by the two plain slots. The accepting branch tests vanishing of a linear map to $V$ modulo a fixed subspace, since the constant offset lies in that subspace. Its kernel is contained in $\ker F$ by soundness. Codimension three forces the fixed subspace to be zero and the linear map to be $M F$ for an invertible $M:V\to V$. In particular the aggregate constant is zero.

For an individual occurrence $A:E_i\to E'_j$ taking a relative source copy into a target slot, consider the single direction $H_i=kv$, leaving all other directions zero. The offsets still range over all $V$. Every element of the resulting target correction space gives an accepted offset and hence must lie in $M\mathcal P_i v$. Thus
$$
 \mathcal P'_j A v\subseteq M\mathcal P_i v\qquad\text{for every }v .
 \tag{3}
$$
In fact the target direction contains the left hand side because the copy is independent. The same inclusion holds for the sum of the occurrence maps between those two slots. Write that sum as $A_{ji}$. By the singleton offset equality,
$$
 \sum_j L'_j A_{ji}=M L_i.
 \tag{4}
$$

A plain source slot cannot feed a four-subspace slot nontrivially, since a line on the right side of (3) cannot contain a plane. For a plain source slot any contribution through a plain target slot maps every $v$ into $k Mv$. A linear map with this property is zero or $M$ on that slot, by applying it to sums of basis vectors. Equation (4) forces $M U=U$ and $M e=e$, since the target plain spaces are complementary. Consequently $M$ permutes the four $f_i$ on the dual side, as these are all forms with value one at $e$, and it fixes $f_0$ since $\ker f_0=U$.

### A nonvanishing map between four-subspace slots

Fix one source slot of degree $d$ and height $h$. Contributions through the plain target plane are killed by $f_0$. A contribution through the plain target line is zero on every $K_i$, since $M\ker f_i$ does not contain $e$, and therefore is zero everywhere. As $f_0 M L_h=f_0 L_h$, (4) is nonzero in that coordinate even when restricted to
$$
 0\oplus p_d^{h-1}R_h .
$$
At least one $A=A_{ji}$ into a target four-subspace slot must be nonzero on this subspace. By (1) and (3) it takes the four $K_i$ into the corresponding four target spaces, possibly permuting the last three. Here the subscripts on $K_i$ index the four positions in one slot.

Normalize the target order by an invertible linear change over its ring $R'_s=k[t]/(p_{d'}^s)$. In slope notation the four target lines have slopes $0,\infty,1,t$. If the current slope parameter is $z$, interchanging the roles of $\infty,1$ is normalized by the slope change $x\mapsto x/(x+1)$, while interchanging $1,z$ is normalized by $x\mapsto x/z$. These changes come from invertible two-by-two matrices over the ring. They generate the required reorderings, keeping zero fixed. The resulting fourth slope $\beta$ is a fractional linear transform of $t$ over $k$, with both $\beta$ and $\beta+1$ units since the original residue has degree at least two.

The normalized map preserving the axes and the diagonal must be $(u,v)\mapsto (B u,B v)$ for a $k$-linear $B:R_h\to R'_s$. The fourth condition gives
$$
 B(tu)=\beta B(u).
$$
Multiplication by $\beta$ on $R'_s$ has minimal polynomial the $s$th power of a degree $d'$ irreducible. Indeed the inverse fractional transformation recovers $t$ in $k[\beta]$ since a unit denominator has inverse a polynomial in itself by finite dimensionality. Thus $k[\beta]=R'_s$. Its defining ideal is a power of one irreducible by locality, the residue has degree $d'$, and the dimension determines the power.

A nonzero intertwiner therefore forces equality of the two irreducibles by Bézout. In particular $d=d'$. If $s<h$, it kills $p_d^{h-1}R_h$, which contradicts the required nonvanishing. In fact $B$ is injective. Every nonzero kernel is an ideal of $R_h$ and contains that last nonzero power. Hence $A$ has rank $2dh$.

This proves the asserted order. For (2), substitute the two affine reductions. Choose an accepting branch at singleton zeros as before. In (4) expand every $A_{ji}$ into its separate relative paths through intermediate slots. At least one **individual path** contributes nontrivially in the indicated coordinate on the last power. It too satisfies (3) because substituting independent copies retains each path as an independent summand in the target profile. Hence the same argument forces rank $2dh$ on this path. Its factorization through one intermediate slot proves (2).

## 5. Consequences for the interval

* Taking heights zero and one on degrees $2,\ldots,m+1$ gives the Boolean inclusion order on $2^m$ definitions. For example, $m=12$ gives 4,096 definitions, of which 924 are pairwise incomparable in the stated model at level six. Allowing each height from zero through three gives $4^{12}$ definitions. The parameters are fixed for each language.
* None of the positive indices is equivalent **by this preprocessing** to an older problem using only slots of dimension at most three, even if many such slots are offered. This applies to raw three-bit operator corrections, sums of independent planes and the full three-sign test, as long as the preprocessing really factors through those uncorrected input profiles. The new problems reduce to the full test in one direction. The rank bound forbids a return map. An intermediate encoding retaining additional correlated data falls outside that bound.
* Arbitrary finite partially ordered sets occur as induced orders in this model. Give one distinct degree to each element and use the indicator of the principal lower set for its index. Coordinatewise inclusion is the original order. Coordinatewise maxima give least upper bounds within the family and minima give greatest lower bounds.
* There is also an unrestricted conditional consequence. If any member reduces to $P_2$, then $P_3$ reduces to $P_2$. Indeed that assumption absorbs an independent $P_1$ test into $P_2$. Starting with a fixed positive $P_2$ instance, absorb the seven nonzero character tests for a single three-sign profile. Their conjunction is exact because a coset missing zero has a separating linear functional. Conversely $P_3\le_m^p P_2$ collapses the whole family to $P_2$.

In particular, the elementary transfer arrows do not decide whether any two of the positive heights coincide under unrestricted many-one reductions. The model is designed to isolate the role of shared determinant information when comparing these definitions.
