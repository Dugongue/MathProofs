# A dynamic observation game and its exact simulation order

## From integer observations to oracle programs

Fix a set $S\subseteq\mathbb N$. The external sensor accepts an integer $t$ if it codes a valid finite list of pairs $(n,b)$ whose bits all agree with $S$. Invalid codes fail. Use any standard computable coding with decidable validity. This sensor is truth-table equivalent to $S$. Singleton lists read bits and a list asks finitely many nonadaptive questions.

A game has a finite prefix of alternating nonempty blocks of integer moves, with a terminal test. Permit Boolean combinations of polynomial equalities with integral coefficients and sensor tests on integer registers. This is a dynamic extension of fixed linear observations. For example a test of agreement can be implemented by asking if $1+z=0$ is solvable with the extra constraint $z=0$ installed exactly on disagreement. The private $z$ is eliminated before Boolean evaluation. A complementary rail implements disagreement. No cost-free computation of the external bits is presumed.

**Theorem.** For each fixed positive number $j$ of blocks, existential-first truth is $\Sigma^0_j(S)$-complete and universal-first truth is $\Pi^0_j(S)$-complete under computable many-one maps. Truth for unbounded finite prefixes is many-one equivalent to $H_\omega(S)$. Even on the one-block existential languages,
$$
 G_\exists(S)\le_m G_\exists(D)\quad\Longleftrightarrow\quad S\le_T D .
$$
The forward simulation from an oracle program also works on any prefix without changing the moves already present or the number of blocks.

**Proof.** The terminal predicate is decidable in $S$, giving the upper bound. For the converse take a recursive-in-$S$ matrix in the quantifier definition of the hierarchy. Replace natural moves by sums of four integer squares (surjectivity suffices). On the resulting tuple run a fixed total oracle decider. The relation saying a finite table allows a halting run with a prescribed output, without querying anything outside the table, is computably enumerable without an oracle. By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://doi.org/10.4249/scholarpedia.7095) this relation has an existential polynomial representation over the naturals. Equivalently one can use integers with four squares for nonnegative registers, and signed differences for signed inputs. The construction is effective, for instance by fixing a universal verifier polynomial with a program parameter.

In a final existential block append the table code, computation witnesses and auxiliary registers, and require an accepting run and table agreement. In a final universal block append the same variables universally and forbid a certified rejecting run with an agreeing table. A false output always has a genuine finite transcript, and no consistent table can certify an incorrect output. This proves pointwise correctness before the original quantifiers are evaluated. The standard jump characterization of the arithmetic hierarchy gives the unbounded conclusion uniformly, via the finite tag on a jump query or the input prefix length on a game. A universal-first answer can be complemented by using one more jump when routing to the join.

For $S\le_T D$ inline the given oracle reduction into the terminal decider and apply exactly this transcript construction with the $D$ sensor. Conversely the two singleton tables for bit zero and bit one give existential games of which exactly one is true. Translate both and dovetail the searches for target witnesses with oracle $D$. This decides $S$. This argument uses no promise of a computable time bound.

### Restricting the arithmetic gates

All polynomial checks in the certificate may be replaced by conjunctions of equalities of the form “at most two signed left-right products equal a constant”, with the whole certificate negated for rejecting runs. Here are explicit details to handle addition. Anchor $uv=1$ for left $u$ and right $v$. A stored number uses a left register $x$ and a right register $y$ with $xv=uy$, reading as $xv$. Multiplication is $x_a y_b=x_c v$, and increment is $x_bv-x_av=1$. Constants are immediate. For addition impose
$$
 (ca+1)(cb+1)=c(c(ab+1))+1
$$
and the same identity after simultaneously increasing $a,c$ by one. Their residuals are $c(a+b-c)$ and $(c+1)(a+b-c)$, so they force exactly $a+b=c$. Use multiplication, increment and copied registers for every intermediate. For raw signed moves use their squares via a right copy satisfying the anchor condition. For a raw move whose sign must be preserved one can require $u=v=1$ by allowing a fixed unit register on each side, or choose the original game convention that move values are squares summed in groups of four. In the latter convention choose a nonnegative table address formed by sums of squares and read this address directly at the sensor. Auxiliary variables are quantified with the certificate polarity, so enforcing their defining equations introduces no alternation. This describes an integer gate implementation with a dynamic table address.

### What is finite

The syntax, decoder and compiler are finite. In [the representation theorem](Degrees.md) take $S$ to be the masked join for the common-depth construction or an individual stream for a live tagged channel. At positive finite grades use existential-first games, at grade zero raw queries, and at the limit allow all prefixes. Retain the raw threshold witnesses as separate queries in the independently graded model. The translations above transfer the order results. The physical switch controls access to an external oracle. A system restricted to computable input data still has the ordinary arithmetic hierarchy of game truth, but the independent noncomputable columns used to force branching are additional resources.
