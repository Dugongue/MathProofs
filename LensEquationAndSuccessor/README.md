# The lens equation and "plus one": undecidable until you measure something

> **Status.** Informal written proofs, self-checked, for review. Nothing here is machine-checked. Results marked as using Bhargava–Burungale (arXiv 2611.16130) depend on that preprint; without it, read "at least as hard as deciding rational zeros of polynomials".

Let **L** = (Z_{>0}; S, H), where S(x,y) means y = x + 1 and H(x,y,z) means 1/x + 1/y = 1/z. H is the thin-lens equation, the law of two resistors in parallel, and the height at which two crossed ladders meet. A *system* is a finite conjunction of S- and H-atoms. A system is *connected* if its variables are connected by shared atoms.

**Main results.**

1. *(Hardness.)* Rational polynomial feasibility H10(Q) reduces in polynomial time to solvability of systems. With Bhargava–Burungale, solvability is c.e.-complete.
2. *(One measurement suffices.)* A connected system has only finitely many solutions with a given value of any one variable, and they can be listed. So solvability is decidable as soon as one variable is given, and undecidable (with BB) when none is.
3. *(Nothing is definable.)* Every relation first-order definable in L, with all quantifiers and negations allowed, lies in the polynomial hierarchy. Order, addition, multiplication, divisibility and coprimality are not first-order definable in L.
4. *(Exact degree.)* The full first-order theory of L is truth-table reducible to the halting problem. With BB it has degree exactly 0′.
5. *(Border.)* Lens equations with no successor: polynomial time. With BB, an absolute constant number of successors already suffices for undecidability, and so does an absolute constant number of lens equations.

Here BB denotes M. Bhargava and A. Burungale, arXiv 2611.16130: Z is Diophantine in Q. It is used only where indicated. The common-scale device in Theorem 1 is that of the package `DualNumberBinaryFeasibility`.

---

## 1. Hardness

**Theorem 1. PROVED.** H10(Q) reduces in polynomial time to solvability of systems in L. With BB, solvability is c.e.-complete.

*Gadgets.*

- **Doubling.** H(d,d,x) says d = 2x.
- **Squaring.** For x ≥ 2 the conjunction

 S(y,x), S(x,z), H(p,p,y), H(q,q,z), H(q,r,p), S(r,w)

 says exactly w = x². Indeed y = x−1 ≥ 1, z = x+1, p = 2(x−1), q = 2(x+1), and
 1/r = 1/p − 1/q = (1/2)·(2/(x²−1)) = 1/(x²−1),
 so r = x²−1 and w = x². All values are positive integers when x ≥ 2, and the conjunction has no solution at x = 1. It uses three S-atoms.

*Source.* A polynomial equation over Q is first turned into an arithmetic circuit all of whose wires may be taken strictly positive. Write each unknown as a difference of two, carry differences as pairs (p,q) with (p,q)(s,t) = (ps+qt, pt+qs), and at the end require that the two components of the output agree. Any rational root lifts to a solution with all wires > 0: choose both members of each input pair positive; sums and products of positive numbers are positive; a constant c is the pair (c+1, 1) if c ≥ 0 and (1, 1−c) if c < 0. Conversely any rational solution of the circuit gives a root. So it suffices to encode: a wire equal to 1, and gates a + b = c, ab = c, over positive rationals.

*Encoding.* Wire a becomes a variable n_a, and a decodes as n_u/n_a, where u is the wire equal to 1.

- a + b = c becomes H(n_a, n_b, n_c).
- ab = c is equivalent to (a+b)² + c² + 1 = (c+1)² + a² + b². Introduce sums s = a+b, t = c+1 by H, square the six variables n_s, n_c, n_u, n_t, n_a, n_b, add the reciprocals of the three squares on each side with H, and use the same variable for both totals.

*Soundness.* In a solution put U = 1/n. The equations give U_s = U_a + U_b, U_t = U_c + U_u and U_s² + U_c² + U_u² = U_t² + U_a² + U_b², i.e. U_aU_b = U_cU_u. Dividing by U_u shows that the decoded values satisfy every gate.

