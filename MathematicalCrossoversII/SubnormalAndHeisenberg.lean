import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Group
import Mathlib.Tactic.Ring

namespace RandomGhStructureRoundTwo

variable {G H : Type*} [Group G] [Group H]

/-- A chain in which each subgroup is normalized by the next. -/
inductive ConjugationChain (P : Subgroup G) : Subgroup G → Prop
  | base : ConjugationChain P P
  | step {S T : Subgroup G} :
      ConjugationChain P S → S ≤ T →
      (∀ t ∈ T, ∀ s ∈ S, t * s * t⁻¹ ∈ S) →
      ConjugationChain P T

theorem ConjugationChain.le {P T : Subgroup G} (h : ConjugationChain P T) : P ≤ T := by
  induction h with
  | base => exact le_rfl
  | step _ hST _ ih => exact ih.trans hST

theorem agree_on_subnormal_chain {P T : Subgroup G} (chain : ConjugationChain P T)
    (f g : G →* H) (hP : ∀ p ∈ P, f p = g p) (hsurj : ∀ x : H, ∃ p ∈ P, f p = x)
    (hcenter : ∀ x : H, (∀ y : H, x * y = y * x) → x = 1) :
    ∀ t ∈ T, f t = g t := by
  induction chain with
  | base => exact hP
  | @step S T chain _ hconj ih =>
    intro t ht
    have hdiff : (g t)⁻¹ * f t = 1 := by
      apply hcenter
      intro y
      obtain ⟨p, hp, rfl⟩ := hsurj y
      have hpt : t * p * t⁻¹ ∈ S := hconj t ht p (chain.le hp)
      have hc := ih _ hpt
      simp only [map_mul, map_inv, ← hP p hp] at hc
      calc
        _ = (g t)⁻¹ * (f t * f p * (f t)⁻¹) * f t := by group
        _ = (g t)⁻¹ * (g t * f p * (g t)⁻¹) * f t := by rw [hc]
        _ = _ := by group
    calc
      _ = g t * ((g t)⁻¹ * f t) := by group
      _ = _ := by rw [hdiff, mul_one]

theorem centralizer_recovers_coset (x y : H)
    (hconj : ∀ z : H, x * z * x⁻¹ = y * z * y⁻¹) :
    ∀ z : H, (y⁻¹ * x) * z = z * (y⁻¹ * x) := by
  intro z
  calc
    _ = y⁻¹ * (x * z * x⁻¹) * x := by group
    _ = y⁻¹ * (y * z * y⁻¹) * x := by rw [hconj]
    _ = _ := by group

def heisenbergPair {A : Type*} [CommRing A] (u v : A × A) : A :=
  u.1 * v.2 - v.1 * u.2

/-- Even without linearity hypotheses, an endomorphism sliding to the output
of this determinant pairing must act by one scalar in both components. -/
theorem heisenberg_centroid {A : Type*} [CommRing A]
    (L : A × A → A × A) (C : A → A)
    (h : ∀ u v, heisenbergPair (L u) v = C (heisenbergPair u v)) :
    (∀ x, C x = C 1 * x) ∧ (∀ u : A × A, L u = (C 1 * u.1, C 1 * u.2)) := by
  have hunit : (L (1, 0)).1 = C 1 := by
    simpa [heisenbergPair] using h (1, 0) (0, 1)
  have hscale : ∀ x, C x = C 1 * x := by
    intro x
    simpa [heisenbergPair, hunit] using (h (1, 0) (0, x)).symm
  refine ⟨hscale, fun u => Prod.ext ?_ ?_⟩
  · have hx := h u (0, 1)
    simp only [heisenbergPair, mul_one, zero_mul, sub_zero] at hx
    exact hx.trans (hscale u.1)
  · have hy := h u (1, 0)
    simp only [heisenbergPair, mul_zero, one_mul, zero_sub] at hy
    rw [hscale (-u.2), mul_neg] at hy
    exact neg_injective hy

theorem heisenberg_scalar_slides {A : Type*} [CommRing A] (c : A) (u v : A × A) :
    heisenbergPair (c * u.1, c * u.2) v = c * heisenbergPair u v ∧
    heisenbergPair u (c * v.1, c * v.2) = c * heisenbergPair u v := by
  constructor <;> unfold heisenbergPair <;> dsimp <;> ring

