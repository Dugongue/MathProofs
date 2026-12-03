import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Tactic.Abel

/-!
# A sharp dimension cutoff for relative lifting with a cup-polynomial invariant

Let \(B\) be a fixed finite simply connected complex, \(k\ge2\) even, \(D\ge k+2\), and \(G\) a finitely generated abelian group. Write \(K=K(\mathbb Z,k)\), with generator \(x\). Fix classes \(c_j\in H^{D-jk}(B;G)\), for \(0\le j\le\lfloor D/k\rfloor\). Let \(P\to B\) forget both the \(K\)-coordinate and the nullhomotopy in the homotopy fibre of the map

\[
 B\times K\longrightarrow K(G,D),\qquad F(x)=\sum_j c_j\smile x^j.
\]

An instance consists of a finite simplicial pair \((X,A)\), a map \(g:X\to B\), and a specified lift on \(A\). We ask for a lift extending that marking, using the mapping-path convention for maps that are not fibrations. Use effective simplicial or cocycle presentations, with representatives of the fixed coefficients. Dimensions of a pair below mean the maximum dimension of its relative cells.

**Theorem.** If every \(c_j\) for \(j\ge2\) has finite order, relative lifting to \(P\) is decidable in every dimension. If at least one such coefficient has infinite order, it is decidable in relative dimension below \(D\) and computably enumerable complete, under computable many-one reductions, in total dimension exactly \(D\). For each fixed target in the second case, even the marked subspace and its lift can be fixed across the hard instances. No section hypothesis is needed.

The first possible failure of a rational fibrewise Mal'cev operation in this family occurs at Moore–Postnikov stage \(D-1\). It occurs there exactly in the infinite-order case. By a Mal'cev operation we mean a fibrewise ternary operation with identities \(t(a,a,b)\simeq b\) and \(t(a,b,b)\simeq a\).

### Extending a marked lift

First extend the marked map to \(K\). This is possible precisely when its class is in the image of \(H^k(X;\mathbb Z)\to H^k(A;\mathbb Z)\). Solve this integral linear problem and choose an extension with class \(a\), agreeing on \(A\) by the homotopy extension property. Using a simplicial abelian group model for \(K\), the choices up to homotopy relative to \(A\) form a torsor for \(U=H^k(X,A;\mathbb Z)\), including the kernel of the forgetful map to absolute cohomology.

The prescribed nullhomotopy on \(A\) gives the obstruction \(o(0)\in V=H^D(X,A;G)\) for the chosen extension. Its vanishing is equivalent to extending that nullhomotopy. At parameter \(u\in U\) the obstruction is

\[
 o(u)=o(0)+\sum_{j\ge1}\sum_{i=1}^j {j\choose i}
             g^*c_j\smile a^{j-i}\smile u^i .
\]

Here products involving \(u\) take values in relative cohomology. To see why this formula retains the marking, work first in the universal pair \((B\times K\times K,B\times K\times\{0\})\). The difference under translation in the last coordinate is zero with its constant trivialization on the subspace. Restriction has a section on cohomology in every degree by projection. The long exact sequence therefore injects relative cohomology into absolute cohomology here. The binomial expansion, with the last generator taken relative to zero, is the unique relative class with that absolute image. Pull back along the chosen extension and the translating map of pairs. Taking the difference cancels the original boundary nullhomotopy. This argument also explains why substituting the absolute image of \(u\) in a calculation entirely in \(H^D(X;G)\) would lose information.

If the relative dimension is below \(D\), then \(V=0\). For the all-torsion nonlinear case, choose a common positive annihilator \(M\) of the coefficients with \(j\ge2\), using \(M=1\) if all are zero. Their contribution \(N(u)\) is invariant under \(u\mapsto u+Mv\) by the binomial theorem and bilinearity of the cup product. The remaining variable term is the homomorphism \(L(u)=g^*c_1\smile u\). Enumerate representatives \(w\) of the finite group \(U/MU\). A lift exists exactly when, for at least one representative,

\[
       -o(w)\in M L(U).
\]

Cocycles, the marked nullhomotopy, cup products, and Smith normal form give all entries for these finite membership tests. In particular the proof decides arbitrary boundary data and imposes no total dimension bound here.

### A reduction in total dimension exactly D

