# Word equations with a fixed number of variables under length and letter-count constraints

Status: Informal, for review.

## Summary

Kumabe and Uezato (hexagon:2612.03778) prove that a word equation with k distinct variables can be solved deterministically in time n^{k^{O(k)}}, so Word Equation is in XP for the parameter k. The source paper says its proof was generated and simplified by an AI system (GPT-6.3 Astra). This note asks how far a fixed-k result can survive when arithmetic constraints on the solution are added. Constraints on two independent letter counts make the problem undecidable already for a fixed, absolute number of variables (Theorem 3). This is a fixed-k accounting of the Büchi–Senger construction. With one variable, Presburger constraints on the length or on the letter counts stay polynomial-time decidable (Theorem 1). With length constraints only, two variables already put divisibility into the length set (Theorem 2). So any XP algorithm for length constraints would have to decide existential Presburger arithmetic with divisibility. Lipshitz showed that theory is decidable, and Theorem 4 shows it is also the ceiling of what a parametric description can yield. The fixed-k algorithm does not extend directly, because its key tool, the shortest solution, is not preserved by constraints (Obstruction 5).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | k = 1: word equation plus any Presburger constraint on (|X|, Parikh vector of X) is decidable in polynomial time (unary coefficients) | PROVED modulo the classical structure theorem for one-variable equations |
| 1a | One-variable equation, not syntactically trivial: at most one solution of each length | PROVED |
| 2 | k = 2: the length set of a two-variable system can be {(m, ℓ) : (m+1) divides ℓ}; so fixed-k length-constrained solving expresses divisibility | PROVED (the single-equation form is modulo the classical system-to-equation lemma) |
| 3 | There are absolute constants k₀ and s₀ such that word equations with k₀ variables over s₀ letters, plus linear constraints among letter counts, are undecidable (Σ⁰₁-complete) | PROVED modulo MRDP (Davis–Putnam–Robinson–Matiyasevich) |
| 4 | Length sets of parametric families in which each exponent parameter sits over a single power occurrence are ∃PAD-definable; a parameter shared by two bases with different period lengths yields a bilinear relation | PROVED |
| 5 | The Kumabe–Uezato method does not carry over to constraints as it stands: shortest constrained solutions can need exponential length (binary coefficients), and the minimality arguments of their §3 fail | OBSTRUCTION |
| 6 | Threshold table: no constraints XP for every k; letter counts: P at k = 1, undecidable at k ≥ k₀; lengths: P at k = 1, ∃PAD-hard shadow at k = 2, decidability open for every k ≥ 2 | Summary of 1–5 plus cited results |

## 1. One variable

**Lemma 1a.** Let U = V be a word equation in one variable X with constants, and suppose U and V are not syntactically identical. For every ℓ ∈ N there is at most one solution X with |X| = ℓ.

*Proof.* Cancel the longest common prefix of U and V; this does not change the solution set. If both sides are now empty, U and V were identical, which we excluded. If both begin with constants, these differ and there is no solution. If exactly one side is empty, the other must map to ε, which forces X = ε (and no constants remain); the claim holds. Otherwise one side, say U, begins with X and V begins with a constant. Fix ℓ and a solution h with |h(X)| = ℓ. For 0 ≤ i < ℓ, h(X)[i] = h(V)[i]. Because V begins with a constant, position i of h(V) is either a constant, determined by the equation and ℓ alone, or position j of an occurrence of h(X) with j < i. By induction on i every letter of h(X) is determined by ℓ. □

**Theorem 1.** For one-variable word equations, satisfiability together with a Presburger formula φ(|X|, (|X|_c)_{c∈Σ}) with unary coefficients is decidable in polynomial time.

*Proof (modulo cited results).* By the classical description of one-variable solution sets, these sets have the following form. Eyono Obono, Goralčík and Maksimenko (1994) and Dąbrowski and Plandowski (2004) give it, and Jeż (2016) computes it in linear time. The set is a finite set F of explicitly listed solutions, possibly together with one family {(pq)^i p : i ≥ 0}, where p, q are explicit words. The size of F is polynomially bounded in n (the cited works give much better bounds). On the family, the length and the Parikh vector are affine in i: Parikh((pq)^i p) = i·Parikh(pq) + Parikh(p). So the constraint becomes a Presburger formula in one integer variable i with polynomially bounded coefficients. Its satisfiability is decidable in polynomial time, because a one-variable existential Presburger formula is a Boolean combination of intervals and congruences. For each element of F, evaluate φ directly. □