#print axioms agree_on_subnormal_chain
#print axioms centralizer_recovers_coset
#print axioms heisenberg_centroid
#print axioms heisenberg_scalar_slides

end RandomGhStructureRoundTwo

/-!
# Exact extension counts from a subnormal anchor

Let \(G,H\) be finite groups given by Cayley tables, let \(P\le G\) be subnormal, and let \(\alpha:P\twoheadrightarrow H\) be specified. Let \(N\triangleleft H\) be specified with \(H/N\) centerless. One can count all extensions of \(\alpha\) to \(G\), find one when the count is positive, and impose additional point values in the same algorithm, in deterministic polynomial time under any of the following conditions.

- \(N\) is abelian.
- \(|[N,N]|\) is bounded by a fixed constant, or \([N,N]\) is abelian with bounded generator rank.
- \(N\) has class at most two, and for every primary component \(B=([N,N])_p\), each simple constituent \(T\) of \(\operatorname{Soc}(B)\) has multiplicity at most \(c\dim_{\operatorname{End}_Q(T)}T\), for one fixed \(c\), where \(Q=H/N\) acts by conjugation.

There is no bound on the number of generators of \(H\) or the subnormal depth. Every extension is onto because it restricts to \(\alpha\).

## Recover the quotient once

One can construct the subnormal chain without searching subgroup lattices. Starting at \(G\), repeatedly take the normal closure of \(P\) inside the current subgroup. If a subnormal chain exists, the successive closures lie in the successive members of a given descending chain from \(G\) to \(P\). All strict decreases halve the subgroup order or more, and a plateau above \(P\) rejects subnormality. Compute each closure by generating from the conjugates of \(P\) in the current subgroup.

Project \(\alpha\) to \(Q=H/N\). Suppose a surjection \(\beta:S\twoheadrightarrow Q\) has been recovered on one member of the subnormal chain and \(S\triangleleft T\) is the next step. For every \(t\in T\), test all \(q\in Q\) against
\[
q\,\beta(s)\,q^{-1}=\beta(tst^{-1})\quad(s\in S).
\]
Two successful values differ by an element centralizing \(\beta(S)=Q\), so there is at most one. Check the resulting map is a homomorphism extending the preceding map. A genuine extension forces every successful entry, so rejection at any step rules it out. Otherwise the resulting map \(\psi:G\to Q\) is the unique possible quotient of an extension. It is onto. All table scans take polynomial time.

If \(N\) is abelian, use a section of \(H\to Q\) and one variable in \(N\) for each source element. The section multiplication and conjugation action express the homomorphism condition as an affine additive system. The prescribed point values, including every value on \(P\), are extra affine equalities. Smith normal form counts the solutions and gives one when consistent.

In particular take \(N=Z_\infty(H)\), the terminal upper central subgroup. Its quotient is centerless, so the first condition applies whenever the hypercenter is abelian. For a perfect \(H\), the hypercenter equals the center: if \(x\) is central modulo \(Z(H)\), the central commutators \(y\mapsto[x,y]\) form a homomorphism to \(Z(H)\). Perfection makes this map trivial, so the series stabilizes after one step.

## Recover the remaining classes by pinned commutators

Put \(L=\ker\psi\), \(D=[L,L]\), and \(N'=[N,N]\). Every extension \(f\) sends \(L\) onto \(N\), and hence gives a surjection \(b=f|_D:D\to N'\). Enumerate a list of candidates for \(b\) containing all such restrictions. Fix one \(b\). For every \(n\in N\), the anchor supplies \(u_n\in P\cap L\) with \(\alpha(u_n)=n\). For each \(l\in L\), test all \(a\in N\) against
\[
[a,n]=b([l,u_n])\quad (n\in N),
\]
using \([a,n]=ana^{-1}n^{-1}\). If the solution set is nonempty it is one coset of \(Z(N)\), since agreement on all commutators here means equality of the two induced conjugations of \(N\). Its coset is forced for any actual extension. For \(g\in G\), choose \(p_g\in P\) with \(\psi(p_g)=\psi(g)\), and multiply the recovered coset for \(gp_g^{-1}\) by \(\alpha(p_g)\) modulo \(Z(N)\). Check that the resulting candidate is a homomorphism to \(H/Z(N)\) compatible with \(\psi\). Every actual extension with this \(b\) is recovered by these steps.