*Completeness.* Take a positive rational solution. Let Q be the finite list of all wire values and auxiliary sums, and R the list of all squares and partial sums of squares. Choose D divisible by all numerators of Q and R, and D > max Q·(1+1). Put n_q = D/q for q in Q, so n_q is an integer ≥ 2, and D²/r for r in R, an integer. Squaring sends D/q to D²/q², and every H-atom holds. ∎

No constants, no inequalities and no disjunction are used. The scale D occurs only in the witness.

---

## 2. Properness

**Lemma 2. PROVED.** If a, b occur in a common true atom of L then b ≤ 2a².

*Proof.* For S, x + 1 ≤ 2x². For H let x ≤ y. Then 1/z > 1/x ≥ 1/(2z), so z < x ≤ 2z, so z is the least of the three values. Also 1/y = 1/z − 1/x ≥ 1/(xz), because the right side is a positive fraction with denominator xz. So y ≤ xz ≤ 2z². ∎

Give Z_{>0} the graph metric d in which a, b are adjacent when they occur in a common true atom (the Gaifman graph). By Lemma 2 the ball of radius r about a lies in [1, (2a)^{2^r}]. So balls are finite and computable.

**Theorem 3 (one measurement suffices). PROVED.** Let Σ be a connected system with K variables.

(a) In a solution with x_1 = a every variable is at most (2a)^{2^K}. Solutions with x_1 = a can be listed.

(b) There is an algorithm which, given a system and a value for at least one variable in each connected component, decides solvability.

(c) Given BB, no algorithm decides solvability of connected systems in which no value is given.

*Proof.* (a), (b): Lemma 2. (c) Theorem 1, once the system there is connected. Wires of the circuit that lie in no common component with n_u can be joined to it by a vacuous sum a + 1 = e with a fresh wire e; this preserves positivity and solvability. ∎

**Corollary 4.** No fixed system Σ(x, ȳ) has an undecidable set {a : Σ(a, ȳ) is solvable}: fix once for all which of the components not containing x are solvable, and use (a). An undecidable family must carry its input in its shape, never as a value.

---

## 3. What is definable

**Theorem 5. PROVED.**

(a) Every relation on Z_{>0} first-order definable in L is in the polynomial hierarchy. Positive-existential ones are in NP.

(b) None of the following is first-order definable in L: x < y; x + y = z; xy = z; x | y; gcd(x,y) = 1.

(c) There is a computable map sending each first-order sentence of L to a Boolean combination of Σ_1 statements of arithmetic with the same truth value. Hence Th(L) is truth-table reducible to 0′. With BB, Th(L) has Turing degree 0′.

*Proof.* By Gaifman's theorem, effectively, every first-order formula φ(x̄) in the finite relational language {S, H} is equivalent to a Boolean combination of r-local formulas ψ(x̄), whose quantifiers range over the ball of radius r about x̄, and basic local sentences

 ∃y_1…∃y_s ( ⋀_{i<j} d(y_i,y_j) > 2r ∧ ⋀_i θ^{(r)}(y_i) ), θ^{(r)} r-local.

(a) For fixed φ the basic local sentences are finitely many fixed truth values. In an r-local formula all quantifiers are over integers with polynomially many bits in x̄ (Lemma 2, r fixed), membership in a ball is certified by a path of bounded length, and atoms are polynomial-time checkable. For a positive-existential φ bound the witnesses in components meeting x̄ by Lemma 2; other components contribute fixed truth values.

(c) Distances and r-local properties of given integers are computable, so a basic local sentence is Σ_1. This bounds Th(L). With BB, Theorem 1 reduces 0′ to Th(L).

(b) Fix φ, and let r be its locality radius. If d(x̄, ȳ) > 2r+1, the truth of φ(x̄, ȳ) depends only on the (r-local, bounded quantifier rank) types of x̄ and of ȳ, since the ball about (x̄, ȳ) is then a disjoint union with no atom meeting both parts. There are finitely many such types. Any infinite set X of integers therefore contains two elements a ≠ a′ of the same type, in fact an infinite subset of one type. Any finite set is at distance > 2r+1 from all sufficiently large integers.