Remark. Lemma 1a is all one needs for constraints that fix the length (|X| = ℓ in binary). The Plandowski–Rytter length-prescribed procedure, as used in Lemma 2 of hexagon:2612.03778, then decides the instance in time polynomial in n and log ℓ.

## 2. Two variables already encode divisibility in the length set

**Theorem 2.** Over {a, b} consider the system

  S:  Y a = a Y,  X Y b = Y b X.

Its solutions are exactly Y = a^m, X = (a^m b)^j with m, j ∈ N. Hence the length set is {(|Y|, |X|)} = {(m, ℓ) : (m+1) | ℓ}.

*Proof.* Two words commute if and only if they are powers of a common word (Lyndon–Schützenberger). Since a is primitive, Ya = aY forces Y ∈ a*, Y = a^m. The word a^m b is primitive: it has exactly one b, so it is not a proper power. So X commutes with it if and only if X ∈ (a^m b)*. Conversely each such pair is a solution. □

A system of equations in the same variables can be turned into a single equation without new variables. The classical construction combines U₁ = V₁, U₂ = V₂ into one equation using two distinct letters; see Karhumäki, Mignosi and Plandowski (2000) for the construction and its correctness. Applied to S, it gives one equation in two variables with the same length set. A related example appears in Lin and Majumdar (arXiv:1805.06701). They show that the length abstraction of the quadratic equation xaby = yabx is not Presburger-definable: it involves a gcd condition, which is ∃PAD-definable.

**Consequence.** Fix k ≥ 2. Take a family of instances "word equation in k variables plus linear length constraints". Any decision procedure for it must decide, among other things, existential sentences in which divisibility atoms u+1 | v appear, with one atom per two variables. Lipshitz (1976) proved existential Presburger arithmetic with divisibility (∃PAD) decidable. Lechner, Ouaknine and Worrell (2015) place it in NEXP and show it NP-hard. So Theorem 2 does not give undecidability. It shows that a length-constrained extension of hexagon:2612.03778 must handle a shadow that is strictly beyond Presburger arithmetic.

## 3. Letter counts: undecidability at a fixed number of variables

Let Σ contain letters a_t, b_t for t = 1, …, μ. A *letter-count constraint* is a linear equation or inequality with integer coefficients among the numbers |Z|_c (Z a variable, c ∈ Σ).

**Gadget.** For each t, the system A a_t = a_t A, W A b_t = A b_t W forces A = a_t^x and W = (a_t^x b_t)^y (proof of Theorem 2). Then |A|_{a_t} = x, |W|_{b_t} = y and |W|_{a_t} = xy. Two variables thus realise one multiplication atom z = x·y, with z, x, y read as letter counts.

**Theorem 3.** There are absolute constants k₀, s₀ such that the following problem is undecidable: given a word equation with at most k₀ variables over an alphabet of at most s₀ letters, together with finitely many letter-count constraints, decide whether a solution exists. It is Σ⁰₁-complete.

*Proof (modulo MRDP).* By the theorem of Davis, Putnam, Robinson and Matiyasevich there is a universal Diophantine polynomial P(a, x₁, …, x_ν). That is, {a : ∃x P(a, x) = 0} is an undecidable recursively enumerable set. Write P = 0 in Skolem form: a system of atoms z = x + y, z = 1 and z = x·y over N, with μ multiplication atoms. Treat a as one more unknown, pinned by the linear constraint a = (given value). Then μ is a constant depending only on P. Introduce one gadget (A_t, W_t) on fresh letters a_t, b_t for each multiplication atom. Express each integer unknown as one fixed letter count of one gadget variable. Express every additive atom, every identification of the same unknown across gadgets, and the parameter a as linear letter-count constraints. Combine the 2μ gadget equations into one equation (Section 2). Solutions of the word instance then correspond exactly to solutions of P(a, x) = 0. This gives k₀ ≤ 2μ and s₀ ≤ 2μ + 2. Membership in Σ⁰₁ holds because solutions can be enumerated and checked. □

