# Busy Beaver growth in one entry of a rank-three matrix

**Status.** Written proof. The integer result uses DPRM and Kleene's recursion theorem. The version for all subrings of one number field has an explicit additional hypothesis. The application uses externally reported machine semantics. Only the finite encoding calculations were run here. Neither priority nor a new Lean verification is claimed.

## 1. Result

There exists a fixed partial integer matrix with one varying prescribed entry n. Its other prescribed entries can all be 0 or 1. Write h(n) for the least possible maximum binary length of a **previously unspecified** entry of an integer completion of rank at most three. A missing completion gives no contribution to

    H(k) = max({0} ∪ {h(n) : 0 ≤ n < 2^k, completion exists}).

Use the bit length of the absolute value, with zero of length zero. Let B(k) be the maximum natural number output by a halting program of at most k bits for an optimal **plain** universal machine U, adjoining 0 to the set. For a constant c and every k ≥ 0,

    B(k) < H(k+2) ≤ B(k+2+c).

The same matrix also encodes binary blank-tape Turing machines. The codes in §4 give, for instance,

    H(147) > S(16),   H(922) > S(80),   H(1961) > S(157),

where S(m) is the maximum number of steps to halt for a halting binary machine with at most m working states. We count the final halt as one step. A large bit length is forced even after ignoring all the prescribed entries. The matrix size is fixed but unspecified. The input lengths here concern only the moving entry.

## 2. Why the bound survives a change of representation

Let W_e be an acceptable numbering of c.e. sets. Consider any finite nonempty list of witness predicates for membership n ∈ W_e, all correct for **every** e,n. For each predicate suppose we can decide existence of a witness of size ≤ b given e,n,b. We need no translation from witnesses to computation histories.

**Lemma.** For each partial computable f from natural numbers to natural numbers there is a single e such that W_e is the domain of f and, at every n in this domain, every witness in every listed representation has size strictly larger than f(n).

**Proof.** Given i, construct a recognizer which on n runs f(n). If it gets b, it accepts exactly when all the bounded tests at (i,n,b) return no. Otherwise it never accepts. Kleene's recursion theorem supplies an e whose set is that of the recognizer for i=e. If f(n) diverges then n is absent. If f(n) returns b and any bounded test succeeds, correctness gives n ∈ W_e while the recognizer fails to accept, a contradiction. Thus all tests fail, and the recognizer accepts. ∎

Apply this to the integer matrix verifier from §3, testing all unknown entries of at most b bits by enumeration and checking minors. Fix f on odd inputs 2·value(1p)−1 to be U(p), with p any finite binary string, including the empty string. On even inputs use the machine running time in §4, undefined for nonhalting machines. Freeze the resulting e in the matrix. The odd input for p has at most |p|+2 bits, proving the strict lower bound whenever a program halts. If none does, the immediate-halt mark 0 already forces a length greater than one. Conversely a fixed partial algorithm reads the ordinary binary notation for n, tests successive bounds and outputs the first successful one. On positive instances this outputs h(n). Plain optimality gives H(k) ≤ B(k+c) with c independent of k, taking the empty string to represent zero if k=0.

The lemma applies equally to a fixed bilinear pattern with two right-hand parameters and to any other exact universal family with decidable bounded tests. One can use the **same** e for finitely many such families. Merely knowing that a single decision problem is c.e.-complete, without access to its exact rows W_e, would not justify this argument.

## 3. A sign-safe rank-three construction

