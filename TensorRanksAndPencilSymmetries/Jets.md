# Jet lengths, cover faces and three ranks of a graph tensor

Consider a finite simple graph with a proper three-colouring and positive integral vertex weights $w_v$. Let $\tau$ be the minimum weight of a vertex cover. Put

$$
P=\{x\in[0,1]^V:x_u+x_v\ge1\text{ on every edge}\},\qquad
f=\min_{x\in P} w\cdot x,\qquad D=\dim\{x\in P:w\cdot x=f\}.
$$

For $m\ge1$ use $A=K[t]/(t^m)$ and write $\ell$ for extraction of the coefficient of $t^{m-1}$. Give vertex $v$ a vector $x_v\in A^{w_v}$ in its colour slot. Each edge $uv$ has its own matrix $Z_{uv}$ over $A$ of size $w_u\times w_v$ in the remaining slot. All variables are independent. The trilinear form over $K$ is

$$
T_m=\sum_{uv}\ell(x_u^T Z_{uv}x_v).
$$

For unit weights and $m=1$ this is the private-coordinate construction of *Graph Tensors and the Complexity of Geometric, Partition and Analytic Rank* (Hexagon 2612.04195). Increasing $m$ couples the coefficient levels by convolution.

## Theorem

Write $m=2k+\epsilon$ with $\epsilon\in\{0,1\}$.

* Over every field, geometric rank and slice rank coincide and equal $2kf+\epsilon\tau$.
* Over an algebraic closure, for any choice of the output slot, the number of irreducible components of largest dimension of the bilinear zero locus is a polynomial in $k$ for each parity, of degree exactly $D$ for $k\ge1$. The proof gives both polynomials explicitly.
* Over any fixed finite field of order $q$ the analytic rank satisfies, for positive constants $C_\epsilon$ and $k\to\infty$,

$$
\operatorname{AR}_q(T_{2k+\epsilon})
=2kf+\epsilon\tau-D\log_q k-\log_q C_\epsilon+O(1/k).
$$

Thus the slope recovers the fractional optimum, the odd geometric correction recovers the integral optimum, and the logarithmic term recovers the dimension of the optimal face. For a triangle of unit weights the common geometric and slice rank is $\lceil 3m/2\rceil$, and $D=0$. For a single unweighted edge these ranks are $m$ and $D=1$. Its bias is exactly $q^{-m}(1+m(1-q^{-1}))$.

## The geometric and counting identities

Call $a\in\{0,\ldots,m\}^V$ an $m$-cover if $a_u+a_v\ge m$ on every edge. Its cost is $w\cdot a$. Write $g_m$ for the minimum cost.

Geometric rank is the codimension over an algebraic closure of the locus in the first two slots where the contraction with the third slot is zero. Name the three colours $X,Y,Z$ in this order. Stratify the first two slots by the valuations $a_v$ of the vectors on $X,Y$, meaning the smallest component valuation, with zero assigned $m$. The vertex restrictions have total codimension $\sum_{X\cup Y}w_v a_v$. The equations from private matrices in the third slot enforce exactly the cover inequalities on $X$–$Y$ edges, since $(u,v)\mapsto\ell(uv)$ is perfect on $A$ by the reverse monomial basis.

For every $z\in Z$ the remaining equation is the vanishing of the sum of the incident private matrices applied to their endpoint vectors, with transpose where needed. The image as these matrices vary is $(t^{b_z}A)^{w_z}$, where $b_z$ is the smallest neighbour valuation or $m$ for an isolated vertex. Indeed one entry of minimal valuation generates the ideal and can be used independently in each row. These equations use disjoint matrix variables for different $z$. Each contributes codimension $w_z(m-b_z)$. This is exactly the cost of the smallest feasible choice $a_z=m-b_z$.

The vertex stratum is an open subset of a linear space and the matrix kernels form a vector bundle there by constant rank, as one sees by solving on nonzero minors. Each nonempty stratum is therefore irreducible. Its codimension is the cost of its completed cover. All optimal covers use the smallest possible $Z$ entries by positivity. The largest strata have distinct closures, since two disjoint locally closed dense subsets of an irreducible variety cannot both be open in it. In a finite stratification these closures give precisely the components of largest dimension. This proves geometric rank $g_m$ and identifies the desired component count with the number of optimal covers.

An $m$-cover gives a slice decomposition with at most its cost in slices. Set the first $a_v$ vector coefficients at every vertex to zero. The whole form then vanishes, so every surviving monomial of the original polynomial uses a selected scalar coordinate. Group by one such coordinate. Conversely, if a slice decomposition uses $s_X,s_Y,s_Z$ slices in the respective slots, kill the corresponding linear forms in the first two slots. The contraction now lies in a space of dimension at most $s_Z$, so its vanishing imposes at most $s_Z$ further equations. They have a common zero at the origin and their codimension is at most their number by the height theorem. Thus geometric rank is at most slice rank, proving equality.

