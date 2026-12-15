# What a coalition learns from a pure tensor state

Give each site of a finite set $V$ a finite-dimensional complex Hilbert space. Encode a world $x$ by a unit vector $\psi_x$ in their tensor product. An encoding is **exact** for partitions $\pi_S$ of the worlds if the reduced density matrices on $S$ are identical within each cell of $\pi_S$ and have orthogonal supports across different cells. There is no purifying system outside $V$.

Arbitrary monotone systems of finite observations admit such an encoding in one local unitary orbit, preserving adaptive decision costs. For independent messages unlocked by prescribed subsets we also get sharp storage bounds. One bit on each of $k$ different pairs through a site forces dimension $2^k$ there. The same $k$ bits on a single pair need only $\lceil 2^{k/2}\rceil$.

## 1. Realizing an observation system

Assume finitely many worlds, at least one. Necessarily the empty set sees one cell and $\pi_T$ refines $\pi_S$ when $S\subseteq T$. Indeed tracing out more parties preserves equality.

For nonempty $S$, intersect the equivalence relations for all strict subsets to obtain a partition $\tau_S$. Let $r_S$ be the maximum number of $\pi_S$ cells in any one $\tau_S$ cell. Number the finer cells separately in each coarse cell starting at zero. Denote the number by $a_S(x)$. Use on $S$ the factor

$$
r_S^{-1/2}\sum_{z=0}^{r_S-1}
   \exp(2\pi i a_S(x)z/r_S)\bigotimes_{i\in S}|z\rangle_i .
$$

Tensor all factors together on distinct registers. A completed factor reveals its number in an orthonormal basis. Every proper nonempty part has a uniform diagonal mixture independent of that number. By induction the numbers completed within $T$ determine exactly its cell, since the smaller ones determine its $\tau_T$ cell. All vectors are related by one-site diagonal unitaries, so all cut spectra coincide. One may even use the same initial state for every system on given worlds and sites by using the number of worlds as every register dimension.

The smaller sizes above are coordinatewise optimal among products of such phase factors, multiplying sizes at the same subset. Within a largest coarse cell all strictly smaller factors have constant label by exactness. Larger or incomparable factors reveal nothing on $S$. Hence at least $r_S$ joint labels must be available on exactly $S$.

**Decision consequence.** Start empty, acquire sites or batches at publicly specified costs, retain the acquired systems and choose acquisitions classically. Allow arbitrary quantum instruments with finite classical outcomes, memory and a finite horizon. For this construction every attainable joint law of acquisitions and answers conditional on each world is attainable with a classical randomized policy observing the successive cells, and conversely.

Indeed a fixed transcript probability through the next outcome is a linear functional of the reduced state on the sites acquired so far. Compose the trace-nonincreasing maps for that branch, extending by the identity on later acquisitions. The conditional next-outcome law is therefore determined by the current cell and transcript, by division on positive-probability histories. Sample those laws classically. In the other direction measure each factor when first completed, leaving other factors untouched. This simulates the classical observer on one copy. The result covers arbitrary answer relations and expected or worst-case prices. For exact answers and a hard budget one may fix the random choices since finitely many probability-one events have probability-one intersection. Coherent superpositions of acquisition choices are outside this model.

For example, put one bit on each pair joining a common site to a leaf. Ask for the data bit selected by $m$ address bits among $2^m$ data bits. Charge one per leaf and zero for the common site. The adaptive price is $m+1$ and the fixed price is $m+2^m$. Reading the address and then the selected bit suffices. At a successful transcript with $u$ unread address bits, all $2^u$ possible selected data bits must have been read. Thus the cost is at least $m-u+2^u$. For a fixed set, omission of any one bit permits two indistinguishable inputs with different answers.

## 2. Independent messages

Let each distinct hyperedge $E\subseteq V$ of size at least two have a message of alphabet size $q_E$. All combinations are allowed. The partition at $S$ records precisely the messages for $E\subseteq S$. Fix $i$, let $J$ be its neighbors by two-element edges, put $p_j=q_{\{i,j\}}$, and set

