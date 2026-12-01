# Reading tensor orientation from three coupled pairings over F₃

The unrestricted reduction to ordinary tensor isomorphism remains open. We prove a deterministic polynomial-time ordinary-TI decision reduction on a recognizable class where all three dimensions can grow and where none of the large subspaces needs a chosen transported basis. The reduction uses one ordinary TI instance even for logarithmic codimension. The proofs are by hand.

## Recognizable input class

Use trilinear forms T on V₁×V₂×V₃ in fixed coordinate bases. The transport convention is T′(f₁x,f₂y,f₃z)=T(x,y,z). Converting to the covariant tensor convention inverts or dualizes the maps and preserves the determinant-one condition.

Fix a constant C and let L denote dense input length. For each input there are intrinsic subspaces Wᵢ of common positive even dimension d and nonzero quotients Qᵢ=Vᵢ/Wᵢ of dimension rᵢ≤C log L. Assume:

1. T vanishes on W₁×W₂×W₃.
2. Every nonzero vector of Qᵢ induces a pairing of Wⱼ and Wₖ of rank greater than rⱼ+rₖ by taking a lift in slot i. The pairing is independent of the lift by the first condition.
3. d>max(r₁+r₂,r₁+r₃,r₂+r₃).
4. At least one triple of nonzero quotient vectors yields three perfect pairings and an alternating form Q on W₁ as follows. Write M for the resulting pairing matrix on W₁×W₂, N on W₂×W₃, and P on W₁×W₃. Set Q=P N⁻¹ Mᵗ. This expression is coordinate covariant on W₁. It is automatically invertible.

One may fix r₁=r₂=r₃=1. The theorem also permits logarithmic codimension in every mode, with d selected by trying all possible values in increasing order and using the first one that satisfies the conditions. This rule is invariant under ordinary equivalence because each candidate subspace is an intrinsic rank locus. Inputs with different selected dimensions cannot be ordinarily equivalent. A promised source suffices. Any ordinary isomorphic target necessarily has the same promise with its transported subspaces.

### Recovering the three subspaces

For x∈Wᵢ, the contraction of T at x has a zero Wⱼ×Wₖ block, hence rank at most rⱼ+rₖ. For x outside Wᵢ, that block has rank greater than rⱼ+rₖ. The subspace Wᵢ is therefore exactly the rank-at-most-(rⱼ+rₖ) set. In particular, a rank test on a difference tests whether two vectors have the same quotient image.

This allows polynomial-time recognition without scanning Vᵢ. In a basis scan maintain representatives of all linear combinations of quotient basis vectors recovered so far. For a new basis vector, test its differences from the representatives. If one difference is low-rank, save that vector minus its matched representative as a relation. Otherwise add it as a new quotient basis vector and extend the representatives by its three scalar multiples. Abort if more than rᵢ quotient basis vectors would be needed. On a promised input the saved relations span Wᵢ by elimination. On arbitrary input perform a final direct verification of dimension, vanishing on W₁×W₂×W₃ and the rank bounds on all three lists of nonzero quotient vectors. This ensures sound recognition even if the low-rank set was not a linear subspace. Finally verify the nonempty perfect-pairing and alternating-form condition by checking candidate quotient triples. Each list has at most 3^rᵢ vectors, and there are three modes.

## Exact determinant recovery

Choose adapted bases in source and target, putting a basis of Wᵢ ahead of lifts of a quotient basis in each mode. Let Δᵢ and Δ′ᵢ be the corresponding frame determinants in the raw bases. Fix one source quotient triple that supplies alternating Q. For a proposed image of this triple in the target form its matrices M′,N′,P′ and Q′. Any genuine transporter induces maps Aᵢ on Wᵢ and Hᵢ on Qᵢ. The three pairing equations for that transporter are

    A₁ᵗ M′ A₂ = M
    A₂ᵗ N′ A₃ = N
    A₁ᵗ P′ A₃ = P.

Eliminating A₂,A₃ gives A₁ᵗQ′A₁=Q by multiplying the third equation, the inverse of the second, and the transpose of the first. Hence Q′ must be alternating. Pfaffian congruence fixes the first determinant exactly. The first and third pairing equations then determine the other two:

    det A₁ = Pf(Q) / Pf(Q′)
    det A₂ = det M / (det M′ · det A₁)
    det A₃ = det P / (det P′ · det A₁).

