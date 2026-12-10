# Proofs

Notation as in the README. A pp-instance is a finite set of atoms over variables v_1, …, v_n (equality atoms allowed) together with N in unary; a solution assigns elements of M_N. A^∧ = {⟨w_1, …, w_k⟩ : k ≥ 0, every w_i ∈ A}. We assume A ≠ {0,1}* (otherwise everything is trivial) and fix w_0 ∉ A.

## 1. The structure M_A (Theorem A)

Universe W = {0,1}*. Relations:
- S_0 = {(x, x0)}, S_1 = {(x, x1)} (append a letter);
- E = {ε};
- U = 1·W ∪ 0·A (words starting with 1, and 0 followed by a member of A).

Device: M_N = words of length ≤ N. Codes are the words themselves, so the device is polynomially coded, and S_0, S_1, E are polynomial-time; U is decidable in polynomial time relative to A (one query).

**Lemma 1.1 (unification).** Given a pp-instance over S_0, S_1, E, U and =, one can in polynomial time either detect that it has no solution in W, or compute a partition of the variables into components, and for every component a root variable class and words u_v (one per variable v of the component) such that the solutions in W are exactly the assignments v ↦ r_C·u_v, where r_C ∈ W is arbitrary for each component C subject to: (a) r_C = ε if some variable of C carries an E-atom (in which case that variable has u_v = ε); (b) r_C·u_v ∈ U for every U-atom on v.

*Proof.* Merge variables joined by equality atoms (union–find). Consider the graph G whose edges are the S-atoms, an atom S_a(x, y) being an edge from x to y labelled a. In any solution σ, σ(y) = σ(x)a, so |σ(y)| = |σ(x)| + 1. Fix a connected component C of G and a vertex v_0 of it; propagate depth offsets d(v) = |σ(v)| − |σ(v_0)| along edges (+1 forward, −1 backward). If two paths give different offsets there is no solution. Otherwise let d_min be the minimum offset. The values σ(v), v ∈ C, form a set of nodes of the binary prefix tree that is connected under parent–child edges (each edge of G is a parent–child pair of values), hence a subtree with a unique node of minimal length; every variable of minimal offset takes that value, so all min-offset variables are equal in every solution, and we merge them into the root class. Now propagate letters: an edge S_a(x, y) says that the word of y relative to the root is the word of x followed by a; going backwards it says that the relative word of y ends in a and the relative word of x is obtained by deleting it. Breadth-first propagation from the root either assigns to every v a word u_v of length d(v) − d_min, or meets a conflict (two different letters required at one position, or a deletion of a letter that is not there), in which case there is no solution. If it succeeds, the assignments v ↦ r·u_v satisfy every S-atom of C for every r ∈ W, and every solution has this form with r = σ(root). E-atoms and U-atoms give (a) and (b); an E-atom on a variable with u_v ≠ ε makes the instance unsolvable. Different components are independent. ∎

**Lemma 1.2.** BEX(M_A, D) ≤_m A^∧ in polynomial time.

*Proof.* Run Lemma 1.1. If unsolvable, output ⟨w_0⟩. Otherwise, with N given, handle each component C with h_C = max_{v ∈ C} |u_v|:
- if C is pinned by an E-atom: r_C = ε; it needs h_C ≤ N; its constraints are "u_v ∈ U" for its U-atoms;
- if C is free and N − h_C ≥ 1: choose r_C = 1; then every r_C·u_v starts with 1 and lies in U, and every length is ≤ N; the component is satisfied with no condition;
- if C is free and N = h_C: the only admissible root is ε, constraints "u_v ∈ U";
- if N < h_C: unsolvable.
If some component is unsolvable output ⟨w_0⟩. The remaining constraints are a list of conditions "w ∈ U" on explicit words w. Such a condition is true if w starts with 1, false if w = ε (output ⟨w_0⟩), and equivalent to w' ∈ A if w = 0w'. Output the tuple of these w'. The instance is a yes-instance iff the tuple lies in A^∧. ∎

**Lemma 1.3.** A^∧ ≤_m BEX(M_A, D).

*Proof.* Given ⟨w_1, …, w_k⟩, for each i write a chain of fresh variables x_{i,0}, …, x_{i,m_i+1} with E(x_{i,0}), x_{i,1} = x_{i,0}0 (atom S_0), and the letters of w_i appended one by one, then U(x_{i,m_i+1}), where m_i = |w_i|. Take N = 1 + max |w_i|. The chains are pinned, so the instance is solvable iff 0w_i ∈ U for all i iff all w_i ∈ A. ∎

Lemmas 1.2 and 1.3 prove Theorem A. If A^∧ ≤_m A then BEX(M_A, D) ≡_m A. ∎

## 2. Dichotomy is equivalent to P = NP (Theorem B)

*If P = NP:* every BEX(M, D) is in NP = P, so the dichotomy statement holds.

*If P ≠ NP:* Ladner's theorem in its polynomial-time Turing form gives A ∈ NP with A ∉ P and SAT ≰^p_T A. Consider BEX(M_A, D).
- It is in NP: by Lemma 1.2 it many-one reduces to A^∧, which is in NP when A is.
- It is not in P: A ≤_m BEX(M_A, D) by Lemma 1.3 with k = 1.
- It is not NP-complete: if SAT ≤_m BEX(M_A, D), then composing with Lemma 1.2 and querying the coordinates of the tuple one by one gives SAT ≤^p_T A, a contradiction. ∎

