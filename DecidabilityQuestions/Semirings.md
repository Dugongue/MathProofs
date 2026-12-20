# Opposite answers for two idempotent semirings

[David Ganz, The decidability frontier of Diophantine problems, Question 12.12(2)](https://hexagonmath.org/pdf/2612.00860v1#page=173) asks about the Boolean polynomial semiring and natural numbers with maximum and multiplication. We use the named constants convention in Section 12. The Boolean polynomial variable denotes a formal monomial. Throughout, $\mathbb N$ starts at zero.

## 1. Finite subsets of the naturals

**Theorem.** Solvability of finite systems over $\mathbb B[\mathbb N]$ is computably enumerable complete, even with only the constants $\varnothing,\{0\},\{1\}$ and equations of degree at most two. Positive existential truth has the same degree.

Identify a polynomial with its finite support. Addition is union, multiplication is the sumset $U V=\{u+v:u\in U,v\in V\}$. Write $U\subseteq V$ for $U\cup V=V$, and put $e=\{0\}$, $t=\{1\}$. No complement or intersection symbol is needed.

**External input.** Nonemptiness for conjunctive grammars over one letter is computably enumerable complete. See Jeż and Okhotin, [One-nonterminal conjunctive grammars over a unary alphabet, Proposition 4](https://ii.uni.wroc.pl/~aje/prace/CSR2009.pdf#page=14), taking the comparison language to be empty and complementing the decision set. We use unrestricted numbers of nonterminals. Use the effective binary normal form recalled in [Section 3](https://ii.uni.wroc.pl/~aje/prace/CSR2009.pdf#page=5). First handle acceptance of the empty word by computing the nullable nonterminals by finite closure, sending such inputs directly to a yes instance. In binary normal form one can discard the optional start rule for the empty word on the remaining inputs. Thus all lengths in derivations are positive. The rules are terminal $A\to a$ or

$$
r : \quad A\to B_1C_1\ \&\ \cdots\ \&\ B_kC_k,\qquad k\ge1.
$$

All conjuncts must derive the same length but may split it differently.

**Construction.** Give every nonterminal $A$ a set $X_A$ and require $X_A\subseteq tY_A$ for a fresh set $Y_A$. This excludes zero. Give each binary rule a set $W_r$ with

$$
W_r\subseteq X_{B_i}X_{C_i}\quad(1\le i\le k),\qquad
X_A\subseteq T_A\cup\bigcup_{r\text{ headed by }A} W_r,
$$

where $T_A=t$ if the terminal rule exists and $\varnothing$ otherwise. For the start symbol $S$ require one further finite set $P$ satisfying

$$
e\subseteq P,\qquad tP\subseteq P\cup X_S.
$$

The last two requirements express nonemptiness of the positive set $X_S$. Iteration from zero must exit the finite set $P$. Conversely for any $m\in X_S$ take $P=\{0,\ldots,m-1\}$.

**Soundness.** Induct on $n$ simultaneously for all $A$ with $n\in X_A$. Either $n=1$ comes from a terminal rule or some $W_r$ contains $n$. For each conjunct the inclusion gives a split into two strictly smaller positive lengths. By induction each conjunct derives $a^n$. Hence $A$ derives it. The exit from $P$ supplies an accepted length. Positivity prevents cyclic self-certificates.

**Completeness.** For an accepted length $m$, take all derivable positive lengths up to $m$ for each $X_A$. Use their predecessors for $Y_A$ and, for each $W_r$, the intersection of its indicated sumsets restricted to lengths at most $m$. This intersection describes a choice of witness, never an operation in the input equations. All required splits stay within the bound. Take the prefix $P$ above. Enumeration of finite sets gives the upper bound.

**Exact certificate size.** The least attainable maximum exponent among the unknown supports equals the shortest accepted length. Indeed the exit gives a word in $X_S$, and the preceding construction reaches the bound. Thus no computable function of the system size bounds this exponent on solvable instances. The same holds for the cardinality of $P$, since it contains every nonnegative integer below the first exit. This argument uses finite support essentially.

## 2. A monoid dichotomy

For any fixed computably presented commutative monoid $M$ containing an element $g$ with distinct nonnegative multiples, the same hardness holds over $\mathbb B[M]$ with $t=\{g\}$. Replace the positivity tests by

$$
X_A\subseteq D,\qquad D\subseteq t\cup tD
$$

for one finite set $D$. Call $x$ periodic along $g$ if $x+ig=x+jg$ for some $0\le i<j$. Periodicity persists under addition of any element. A nonperiodic member of $D$ must be a positive multiple of $g$, by tracing predecessors until reaching $g$. An infinite trace in a finite set would repeat a predecessor and give periodicity of the original member. Every multiple of $g$ is nonperiodic. Thus in any split of a multiple of $g$ into two members of $D$, both are positive multiples and their indices sum to the original index. The prefix test exits along the orbit of zero. The previous induction applies. Conversely use the first $m$ positive multiples for $D$.

Consequently every fixed finitely generated computable commutative monoid gives the following dichotomy with named constants. An infinite one has such a generator, since otherwise finitely many finite cyclic submonoids would sum to the entire monoid. For finite $M$ the problem is NP-complete. Membership is immediate. For hardness, complementary truth variables $U,V$ satisfy $U\cup V=e$ and $UV=\varnothing$, forcing exactly one to equal $e$ and the other to be empty. Set each clause union equal to $e$. This extends the group setting of [Ganz, Theorem 12.1](https://hexagonmath.org/pdf/2612.00860v1#page=165) without requiring inverses or cancellation.

## 3. Ordered multiplication

**Theorem.** The full existential theory of $(\mathbb N,\times,\le)$ with arbitrary named natural constants, fixed-modulus congruence tests and a primality predicate is decidable. In particular the positive existential theory of $(\mathbb N,\max,\cdot)$ with constants is decidable.

[Krynicki and Zdanowski, Theorem 5.7](https://www.impan.pl/~kz/files/MKKZ_ArFM.pdf#page=17) already give decidability for the existential theory of multiplication and order in their standard language. We give the argument explicitly for arbitrary supplied constants and the extra predicates. No bound on efficiency is claimed.

**Reduce to monomials.** Replace maxima by finite branches choosing a larger operand. Take disjunctive normal form, split weak inequalities into equality and strict inequality and branch on which variables vanish. Negated primality is zero, one or a product of two factors greater than one, with existential witnesses. Reduce zero terms directly. Remaining variables are positive. Comparisons now involve positive monomials. Congruence tests are ordinary comparisons of residues modulo specified positive integers.

**Solve equalities exactly.** Let the exponent-difference matrix be $A$. For each prime $\ell$ the vector of variable valuations $v$ must satisfy $Av=b_\ell$, $v\ge0$, where only primes in the finitely many coefficients can have nonzero right side. The homogeneous nonnegative integer solutions are generated by their finitely many coordinatewise minimal nonzero members $h_1,\ldots,h_d$. Subtract such a member below any nonzero solution and induct on the coordinate sum. Each inhomogeneous set is likewise a finite union of translates by its minimal members. Finiteness follows from Dickson's lemma. Compute the lists by enumerating minimal vectors and asking Presburger arithmetic whether an uncovered vector remains.

Choose a minimal vector for each coefficient prime, rejecting empty lists. Assemble these choices into base integers $c_i$ by prime powers. Exactly the following finite union of families solves the equalities:

$$
x_i=c_i\prod_{j=1}^{d}t_j^{h_{ji}},\qquad t_j\in\mathbb Z_{>0}.
$$

Indeed each prime's remaining vector is a nonnegative combination of the homogeneous generators. Collect the multiplicities into the valuations of $t_j$. Conversely free parameters add only homogeneous solutions.

**Extra tests.** A monomial is prime precisely when its coefficient is prime and all occurring parameters equal one, or its coefficient is one and a single occurring parameter of exponent one is prime with all others one. Branch accordingly and substitute forced ones. Enumerate parameter residues modulo the common multiple of all congruence moduli, checking all residue conditions. With no moduli take modulus one. A prime in a noncoprime class must divide the modulus, so enumerate it and substitute. Every remaining coordinate ranges over a positive arithmetic progression or its primes in a coprime class.

**Strict inequalities.** In coordinates $u_j=\log t_j$ the remaining real region is

$$
u\ge0,\qquad Cu<b
$$

with integer matrix and entries of $b$ logarithms of positive rationals. Mixed strict and weak Fourier–Motzkin elimination is exact. Signs of rational linear combinations of these logarithms reduce, after clearing denominators, to comparison of a positive rational with one. Reject an empty region. With no coordinates left accept a feasible branch.

If some coordinate is bounded above, elimination onto that coordinate gives an effective bound. For instance a bound $d u_j\le\log r$ with positive integer $d$ gives $t_j\le\max(1,\lceil r\rceil)$. Enumerate the admissible integers and recurse after substitution. Strict upper bounds can be relaxed for enumeration and checked after substitution.

Otherwise there is a common recession direction $v$ with every entry positive and $Cv\le0$. Indeed the weak closure is obtained by relaxing the strict rows, by interpolation with a feasible point. For each unbounded coordinate the polyhedral recession theorem gives a direction increasing that coordinate. All directions are nonnegative, so add them. Along $u+sv$ all coordinates tend to infinity while the original strict slacks stay bounded away from zero.

Choose admissible integers at relative error tending to zero from $\exp(u_j+sv_j)$. For ordinary progressions this is rounding. For prime progressions use the [prime number theorem in arithmetic progressions](https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf#page=1), which supplies a prime in every fixed positive relative interval sufficiently far out. The logarithmic errors tend to zero, preserving all strict inequalities simultaneously. Hence this branch accepts. No effective prime-gap bound is needed. Each recursive enumeration removes a coordinate.

## 4. Where quantification changes the answer

With arbitrary Boolean connectives the existential-universal fragment of ordered multiplication is already computably enumerable complete. Successor is $x<y$ with no $u$ strictly between them. For positive $z$, addition $x+y=z$ is equivalent to

$$
(zx+1)(zy+1)=z^2(xy+1)+1.
$$

The difference is $z(x+y-z)$. Handle $z=0$ separately by $x=y=0$. Use existential variables for all intermediate values and a final universal block for the successor tests. DPRM gives hardness. For membership enumerate the first block and use the existential decision procedure on the negated universal matrix with the chosen constants. Since order is definable by maximum, this also applies with maximum and multiplication. This last claim uses negations.

## 5. Formal scope

The following Lean proof checks the equivalence between positive-length grammar semantics and bounded certificates with a prefix exit. The recurrence is the input semantics. Rule covers here inline the sets $W_r$. Conversely assign each rule its covered lengths as in Section 1. The external grammar hardness theorem, translation to semiring syntax and the other decision procedures are mathematical arguments outside this formal fragment.

```lean
import Std

theorem unaryCertificate {A R : Type} (s : A) (terminal : A → Prop)
    (rule : A → R → Prop) (pair : R → A → A → Prop)
    (L : A → Nat → Prop)
    (law : ∀ a n, L a n ↔ 0 < n ∧ ((terminal a ∧ n = 1) ∨
       ∃ r, rule a r ∧ ∀ b c, pair r b c →
         ∃ i j, i + j = n ∧ L b i ∧ L c j)) :
    (∃ n, L s n) ↔
    ∃ (M : Nat) (X : A → Nat → Prop) (P : Nat → Prop),
      (∀ a n, X a n → 0 < n ∧ n ≤ M) ∧
      (∀ a n, X a n → (terminal a ∧ n = 1) ∨
        ∃ r, rule a r ∧ ∀ b c, pair r b c →
          ∃ i j, i + j = n ∧ X b i ∧ X c j) ∧
      P 0 ∧ (∀ n, P n → n ≤ M) ∧ (∀ n, P n → P (n+1) ∨ X s (n+1)) := by
  constructor
  · rintro ⟨m, hm⟩
    refine ⟨m, fun a n => L a n ∧ n ≤ m, fun n => n < m, ?_, ?_,
      ((law s m).mp hm).1, ?_, ?_⟩
    · intro a n h
      exact ⟨((law a n).mp h.1).1, h.2⟩
    · intro a n h
      rcases ((law a n).mp h.1).2 with ht | ⟨r, hr, hs⟩
      · exact Or.inl ht
      · refine Or.inr ⟨r, hr, ?_⟩
        intro b c hc
        obtain ⟨i,j,e,hi,hj⟩ := hs b c hc
        have hn : n ≤ m := h.2
        exact ⟨i,j,e,⟨hi,by omega⟩,⟨hj,by omega⟩⟩
    · intro n h
      exact Nat.le_of_lt h
    · intro n h
      change n < m at h
      by_cases e : n+1 = m
      · right
        rw [e]
        exact ⟨hm, Nat.le_refl m⟩
      · left
        change n+1 < m
        omega
  · rintro ⟨M,X,P,bound,cover,start,cap,step⟩
    have sound : ∀ n a, X a n → L a n := by
      intro n
      induction n using Nat.strongRecOn with
      | ind n ih =>
        intro a h
        refine (law a n).mpr ⟨(bound a n h).1, ?_⟩
        rcases cover a n h with ht | ⟨r, hr, hs⟩
        · exact Or.inl ht
        · refine Or.inr ⟨r, hr, ?_⟩
          intro b c hc
          obtain ⟨i,j,e,hi,hj⟩ := hs b c hc
          have pi := (bound b i hi).1
          have pj := (bound c j hj).1
          exact ⟨i,j,e,ih i (by omega) b hi,ih j (by omega) c hj⟩
    apply Classical.byContradiction
    intro no
    have allP : ∀ n, P n := by
      intro n
      induction n with
      | zero => exact start
      | succ n ih =>
        rcases step n ih with h | h
        · exact h
        · exact False.elim (no ⟨n+1, sound _ _ h⟩)
    have := cap (M+1) (allP _)
    omega
```