Credit. The idea of reading a product off (a^x b)^y through two letter counts is due to Büchi and Senger (1988). Our contribution is only the fixed-k bookkeeping, set against the XP theorem. With hexagon:2612.03778, it shows that for each fixed k ≥ k₀ the plain problem is polynomial-time solvable while the letter-count version is undecidable. We did not optimise k₀. An explicit universal polynomial (for example a degree-4 universal polynomial of Jones) gives an explicit but large bound.

Gap from Theorem 1: letter-count constraints are polynomial at k = 1 and undecidable at k ≥ k₀. The exact threshold is open (Question Q2).

## 4. What a parametric description can and cannot give

Call a *simple parametric word* a word built from constants and integer parameters by concatenation and the operation w ↦ w^i, where each parameter i is the exponent of exactly one occurrence of a power.

**Theorem 4.** (a) Let the solution set of an equation be a finite union of tuples of simple parametric words, with parameters allowed to be shared between variables only through the same power occurrence. Then its length set is ∃PAD-definable, so satisfiability under Presburger length constraints is decidable (Lipshitz). The same holds for the Parikh image when every power base has a Parikh vector that is a fixed multiple of a single varying quantity (see the proof); in general we claim only the length set.

(b) If one parameter j is the exponent of two powers u^j and v^j whose bases have independent lengths α and β, the length shadow contains the relation {(αj, βj)}. That is a bilinear relation between two read-outs, the configuration exploited in Theorem 3.

*Proof.* (a) Induct on the construction. A constant has a constant Parikh vector. Concatenation adds vectors. For w^i, introduce an ∃PAD variable m for |w| (more generally one per coordinate of Parikh(w)) and a variable P = i·m. Because i occurs nowhere else, "∃i : P = i·m" is exactly the divisibility atom m | P (with m = 0 ⇒ P = 0). For coordinates, use one P_c per letter with the common quotient i. This needs equal quotients, so "∃i ∀c : P_c = i·m_c". In general that is not ∃PAD. It is ∃PAD when the m_c are fixed multiples of one variable quantity, which holds when the base w is itself built from fixed words and earlier powers along one chain; for the length alone a single atom always suffices. A finite union is a disjunction. (b) Directly, |u^j| = αj and |v^j| = βj. □

Interpretation. With length constraints only, everything reduces to one homomorphism into (Z, +). This is the rank-one situation described in BilinearReadOutIgnitionLaw (Theorem 3 there: reductions through a single shadow land in ∃(Z, +, |)). Theorem 4(a) is the word-equation form of that ceiling. Theorem 4(b) marks the only route out: an exponent shared by two powers whose bases have independent lengths. It is open whether a single equation with few variables can force such sharing under length constraints alone. Question Q1 asks this.

Relation to Hmelevskii's theorem. Hmelevskii (1971) proved that solutions of constant-free equations in three unknowns admit a finite parametric description. Saarela gave a modern treatment with complexity bounds. Nested parametric words of the form (u^i v)^j occur there. If the parameters in that description are all simple in the sense above, Theorem 4(a) gives decidability of constant-free three-unknown equations under length constraints. We have not checked whether they are, so we state this only as a conditional route (Question Q3).

## 5. Why the XP algorithm does not extend directly

1. Theorem 1 of hexagon:2612.03778 works with a shortest solution. Its §3 bounds repetition (the local bound k^{O(k)} p for a factor of period p) by shortening a solution while keeping it a solution. Under a constraint such as |X| = N, or |X| ≥ N with N in binary, no solution has polynomial length. A shortened solution violates the constraint. So the exponent-of-periodicity bounds, and with them the scale-doubling argument of §4, have no analogue.
2. Output format survives: a straight-line program can still represent a solution of exponential length. The obstruction lies in the search, not in the representation.
3. With unary coefficients the length blow-up is not forced by the constraint alone. For gadgets like Theorem 2 combined by length equalities, the least solutions have length lcm-type products of k quantities each ≤ n, so n^{O(k)}. We do not know whether every satisfiable fixed-k instance with unary length constraints has a solution of size n^{f(k)}. A positive answer would put the problem in NP for fixed k (guess lengths, then apply length-prescribed solving). It would not by itself give XP.

## 6. Threshold table