Now count its lifts through the abelian normal subgroup \(Z(N)\) by the same affine congruences. Impose all anchor values, all extra point values, and the prescribed restriction \(b\) on \(D\). Each feasible lift is an extension and its \(b\) is unique. Therefore adding the counts over distinct \(b\) gives exactly the number of extensions. In contrast to counting with an unmarked generating tuple, the supplied anchor supplies all preimages once and introduces no multiplicity factor.

## Bound the candidate list

If \(|N'|\) is bounded, a generating tuple for \(D\) of length at most \(\log_2|G|\) gives polynomially many assignments into \(N'\). Propagate each assignment through the table and check it. If \(N'\) is abelian of bounded generator rank \(c\), every map factors through \(D_{\mathrm{ab}}\). From a finite abelian group \(M\) to any cyclic group there are at most \(|M|\) homomorphisms, by cyclic decomposition of \(M\). Thus there are at most \(|G|^c\) assignments across the at most \(c\) cyclic factors in \(N'\), and Smith form enumerates these maps.

For the third condition, \(Q\) acts on \(N'\) because \(N'\le Z(N)\), and the source restriction factors equivariantly through \(M=D/[L,D]\). Over \(S=\mathbb Z/p^a\) for the exponent \(p^a\) of \(B\), write \(R=S[Q]\) and reduce the \(p\)-component of \(M\) modulo \(p^a\); call the result \(M_0\). The coinduced left \(R\)-module \(J=\operatorname{Hom}_S(R,S)\) has
\[
\operatorname{Hom}_R(M_0,J)\simeq\operatorname{Hom}_S(M_0,S).
\]
The forward map evaluates at \(1\). Its inverse sends \(\ell\) to \(m\mapsto(x\mapsto\ell(xm))\), using \((rF)(x)=F(xr)\). The functor on the right is exact on finite \(S\)-modules because additive characters into \(\mathbb Q/\mathbb Z\) extend and their images here stay in the \(p^a\)-torsion. Consequently \(J\) is injective for these finite modules. For a simple \(T\), the same identity gives \(|\operatorname{Hom}_R(T,J)|=|T|\), so its multiplicity in the socle of \(J\) is \(\dim_{\operatorname{End}_Q(T)}T\). The promised bound embeds \(\operatorname{Soc}(B)\) in \(J^c\). Extend it to \(B\) by injectivity. The extension is injective because every nonzero kernel would contain a simple submodule. Therefore
\[
|\operatorname{Hom}_R(M_0,B)|\le |\operatorname{Hom}_R(M_0,J)|^c=|M_0|^c.
\]
The product over the primary components is at most \(|G|^c\). Compute the maps by additive coordinate congruences and \(Q\)-equivariance, enumerating the Smith-form solution parameters. Counts have polynomial bit length by the bound \(|H|^{|G|}\). These steps prove the claimed polynomial complexity.

This combines the centerless subnormal restriction argument with affine lifts and pinned commutator recovery. The uniqueness of the centerless extension and the centralizer identity are formalized in the accompanying Lean file. The count and complexity arguments above are written proofs.
-/
/-!
# Scalar-extension profiles and isomorphism counts of Heisenberg groups

Fix \(F=\mathbb F_q\) of odd characteristic \(p\). For a nonzero finite étale \(F\)-algebra \(A\) and extension \(K=\mathbb F_{q^d}\), put \(B=A\otimes_F K\). On \(B^2\times B\) use the product
\[
(u,z)(v,w)=(u+v,z+w+\tfrac12\beta(u,v)),
\qquad
\beta(u,v)=u_1v_2-v_1u_2,
\]
and call the group \(H(B)\). As \(d\) varies, two rank-\(m\) étale algebras give abstract groups with identical order and exponent \(p\) in each probe. The two groups are isomorphic exactly when the \(d\)-th powers of the permutations specified by the original lists of factor degrees have the same cycle type. No field structure or identification of the center is required of an abstract group isomorphism.

## Recover the whole coefficient algebra

