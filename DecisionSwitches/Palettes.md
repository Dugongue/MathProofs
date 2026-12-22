# Which unions of problems are decidable?

Color each positive integer by one of finitely many colors C using a primitive recursive function. For each selection J of colors, ask whether a given finite automaton accepts a unary word of positive length colored in J. Equivalently ask for a tiling of some such interval, with input alphabet, allowed adjacent pairs and endpoint tests. Tiles can record transitions with matching successive states. Conversely a finite automaton can guess successive tiles.

**Theorem 1.** The possible families of decidable selections are exactly the union-closed families containing the empty selection and C. Every color can have bounded gaps. Every undecidable selection can simultaneously be made many-one complete for the computably enumerable sets.

For example on three colors all three singleton problems can be complete while every pair is decidable. Alternatively exactly one pair can be complete while all singletons are complete. Union closure is forced by taking the disjunction of answers. The full palette reduces to ordinary emptiness on positive lengths.

We prove a stronger degree statement. Write $\oplus$ for finite tagged union and take an empty join to be computable. A disjunctive reduction asks a computable finite list of questions and takes their OR, allowing Boolean constants.

**Theorem 2.** Give any finite list of triples $(i,J,A)$ with $i\in J\subsetneq C$ and A computably enumerable. There is one primitive recursive coloring for which the problem of every selection U is disjunctively equivalent to

$$\bigoplus_{(i,J,A):\ i\in U\subseteq J} A.$$

This equivalence is uniform given enumeration indices. In particular one coloring can assign arbitrary independent enumerable degrees to all selections of a fixed size strictly between zero and the palette size.

### A sparse set

For A form D consisting of all even numbers and the numbers $2e+1$ for $e\in A$. Use a primitive recursive first-entry relation for D by bounded simulation. For each entry of j at its unique stage t put into S the number

$$b_j(1+2(t+1)!),\qquad b_j=2^j\,\mathrm{oddpart}(j!).$$

Membership is primitive recursive by searching both parameters up to the number tested. There is at most one point of each 2-adic valuation, so at most $1+\lfloor\log_2 x\rfloor$ points through x. Testing valuation $2e+1$ by a regular language recovers membership of e in A.

Conversely every unary automaton gives an effective threshold h and period m by following the deterministic state orbit after determinization. For $j\ge\max(h,m,1)$ all candidate numbers exceed h and are divisible by m. The even indices ensure that this tail contributes exactly when residue zero accepts. For each smaller j inspect entries through stage $\max(h,m,1)$. If none occurred, every later candidate exceeds h and is congruent to $b_j$ modulo m. Only if that residue accepts do we need the question whether j belongs to D. This proves the disjunctive upper bound.

### Putting the tests together

Reserve a separate residue modulo a sufficiently large Q for every triple and a further residue constantly colored c for each color c. Fill spare residues constantly. Within a triple's residue write the length as $Qn+r$ with $1\le r\le Q$ and $n\ge0$. Color S by i. On its complement cycle through the colors outside J in successive blocks $[2^k,2^{k+1})$, using one color throughout each block apart from S. Assign zero any outside color. Each outside color hits every infinite unary regular set since these contain an infinite progression, with linearly many points in each sufficiently late block and only logarithmically many exceptions. All rules are primitive recursive.

Pull the input automaton back along each affine map by iterating its transition. If U meets the outside colors the test on this residue is automatic for infinite languages and decidable by enumeration for finite ones. Otherwise it is empty or precisely the S test according as i is absent or present. Conversely restrict to this residue and impose the valuation test on n to recover each active summand. This proves Theorem 2. For the fixed-size consequence install one triple per desired selection with any distinguished member.

For Theorem 1 let F be the proposed family. For each missing J choose i in J outside the union of all members of F contained in J. This exists by finite union closure. Install that triple with the halting set. No member of F activates it and J itself does. All problems are enumerable by length search. The constant residues bound the gaps. This completes the proof.

**Corollary 3 (several thresholds).** Fix a strictly increasing finite chain of enumerable Turing degrees starting at zero. At each degree prescribe the family of selections solvable relative to it. Exactly the nested increasing union-closed families containing both endpoints and ending with the whole power set occur if all output degrees must belong to the chain.

Indeed for every selection J of positive assigned level k choose i as above using the family at level $k-1$, and use a representative of degree k. Every activated triple has level at most the assigned level of the activating selection, which itself activates its own triple when positive. Finite joins in a chain take the maximum. Necessity follows by OR and oracle monotonicity.

**Corollary 4 (index complexity).** Even for two colors with a designated singleton the set of primitive recursive descriptions giving decidability is $\Sigma^0_3$-complete. The upper bound asks for an index of an enumerable complement, requiring mutual exclusion and exhaustive coverage, jointly $\Pi^0_2$ for a fixed index. A single triple with singleton J reduces the classical $\Sigma^0_3$-complete index set REC of computable enumerable languages to this question. Here REC means indices e with $W_e$ recursive, as in the index-set theorem of recursion theory (R. I. Soare, *Recursively Enumerable Sets and Degrees*).

### Higher dimensions

**Theorem 5.** Fix any set of positive integer boxes in dimension $d\ge2$. Rules specify allowed adjacent pairs per oriented axis and allowed tiles per boundary face. If the second largest side is unbounded, existence of an allowed tiled box is halting-hard, hence enumerable-complete when the box set is enumerable. Otherwise the problem is disjunctively equivalent to the collection of unary regular intersection tests on its finitely many tubes. Consequently for Presburger descriptions the decidability question is decidable.

Indeed some fixed pair of axes simultaneously exceeds every bound along a subsequence. Use one for space and one for time. Simulate a deterministic one-sided tape machine from blank input. A row symbol records a tape letter and possibly the head state. Tiles store overlapping triples of row symbols, with exterior sentinels required precisely at the ends (forbid a sentinel on an interior overlap). Horizontal agreement gives a single row. Vertical agreement requires the next center to equal the local update of the triple, forbidding an outward move. Initialize the first row with the head at the left sentinel's neighbor and blanks elsewhere. Freeze halting configurations and forbid any nonhalting head on the final row. Induction preserves exactly one head. Copy tiles along unused axes. Every accepting rectangle proves halting and every sufficiently large rectangle works upon halting.

Otherwise fix a bound B on all but a longest side. For each choice of long axis and transverse lengths at most B allow precisely the longitudinal lengths giving a member of the box set. Overlap among tubes is harmless. Valid transverse slices with the adjacency test form the states and transitions of a unary automaton, with the two longitudinal face conditions imposed at the ends. Conversely enforce each transverse length exactly by coordinate labels starting at one, increasing by one and ending at the specified value. Copy a unary run across each slice. This isolates the requested fiber even if tubes overlap. Presburger arithmetic decides simultaneous unboundedness, finds B in the bounded case by search, and decides intersection with every ultimately periodic length condition.

The same outcomes hold for any intermediate question admitting the displayed lower encodings and upper reductions. In particular in the bounded case one can replace tilings by monadic second-order sentences on the oriented boxes with face predicates. For fixed cross-section, replace each point variable by a slice position and a finite transverse choice, and each set by one set of positions per transverse coordinate. This gives monadic logic on finite words, hence automata by the Büchi–Elgot–Trakhtenbrot theorem. Tile assignments are existential set quantifiers.

For related regular realizability results with different filter encodings see [Rubtsov and Vyalyi](https://publications.hse.ru/en/articles/1010632146).