Choose any \(h\ge2\) with \(c_h\) of infinite order, and set \(r=D-hk\). Take \(T=B^{(r)}\), or a point if \(r=0\), with inclusion or basepoint map \(f:T\to B\). We may use a connected CW model with one vertex. There is an integral \(r\)-cycle on \(T\) on which \(f^*c_h\) evaluates to an element of infinite order in \(G\). Indeed, rational universal coefficients detect the nonzero rational class on an integral homology class after clearing denominators, and a cellular cycle in this degree is supported on the skeleton.

Integer polynomial solvability is computably enumerable complete by the Davis–Putnam–Robinson–Matiyasevich theorem (use four squares to encode nonnegative unknowns). Replace arithmetic circuit gates by quadratic or linear equations, homogenize each to degree two, and pin one coordinate \(n_0=1\). Thus we can start with homogeneous quadratics \(q_s(n)=\sum_{i\le j} b_{sij}n_i n_j\) and that single marking. Add a zero equation if needed to ensure a top cell.

On a wedge of \(k\)-spheres, one for each unknown including \(n_0\), attach one \(2k\)-cell per equation by \(\sum_{i\le j} b_{sij}[\iota_i,\iota_j]\). Call the result \(W\), with distinguished sphere \(S^k_0\). Its top cohomology is free with one coordinate per cell. For a degree-\(k\) class \(v\) of coordinates \(n_i\), the value of \(v^2\) on cell \(s\) is \(2q_s(n)\), with compatible orientations. Indeed, fold the sphere maps with degrees \(n_i\) to one sphere and use naturality and bilinearity of the Whitehead product. On the resulting attaching map the Hopf invariant of the Whitehead square is 2 for even \(k\), as also follows by folding the two factors in the top attachment of \(S^k\times S^k\). This is the classical Whitehead-product encoding used by Čadek and collaborators.

Put \(S=(S^k)^{h-2}\) (a point for \(h=2\)), \(X=T\times S\times W\), \(A=T\times S\times S^k_0\), and \(g=f\circ\mathrm{pr}_T\). Mark the degree-one class on each displayed sphere of \(S\times S^k_0\), summed in the \(K\)-coordinate, and use zero on \(T\). A nullhomotopy on \(A\) exists and is unique up to homotopy for this coordinate, since \(\dim A=D-k<D-1\). These data are fixed once for the target and coefficient. Effective pinch, Whitehead attachment, mapping cone and product constructions give finite instances. One may use finite triangulated models for the attachments via simplicial approximation and mapping cylinders. This preserves dimension and the fixed marked sphere up to a specified equivalence of pairs.

Every extending \(K\)-class on \(X\) has the form \(a=e_1+\dots+e_{h-2}+v\), with \(n_0=1\) and \(e_i\) the sphere generators. Indeed \(S\times W\) is \((k-1)\)-connected, with free cellular chains and zero cellular differential in this model. In degree \(k\) the only other summand is from \(T\), which the marking fixes at zero. The restriction \(H^D(X,A;G)\to H^D(X;G)\) is an isomorphism by the same dimension bound on \(A\).

Terms with \(j<h\) vanish because the coefficient degree exceeds \(\dim T\). Terms with \(j>h\) vanish because \(a\) comes from the \(hk\)-dimensional factor \(S\times W\). Consequently the entire test is

\[
 F(a)=f^*c_h\times \frac{h!}{2}\,(e_1\cdots e_{h-2})\,v^2 .
\]

In particular there is no assumption that the other coefficients vanish on \(B\). Evaluation on the detecting cycle times the sphere fundamental classes and the cell cycle for equation \(s\) gives \(h!\,q_s(n)\) times an infinite-order element of \(G\). Conversely, if all equations vanish, \(v^2=0\) integrally and the displayed class vanishes. This proves both implications. A lift is semidecidable by enumerating the finitely generated group of extension parameters and testing its obstruction at each parameter. The source has total dimension \(r+(h-2)k+2k=D\).

### The rational operation at the threshold

Through stage \(D-2\) the only possible fibre coordinate is \(x\), with ternary operation \(x_1-x_2+x_3\). In the full two-stage object, first suppose every nonlinear coefficient is torsion. In a relative rational cochain model choose a closed representative for each coefficient in the free part of \(G\). For each top generator \(y\), after removing exact terms by changing \(y\), its differential is the associated scalar component of \(c_0+c_1x\). Sending \(x\) and each \(y\) to the alternating sums of their three copies commutes with the differential, fixes the base, and satisfies both identities. The constant term is allowed because its alternating sum is itself.