Associativity follows by bilinearity, and the commutator is \((0,\beta(u,v))\). Evaluation against \((1,0)\) and \((0,1)\) proves that the common radical is zero, and \(\beta((a,0),(0,1))=a\) gives surjectivity. Thus the center and the commutator subgroup are both \(B\), and the quotient is \(B^2\). These are elementary abelian \(p\)-groups.

The centroid of the commutator pairs each additive map \(L:B^2\to B^2\) with an additive map \(C:B\to B\) such that \(\beta(Lu,v)=\beta(u,Lv)=C\beta(u,v)\). The first equality with the output alone forces both maps to be multiplication by \(C(1)\). Taking \(v=(0,1)\) and \(v=(1,0)\) determines both coordinates of \(Lu\) from \(C\). Taking \(u=(1,0)\), \(v=(0,a)\) gives \(C(a)=C(1)a\). Conversely all scalars satisfy both identities. Addition and composition identify this centroid, as a ring, with \(B\). A group isomorphism transports the commutator and hence transports its centroid. An algebra isomorphism of the centroids conversely gives a group isomorphism by coordinatewise application. The calculation extends the familiar centroid argument for Heisenberg groups over fields to a product of fields. [Lewis and Wilson](https://arxiv.org/abs/1010.5466)

A field factor of \(A\) of degree \(a\) over \(F\) gives \(\gcd(a,d)\) factors of relative degree \(a/\gcd(a,d)\) over \(K\). Indeed the embeddings of the original factor into an algebraic closure form a single \(q\)-Frobenius orbit of length \(a\), whose \(d\)-th power has exactly these cycles. Fields of the same order are isomorphic, and absolute degrees over \(\mathbb F_p\) are all multiplied by the same factor \([K : \mathbb F_p]\). This gives the group isomorphism criterion and a deterministic test polynomial in \(m+\log(1+d)\) for the factor-list presentation.

## Exact group-isomorphism counts and complete histograms

At a probe where the groups are isomorphic write their common algebra as \(B=\prod_s \mathbb F_{p^s}^{m_s}\) and let \(r=\dim_{\mathbb F_p}B\). The number of abstract group isomorphisms is
\[
p^{2r^2}\prod_s s^{m_s}m_s!\,
\big((p^{2s}-1)(p^{2s}-p^s)\big)^{m_s}.
\]
It is zero at all other probes. To prove the formula count automorphisms. An automorphism induces invertible linear maps \(f,g\) on the quotient and center that preserve the commutator. The induced centroid automorphism \(\sigma\) is a ring automorphism and makes \(f,g\) semilinear, by conjugating each scalar action. Remove the coordinatewise copy of \(\sigma\). The remaining \(f\) is in \(\operatorname{GL}_2(B)\), and \(g\) is multiplication by \(\det(f)\), as evaluation on the two basis vectors shows. Conversely these maps preserve the commutator. For each pair \(f,g\) the choices of group automorphism are exactly
\[
(u,z)\longmapsto(f(u),g(z)+h(u))
\]
with \(h:B^2\to B\) additive. Write any group automorphism this way by its values on \((u,0)\) and on the center. The group product and commutator identity force \(h\) to be additive, and every additive \(h\) works. This gives the factor \(p^{2r^2}\). A ring automorphism independently permutes the \(m_s\) equal-size factors and chooses one of \(s\) Frobenius automorphisms on each. Finally \(\operatorname{GL}_2(B)\) is the product of the corresponding general linear groups. This expression is compact even if binary \(d\) makes the expanded integer too large to write.

The conjugacy class-size multiset alone recovers the entire group within this family. For a quotient vector \(u\in B^2\), the centralizer index is \(|\beta(u,B^2)|\), with its field-factor contribution equal to \(1\) if that component of \(u\) is zero and \(p^s\) otherwise. Hence the enumerator by centralizer index \(p^k\), over quotient vectors, is
\[
\sum_{u\in B^2}T^{\log_p[H(B):C_{H(B)}(u,0)]}
  =\prod_s\big(1+(p^{2s}-1)T^s\big)^{m_s}.
\]
The conjugacy class-size multiset gives the same polynomial after weighting each class of size \(p^k\) by \(p^k/|Z(H(B))|\). The denominator \(|Z(H(B))|\) is the number of singleton classes. Recover \(m_s\) successively by dividing off the known lower-degree factors in the formal power series ring and reading the coefficient of \(T^s\), which is \((p^{2s}-1)m_s\).

Independently, the multiset of degrees of complex irreducible characters is complete in this family. For a single field of order \(Q\), the group has \(Q^2\) linear characters and \(Q-1\) irreducibles of degree \(Q\). The linear ones come from the quotient. To verify the other count, fix a nontrivial character \(\chi\) of the center and extend it to the abelian subgroup consisting of the first quotient coordinate and the center. Conjugation by the second coordinate \(b\) changes such an extension by \(a\mapsto\chi(ab)\). These \(Q\) twists are distinct, because multiplication by any nonzero \(b\) is onto, and exhaust the \(Q\) extensions. The subgroup is normal, so the induction inner-product formula makes induction of one extension irreducible. It has degree \(Q\). Distinct central characters produce inequivalent irreducibles, and the sum of the squared displayed degrees is \(Q^3\), exhausting all irreducibles. Taking products of the field factors, the degree histogram by exponent of \(p\), divided by the number of linear characters, is therefore
\[
\prod_s\big(1+(p^{s}-1)p^{-2s}T^s\big)^{m_s}.
\]
The same least-degree coefficient recovery determines all the multiplicities.

## Which profiles occur

For equal-rank pairs, the degree set is exactly some nonempty finite union of divisibility cones, and all such unions occur. If \(L\) is the lcm of the original factor degrees on both sides, acceptance depends only on \(\gcd(d,L)\). An accepted \(d\) stays accepted on every multiple, giving the first assertion. For the converse let \(L\) be the lcm of a finite list of desired cone moduli. On divisors \(d\mid L\), put \(F(d)=0\) on accepted divisors and \(F(d)=L\) on rejected ones. For each \(a\mid L\) prescribe the signed difference of cycle multiplicities
\[
b_a=\frac1a\sum_{d\mid a}\mu(a/d)F(d).
\]
These are integers. Take positive multiplicities on one side and negatives on the other. They have equal total rank since \(F(L)=0\), and one common fixed point can be added if needed. The fixed-point difference of the \(e\)-th powers is \(F(\gcd(e,L))\). Rejection at \(e\) follows if this difference is nonzero. On an accepted \(e\) all multiples also have zero difference, and the fixed-point counts of all powers determine the cycle type by ordinary divisor inversion. Taking finite field factors of the indicated degrees realizes the groups. Unequal ranks give the empty profile by unequal group orders.

For the symbolic-input problem of selecting \(1\le d\le D\), the decision version is NP-complete. The divisor version of counting accepted \(d\mid L\) is #P-complete under counting reductions and has a parsimonious reduction from counting vertex covers. Assign each vertex \(i\) a distinct prime \(p_i\). For each edge \(ij\), add \(p_ip_j\) fixed points and one \(p_ip_j\)-cycle on the first side, and \(p_j\) cycles of size \(p_i\) plus \(p_i\) cycles of size \(p_j\) on the second side. Its fixed-point difference at \(d\) is \(p_ip_j(1-\mathbf 1_{p_i\mid d})(1-\mathbf 1_{p_j\mid d})\). The nonnegative sum vanishes exactly when the primes dividing \(d\) represent a cover. In that case it also vanishes at all multiples, giving equality of cycle type. The divisors of the squarefree integer \(L=\prod_i p_i\) correspond bijectively to vertex sets. For the bounded decision version, choose \(n\) primes in a common interval of ratio at most \(1+1/n\), of polynomial magnitude, by sieving and using the prime number theorem on \([n^4,2n^4]\) partitioned into \(n\) intervals. If \(P\) and \(Q\) are the extreme primes then \(P^{k+1}>Q^k\) for \(k\le n\), and \(D=Q^k\) enforces a cover of size at most \(k\). Membership follows from the polynomial degree test. This is a complexity statement about symbolic field-factor lists and binary degrees. It does not use or output a Cayley table of the extended group.

The scalar-centroid calculation is Lean-checked. The group constructions, histograms, and complexity results above have written proofs.
-/