$$
L=\prod_{E\ni i,\ |E|\ge3}q_E,\qquad
c(p)=\min_{m\in\mathbb Z_{\ge1}}\max(m,p/m).
$$

**Theorem.** In any exact pure encoding, the rank $r_i$ of the one-site density matrix satisfies

$$
r_i\ \ge\ L\prod_{j\in J} c(p_j)\ \ge\ L\prod_{j\in J}\sqrt{p_j}.
$$

There is a simultaneous construction with local dimensions $L\prod_j\lceil\sqrt{p_j}\rceil$ at every site, using its own parameters. This is optimal whenever every pair alphabet satisfies $p\ge b(b-1)$ for $b=\lceil\sqrt p\rceil$, since then $c(p)=b$. In particular it is optimal for independent bits and for square alphabets. For arbitrary alphabets, encoding $N$ independent instances together gives the exact limiting minimum log dimension per instance

$$
\log L+\tfrac12\sum_{j\in J}\log p_j.
$$

Even $N$ attains this rate exactly. The lower bound imposes no factorization of the physical registers.

**Construction.** Use the phase factors above for edges of size at least three, with the message itself as the label. On a pair use $p$ of the $b^2$ orthonormal states

$$
b^{-1/2}\sum_{z=0}^{b-1}e^{2\pi i a z/b}|z\rangle|z+h\bmod b\rangle,
\qquad 0\le a,h<b.
$$

Each side alone is maximally mixed. Apply the bounds to alphabet sizes raised to the $N$th power for the rate statement.

### Why the third participant changes the cost

Fix the messages away from $i$. Write $\psi$ for one reference vector. The reduction off $i$ is constant as the incident messages vary. Hence every vector is $U_x\psi$ for a unitary on $i$, with $U_0=1$ for the reference. This follows by expanding purifications in an eigenbasis of the common reduction and matching the resulting orthogonal vectors. The one-site reduction $\rho$ at $i$ is also constant. Restrict to its support $H$, where the $U_x$ act unitarily. The map $M\mapsto M\psi$ on operators on $H$ is injective since its squared norm is $\operatorname{Tr}(\rho M^*M)$.

For every change $x\to y$ of exactly one message $E$ form the unitary $D=U_x^*U_y$. For **each** $j\in E$ other than $i$ there is a unitary $F$ on $j$ with $F\psi=D\psi$. Indeed the reduction off $j$ agrees between $x$ and $y$, so $F U_x\psi=U_y\psi$, and $F$ commutes with $U_x$. This works at every background assignment.

If two changes $D,D'$ have copies $F,G$ on distinct remote sites, then

$$
DD'\psi=GF\psi=FG\psi=D'D\psi .
$$

Injectivity gives commutation on $H$. Inverses come from reverse changes. Every change on an edge of size at least three is consequently central in the unital star algebra generated by all changes. Pair changes for distinct partners commute with one another. Products along paths telescope, so every $U_x$ belongs to this algebra.

### Counting orthogonal states within a block

Split $H$ orthogonally into irreducible blocks $H_a$ for the generated star algebra. In a block, central changes act by scalars, and the pair algebras act as separate full matrix factors of sizes $m_{aj}\ge1$, with

$$
\dim H_a=\prod_{j\in J}m_{aj}.
$$

Here is a justification. A finite-dimensional unital star algebra admits an orthogonal decomposition of the identity into minimal projections by splitting until no further split is possible. A minimal corner is scalar by spectral decomposition of its self-adjoint elements. Between two minimal projections a nonzero corner element is a scalar multiple of a partial isometry onto the other range, by applying this fact to both squared moduli. Such a corner has dimension one by composition with the adjoint. Nonzero corners thus group the projections into equivalence classes, each yielding matrix units by choosing isometries from one fixed range. For one pair algebra on $H_a$ there can be only one class, since class sums commute also with all other generators. It therefore acts as full matrices tensored with an identity. Its commutant acts on the multiplicity space, as seen from the matrix units. Repeat with the other partners. The last multiplicity is one by irreducibility.