| constraint type | k = 1 | k = 2 | fixed k ≥ k₀ | unbounded k |
|---|---|---|---|---|
| none | linear time (Jeż) | polynomial (Dąbrowski–Plandowski; Ilie–Plandowski) | XP: n^{k^{O(k)}} (Kumabe–Uezato, hexagon:2612.03778) | PSPACE (Plandowski; Jeż), NP-hard |
| linear length | P (Thm 1) | length set ⊋ Presburger, ∃PAD-type (Thm 2); decidability open | open | open (Matiyasevich 1968 problem) |
| linear letter counts (≥ 2 independent) | P (Thm 1) | open | undecidable (Thm 3) | undecidable (Büchi–Senger) |
| quadratic equations + length | n/a | n/a | n/a | decidable via ∃PAD (Lin–Majumdar) |

Background on logic. The full first-order theory of the free monoid with concatenation is undecidable (Quine 1946). Durnev showed undecidability already for short positive quantifier prefixes; we did not re-verify the exact prefix and variable counts, so we cite Durnev (1995) only for the qualitative statement. By Makanin (1977) the existential theory is decidable, and Kumabe–Uezato now gives XP in the number of variables for it. A fixed-variable bound for ∃∀-sentences would need more than Theorem 1 of hexagon:2612.03778: a ∀-block over words cannot be eliminated by solving equations.

On fine-grained lower bounds: we use no hypothesis of the form "no n^{o(k)} algorithm unless ETH fails", since ETH is known to be false. The lower bounds here are unconditional (undecidability) or structural (definability).

## Open questions

- Q1. Is there a word equation with a bounded number of variables, plus length constraints only, whose length shadow contains a bilinear relation (as in Theorem 4(b))? If yes, is H10 reducible, giving undecidability at fixed k (Matiyasevich's 1968 programme at fixed k)?
- Q2. What is the least k at which letter-count constraints become undecidable? It lies between 2 and k₀. Is it already 2, using a single gadget with one multiplication plus a cleverer encoding?
- Q3. Are the parameters in Hmelevskii's description of three-unknown constant-free equations simple, so that Theorem 4(a) applies?
- Q4. For fixed k and unary length constraints, is there always a solution of size n^{f(k)} when one exists (NP membership for fixed k)?
- Q5. Does the Kumabe–Uezato method extend to regular constraints at fixed k? The shortening arguments interact with automata states only through a bounded factor, and this looks plausible but is unchecked.

## Credits

- S. Kumabe, Y. Uezato, Word equation is in XP, hexagon:2612.03778v1. The paper states that GPT-6.3 Astra generated and simplified the proof of its Theorem 1 and wrote the manuscript. We use it as a cited result and did not re-verify it here.
- J. R. Büchi, S. Senger, Definability in the existential theory of concatenation and undecidable extensions of this theory (1988).
- A. W. Lin, R. Majumdar, Quadratic word equations with length constraints, counter systems, and Presburger arithmetic with divisibility, arXiv:1805.06701.
- Yu. Matiyasevich, A connection between systems of words-and-lengths equations and Hilbert's tenth problem (1968).
- L. Lipshitz, The Diophantine problem for addition and divisibility (1976); A. Lechner, J. Ouaknine, J. Worrell, On the complexity of linear arithmetic with divisibility (2015).
- M. Davis, H. Putnam, J. Robinson, Yu. Matiyasevich (MRDP theorem); J. P. Jones, universal Diophantine equation (1982).
- G. S. Makanin (1977); W. Plandowski; A. Jeż (one-variable equations in linear time; recompression); W. Plandowski, W. Rytter (length-prescribed solving).
- S. Eyono Obono, P. Goralčík, M. Maksimenko (1994); R. Dąbrowski, W. Plandowski (2004); L. Ilie, W. Plandowski.
- J. Karhumäki, F. Mignosi, W. Plandowski, The expressibility of languages and relations by word equations (2000).
- Ju. I. Hmelevskii (1971); A. Saarela (Hmelevskii's theorem and its complexity).
- W. V. Quine (1946); V. G. Durnev (1995); R. C. Lyndon, M.-P. Schützenberger.
- BilinearReadOutIgnitionLaw and CliffordGluingCreatesBilinearHardness (earlier packages in this repository) for the rank-one ceiling. This note settles nothing in their open rank-one entries (free-monoid length constraints); it adds the fixed-k letter-count threshold and the ∃PAD ceiling for simple parametric families.
- ETH is false (cited result used in earlier packages here); no ETH-conditional bounds are used.