- *Order.* Choose a, a′ of the same type at distance > 2r+1. Then φ(a,a′) ⟺ φ(a′,a), false for <.
- *Addition.* a ≠ a′ of the same type; y large. Then φ(a, y, a+y) ⟺ φ(a′, y, a+y), but a′ + y ≠ a + y.
- *Multiplication.* The same with (y, ay).
- *Divisibility and coprimality.* a = ℓ, a′ = ℓ′ distinct primes of the same type, y = ℓP with P a large prime. Then ℓ | y, ℓ′ ∤ y; and gcd(ℓ,y) ≠ 1 = gcd(ℓ′,y). ∎

*Remark.* Each single integer is positive-existentially definable: 1 by S(x,y) ∧ H(y,y,x) (x + 1 = 2x), and then by successors. So every number has a name in L, the successor function is an atom, and yet the order of the numbers is not expressible.

*Remark (signs).* Over nonzero integers of both signs H is still proper. If |x| ≤ X, two of the three reciprocals sum to ±1/x, so one of them is at least 1/(2X) in absolute value; the third reciprocal is then nonzero with denominator at most 2X². So Theorems 3 and 5 hold there with the same proof.

---

## 4. The border

**Theorem 6.**

(a) PROVED. Systems of H-atoms only are solvable iff the linear system U_x + U_y = U_z has a strictly positive rational solution. So solvability is in P. The same holds if atoms y = cx, c a fixed positive rational, are added.

(b) PROVED. Systems of H-atoms with some variables fixed to given integers are decidable.

(c) PROVED. If S is replaced by y = x + c for a fixed c ≥ 1, or by y = x², Theorem 1 holds.

(d) PROVED, using BB. There is a constant K such that solvability of systems with at most K S-atoms and any number of H-atoms is c.e.-complete.

(e) PROVED, using BB. There is a constant K′ such that solvability of systems with at most K′ H-atoms and any number of S-atoms is c.e.-complete.

With both numbers bounded there are only finitely many connected shapes up to renaming, so solvability is trivially decidable.

*Proof.* (a) A strictly positive rational solution (p_i/q_i) scaled by 1/lcm(p_i) consists of unit fractions. Strict feasibility is linear programming. An atom y = cx is U_x = cU_y.

(b) A component containing a fixed variable is settled by Lemma 2, the others by (a).

(c) For y = x²: immediate from the proof of Theorem 1. For y = x + c: for x > c,
1/(2c(x−c)) − 1/(2c(x+c)) = 1/(x²−c²),
multiplication by 2c is a chain of H-atoms, and c successive shifts by c add c². In the completeness argument take D large enough that every squared register exceeds c.

(d) By Davis–Putnam–Robinson–Matiyasevich and BB there are a c.e.-complete set A and a fixed integer polynomial P with: t ∈ A iff P(t, x̄) = 0 for some rational x̄. In the reduction of Theorem 1 the wire with value t is made from the unit by O(log t) additions, that is, by H-atoms only. (Use the pair (t+1, 1).) The remaining circuit is fixed, and S-atoms occur only in its squaring gadgets.

(e) With the same P, obtain the ratio from chains of successors. Let x−t, x, x+t be linked by successor chains. Form w = x² by the squaring gadget and m = w − t² by t² successors, and impose H(x+t, v, x−t). Then
1/v = 1/(x−t) − 1/(x+t) = 2t/m.
So with m as the unit u, the variable v decodes as 2t. The number of H-atoms is independent of t, and the circuit for P(t, x̄) = 0 is expressed from the wire 2t by a fixed circuit (for instance clear denominators in P(T/2, x̄)). Completeness: the unit register m = D must be divisible by a prescribed N and by 2t, and large; take x = t + 2tNk, so m = 2tNk(2t + 2tNk). ∎

OPEN: the least K in (d). For K = 1 the question becomes: given a homogeneous rational linear system, is there a positive integer solution (d_i) and two marked coordinates with d_1 = g(x+1), d_2 = gx, g = gcd(d_1,d_2), such that every d_i divides g·x(x+1)?

---

## 5. Four faces

In each case "letters" stand for unknown positive whole numbers; the same letter has the same value throughout. Statements marked † use BB; without BB read "H10(Q)-hard". In each, Theorem 3 gives the companion statement: *if the picture is connected and you are told the value of any one letter, everything can be determined.*