Remark. The same argument shows that every polynomial-time Turing degree inside NP that contains a set closed under conjunction is the degree of some bounded existential problem; so the structure of these problems under ≤^p_T is as rich as that of NP.

## 3. Graph isomorphism (Theorem E)

Let A = GI (pairs of isomorphic graphs). GI is closed under conjunction: given pairs (G_i, H_i), i ≤ k, attach to every vertex of G_i and of H_i a pendant rigid gadget coding i (for example a path of length n + i, where n bounds the sizes, attached through a new apex), and take disjoint unions G = ⊔ G_i', H = ⊔ H_i'. Every isomorphism G → H maps the component with tag i to the component with tag i, so G ≅ H iff G_i ≅ H_i for all i. Hence BEX(M_GI, D) ≡_m GI. ∎

## 4. Small slices (Theorem C)

Let Q = {2^{2^k} : k ≥ 0} and U ⊆ Q. The structure is M_U = (ℕ; S, Z, U) with S = {(x, x+1)}, Z = {0}, and the device M_N = {0, …, N}, of size N + 1.

**Lemma 4.1.** There is a polynomial-time function F such that for every instance x of size n the answer to x is F(x, β), where β = (β_k : 2^{2^k} ≤ n) and β_k = [2^{2^k} ∈ U]. The string β has length ≤ log₂ log₂ n + 1.

*Proof.* The analogue of Lemma 1.1 for one successor: components of the S-graph have consistent integer offsets o_v ≥ 0 above a root value t (else unsolvable); Z-atoms force t = 0 and o_v = 0 on the atom; the box requires t + max o_v ≤ N ≤ n. A pinned component is decided by membership of explicit numbers ≤ n in U, read off β. A free component with set O of offsets carrying U-atoms is solvable iff some t ∈ [0, N − max o_v] has t + O ⊆ U; if O = ∅ this is "N ≥ max o_v"; otherwise t must be q − min O for some q ∈ U ∩ [min O, N], and there are at most |β| such q, each checked from β. ∎

**Lemma 4.2.** If SAT ≤_m BEX(M_U, D) then P = NP.

*Proof.* Let f be the reduction, |f(φ)| ≤ |φ|^c. On a formula φ of size n with variables y_1, …, y_m, let ℓ = ⌊log₂ log₂ n^c⌋ + 1; there are 2^ℓ ≤ 2c log₂ n + 2 strings β of length ℓ. For each such β run the self-reduction: φ_0 = φ; at step i set y_i := 1 if F(f(φ_{i−1}[y_i := 1]), β) says yes, else y_i := 0 (substitution does not increase size, so every query has size ≤ n^c and is answered by the true string β* when β = β*). Accept iff some β produces an assignment that satisfies φ. If φ is satisfiable, β* produces a satisfying assignment, because each step keeps φ_i satisfiable; if not, no assignment satisfies φ. The running time is polynomial. ∎

**Lemma 4.3.** If U, read as a set of unary strings, is in NP but not in P, then BEX(M_U, D) is in NP and not in P.

*Proof.* NP: by Lemma 4.1 a certificate consists of β-bits for the relevant candidates together with NP-certificates of the positive ones; negative bits are never needed for a yes-answer, since F is monotone in β (more members of U never destroy a solution). Not in P: the pinned instance "Z(x_0), S(x_0,x_1), …, S(x_{m−1},x_m), U(x_m)" with N = m decides 1^m ∈ U. ∎

**Hypothesis H_EE.** There is a set K ⊆ ℕ decidable in nondeterministic time 2^{O(2^k)} on input 1^k but not in deterministic time 2^{O(2^k)}.

Under H_EE put U = {2^{2^k} : k ∈ K}. On unary input of length m = 2^{2^k}, time poly(m) = 2^{O(2^k)}, so U ∈ NP and U ∉ P as unary sets. By Lemmas 4.2 and 4.3, BEX(M_U, D) is in NP, not in P, and not NP-complete (H_EE implies P ≠ NP: if P = NP, padding K to {1^{2^{c2^k}}} puts it in NP = P, giving deterministic time 2^{O(2^k)}). ∎

## 5. Finite devices (Theorem D, known)

If M is a finite algebra and M_N = M for all N, then BEX is SysPol(M) with all elements as parameters. Larose–Zádori (IJAC 16, 2006) Theorem 2.2: SysPol(A) is equivalent to CSP of the structure whose relations are the graphs of the basic operations and the singletons; that structure is a core, its polymorphisms are the idempotent operations commuting with the basic operations, and (Theorem 2.4, via Bulatov–Jeavons–Krokhin) the absence of a compatible Taylor operation gives NP-completeness. The converse (a compatible Taylor operation gives P) is the CSP dichotomy theorem of Bulatov (arXiv 1703.03021) and Zhuk (arXiv 1704.01914). So for finite devices the dichotomy holds with an explicit algebraic line. Theorem B shows that this does not survive passage to infinite structures with polynomially coded devices.