It follows that det fᵢ = (Δ′ᵢ/Δᵢ) det Aᵢ det Hᵢ. This is an identity for every actual transporter. It accounts for the simultaneous action on the three paired spaces. The Pfaffian is obtained in polynomial time by alternating elimination. [Pfaffian congruence and classical tensor actions](https://arxiv.org/html/2306.03135v2)

## One ordinary comparison

Let Ω(T) be the set of ordered nonzero quotient triples for which all three pairings are invertible and Q is alternating. A genuine transporter induces a bijection Ω(T)→Ω(T′), by the three pairing equations and their reverse. The set is nonempty and of polynomial size. For each u∈Ω(T) define three nonzero scalars in the chosen adapted frames:

    h₁(T,u)=Pf(Q)
    h₂(T,u)=det M / Pf(Q)
    h₃(T,u)=det N · Pf(Q) / det M
    bᵢ(T,u)=hᵢ(T,u) / Δᵢ.

The determinant of Aᵢ is hᵢ(T,u)/hᵢ(T′,Hu), using the first two pairing equations for i=3. Thus the necessary and sufficient condition for the actual transporter to be determinant one in mode i is

    det Hᵢ · bᵢ(T,u) = bᵢ(T′,Hu).

Keep the full trilinear input tensor and the three quotient projections. Add the split algebra with coordinate idempotents e_u indexed by Ω(T). Its unital automorphisms permute these idempotents. For each i add the linear map e_u↦uᵢ into Qᵢ. With the quotient projections, these arrows force the idempotent permutation to be precisely the one obtained from the original transporter's quotient maps. Add the exterior algebra of Qᵢ, linked to Qᵢ in degree one, and the arrow from the split algebra sending e_u to bᵢ(T,u) times the top exterior basis vector. Because degree one generates its exterior algebra as a unital algebra, a lift acts on the top degree by det Hᵢ. Preservation of this last arrow is exactly the displayed condition. Every determinant-one transporter extends to all these data. Conversely preservation of the arrows, applied to any u in the nonempty list, forces all three original determinants to equal one.

The split algebra has dimension |Ω(T)|≤3^(r₁+r₂+r₃), and the exterior algebras have dimension 2^rᵢ. All are polynomial in dense input length. Even their dense structure tables have polynomial size. There is a fixed number of named spaces and tensors of order at most three. The tensor-system encoding turns this into one ordinary TI instance. This proves a deterministic polynomial-time many-one reduction, including for even ambient dimensions. [Tensor-system encoding, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4.Thmtheorem1)

### The hyperplane case uses one ordinary query

Suppose all rᵢ=1 and d=2m. Fix one generator on each quotient at each endpoint, and write Δ=Δ₁Δ₂Δ₃. Let

    F(T)=Δ / (det N · Pf(Q)).

Define F(T′) from the target generators and frames. If sᵢ is the multiplier of the i-th quotient map in these bases, the preceding formulas give

    (det f₁)(det f₂)(det f₃)=(F(T′)/F(T)) · (s₁s₂s₃)^(m+1).

In fact det A₂ det A₃=det N / det N′ because d is even. The matrices at the images of the source quotient generators give Q′ multiplied by s₂s₃/s₁. Thus det A₁ acquires a factor (s₁s₂s₃)^m over F₃ by the Pfaffian scaling law. The final factor s₁s₂s₃ comes from the quotient maps.

Since each original dimension is odd, any transporter with positive product can be made determinant one in all modes by multiplying the three maps by signs of product one. Such signs stabilize every trilinear form. If m is odd, the quotient factor disappears. Compare the two F values and use one ordinary TI query if they agree. If they differ, output a fixed ordinary no-instance. If m is even, put a trilinear form on the three quotient lines with coefficient F(T) on the chosen generators, and analogously on the target. Include this form, the three quotient projections and the original tensor in the fixed tensor-system encoding. Preservation of the quotient form imposes the required equation (s₁s₂s₃)F(T′)=F(T). This gives one ordinary comparison for every pair in the stated class.

For a concrete family take M=N=I and P any invertible alternating matrix, and set all terms with two or more quotient factors to zero. Then Q=P. With odd m, every automorphism has positive determinant product. Reframing just one original mode by a determinant-negative change gives another form in the same ordinary orbit whose F value has the opposite sign. The ordinary-TI reduction correctly separates these two special-linear classes. Arbitrary terms with two or more quotient factors are allowed in the theorem, so the determinant argument need not infer them from the three pairings.

For growing codimensions, let E/F₃ be a finite field extension, take Wᵢ=E^(2k) as F₃-spaces, and take Qᵢ to be any F₃-subspaces of E containing 1. Use trace of q times the ordinary E-dot pairing for M(q),N(q) and trace of q times a standard E-symplectic form for P(q). Every nonzero q gives a perfect pairing by the nondegeneracy of the field trace. At q=1 the two dot matrices are equal and symmetric, so Q=P(1) is alternating. Choose 2k[E:F₃] above the required rank threshold. This realizes the hypotheses with growing mode sizes and growing rᵢ.

## Scope and other routes

The classification is a sufficient ordinary-TI result for the stated pairing class. We did not construct a sign-preserving map from arbitrary inputs into this class. The generalized theorem uses three simultaneously transported pairings to extract the large-space orientation, building on the project’s use of Pfaffians, marked quotient spaces, and small exterior algebras. The proof is informal and was independently checked by hand. No computational experiments or Lean checks were run.

The parallel search also considered algebraic representations, Galois descent, and pair-dependent comparisons. The ordinary descent data alone carry both determinant signs. The hyperbolic embedding carries both signs as well, with the sign encoded by the spinor norm. A coherent bounded-order polynomial-size tensor presentation faces a direct restriction from the even diagonal sign subgroup: weights are indexed by subsets of the coordinates modulo complement, and the Weyl permutations force large weight orbits if some support is large. Small supports consequently extend to full diagonal signs in every low-order relation. The argument concerns coherent lifts and does not preclude a pair-dependent construction. The scoped result above avoids the need for any universal orientation gadget. [Open question on classical-group tensor isomorphism](https://link.springer.com/content/pdf/10.1007/s00037-026-00294-x.pdf#page=45)