### 5.1 Crossed ladders

Two vertical poles of heights a, b stand on level ground. Taut ropes run from the top of each to the foot of the other. They cross at height ab/(a+b), whatever the distance between the poles. So the figure "pole c reaches exactly the crossing" is H(a,b,c), and distances never matter. Let the only other statement be "pole b is pole a wearing a one-foot hat".

**Theorem 7†. PROVED.** There is no algorithm deciding whether a drawing of poles, ropes and one-foot hats can be built with all poles a whole number of feet high. If the drawing is connected and the height of one pole is written on it, there is such an algorithm.

With arbitrary real heights the question is decidable (Tarski).

### 5.2 The optician

Thin converging lenses, parallel light. Two lenses in contact with focal lengths a, b act as one with focal length c, 1/c = 1/a + 1/b. A lens of focal length x+1 worn one centimetre in front of a plane acts there like a lens of focal length x: this is the correction from spectacles to contact lenses. So both atoms are equivalences between lenses.

**Theorem 8†. PROVED.** Given finitely many facts of the two forms "lenses a and b in contact are as strong as c" and "spectacle lens b, one centimetre away, is as strong as contact lens a", there is no algorithm deciding whether whole-centimetre focal lengths exist that fit. Once the focal length of one lens (in a connected list) has been measured, there is.

### 5.3 One planar circuit with silent galvanometers

A *bridge* has two branches between the same two rails: 1 Ω followed by a two-terminal network N, and 1 Ω followed by a two-terminal network N′, with a galvanometer joining the two midpoints. It reads zero iff R(N) = R(N′), whatever the resistance of the galvanometer. Hang any number of bridges side by side across one battery. The circuit is planar.

**Theorem 9†. PROVED.** For such circuits, with every N either a resistor, two resistors in parallel, or a resistor in series with 1 Ω, and every resistor marked 1 or by a letter, there is no algorithm deciding whether whole-ohm values of the letters make every galvanometer read zero.

*Proof.* N = a ∥ b, N′ = c gives H(a,b,c); N = a + 1 Ω, N′ = b gives S(a,b). Apply Theorem 1. ∎

If series connection of two lettered resistors is also allowed, the unit becomes superfluous and the problem becomes *exactly* H10(Q):

**Theorem 10. PROVED (unconditional).** Circuits of balanced bridges with letters only, N being a letter or two letters in series or in parallel, have a whole-ohm solution iff they have a rational one, and the question is many-one equivalent to H10(Q).

*Proof.* The two ratio resistors of each bridge are one common letter. Equations are homogeneous, so rational and integral solvability coincide, and positive rational solvability reduces to H10(Q) by four squares. Conversely fix a letter u as unit and decode x as x/u. Sums are series. For the square: s = x + u in series; 1/v = 1/x − 1/s = u/(x(x+u)) in parallel; then v = x²/u + x, and v = y + x in series gives y = x²/u. Products follow by the identity in Theorem 1, and all wires can be kept positive as there. ∎

Over the reals all of these are decidable. So: real resistors decidable; whole-number resistors with a unit and only parallel connection, undecidable†; letters only and parallel only, polynomial time.

### 5.4 A sangaku

Circles resting on a line. Two circles of radii r, s on the same side of the line touch each other iff their points of contact with the line are 2√(rs) apart, and are disjoint iff farther apart. Two circles on opposite sides touch iff they rest on the same point.

- **Kissing triple.** Circles a, b, c on the same side touch each other, c in the middle. Then 2√(ac) + 2√(cb) = 2√(ab), that is 1/√a + 1/√b = 1/√c.
- **Five-coin figure.** Above the line, unit coins A, B and a circle C; below it, a unit coin B* and a circle C*. Interiors are disjoint, and the touching pairs among them are A–B, A–C, B–B*, C–C*, B*–C*.

**Lemma 11 (five coins). PROVED.** In the five-coin figure √C* = √C + 1 (radii), and every C > 0 occurs.

*Proof.* Let P be the common contact point of C and C*, Q that of B and B*, and A that of A. Then |PA| = 2√C, |AQ| = 2, |PQ| = 2√C*. Since B and C are disjoint and do not touch, |PQ| > 2√C, so Q lies beyond A and |PQ| = 2√C + 2. Conversely this figure exists for every C. ∎