Over $\mathbb F_q$ average a nontrivial additive character of $T_m$ over all private matrices first. Orthogonality and the perfect pairing enforce the cover constraints on all three colours. The valuations of the vertex vectors are independent, so the bias, whose negative base-$q$ logarithm is analytic rank, equals

$$
B_m=\sum_{a\text{ an }m\text{-cover}} q^{-w\cdot a}
\prod_{v:a_v<m}(1-q^{-w_v}).
\tag{1}
$$

## Peeling the two outer levels

The unique 0-cover is the zero vector. For $m\ge2$ put $b_v=0$ if $a_v=0$, $b_v=2$ if $a_v=m$, and $b_v=1$ otherwise. Then $b$ is a 2-cover and $a-b$ an $(m-2)$-cover. Indeed a zero forces every neighbour to be maximal, a maximal entry remains maximal after subtraction, and on an edge with both entries interior the sum drops by two. Conversely covers add. Hence $g_{2k+\epsilon}=k g_2+\epsilon\tau$.

In fact $g_2=2f$. Every extreme point of $P$ has entries in $\{0,1/2,1\}$. On the strictly fractional vertices keep the tight edges. None of these vertices has a tight edge to an integral vertex. A bipartite component, including an isolated vertex, would allow a small perturbation of opposite signs on its two parts in either direction. Hence each component contains an odd cycle forcing the value $1/2$ throughout. This proves the claim by linear optimization on a compact polytope.

## Counting components by chains

Order the 2-covers by $b\preceq b'$ when every 0 or 2 of $b$ persists in $b'$. Repeated peeling gives a weakly increasing chain of $k$ terms. In odd length one appends a 1-cover $c$ with $b_k\preceq 2c$. Conversely add the terms of the chain, including $c$ once if present. This inverts peeling. Indeed a 1 in the first term yields a strictly interior sum and a 0 or 2 yields the corresponding endpoint. The cost is optimal exactly when every term is optimal for its own length.

Write $\mathcal H$ for the optimal 2-covers. For $b\in\mathcal H$ put $p_0(b)=1$ and let $p_1(b)$ count the optimal 1-covers $c$ with $b\preceq 2c$. Both numbers are positive. To see this, let $A_2,A_0$ be the 2 and 0 sets of $b$, and let $C$ be any minimum vertex cover. Force all of $A_2$ in and $A_0$ out. This remains a cover since neighbours of $A_0$ belong to $A_2$. Its cost change is

$$
w(A_2\setminus C)-w(A_0\cap C)\le0.
$$

Indeed changing $b$ to 1 on these two differences gives a feasible 2-cover. Every neighbour in $A_0$ of a decreased vertex must lie in $C$. Optimality of $b$ now gives the displayed inequality.

For $k\ge1$ the component polynomial is therefore

$$
N_\epsilon(k)=
\sum_{b_1\prec\cdots\prec b_j\text{ in }\mathcal H,\ j\ge1}
p_\epsilon(b_j)\binom{k-1}{j-1}.
\tag{2}
$$

The binomial counts positive repetition lengths. The largest degree in this sum is $D$. Indeed $N_0(k)$ counts lattice points of $k$ times the doubled optimal face. This is an integral polytope by half-integrality. It contains a simplex on $D+1$ affinely independent integral vertices, giving at least $\binom{k+D}{D}$ points by taking integer combinations with coefficients summing to $k$. Projection onto $D$ suitable coordinates is injective on its affine span and gives at most $(2k+1)^D$ points. Positivity in (2) now proves that the longest chain has $D+1$ terms and both degrees are $D$.

## The bias has a pole of exact order $D+1$

Use all strict nonempty chains of 2-covers, allowing suboptimal terms. For a strict chain with first term $a$ and last term $b$, a coordinate of the total is maximal exactly when $a_v=2$. Indeed all subsequent terms must then be 2 and in odd length $c_v=1$ is forced. Put

$$
J_0(a,b)=\prod_{v:a_v\ne2}(1-q^{-w_v}),\qquad
J_1(a,b)=J_0(a,b)\sum_{c\mid b\preceq 2c}q^{\tau-w\cdot c},
$$

where the sum runs over 1-covers. Summing repetitions in (1) gives

$$
\sum_{k\ge1}q^{2kf+\epsilon\tau}B_{2k+\epsilon}z^k=
\sum_{b_1\prec\cdots\prec b_j}
J_\epsilon(b_1,b_j)
\prod_{i=1}^j\frac{zq^{2f-w\cdot b_i}}{1-zq^{2f-w\cdot b_i}} .
\tag{3}
$$

