# Nonbacktracking signatures and graph canonization

## External Lean input

Carles Marín's Apache-2.0 project formalizes the Ihara–Bass determinant identity and nonbacktracking walk enumeration. The pinned statement `SimpleGraph.bass_determinant_commRing` works in every commutative ring and multiplies through the two potentially different powers of \(1-z^2\). Specialized to a loop-free \(d\)-regular graph with \(N\) vertices and \(M\) edges, it reads
\[
(1-z^2)^N\det(I-zB)
=(1-z^2)^M\det(I-zA+(d-1)z^2I),
\]
where \(A\) is the adjacency matrix and \(B\) is the Hashimoto matrix on oriented edges. The pinned theorem `SimpleGraph.trace_hashimoto_pow` counts closed walks in the nonbacktracking dart relation, and `TraceFormula.lean` contains the related trace generating functions. These are source-audited upstream results. The graph signatures and canonization below are written crossover arguments. [Pinned repository](https://github.com/karlesmarin/formalizations/tree/62e160445dfc99d678ccc95ad2588f161b9fb629) · [Bass source](https://github.com/karlesmarin/formalizations/blob/62e160445dfc99d678ccc95ad2588f161b9fb629/Formalizations/Combinatorics/SimpleGraph/Ihara/BassCommRing.lean) · [Dart count source](https://github.com/karlesmarin/formalizations/blob/62e160445dfc99d678ccc95ad2588f161b9fb629/Formalizations/Combinatorics/SimpleGraph/Ihara/NbWalkCount.lean)

## Exact high-girth invariant profiles

Fix integers \(g\ge3\) and \(D\ge0\). Let \(G,H\) be finite simple undirected \(d\)-regular graphs with the same \(N\), both of girth at least \(g\). Work over a field of characteristic zero. An edge-degree budget counts the variables in a monomial with multiplicity. A support-degree budget counts its distinct vertex labels.

- If \(D<2g\), the degree-at-most-\(D\) invariant profiles of \(G,H\) agree exactly when they have the same counts of simple cycles with at most \(D\) edges and of theta subgraphs with at most \(D\) edges, recorded by their three branch lengths.
- If \(D<2g-2\), the support-degree-at-most-\(D\) profiles agree exactly when the corresponding counts agree for cycles and thetas with at most \(D\) vertices.
- If \(D<\lceil 3g/2\rceil\) in the edge version, or \(D<\lceil 3g/2\rceil-1\) in the support version, the theta tests vanish. In those ranges the profiles agree exactly when the adjacency power traces through index \(D\) agree. In particular cospectral inputs are inseparable throughout those ranges.

The first two tests run in deterministic polynomial bit time from adjacency matrices, with \(D\) capped at the largest possible relevant pattern size. If they differ, the algorithm identifies a cycle or the three lengths of a theta whose subgraph-count invariant separates the inputs. Taking that invariant minus its value on \(G\) also gives a one-dimensional directional separating module. This is a restricted-class positive algorithm in the graph-invariant setting of Grochow–Urisman. [Graph invariant and support-degree definitions](https://arxiv.org/html/2606.26244v2#S3.SS3)

### Small cycle rank

The cycle rank \(r(F)=|E(F)|-|V(F)|+c(F)\) counts the dimension of the binary cycle space, including all connected components in \(c(F)\). In a graph of girth at least \(g\), any rank-two subgraph uses at least \(\lceil 3g/2\rceil\) edges. If it uses fewer than \(2g\) edges, its cyclic core is a theta, meaning the union of three internally vertex-disjoint paths with the same endpoints. Indeed, remove bridges and suppress paths of degree-two vertices. Rank two either leaves two separate cycle cores, a figure-eight, or two branch vertices joined by three parallel edges in the suppressed multigraph. Two edge-disjoint cycles cost at least \(2g\). In the theta, if the lengths are \(a,b,c\), then \(a+b,a+c,b+c\ge g\), so \(2(a+b+c)\ge3g\).

A graph of girth at least \(g\) and cycle rank at least three has at least \(2g\) edges. Choose a spanning forest and three nonforest edges, so the restricted graph has cycle space dimension three. Each edge evaluates a binary linear functional on that cycle space. Bridges give zero and edges on a suppressed degree-two path give the same functional. There are at most six different nonzero edge functionals. A core component of rank one gives one after suppression. A core component of rank \(r\ge2\), after suppression, has minimum degree three and at most \(3r-3\) edges by the degree sum and \(r=e-v+1\). The rank partitions of three give the stated bound. Choose one of the seven nonzero functionals that does not occur. Its value can be made \(1\) on each vector of a basis \(C_1,C_2,C_3\), by taking a vector outside its kernel and its two translates by a kernel basis. No edge then occurs in all three \(C_i\). Each edge occurs either zero or twice among \(C_1,C_2,C_3,C_1+C_2+C_3\). Each of these four nonzero even subgraphs contains a simple cycle of length at least \(g\). Counting their total edges with multiplicity gives \(4g\le 2|E(F)|\).

For vertex bounds, take a spanning subgraph of rank exactly two or three on the same vertices. A rank-\(r\) spanning subgraph has \(v=e-r+c\ge e-r+1\). Thus rank two needs at least \(\lceil 3g/2\rceil-1\) vertices and rank three needs at least \(2g-2\) vertices. A rank-two non-theta core needs at least \(2g-1\) vertices since it contains two edge-disjoint cycles. These estimates apply with isolated vertices included.


### Fibre partitions and isolated vertices

Let \(F\) be a finite simple pattern, with its isolated vertices retained. Group maps \(F\to G\) by their vertex-fibre partitions \(\pi\). A block containing adjacent vertices contributes nothing because \(G\) has no loops. For every other partition, form \(F/\pi\) by merging parallel edges, retaining every partition block as a vertex, even if isolated. Then
\[
\operatorname{hom}(F,G)
 =\operatorname{inj}(F,G)
   +\sum_{\pi\ne\text{discrete}}\operatorname{inj}(F/\pi,G).
\]
The sum omits the loop-producing partitions. The formula counts one term per partition, including multiplicity when quotients are isomorphic. Every proper quotient has fewer vertices and has no more edges or vertices than \(F\). Thus the induction down the quotient order stays within either budget. The abstract lower-triangular recovery step appears in the companion Lean source.

For a tree with \(v\) vertices there are \(Nd^{v-1}\) unrestricted maps into a \(d\)-regular host, with \(0^0=1\). A leaf attached to an unrestricted map contributes \(d\) possible neighbors, and connected components multiply. Hence an isolated vertex contributes \(N\). A connected unicyclic graph with cycle \(C_\ell\) has \(\operatorname{hom}(C_\ell,G)d^{\,|E(F)|-\ell}\) maps. A connected graph whose cyclic core is \(\Theta\) has \(\operatorname{hom}(\Theta,G)d^{\,|E(F)|-|E(\Theta)|}\) maps. The powers only count edges outside the given core.

Suppose the stated simple cycle and bare theta counts agree. Prove equality of all injective counts in the budget by induction on the number of pattern vertices. A pattern forbidden by the girth and cycle-rank bounds has zero injective count in each host. Bare cycles and thetas have equal injective counts by assumption. For a forest we already have equality of unrestricted counts. For a pattern with a unique cycle or theta core and additional trees or components, the core has fewer vertices than the pattern. All injective counts in the core's fibre expansion agree, including the discrete one, so its unrestricted count agrees. The \(N\) and \(d\) factors give equality of unrestricted counts for the full pattern. Subtract all proper quotient terms to finish the induction. This also treats patterns consisting of a core and isolated vertices.

On Boolean adjacency matrices, every invariant of bounded degree or bounded support is a linear combination of sums over monomial orbits, after replacing every positive variable power by the variable itself. Each resulting sum is the number of unlabeled copies of a simple pattern within the same budget. In characteristic zero its value equals the injective count divided by the number of pattern automorphisms, with isolated labels either omitted from the support or handled separately by the common host order. Conversely the orbit sums for the specified cycles and thetas lie in the budget. This proves both profile equivalences. [Grochow–Urisman, Observation 3.9](https://arxiv.org/html/2606.26244v2#S3.SS3.Thmobservation1)

### Polynomial cycle and theta tests

A closed cyclically nonbacktracking dart walk of length \(\ell<2g\) is a simple cycle. If a vertex repeated before the closing step, cutting at that repetition would produce two positive closed subwalks with no internal immediate reversal. Each contains a simple cycle, since a shortest closed subsegment cannot be a two-step reversal. Each subwalk would then have length at least \(g\). Thus
\(\operatorname{tr}(B^\ell)=2\ell\,\#C_\ell\) for \(3\le\ell<2g\). The trace over the darts marks both orientation and starting dart.

For theta branch lengths \(a,b,c\) of total \(s<2g\), discard triples with a pair sum below \(g\). Every remaining branch length is less than \(g\) because the other two sum to at least \(g\). For distinct vertices \(u,v\), choose ordered triples of pairwise distinct first darts out of \(u\) and pairwise distinct last darts into \(v\), denoted \(e_1,e_2,e_3\) and \(f_1,f_2,f_3\). The number of triples of nonbacktracking paths of lengths \(a,b,c\) with these prescribed darts is
\[
(B^{a-1})_{e_1 f_1}(B^{b-1})_{e_2 f_2}(B^{c-1})_{e_3 f_3}.
\]
Length one uses \(B^0=I\). Each path is simple since its length is below \(g\). Three distinct simple paths with the same endpoints have union of cycle rank at least two, as a connected graph of rank at most one has at most two simple paths between any two vertices. The union has at most \(s<2g\) edges and thus rank exactly two. Its vertices have degree at least two, with \(u,v\) of degree at least three, by the distinct initial and final darts. The rank-two classification forces this union to be precisely a theta, with \(u,v\) its branch vertices. Each chosen simple path is a branch. Conversely every labeled embedding of the corresponding theta yields exactly one term of this dart sum. Summing over \(u\ne v\) and all ordered darts computes the labeled injective count. In the support budget, a theta on at most \(D\) vertices has at most \(D+1<2g\) edges, so the same test applies.

Compute the required powers of \(B\) over the integers, then check all needed \(\ell\) and ordered length triples. There are \(O(D^3)\) length triples. Each sum uses at most \(N^2d^6\) dart choices, and the integer entries have polynomial bit length in \(N,D\). If a discrepancy appears, the corresponding cycle or theta orbit sum is a separating invariant. A compact arithmetic circuit can also use the dart-transition matrix on the complete graph with transition entries weighted by the traversed adjacency variable, multiplying by the first-edge variable. It is invariant under the vertex action and has degree the respective total branch length. On these hosts its restriction is the corresponding labeled count.

### Spectral reduction in the one-cycle window

The pinned Bass identity transfers adjacency information to the nonbacktracking traces. Write \(\alpha=d-1\) and note
\[
\det(I-zA+\alpha z^2 I)
 =(1+\alpha z^2)^N
  \det\!\left(I-\frac{z}{1+\alpha z^2}A\right).
\]
The substitution has linear coefficient one, so it is invertible in formal power series at zero and respects truncation. The powers of \(1-z^2\) are units there. Newton identities recover the first \(D\) traces from the first \(D\) determinant coefficients and conversely over characteristic zero. Therefore adjacency and nonbacktracking moment equality through any index \(D\) are equivalent for graphs of the same \(N,d\). In the one-cycle window this is exactly the invariant-profile test, by the closed-dart count and the small cycle-rank bounds. [Pinned Bass and trace source](https://github.com/karlesmarin/formalizations/blob/62e160445dfc99d678ccc95ad2588f161b9fb629/Formalizations/Combinatorics/SimpleGraph/Ihara/TraceFormula.lean)


### Sharpness of the purely spectral window

The first theta can supply information that the spectrum does not. Take an independent set \(X=\{0,1,2,3\}\). On vertices \(4,\ldots,11\), use a triangle \((5,7,8)\) and a five-cycle \((4,10,9,6,11)\). Give vertices \(4,\ldots,11\), in that order, the following two neighbors in \(X\):
\[
12,\quad 13,\quad 13,\quad 23,\quad 03,\quad 01,\quad 02,\quad 02.
\]
Here \(12\) denotes the set \(\{1,2\}\), and likewise for the other entries. Define a second graph by replacing every indicated set of two neighbors by its complement in \(X\). Both graphs are 4-regular and have girth 3. Conjugating the first adjacency matrix by the involution acting as \(J_4/2-I_4\) on \(X\) and identity on the other vertices sends each cross-incidence column to its complement. The diagonal blocks are unchanged, so the graphs are cospectral.

A diamond is a non-induced theta of branch lengths \(1,2,2\). Its count is \(\sum_{\{u,v\}\in E}\binom{|N(u)\cap N(v)|}{2}\). The edges with at least two common neighbors in the first graph are
\[
24,\ 35,\ 37,\ 38,\ 57,\ 58,\ 78.
\]
In the switched graph they are \(34,3\,10,57,58,78\), where \(3\,10\) denotes \(\{3,10\}\). Each listed edge has exactly two common neighbors. The diamond counts are seven and five. The preceding theorem therefore gives exact minimum separating invariant edge-degree 5 and support-degree 4. These are the first budgets outside the purely spectral ranges for \(g=3\).


## Converting a complete invariant into a canonical toroidal grid

For connected graphs promised to be Cartesian products of cycles \(C_\ell\) with \(\ell\ge3\), the adjacency characteristic polynomial is a complete invariant. A deterministic polynomial-time algorithm takes that polynomial alone and outputs a canonical labeled representative. This gives a concrete spectral inversion on a length-preserving graph class for the complete-invariant question in the December 2 portfolio's entry #4. [Fortnow–Grochow, Question 5.10](https://arxiv.org/html/0907.4775v2#S5)

Write \(N=|V(G)|\), and let \(r\) be the number of cycle factors. The polynomial gives \(N\) and normalized moments \(\mu_k(G)=\operatorname{tr}(A_G^k)/N\) by Newton identities. In this class \(\mu_2=2r\). Put
\[
F_G(z)=\sum_{k\ge0}\mu_k(G)\frac{z^k}{k!}.
\]
Cartesian product adjacency is a Kronecker sum. Its two summands commute, and the binomial theorem and multiplicativity of the trace on Kronecker products give \(F_{G\square H}=F_GF_H\).

Let \(F_\infty\) be the normalized return-count series of the infinite path, with moment \(\binom{k}{k/2}\) for even \(k\) and zero for odd \(k\). A sequence of \(k\) signed steps returns on \(C_\ell\) when its signed sum is a multiple of \(\ell\). For \(k<\ell\) this is the integer-zero condition. At \(k=\ell\) there are exactly two extra returns, the all-positive and all-negative walks. Therefore the normalized cumulants of \(C_\ell\) minus those of the infinite path vanish below order \(\ell\), and the difference at order \(\ell\) is \(2\), where \(\kappa_k(F)=k![z^k]\log F\). If \(m_\ell\) is the unknown number of factors of length \(\ell\), then
\[
k![z^k]\bigl(\log F_G-r\log F_\infty\bigr)
 = \sum_{\ell=3}^k m_\ell\,
    k![z^k]\log(F_{C_\ell}/F_\infty).
\]
Recover the \(m_\ell\) by forward substitution, through order \(N\). All factor lengths are at most \(N\). The coefficient of the currently unknown \(m_k\) is \(2\). The cycle moments are finite binomial sums over admissible signed displacements. The recurrence
\[
\kappa_k=\mu_k-\sum_{j=1}^{k-1}
  \binom{k-1}{j-1}\kappa_j\mu_{k-j}
\]
computes cumulants in divided-power coordinates. The promised grids are vertex-transitive, so their normalized moments are integers. The set-partition expansion of the recurrence bounds \(|\kappa_k|\) by \(k^k k! \max(d,2)^k\) for return moments in a graph of valency \(d\), enough for polynomial bit complexity. Sort the recovered lengths and give the mixed-radix tuples consecutive labels in lexicographic order. Declare an edge whenever exactly one coordinate changes by \(1\) or \(-1\) modulo its cycle length. This outputs an isomorphic graph in a canonical labeling. The argument makes no recognition assertion for an unpromised graph with the same spectrum.

The same class has an exact invariant-separation degree formula. For nonisomorphic grids \(G,H\) with the same \(N,r\), let \(L\) be the least length with differing factor multiplicities. Their minimum ordinary separating invariant degree and minimum support-degree both equal \(L\).

For the lower bound, fix a connected graph pattern \(P\) within either budget \(D<L\) and orient its edges arbitrarily. A homomorphism into a toroidal grid assigns each oriented edge one axis and a sign, since \(\ell_i\ge3\) makes the step coordinate and sign unique. Starting at any image of a chosen root, an assignment determines a consistent map exactly when every fundamental cycle of a spanning tree has signed coordinate sum zero modulo the corresponding \(\ell_i\). Those cycles use at most \(D\) edges in either budget. Thus a length \(\ell_i>D\) imposes just the integer-zero condition, independent of \(\ell_i\). The short lengths agree with multiplicity, and there are equally many remaining axes because \(r\) agrees. Match the short axes between grids, and match the remaining axes arbitrarily. The valid assignments and root counts then agree. Components multiply, and proper fibre quotients stay in the budget, so all invariant profiles agree through \(D\). At order \(L\) the leading difference in the series after canceling the shorter factors is \(2(m_L(G)-m_L(H))/L!\). Hence the invariant \(\operatorname{tr}(X^L)\) on a variable adjacency matrix separates with ordinary degree and support-degree at most \(L\).

## Scope, comparison and payload

The spectral input is the classical Ihara–Bass identity, with its pinned Lean statement. The ordinary-degree and support-degree orbit-sum framework is due to Grochow–Urisman. The crossover gives an explicit high-girth cycle/theta signature and polynomial theta computation inside that framework. The toroidal-grid proof uses the standard forward spectral rule for Cartesian products and gives its inverse on the promised family by the first nonzero cumulants. Searches checked the related extremal work of Lippner–Ortiz San Miguel and forward spectral formulas for tori. These proofs do not claim literature priority. They do not give a general separating-module algorithm or a tensor-nonisomorphism Polynomial Calculus bound. [Related subgraph-count work](https://arxiv.org/abs/2601.20988) · [Forward torus spectral formulas](https://doi.org/10.1016/j.disc.2008.06.034)

The six non-Mathlib source files in the upstream import closure were read at commit `62e160445dfc99d678ccc95ad2588f161b9fb629`. Its toolchain is Lean `v4.35.0` and Mathlib `f0b4c8150aa0dbc758aff1291410c5ae335aff3a`. The listed sources had no standalone `sorry` lines. This records inspection of the pinned payload, separate from a clean standalone rebuild. [Pinned toolchain](https://github.com/karlesmarin/formalizations/blob/62e160445dfc99d678ccc95ad2588f161b9fb629/lean-toolchain) · [Pinned license](https://github.com/karlesmarin/formalizations/blob/62e160445dfc99d678ccc95ad2588f161b9fb629/LICENSE)

| Path under `Formalizations/` | SHA-256 |
|---|---|
| `Combinatorics/SimpleGraph/Ihara/BassCommRing.lean` | `6ea6c05741130c41363ff51eb6fa2a7f1634a7ed47e7dfd6fa2c0399051f8d0f` |
| `Combinatorics/SimpleGraph/Ihara/TraceFormula.lean` | `2a7348dcd68d3e94eef685880d98c051e5cbeb54805160259e4af6fe70160754` |
| `Combinatorics/SimpleGraph/Ihara/Bass.lean` | `ffdecde08b3243ad5b74bbb6ba11c99566df6e5bccde6f174c0815ab365ade2e` |
| `Combinatorics/SimpleGraph/Ihara/NbWalkCount.lean` | `234ce32e57f69492d41ab88086a26ac8b925d0cffad144600691ae1ef4d1290a` |
| `LinearAlgebra/Matrix/WalkCount.lean` | `7b1bf7dcaf36423e6d28f5ffa0b70f195a2819e73bd239262c6236683c024f25` |
| `LinearAlgebra/Matrix/Charpoly/Jacobi.lean` | `6ec866e48406ee3ec87b6089cc042557c8323b35850b120ca18d30a7478add3f` |

## Lean component

The declarations below passed an independent Lean 4.33.0 kernel and transitive axiom check. The check covers the quotient-count induction and the two edge-count bounds.

- GitHubGraphCrossover.injectiveCounts_eq_of_quotientExpansion
- GitHubGraphCrossover.theta_edge_bound
- GitHubGraphCrossover.doubleCover_edge_bound

```lean
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Lean.Elab.Tactic.Omega

/-!
# Quotient-count reconstruction for graph invariant profiles

The graph proof indexes patterns by vertex size. The identity that expands a
homomorphism count by its vertex-fibre partition is triangular in that size.
This module proves the abstract reconstruction step, including patterns whose
injective count vanishes in both hosts, and the numerical short-core bounds.
-/

open scoped BigOperators

namespace GitHubGraphCrossover

/-- Agreement on the unrestricted counts of all allowed patterns determines all
injective counts when the other injective counts vanish and every proper
quotient strictly lowers the index size. Different partitions may give the
same quotient, so the expansion permits arbitrary natural multiplicities. -/
theorem injectiveCounts_eq_of_quotientExpansion
    {Pattern : Type*} (size : Pattern → ℕ) (proper : Pattern → Finset Pattern)
    (multiplicity : Pattern → Pattern → ℕ) (allowed : Pattern → Prop)
    (homLeft homRight injLeft injRight : Pattern → ℕ)
    (proper_smaller : ∀ F Q, Q ∈ proper F → size Q < size F)
    (agreement : ∀ F, allowed F → homLeft F = homRight F)
    (vanishing : ∀ F, ¬ allowed F → injLeft F = 0 ∧ injRight F = 0)
    (left_expansion :
      ∀ F, homLeft F = injLeft F + ∑ Q ∈ proper F, multiplicity F Q * injLeft Q)
    (right_expansion :
      ∀ F, homRight F = injRight F + ∑ Q ∈ proper F, multiplicity F Q * injRight Q) :
    ∀ F, injLeft F = injRight F := by
  classical
  have step : ∀ n : ℕ, ∀ F, size F = n → injLeft F = injRight F := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro F hF
      by_cases h : allowed F
      · have sum_eq :
            (∑ Q ∈ proper F, multiplicity F Q * injLeft Q) =
              ∑ Q ∈ proper F, multiplicity F Q * injRight Q := by
          apply Finset.sum_congr rfl
          intro Q hQ
          have hlt : size Q < n := by simpa [hF] using proper_smaller F Q hQ
          rw [ih (size Q) hlt Q rfl]
        have count_eq := agreement F h
        rw [left_expansion F, right_expansion F, sum_eq] at count_eq
        exact Nat.add_right_cancel count_eq
      · obtain ⟨hl, hr⟩ := vanishing F h
        exact hl.trans hr.symm
  intro F
  exact step (size F) F rfl

/-- The three cycles in a theta force its number of edges to be at least
three halves of the girth. -/
theorem theta_edge_bound (g a b c : ℕ)
    (hab : g ≤ a + b) (hac : g ≤ a + c) (hbc : g ≤ b + c) :
    3 * g ≤ 2 * (a + b + c) := by
  omega

/-- Four nonempty even subgraphs in a double cover of the edges force at
least twice the girth many edges. -/
theorem doubleCover_edge_bound (g e a b c d : ℕ)
    (ha : g ≤ a) (hb : g ≤ b) (hc : g ≤ c) (hd : g ≤ d)
    (hcover : a + b + c + d ≤ 2 * e) :
    2 * g ≤ e := by
  omega

end GitHubGraphCrossover
```
