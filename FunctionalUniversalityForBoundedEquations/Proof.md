# Proofs

Conventions. W = {0,1}*. For a language A we assume A ≠ W and fix w₀ ∉ A (if A = W everything is trivial). A^∧ = {⟨w_1, …, w_k⟩ : k ≥ 0, all w_i ∈ A}. An instance of BEX is a finite set of equations s = s' between terms built from variables, constants (given by their codes) and the basic operations, together with N in unary; a solution is an assignment of elements of M_N to the variables satisfying every equation. A constant whose code is not an element of M_N makes the instance a no-instance.

## 0. Why a characteristic operation fails and preimages work

If A is represented by an operation χ with χ(w) ∈ {⊤, ⊥}, then the equation χ(c_w) = ⊥ with c_w a constant asks w ∉ A, and equations χ(s₀(x)) = ⊤, χ(s₁(x)) = ⊥ on a free variable ask for mixed membership patterns; both raise the degree above A^∧. Represent A instead by an operation g whose image meets the copy of W exactly in the copy of A. The equation g(y) = c_w with y free asks w ∈ A. No equation can ask w ∉ A, because systems of equations are preserved under adding elements to the preimage of c_w; the proofs below make this precise by exhibiting, for every instance, an explicit list of positive membership queries that decides it. The second ingredient is depth 2: g(g(x)) is constant, so terms cannot iterate g and the copy of W carries no structure that a free variable could explore.

## 1. The mono-unary algebra G_A (Theorem F1)

**Two versions of the token set.**
- (arbitrary A) T = {t_w : w ∈ A} ∪ {τ}, with ĝ(t_w) = w' and ĝ(τ) = ⊥.
- (A ∈ NP) Fix a polynomial q and a polynomial-time relation R with A = {w : ∃c ∈ {0,1}^{q(|w|)} R(w, c)}. T = {t_{w,c} : |c| = q(|w|)} ∪ {τ}, with ĝ(t_{w,c}) = w' if R(w, c), ĝ(t_{w,c}) = ⊥ otherwise, and ĝ(τ) = ⊥.