Only optimal terms produce a pole at one. They form a subchain of length at most $D+1$. A longest optimal chain contributes positively in either parity, and every other contribution to this highest order is nonnegative. All other poles are real and at least $q$. Consequently the coefficients in (3) equal $C_\epsilon k^D+O(k^{D-1})$ by partial fractions, where $C_\epsilon$ is the value at one after multiplying by $(1-z)^{D+1}$, divided by $D!$. Taking logarithms proves the asserted asymptotic.

## Lean proof of the weighted cover formula

The list repeats a vertex once per unit of weight. Given the optimal costs at lengths two and one, the theorem proves the optimal cost at every even and odd length. The geometric, counting and analytic arguments above are written proofs.

```lean
import Init

def layerCost {V : Type} (w : List V) (a : V → Nat) : Nat :=
  (w.map a).sum

def layerCover {V : Type} (E : V → V → Prop) (n : Nat) (a : V → Nat) : Prop :=
  (∀ v, a v ≤ n) ∧ ∀ u v, E u v → n ≤ a u + a v

def layerOpt {V : Type} (E : V → V → Prop) (w : List V) (n c : Nat) : Prop :=
  (∃ a, layerCover E n a ∧ layerCost w a = c) ∧
  ∀ a, layerCover E n a → c ≤ layerCost w a

theorem layerCostAdd {V : Type} (w : List V) (a b : V → Nat) :
    layerCost w (fun v => a v + b v) = layerCost w a + layerCost w b := by
  induction w with
  | nil => rfl
  | cons v w ih =>
    simp only [layerCost, List.map_cons, List.sum_cons] at *
    omega

theorem layerStep {V : Type} {E : V → V → Prop} {w : List V}
    {h n c : Nat} (hh : layerOpt E w 2 h) (hc : layerOpt E w n c) :
    layerOpt E w (n + 2) (c + h) := by
  constructor
  · obtain ⟨a, ha, ea⟩ := hc.1
    obtain ⟨b, hb, eb⟩ := hh.1
    refine ⟨fun v => a v + b v, ⟨?_, ?_⟩, ?_⟩
    · intro v
      exact Nat.add_le_add (ha.1 v) (hb.1 v)
    · intro u v e
      have := ha.2 u v e
      have := hb.2 u v e
      change n + 2 ≤ a u + b u + (a v + b v)
      omega
    · rw [layerCostAdd, ea, eb]
  · intro a ha
    let b := fun v => if a v = 0 then 0 else if a v = n + 2 then 2 else 1
    let r := fun v => a v - b v
    have point (v : V) : b v ≤ 2 ∧ r v ≤ n ∧ a v = r v + b v := by
      have := ha.1 v
      unfold r b
      split <;> try split
      all_goals omega
    have edge (u v : V) (e : E u v) : 2 ≤ b u + b v ∧ n ≤ r u + r v := by
      have hu := ha.1 u
      have hv := ha.1 v
      have he := ha.2 u v e
      unfold r b
      repeat' first | omega | split
    have hb := hh.2 b ⟨fun v => (point v).1, fun u v e => (edge u v e).1⟩
    have hr := hc.2 r ⟨fun v => (point v).2.1, fun u v e => (edge u v e).2⟩
    have eq : a = fun v => r v + b v := funext fun v => (point v).2.2
    rw [eq, layerCostAdd]
    exact Nat.add_le_add hr hb

theorem graphJetOptimum {V : Type} (E : V → V → Prop) (w : List V)
    (h t : Nat) (hh : layerOpt E w 2 h) (ht : layerOpt E w 1 t)
    (k : Nat) :
    layerOpt E w (2 * k) (k * h) ∧
    layerOpt E w (2 * k + 1) (k * h + t) := by
  induction k with
  | zero =>
    simp only [Nat.mul_zero, Nat.zero_mul, Nat.zero_add]
    refine ⟨⟨⟨fun _ => 0, ⟨fun _ => Nat.le_refl _, fun _ _ _ => Nat.le_refl _⟩, ?_⟩,
      fun _ _ => Nat.zero_le _⟩, ht⟩
    clear hh ht
    induction w with
    | nil => rfl
    | cons v w ih => simp [layerCost] at * <;> assumption
  | succ k ih =>
    rw [Nat.mul_succ 2 k, Nat.succ_mul k h]
    constructor
    · exact layerStep hh ih.1
    · rw [show 2*k+2+1 = 2*k+1+2 by omega, show k*h+h+t = k*h+t+h by omega]
      exact layerStep hh ih.2
```