Conversely, the degree-\(k\) class pulled back by a rational ternary operation must be \(x_1-x_2+x_3\). In that degree the cohomology of the triple fibre product agrees with that of \(B\times K^3\), and the two identities determine both the three coefficients and the possible base summand. In degree \(D\), the kernel of pullback from \(B\times K^3\) to the triple fibre product, over the rationals, is spanned by the scalar components of \(F(x_1),F(x_2),F(x_3)\). This follows from the Serre spectral sequence of the principal \(K(G,D-1)^3\)-fibration. The first positive fibre degree is \(D-1\), and only the transgressions from that degree can hit bidegree \((D,0)\). Every class in the span has only pure powers of the three variables. Choose a rational functional on \(G\) for which the component of \(c_h\) is nonzero. The corresponding component of \(F(x_1-x_2+x_3)\) has mixed coefficient \(h\,c_h\) after applying that functional, on \(x_1^{h-1}x_3\). Rational Künneth and \(H^*(K;\mathbb Q)=\mathbb Q[x]\) show this coefficient survives modulo the transgression span. But the operation would pull the zero class \(F(x)\) on \(P\) back to that class. This contradiction gives first failure at stage \(D-1\).

### Finite targets and a sectionless example

The total space \(P\) has the homotopy type of a simply connected CW complex of finite type. One construction builds the principal fibration over the cells of a finite-type model of \(B\times K\), using a finite-type CW model of \(K(G,D-1)\) as fibre. Let \(E\) be the \(L\)-skeleton of such a model with \(L\ge D+1\), and use its composite to \(B\). Relative cellular approximation makes \(E\to P\) \(L\)-connected. In the slice over \(B\), replace maps by fibrations. Its comparison fibre is then \((L-1)\)-connected, so a lift to \(P\) agreeing with a prescribed \(E\)-marking lifts further, relative to that marking, whenever \(\dim(X,A)\le L\). The converse is composition. The fixed hard marking lifts once since its domain has dimension \(D-k\). All fixed comparison and marking data needed at the finite stages can be hardwired, including finite representatives for the coefficient cochains and homotopies. Thus each infinite-order example supplies a fixed map of finite simply connected complexes with the same sharp cutoff and the same Moore–Postnikov stages through \(D-1\). Higher stages of a finite skeleton can contribute further obstructions.

For example take \(k=2\), \(B=S^3\times S^7\), \(G=\mathbb Z\), and \(F=c_7+z_3x^2\), where the coefficients are the sphere generators. A section is impossible on the \(S^7\) slice. On every point of the base the two-stage fibre is \(K(\mathbb Z,2)\times K(\mathbb Z,6)\), so constant-base lifting for this stage is decidable even with a marking. The full relative problem is decidable through dimension 6 and computably enumerable complete in dimension 7. On the finite replacement, the same comparison applies in these dimensions. This example isolates hardness coming from dependence on the base.

### Scope and references

The classification concerns a product first stage with one even integral generator and a single principal obstruction degree whose invariant is an integral cup polynomial with coefficients from the base. General first stages, other cohomology operations and interacting obstruction degrees require additional arguments. This is a written proof.

- Martin Čadek, Marek Krčál, Jiří Matoušek, Lukáš Vokřínek and Uli Wagner, [Extendability of continuous maps is undecidable](https://arxiv.org/abs/1302.2370).
- Fedor Manin, [Rational homotopy type and computability](https://arxiv.org/abs/2007.10632).

The Lean theorem below verifies the abelian-group membership test in the decidable case.
-/

theorem cupResidueTest {U V : Type*} [AddCommGroup U] [AddCommGroup V]
    (L : U →+ V) (P : U → V) (c : V) (M n : ℕ) (rep : Fin n → U)
    (cover : ∀ u, ∃ i v, u = rep i + M • v)
    (periodic : ∀ u v, P (u + M • v) = P u) :
    (∃ u, c + L u + P u = 0) ↔
      ∃ i v, M • L v = -(c + L (rep i) + P (rep i)) := by
  constructor
  · rintro ⟨u, hu⟩
    obtain ⟨i, v, rfl⟩ := cover u
    refine ⟨i, v, ?_⟩
    rw [map_add, map_nsmul, periodic] at hu
    calc
      M • L v = (c + (L (rep i) + M • L v) + P (rep i)) - (c + L (rep i) + P (rep i)) := by abel
      _ = _ := by rw [hu, zero_sub]
  · rintro ⟨i, v, hv⟩
    refine ⟨rep i + M • v, ?_⟩
    rw [map_add, map_nsmul, periodic, hv]
    abel
