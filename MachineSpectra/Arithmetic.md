# Two states and samples of length three represent arbitrary arithmetic

A weighted word machine of width $b$ over a nonzero commutative ring $R$ with identity has a row $\lambda$, a column $\rho$ and a $b$ by $b$ matrix $M_a$ per letter. Its value on a word is $\lambda M_{a_1}\cdots M_{a_s}\rho$. A sample specifies a word and a required value, here always zero or one. **Consistency** asks whether one machine meets all samples. It is an inference problem, distinct from evaluating a known machine.

## Representation with simultaneous restrictions

Take variables, a fixed arithmetic circuit over the integers and optional polynomial equations on its outputs. There is a polynomial-size sample family with the following properties.

* Every word has length three, one letter from each of three disjoint alphabets. Every optional equation has one distinguished sample. Include the samples for selected equations along with a common background.
* Over **every** such $R$ satisfying input assignments correspond bijectively to completed three-way tables of values on this alphabet product obtained from width-two machines. Both directions are polynomial in coordinates with integer coefficients. Each input is read from one table entry.
* The correspondence is simultaneous for every subset of equations and commutes with ring homomorphisms. In particular this is an isomorphism of affine schemes for the anchored tensor completion formulation below. It counts tables, not choices of bases or unused transitions.

For width one and **any** finite binary-valued samples, mark all letters of positive samples. If no positive sample occurs take zero output. Otherwise consistency holds exactly when every zero sample contains an unmarked letter. A product equal to one forces all factors, including the initial and final scalars, to be units. Conversely use ones on marked letters and endpoints and zeros elsewhere. This also handles the empty word.

## Anchored tensor trains

Write the table as
$$
 T(i,j,k)=r_i B_j c_k,
$$
with two-entry rows and columns and two by two matrices. This is exactly the word model on the specified product. Absorb the initial and final vectors into the outside letters. Conversely take the first basis endpoints and prescribe first rows and last-layer first columns independently. Other words are unrestricted.

Select two anchor rows, two anchor columns and a middle letter $E$. Prescribe their $2$ by $2$ slice at $E$ to be the identity. If the stacked anchor rows and columns are $P,Q$, then $P B_E Q=I$. All three matrices are invertible by determinants. Replace rows, cores and columns by
$$
 r_iP^{-1},\qquad P B_j Q,\qquad Q^{-1}c_k .
$$
The anchors are now the standard basis and $B_E=I$. Every normalized entry is itself a table entry, by testing against anchors.

Equivalently impose the vanishing of all order-three minors of the two flattenings with cuts after the first and second index. These equations hold for the factorization by Cauchy–Binet. Conversely either flattening has an identity minor at the anchors. Bordering it by one row and column expresses each remaining entry as the product of its anchor coordinates. Applying this first to the outside row and then to the outside column gives exactly the normalized formula, even over rings with nilpotents.

## Arithmetic in the table

Write $e_i$ for standard columns. For every register $x$ introduce a row $r_x$ and column $c_x$. With the identity core require
$$
 r_x e_1=1,\qquad e_2^\top c_x=1,\qquad r_x c_x=0.
$$
They become $(1,x)$ and $(-x,1)^\top$. The coordinate $x=r_x e_2$ can be pinned to zero or one. The following fresh cores use only binary observations.

* For addition $x+y=z$, fix three entries of a core $B$ to make it upper unitriangular. Require $e_1^\top Bc_y=0$. This forces the remaining entry to be $y$. Then $r_x Bc_z=x+y-z$, so impose zero.
* For multiplication $xy=z$, fix the bottom row of a core $C$ to $(1,1)$. Require $r_x Ce_1=r_z Ce_2=0$. This forces the top row to be $(-x,-z)$. Then $e_1^\top Cc_y=xy-z$, so impose zero.