A *tablet* is a finite collection of kissing triples and five-coin figures whose circles other than unit coins carry letters, equal letters meaning equal radii.

**Theorem 12†. PROVED.** There is no algorithm deciding whether a tablet can be realised with all radii whole numbers. If the tablet is connected and one radius is given, there is.

*Proof.* If r, r* are positive integers with √r* = √r + 1 then 2√r = r* − r − 1 is an integer, so √r is rational and hence an integer. If a, b, c are positive integers with 1/√a + 1/√b = 1/√c, then a, b, c have the same squarefree part s, since square roots of distinct squarefree integers are linearly independent over Q and all terms are nonzero. So a = sα² and so on, with H(α,β,γ). Hence in a connected tablet containing a five-coin figure all radii are squares n², and the tablet says exactly that the n's solve the corresponding system in L. Every component of a system from Theorem 1 that contains a letter contains an S-atom, after attaching an S-atom with a fresh variable to each variable, which changes nothing. For the last sentence: with one radius given, s and the n's are bounded by Lemma 2. ∎

The figures themselves are genuine kissing configurations. The tangencies do the arithmetic: a small coin squeezed between two larger ones performs the lens equation on inverse square roots, and two unit coins side by side move the contact distance by 2.

---

## 6. Prior art

Web searches were made for undecidability or definability with unit fractions, reciprocal addition and successor, Egyptian-fraction systems, integer resistor networks, integral tangent circles, and for locality arguments in arithmetic structures; the public index of this repository was searched for the same terms. Only search results and summaries were inspected, not full papers. Nothing on these structures was found. Neighbouring work known to us:

- J. Robinson (1949): successor with multiplication, or with divisibility, defines all of arithmetic. L lies at the other extreme: successor with reciprocal addition defines none of it, yet its existential theory is undecidable (with BB).
- D. Richard: successor and coprimality.
- Gaifman's locality theorem. That the first-order theory of a computable structure whose balls are uniformly computable finite sets is truth-table reducible to 0′ is an immediate consequence and is presumably folklore.

---

## ESTABLISHED

1. Theorem 1: lens plus successor over positive integers is H10(Q)-hard; c.e.-complete with BB.
2. Theorem 3: connected systems are decidable once one variable is known. Corollary 4: no fixed system is universal in a value.
3. Theorem 5: no order, addition, multiplication, divisibility or coprimality, even first-order; definable relations are in PH; the first-order theory is ≤_tt 0′, degree exactly 0′ with BB.
4. Theorem 6: polynomial time with lenses alone; decidable with constants; c.e.-complete (BB) with boundedly many successors, or with boundedly many lens equations.
5. Theorems 7–10, 12: crossed ladders, lenses, one planar circuit, tablets of kissing circles; Lemma 11 (five coins).

## KILLED

- A fixed universal system with one numerical input: impossible (Corollary 4).
- Wheatstone bridges with four single resistors only: multiplicative relations only, linear in the prime exponents, so no hardness.
- Bath-filling puzzles, tuning, constant-product exchange: the same two equations renamed.

## SURVIVES

- The least number of successors giving undecidability (K = 1 is an explicit divisor problem).
- Complexity of the anchored problem (a doubly exponential bound on values is all that is proved).

## NEXT

1. K = 1 in Theorem 6(d): undecidable, or decidable by an Egyptian-fraction argument?
2. A single connected coin configuration without letters: copy a radius from one place on a line to another by tangencies alone.
3. An NP-complete relation positive-existentially definable in L, to show Theorem 5(a) sharp.

## Weakest steps

1. Everything called undecidable or c.e.-complete rests on Bhargava–Burungale; unconditionally it is H10(Q)-hard. Theorems 3(a), 3(b), 5(a), 5(b), the upper bound in 5(c), 6(a)–(c), 10 and Lemma 11 do not use it.
2. The constants K, K′ in Theorem 6 are not computed.
3. Theorems 7–9 and 12 let the same letter occur in several figures; that repetition carries the copying.
4. The prior-art search was shallow: search results and summaries only.