We give details because the sign choice in [FixedObjectUniversalityForDecisionProblems, §4.3](https://github.com/Dugongue/MathProofs/tree/4d86d3f/FixedObjectUniversalityForDecisionProblems) needs care. Each ordinary link changes side and negates its scalar. An extra pair of links preserves the sign. The following version uses one sign per side throughout.

By the Davis–Putnam–Robinson–Matiyasevich theorem the relation n ∈ W_e has a polynomial representation over the naturals. Substitute four squares for each natural unknown to work over the integers. Compute the polynomial by gates z=x+y and z=xy with pins 0,1,e,n. Use one variable per parameter and generate negatives by addition to zero. Thus each parameter needs just one pin.

Include a prescribed 3-by-3 identity block in a partial matrix. In every completion of rank at most three over the fraction field of a domain the whole matrix is the product of its three frame columns and three frame rows, by the invertible intersection block. Hence rows and columns can be treated as triples and every prescribed entry as a dot product. Conversely any such assignment realizes the required matrix. Pinning a coordinate uses its corresponding frame entry.

For each scalar x create three rows R_i(x) with x in position i and ones elsewhere. Create three columns C_i(x) with **−x** in position i and ones elsewhere. To implement this, leave the variable positions initially free and prescribe R_i·C_j=1 for i≠j. Each link says the two free coordinates sum to zero. This bipartite six-cycle is connected, so all three rows carry one value x and all three columns carry −x. To pin x, prescribe its coordinate in R_1(x).

For a fresh gate column D=(a,b,1), force a=−x using a fresh row A=(1,0,s) and A·C_1(x)=A·D=0. These imply s=x and a=−x. Likewise (0,1,t) and C_2(y) force b=−y. Use fresh auxiliary rows for each gate.

* Addition z=x+y uses D=(−x,−y,1) and R_3(z)·D=0.
* Multiplication z=xy uses a fresh w, D=(−y,−w,1) and R_1(x)·D=1. This says −xy−w+1=1. Add the gate w+z=0.

Every gate works in both directions, even with repeated input variables. Fixed entries are 0 and 1. To freeze e without a new large constant, introduce fresh doubling and addition gates constructing its binary expansion from 0 and 1. Equivalently retain the original e-pin and adjoin those constraints, then erase the pin. Every resulting completion restricts to an original completion with that value of e, so the lower bounds on the originally free entries persist. For the upper bound use the bounded test on the final matrix.

**Optional uniformity.** Fix a number field K. Assume a finite integer polynomial system defining ℤ inside K, with integral witnesses for every integer. This is the precise input needed from [the uniform subring argument](https://github.com/Dugongue/MathProofs/tree/4e86a75/OneFixedPatternIsUniversalOverEverySubringOfANumberFieldAtOnceButNotAlongTowersToTheAlgebraicNumbers). Adjoin such tests on the four-square variables before compiling. Then a K-completion implies membership, and membership gives an integer completion. Measure entries in a fixed rational basis of K starting with 1, using the maximum binary length of reduced numerators and denominators. Apply §2 with the K-test, whose bounded search is finite and computable. Every intermediate unital subring R has minimum size between the K and integer minima, so both bounds hold with common constants, even when R is noncomputable. For the upper bound search over ℤ. No hypothesis on number fields enters the integer theorem.

## 4. Coding the machines and checking the counts

Use a two-way blank binary tape. Each entry of a transition table is either Halt or a triple (bit to write, direction, next state). A halt action with unused final write or move is identified with Halt. Code 0 stands for halting on the first step. If the initial transition instead returns to the initial state it runs forever on fresh blanks. For every remaining potentially halting machine, erase states unreachable in the directed graph of transitions, reflect the tape if necessary so the first move goes right, and label states in discovery order starting at 0. Scan each discovered state in order, taking symbol 0 before 1. A halt instruction must be present for halting to be possible.

Order the resulting tables by number of states m ≥ 2 and then lexicographically, with Halt first, bit 0 before 1, left before right and destinations in numerical order. Include every graph-accessible table satisfying the restrictions, regardless of actual termination. Assign successive **even** marks 2,4,6,… . The first transition always targets state 1. On input 2j our f simulates the table of index j, counting code 0 as index zero. The list is computable and infinite, for example by taking chains of states ending in Halt. Each halting table is represented with its original running time.

Here is an independent count. Let A_h(m) count accessible labelled tables with initial state fixed, first move right to a different state, and h choices of halt instruction, for h=0,1. Put t=4m+h. Then

    A_h(m) = 2(m−1)t^(2m−1)
              − Σ_{1≤j<m} binom(m−1,j−1) A_h(j) t^(2m−2j).

Indeed the subtracted terms classify tables by their exact reachable subset. Entries outside it are arbitrary. A relabelling fixing the start and the table fixes every reachable state, by induction on the length of a path. Consequently the number of marks through m states including the immediate halt is

    N(m) = 1 + Σ_{j=2}^m (A_1(j)−A_0(j))/(j−1)! .

Thus H(k)>S(m) whenever 2N(m)−2 < 2^k. The file [count_bounds.py](Encoding.md) computes these integers. For example N(2)=435 and N(3)=146411. Independently [marks.py](Encoding.md) counts valid continuations after each prefix by the number of entries read, number of states discovered and presence of a halt. It checks agreement with the formula at each tested size and decodes each rank back to the complete normalized transition table.

## 5. Application to Cryptids

These are community contributions merged in [Google DeepMind's Cryptids repository](https://github.com/google-deepmind/cryptids/commits) during December 8–12, 2026. For each row the *same fixed matrix* has a completion at the specified mark precisely when the corresponding machine halts. Under the cited semantic reductions this is the indicated event. Any such completion requires an unknown entry of bit length exceeding the machine's running time. The events are not asserted to occur.

| Machine and source | Bits of the actual mark | Halting event |
|---|---:|---|
| Catalan–Mersenne [16](https://github.com/google-deepmind/cryptids/pull/102), [18](https://github.com/google-deepmind/cryptids/pull/88) | 147, 168 | A composite term occurs |
| [Kurepa 18](https://github.com/google-deepmind/cryptids/pull/97) | 167 | A prime greater than 2 divides its left factorial |
| [Legendre 20, Oppermann 21](https://github.com/google-deepmind/cryptids/pull/63) | 190, 201 | The respective prime interval assertion fails |
| Brocard [22](https://github.com/google-deepmind/cryptids/pull/100), [23](https://github.com/google-deepmind/cryptids/pull/69), [26](https://github.com/google-deepmind/cryptids/pull/67) | 212, 223, 257 | n!+1 is a square for some n>7 |
| [Odd perfect 24](https://github.com/google-deepmind/cryptids/pull/90) | 234 | An odd perfect number exists |
| Lemoine [24](https://github.com/google-deepmind/cryptids/pull/99), [25](https://github.com/google-deepmind/cryptids/pull/86) | 235, 246 | Some odd n≥7 is not p+2q for primes p,q |
| [Riemann 80](https://github.com/google-deepmind/cryptids/pull/87) | 922 | The Riemann hypothesis fails |
| [ZF 157](https://github.com/google-deepmind/cryptids/pull/103) | 1961 | A contradiction in the encoded ZF calculus has a proof |

[marks.tsv](Encoding.md) lists exact decimal inputs and SHA-256 digests of all thirteen source tables. Run Python 3.10 or newer with `python marks.py --online` to reproduce the rows from [the pinned revision](https://github.com/google-deepmind/cryptids/tree/917f801ad99c37e146af0f4d6d81f07a64c0d04e). No upstream code is executed. A small input for one fixed matrix does not give a small matrix, a decision algorithm, a consistency proof, or a formal independence result about the matrix. In particular the external PA proof for ZF 157 does not by itself supply a PA verification of the whole translation.