All scalar tests use one row letter, one middle letter and one column letter. Negatives are computed by adding to zero with the missing summand as output. Build integer constants by binary doubling and addition. Give each desired equation a separate output register for its difference, using addition of zero to copy if needed. Its sole optional test pins that register to zero. All other registers are deterministic gate outputs in a topological order, even when tests are omitted. All normalized core entries are forced. This proves the polynomial inverse and its compatibility with restrictions. Repeated gate operands require no distinctness assumption.

## One interface across domains

The reverse reduction from finite samples to polynomial feasibility just uses scalar variables for all machine entries and intermediate products. Thus already at width two with length-three samples the following hold.

* Over every fixed finite field consistency is NP-complete. Guess entries for membership. For hardness force Boolean inputs by $x^2=x$, compute negation by $1-x$ and conjunction by multiplication, and pin acceptance. On the anchored tables the reduction preserves the number of satisfying assignments exactly.
* Over the reals consistency is complete for the existential theory of the reals. Indeed push negations to atoms. Tests $p>0,p\ge0,p\ne0$ become $pu^2=1,p=u^2,pu=1$ respectively with fresh witnesses. Reversing signs handles the opposite inequalities. Combine zero tests by sums of squares for conjunction and products for disjunction, using circuits to avoid expansion. Witnesses for unused disjuncts can be arbitrary.
* Over the integers consistency is computably enumerable complete by the [Davis–Putnam–Robinson–Matiyasevich theorem](https://arxiv.org/abs/2309.14987) and four squares. Over the rationals it is equivalent to polynomial feasibility over the rationals, with no decidability assertion.

More generally over the two-element field let each designated input entry be a response function on its own specified subset of universally supplied bits. Designated universal entries are set to those bits. After each universal assignment the table must be completable. Response functions are chosen once for all assignments. This problem is equivalent to the corresponding Boolean information game when the remaining completion is forced by an arithmetic circuit as above. Indeed evaluate the deterministic gates for the upper direction and translate Boolean gates for the lower. All deletions of information bits from views commute with the translation, leaving the same table format. In particular nested alternating views give PSPACE-completeness for unrestricted prefix length by quantified Boolean formula truth. The [hereditary classification](Games.md) applies when circuits are unrestricted. This is a quantified family of completions, not a claim that a single finite-field consistency instance is PSPACE-hard.

**Length cutoff over the integers.** Keep the alphabets disjoint by position, allow them to grow, and prescribe only zero and one. At width two and length one every consistent list of labels on distinct words is realized by scalar entries. At length two the exact problem is completion of a partially observed pairing $r_i c_k$ in two coordinates: absorb the endpoints into the two layers, or place the desired rows and columns in first rows and columns. Thus it is NP-complete by the unimodular case of the [integral pairing theorem, Theorem 2 and Theorem 1](../OneValueIntegralPairings/Scalar.md). At length three it is computably enumerable complete by the construction here. This comparison uses the cited pairing theorem as a dependency and makes no claim about overlapping alphabets at length two.

## One varying word over a fixed alphabet

For every computably enumerable set $S\subseteq\mathbb N$ there are a fixed finite alphabet, fixed finite binary samples, two fixed outside letters and two digit letters such that adding just one zero sample with the binary digits of $n$ in order between those outside letters gives integer width-two consistency exactly for $n\in S$.

Use a fixed polynomial $P(y,w)$ with $n\in S$ iff $\exists w\ P(n,w)=0$ for natural $n$, with integer witnesses by four squares. Apply the construction with free input $y$. Also require the four length-two anchor words without middle letter to give the identity. Now the anchor matrices satisfy $PQ=I$ (here $P$ denotes the row matrix), so normalization of all middle letters is by a single similarity, valid on arbitrary products. For digit $b$ fix a core
$$
 D_b=\begin{pmatrix}1&b\\0&2\end{pmatrix}.
$$
Pin the first three entries directly. With unknown last entry $t$ the fixed row $(1,-1)$ and column $(2,1)^\top$ give $2+b-t$. Require this to equal $b$. The row and column come from registers $-1,-2$ computed from one.

Starting with $e_1^\top$, successive digit matrices transform $(1,m)$ into $(1,2m+b)$. End with the column $c_y$ so the resulting word has value $n-y$. Conversely any satisfying arithmetic assignment gives a genuine common machine by the standard basis realization. Only the word varies.

## Infinite sample streams

An index now enumerates samples, and one integer machine must meet all of them. Width remains two.

**Finite alphabet.** For a fixed sufficiently rich finite alphabet this index problem has Turing degree exactly that of halting, yet is neither computably enumerable nor co-enumerable. In the finitely many machine coordinates each sample gives an integer polynomial equation. Using the halting oracle decide whether an enumerated equation lies outside the rational polynomial ideal generated by the current finite list. This is an existential search using decidable Gröbner basis membership. If so find one and enlarge the ideal. The ascending chain condition terminates this procedure. Integer solutions of the final list satisfy every sample, and their existence is one more halting query. Finite samples already give computably enumerable hardness by the preceding fixed-alphabet theorem. Nonhalting reduces by enumerating contradictory samples on one word only upon halting.

**Countable alphabet.** With effectively named letters the index problem becomes $\Sigma^1_1$-complete even on length-three samples. Guess all integer entries as a function and check the stream arithmetically. Conversely let a computable tree on finite sequences of naturals be given. Introduce one integer register per position for the branch values, requiring nonnegativity by four squares. For each prefix length including zero require that the prefix belongs to the tree. Each such decidable test is uniformly expressible by integer polynomial equations with fresh existential witnesses. Compute the tuple code by iterated Cantor pairing using $2c=(a+b)(a+b+1)+2b$ starting from zero, and apply one universal Diophantine representation of acceptance on program, length and code. Compile all equations using common anchors, sharing branch registers and using fresh gate letters. A branch admits witnesses for all tests (choose least codes), and any machine recovers a branch. This is the standard complete ill-founded-tree test, also used in [wire networks](Wires.md).

For width one, even countably many letters only require absence of a finite contradiction by the marking argument, giving $\Pi^0_1$-completeness for streams. The contrast at width two depends on whether infinitely many independent transition matrices can be named.

## Compiling a whole network of restrictions

Take the [wire model](Wires.md) on any computable locally finite graph. Give every edge an integer register, using the computable bijection between naturals and integers given in order by $0,1,-1,2,-2,\ldots$. Narrowing an edge to a bit adds the single test $x(x-1)=0$, with this product computed in the background. To forbid an encoded tuple $a$ on incident registers $x$, impose
$$
 \sum_i(x_i-a_i)^2=1+\sum_{j=1}^4 w_j^2
$$
with fresh integer witnesses. By four squares this is exactly tuple inequality, also for an empty tuple. Every instruction is compiled to length-three words. Use indexed fresh letters for auxiliary gates, so a union of prohibition streams can use separate namespaces. Imposing a further collection of bit restrictions commutes with compilation, since all potential bit tests can be prepared in advance. Projection of completions gives exactly the wire solutions, with no uniqueness assertion for the auxiliary witnesses.

Thus even inside the countable-alphabet model one obtains the four exact index complexities and all the joint activation diagrams of the wire theorem when instances are presented by the indicated local programs. For each type the upper bound uses the program presentation and the reverse implication of the compiler. Arbitrary streams with no such presentation need not have that upper bound.

## Context

[Kiefer, Marušić and Worrell, Section 6](https://lmcs.episciences.org/3224/pdf) already reduce rational polynomial feasibility to multiplicity word automaton consistency using three dimensions. The construction here uses two, binary labels, and three separate letter positions, and identifies the full anchored completion scheme over arbitrary commutative rings. For full weighted automata semantics and minimization see [Kiefer](https://arxiv.org/abs/2009.01217). For tensor rank and polynomial feasibility see [Schaefer and Štefankovič](https://arxiv.org/abs/1612.04338). For a different recovery setting see [tensor train completion by alternating minimization](https://arxiv.org/abs/1609.05587). Here the missing entries are unrestricted and feasibility is exact. No stability under approximate observations is asserted.