In both versions the image of ĝ meets W' exactly in A' = {a' : a ∈ A}: in the second, w' is a value iff some c has R(w, c).

**Universe and operation.** M = T ⊔ W' ⊔ {⊥, 0}, where W' = {w' : w ∈ W} is a disjoint copy of W. Define g(t) = ĝ(t) for t ∈ T and g(x) = 0 for x ∈ W' ∪ {⊥, 0}. Then g(M) ⊆ W' ∪ {⊥, 0} and g(g(x)) = 0 for every x.

**Device.** M_N = {0, ⊥, τ} ∪ {w' : |w| ≤ N} ∪ {tokens t with index word of length ≤ N}. Each M_N is finite, closed under g (a subalgebra), the chain is increasing with union M, and codes (tagged strings; t_{w,c} coded by the pair) have length polynomial in N. In the NP version membership and g are polynomial time; in the arbitrary version membership of t_w needs one query to A, and g is polynomial time.

**Lemma 1.1 (normal form).** Every term is equivalent in G_A to one of: x, g(x), c, or 0, where x is a variable and c a constant. *Proof.* g(g(s)) = 0 for every s, g(0) = 0, and g(c) is a constant computable from the code of c (in the NP version by evaluating R once; in the arbitrary version g(t_w) = w' without any query). ∎

**Lemma 1.2.** BEX(G_A) ≤_m A^∧.

*Proof.* Rewrite every term by Lemma 1.1. For every variable x for which g(x) occurs, introduce a new variable x̂ and the defining constraint x̂ = g(x); now every equation is between variables and constants, plus defining constraints. Run congruence closure: maintain a partition of variables and constants into classes, merge along equations, and whenever x and y lie in one class and both x̂, ŷ exist, merge x̂ and ŷ; whenever a class contains a constant c and some x with x̂, merge x̂ with the constant g(c); whenever a class contains some x̂ (an *image class*) and some y with ŷ, merge ŷ with 0 (since g(g(·)) = 0). This terminates in polynomially many steps. Reject (output ⟨w₀⟩) if a class contains two distinct constants, or a constant not in M_N, or an image class contains a token constant or τ (values of g are never tokens).

Call a class K an *argument class* if it contains some x with x̂; its *image class* K̂ is the class of x̂ (well defined after closure). For every argument class K with no constant, look at K̂:
- K̂ contains a word constant w': K must be a valid token for w. Record the query "w ∈ A". (If K is also an image class then K̂ = 0 was merged above, so this case does not arise for image classes.)
- K̂ contains ⊥: K := τ.
- K̂ contains 0 or no constant: K := 0 and, if K̂ has no constant, K̂ := 0.
For argument classes with a constant c, K̂ already contains g(c). Every class not yet assigned, and with no constant, is set to 0.

*Correctness.* Suppose every recorded query is answered yes. Assign each queried class K a token t with g(t) = w' and index word w (in the NP version t_{w,c} for some witness c; since w' is a constant of the instance, |w| ≤ N and t ∈ M_N). All other assignments are in M_N. Check every constraint x̂ = g(x): if x's class has a constant, closure put g(c) into x̂'s class; otherwise the case analysis gives g(K) = value of K̂ in each case (g(τ) = ⊥, g(0) = 0, g(t) = w'). Equations between variables and constants hold because classes are assigned single values. Conversely, if some solution exists, then in it every queried class K is sent to an element whose g-value is w', which is a token valid for w, so w ∈ A; and none of the rejection conditions can hold. Hence the instance is a yes-instance iff no rejection occurred and all queried words are in A. Output ⟨w₀⟩ on rejection, otherwise the tuple of queried words. ∎

**Lemma 1.3.** A^∧ ≤_m BEX(G_A). *Proof.* ⟨w_1, …, w_k⟩ ↦ the equations g(y_i) = w_i' (fresh variables y_i), N = max |w_i|. A solution exists iff each w_i' has a g-preimage in M_N iff each w_i ∈ A (the preimages are tokens with index w_i, which lie in M_N). ∎

Lemmas 1.2 and 1.3 prove F1. ∎

## 2. The 3-nilpotent semigroup S_A (Theorem F2)

**Definition.** S = T ⊔ W' ⊔ {⊥, 0, γ} with T, ĝ as in §1 and a new element γ. Multiplication: γ·t = ĝ(t) for t ∈ T; every other product is 0.

**Lemma 2.1.** S is a semigroup with S·S·S = {0}; it is locally finite. *Proof.* Every product lies in W' ∪ {⊥, 0}. A product a·b is nonzero only if a = γ and b ∈ T; neither γ nor a token is a product, so (ab)c = 0 and a(bc) = 0 for all a, b, c. Hence multiplication is associative and every product of three elements is 0. A subsemigroup generated by finitely many elements consists of the generators and their pairwise products, so it is finite. ∎

**Device.** M_N = (device of §1) ∪ {γ}: finite subsemigroups (products of slice elements are 0, ⊥, or w' with |w| ≤ N), increasing, union S, polynomially coded.

**Lemma 2.2.** BEX(S_A) ≤_m A^∧.

*Proof.* Every term is a product of variables and constants; replace products of length ≥ 3 by 0 and products of two constants by their value. For each remaining product x·y (with x, y variables or constants) introduce a variable p_{xy} with the defining constraint p_{xy} = x·y. Run congruence closure as in §1 (classes of x, x' and of y, y' equal ⇒ p_{xy} ~ p_{x'y'}). Rejection conditions: two distinct constants in a class; a constant outside M_N.

Now propagate forced facts, a Horn closure with three kinds of facts on classes: G(K) "K = γ", T(K) "K is a token", ACT(P) "the product class P is nonzero".
- If P contains a constant in W' ∪ {⊥}: ACT(P).
- If ACT(P) and x·y ∈ P: G(class of x), T(class of y).
- If G(class of x), T(class of y) and x·y ∈ P: ACT(P).
- A class containing the constant γ has G; a class containing a token constant or τ has T.
Reject if some class has both G and T, or G or T together with a constant of another kind, or G or T while containing a product variable (products are never γ or tokens), or ACT(P) while P contains the constant 0. The closure is computed in polynomial time.

Values. For every ACT class P its value v(P) must equal ĝ(class of y) for every x·y ∈ P. Build the graph on ACT classes and T classes linking P to the class of y whenever x·y ∈ P. In each connected component collect the *fixed values*: constants of W' ∪ {⊥} in its P classes, and ĝ(t) for token constants t in its T classes. Reject if some component has two distinct fixed values. If the fixed value is a word w' and the component contains a T class without constant, record the query "w ∈ A".

Assignment. G classes := γ. T classes without constant: in a component with fixed value w', a token valid for w; with fixed value ⊥ or no fixed value, τ (then every ACT class of that component gets value ⊥). All other classes without constant := 0.

*Correctness.* Assume all queries are answered yes. Take a product x·y in class P. If P is ACT, its factors are γ and a token whose ĝ-value is the component's value, which is the value assigned to P. If P is not ACT, then not both G(x-class) and T(y-class) hold (else the closure would mark P), so the x-class is not γ or the y-class is not a token: unforced classes are 0, and forced classes are γ or tokens only where marked. Hence x·y = 0, and P, being not ACT, either contains the constant 0 or no constant and was set to 0 (P cannot carry a constant in W' ∪ {⊥}, which would make it ACT, nor γ or a token, rejected). All other equations hold since classes have single values, and all chosen elements lie in M_N (queried words are constants of the instance). Conversely, in any solution every ACT class is nonzero, so its products have factor γ on the left and tokens on the right whose values agree along components; a queried component then has an unnamed token with value w', so w ∈ A; no rejection condition can hold. So the instance is solvable iff no rejection and all queries are yes; output accordingly. ∎

**Lemma 2.3.** A^∧ ≤_m BEX(S_A): ⟨w_i⟩ ↦ {γ·y_i = w_i'}, N = max |w_i|. ∎

This proves F2. ∎

## 3. Dichotomy ⟺ P = NP inside each class (Theorem F3)

If P = NP every BEX in these classes (all are in NP when A ∈ NP: a solution is a certificate, checked in polynomial time) is in P. If P ≠ NP, Ladner's theorem in polynomial-time Turing form gives A ∈ NP ∖ P with SAT ≰^p_T A. By F1 (resp. F2), BEX(G_A) ≡_m A^∧: it is in NP; not in P since A ≤_m BEX; not NP-complete since SAT ≤_m BEX would give SAT ≤_m A^∧ ≤^p_T A. Taking A = GI (closed under conjunction, as shown in 4bd2f9a, §3) gives a mono-unary algebra and a 3-nilpotent semigroup with GI-complete bounded problem. ∎

## 4. Slices (Theorem F4)

Fix N. The finite algebra M_N (a subalgebra of G_A, resp. a subsemigroup of S_A) with all its elements as constants: its system-solving problem SysPol(M_N) is the restriction of BEX to the fixed slice N. The algorithms of Lemmas 1.2 and 2.2 decide it in polynomial time, with the queries "w ∈ A" for |w| ≤ N answered from a finite table. So every slice is tractable in the sense of Larose–Zádori, while by F1/F2 the union has the degree of A^∧. In the language of polymorphisms: if P ≠ NP, Larose–Zádori Theorem 2.4 forces every slice to have a compatible Taylor operation (otherwise its SysPol would be NP-complete), yet no invariant of the slices controls the complexity of the union. ∎

## 5. Adjoining an identity (Theorem F5)

S_A^1 = S_A ⊔ {1} is a locally finite monoid; M_N ∪ {1} are submonoids. Each such slice with N ≥ 0 contains γ with γ² = 0 ≠ γ, so it is not a union of groups, hence not a commutative Clifford monoid. By CliffordMonoidsAreTheTractableMonoids (3318a50; hard side Tesson's theorem as presented by Larose–Zádori, Theorem 3.18, and Klíma–Tesson–Thérien 2007) SysPol of that fixed finite slice is NP-complete, and it is a restriction of BEX(S_A^1), which is therefore NP-hard; it is in NP when A ∈ NP. The mechanism is visible directly: with 1 available, γ·y = w' is no longer the only way to produce w', since 1·w' = w', so preimage encoding collapses, and the finite nonabelian structure takes over. ∎

## 6. Remark on finitely generated versions (open question 1)

A finitely generated semigroup in which every product of three elements is 0 is finite, so F2 has no finitely generated form. For a finitely generated unary algebra one must generate the tokens, for instance by appending letters to token codes. A free variable y then appears as t_{r·p} with r arbitrary and p an explicit string in the instance, so the equation g(t_{r·p}) = w' asks whether some certificate for w ends with a prescribed string: the instance reduces to the conjunctive closure of the suffix-completion language {(w, s) : ∃c R(w, c·s)}, not of A. For witness relations that are self-reducible in the usual sense (e.g. SAT with assignments, and the Ladner set obtained by blowing holes in SAT), suffix completion reduces to A and F3 survives; for arbitrary A it is unclear, and the question is related to search-versus-decision for NP (Bellare–Goldwasser).