Let $w_a$ be the squared norm of the projection of $\psi$ to $H_a$ on site $i$. The weights sum to one. For any $B\subseteq J$ vary all the large incident edges and only the pairs in $B$ from the reference. The resulting $L\prod_{j\in B}p_j$ vectors are orthonormal by exactness on $V$. Their projections to this block have squared norm $w_a$ each since all the unitaries preserve the block. By telescoping along paths using only the varied coordinates, those projections lie in the span obtained by applying the matrix factors in $B$ to the projected reference vector. This span has dimension at most $\prod_{j\in B}m_{aj}^2$. Bessel's inequality gives

$$
Lw_a\le\prod_{j\in B}(m_{aj}^2/p_j).
$$

Choose $B$ separately in each block to include precisely the partners with $m_{aj}^2<p_j$. It follows that

$$
\dim H_a\ge Lw_a\prod_j\max(m_{aj},p_j/m_{aj})
          \ge Lw_a\prod_j c(p_j).
$$

Summing proves the claim. The integrality of the individual matrix sizes forces a larger cost for distinct binary partners than rounding just the final square root would suggest.

## Scope and context

The classical secret and quantum share distinction and two-party dense coding example appear in [Gottesman, On the Theory of Quantum Secret Sharing](https://arxiv.org/abs/quant-ph/9910067). For general access structures see [Marin and Markham](https://arxiv.org/abs/1205.4182). The condition here specifies the entire joint view for every coalition. The lower bound uses purity essentially. We do not determine the one-copy optimum for all nonsquare alphabets.

## A formal commutation lemma

The following Lean 4.33.0 lemma treats a family where each pair has commuting remote representatives on the reference vector. It proves commutation on the generated orbit. The base calculation above only needs the representatives for the particular pair under consideration. The full lemma applies, for example, to the family of large-edge changes. The dimension argument and the quantum statements are written proofs.

~~~lean
import Init

theorem remoteCopiesCommute {X I : Type} (v : X) (T : I → X → X)
    (h : ∀ i j, ∃ f g : X → X, f v = T i v ∧ g v = T j v ∧
      (∀ k x, T k (f x) = f (T k x)) ∧
      (∀ k x, T k (g x) = g (T k x)) ∧ f (g v) = g (f v)) :
    ∀ (w : List I) (i j : I),
      T i (T j (w.foldl (fun x k => T k x) v)) =
      T j (T i (w.foldl (fun x k => T k x) v)) := by
  have base : ∀ i j, T i (T j v) = T j (T i v) := by
    intro i j
    obtain ⟨f,g,hf,hg,cf,cg,e⟩ := h i j
    calc
      T i (T j v) = T i (g v) := by rw [hg]
      _ = g (T i v) := cg i v
      _ = g (f v) := by rw [hf]
      _ = f (g v) := e.symm
      _ = f (T j v) := by rw [hg]
      _ = T j (f v) := (cf j v).symm
      _ = T j (T i v) := by rw [hf]
  have pass : ∀ (w : List I) (x : X) (f : X → X), (∀ k y, T k (f y) = f (T k y)) →
      w.foldl (fun y k => T k y) (f x) = f (w.foldl (fun y k => T k y) x) := by
    intro w
    induction w with
    | nil => intros; rfl
    | cons a w ih =>
      intro x f c
      rw [List.foldl_cons, List.foldl_cons, c a x]
      exact ih _ f c
  intro w
  induction w with
  | nil => exact base
  | cons a w ih =>
    intro i j
    obtain ⟨f,_,hf,_,cf,_,_⟩ := h a a
    simp only [List.foldl_cons, ← hf, pass w v f cf, cf, ih i j]
~~~
