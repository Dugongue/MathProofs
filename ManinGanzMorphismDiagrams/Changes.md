# The exact complexity of every finite diagram test

## 1. A classification by changes of answer

A diagram here records which maps exist between distinct varieties in an ordered list. It records neither a choice of maps nor any demand that squares commute. We consider either of the following settings.

* Take $k$ distinct integer-indexed fibres from **one fixed smooth projective family** and ask for nonconstant morphisms. The available positions are the ordered pairs of distinct labels.
* Take $p$ source and $q$ target fibres from **two fixed families of smooth quasi-projective varieties of the same dimension** and ask for dominant morphisms from the first list to the second. The available positions form a rectangle. This version works equally for open immersions.

Each setting admits a choice of fixed families over $\mathbb Q$ with the following property, uniform over all finite sizes. The tests hold over every characteristic-zero field. The families do not depend on the property to be tested.

Let $D$ be the finite set of available positions and let $F:2^D\to\{0,1\}$ be **any** Boolean test on the set of arrows that actually occur. Define its alternation number by
$$
 a(F)=\max_{\varnothing=A_0\subsetneq A_1\subsetneq\cdots\subsetneq A_m\subseteq D}
 \sum_{i=1}^m |F(A_i)-F(A_{i-1})| .
$$
A procedure with initial answer $b$ and at most $a$ changes is a total computable sequence of tentative answers, starting at $b$ on every input, changing at most $a$ times and converging to the correct bit. It need never know when its last change has occurred. With initial answer zero this is the usual $a$-c.e. class for $a\ge1$. With initial answer one it is the complementary class.

**Theorem 1.** On the input lists of the fixed size above, deciding $F$ is many-one complete for procedures with initial answer $F(\varnothing)$ and at most $a(F)$ changes. In particular every nonconstant test is undecidable, and no smaller bound on changes works with the given initial answer.

| Question | Initial answer | Exact changes |
| --- | --- | --- |
| Does at least one arrow exist? | No | 1 |
| Are all specified positions absent, for a nonempty list of positions? | Yes | 1 |
| Does the diagram have exactly $r$ arrows, for $0<r<\lvert D\rvert$? | No | 2 |
| Do nonconstant maps exist in exactly one direction between two distinct projective fibres? | No | 2 |
| Is the number of arrows odd? | No | $\lvert D\rvert$ |

On just two projective fibres the fourth question is complete for differences of two computably enumerable sets. Neither the positive nor the negative instances of this question form a computably enumerable set.

## 2. Independent enumeration of the arrows

Here is exactly what we use from the geometry. Fix a universal enumeration of programs printing triples $(z,i,j)$ of natural numbers. Use a computable injective coding of triples as natural numbers with computable decoding. In the projective case take the relation
$$
 \langle e,z,i\rangle\ \to\ \langle e,z,j\rangle
 \quad\Longleftrightarrow\quad
 i\ne j\ \text{ and program }e\text{ prints }(z,i,j).
$$
All other distinct pairs are unrelated. Apply [the projective graph theorem](Patterns.md), with this relation. For the quasi-projective case take the same coding on separate sides, allow $i=j$, and apply [the dominance theorem](Dominant.md). Neither selection depends on the eventual test $F$. The indicated varieties use integer codes only, so converting the list of codes to geometric input is effective using the fixed families.

There are now two facts.

1. The arrows on any given list can be enumerated uniformly. This follows from the exact characterization on codes, even when the question allows maps over $\mathbb C$.
2. Any program uniformly enumerating finite graphs on inputs $z$ is realized by computably selected lists. Simply output the indicated codes with that program index, input and each label. Dovetailing over all inputs gives a single printing program. The size of the list may itself depend computably on $z$.

The second fact means the individual arrow tests can vary independently. For nonconstant projective maps this requires the construction allowing composites to be constant. Merely knowing that a single arrow problem is complete would not suffice.

## 3. Proof of Theorem 1

For the upper bound start with the empty graph and report $F$ on the edges enumerated so far. Distinct successive graphs form an increasing chain, giving exactly the asserted upper bound.

For the reduction choose a maximizing chain and discard steps on which $F$ does not change, retaining the initial empty graph. The remaining chain $B_0,\ldots,B_a$ has alternating values. Given a procedure in the stated class, enumerate the edges of $B_i$ upon its $i$th change. No edge ever needs to be retracted. Apply fact 2 of §2. The final value of $F$ on the selected varieties equals the limit of the given procedure, whether the last change occurs early, late or never.

For clarity, strictness follows by a short diagonal argument. Fix $a\ge1$ and initial bit $b$. On input $e$, start at $b$, then change to $1-b$. Simulate program $e$ on successive stages of its own input $e$, waiting for each answer before starting the next. Treat its tentative answer as initially $b$ and copy up to $a-1$ changes with the bits complemented. Ignore further changes. This can be done by bounded simulation through increasing time limits and works even for partial programs. The resulting limit has an approximation with at most $a$ changes. It disagrees with every total approximation of initial bit $b$ and at most $a-1$ changes on that approximation's own index. A smaller bound in Theorem 1 would transfer to this limit by the reduction, a contradiction. For nonconstant $F$ one can also reduce the halting problem or its complement using only the first change.

For initial zero and two changes the first and second change events give a difference of two computably enumerable sets, and every such difference has this approximation by monitoring its two enumerations. This class contains both a complete computably enumerable set and its complement, proving the assertion after the table.

## 4. Allowing the number of varieties to grow

Consider a fixed computable rule $F$ defined on diagrams of all finite sizes. A size $s$ specifies either a list length or two side lengths. Write $F_s$ for its restriction and $a_s=a(F_s)$.

**Theorem 2.** If the $a_s$ are unbounded, the geometric test is many-one complete for all sets truth-table reducible to the halting problem. This includes parity of the number of arrows. If the $a_s$ are bounded, the test is many-one equivalent to the tagged union of at most two fixed-size tests, one for each initial bit that occurs, chosen to maximize alternation for that bit.

Here a truth-table reduction computes a finite list of halting questions and a Boolean combining rule before learning any of the answers. The completeness assertion uses just **one** output list of varieties per input to the reduction.

**Proof.** For the upper bound ask a halting question for each potential arrow, using §2, then apply the given test to the answers.

For the lower bound let $m$ be the computable number of halting questions on a given input. Simulate them together, provisionally answering no for each until it halts. The combined answer changes at most $m$ times. Search for a size and chain with at least $m+1$ alternations. This search terminates by unboundedness, since each finite truth table and all its chains are computable. Compress the chain as before. Start at either the first or the second graph according to the required provisional answer, enumerating that initial graph as well. There is room for all subsequent changes. Fact 2 of §2 realizes the final answer by a computable list of varieties of that size.

In the bounded case choose a maximizing size for each occurring initial bit. For a list of arbitrary size compute the initial bit and use the chain reduction of §3 at the chosen size for that bit. This gives one tagged instance. The converse is immediate by supplying the list at its original size. This is a classification for each fixed rule, without claiming that a program can decide from arbitrary code for a rule whether its alternation numbers are bounded. $\square$

## 5. A countable diagram in a fixed family

The same projective family exhibits a further transition when the question ranges over infinitely many possible successive fibres. There is a computable sequence of starting fibres $C_{s_e}$ such that each starts paths of every finite length through pairwise nonisomorphic fibres with successive nonconstant morphisms, while existence of an infinite such path is $\Sigma^1_1$-complete in $e$. The search may use the entire complex parameter variety.

Indeed use one program in §2 to print, for input $e$, the edges of the rooted tree $T_e$ from [the tower construction, §3](Towers.md), directed toward children. Add a fresh root pointing to the old root and to the starts of separate finite chains of every length. Use the fresh root code for $s_e$. By [Theorem A of the projective graph paper](Patterns.md) every distinct-parameter arrow from this component remains inside it, even allowing arbitrary complex parameters. Distinct parameters give nonisomorphic fibres. Infinite paths therefore correspond precisely to branches of $T_e$. The construction asks for nonconstancy of each successive map. Already the composite of any two of them is constant.

This last assertion and the finite classifications concern different inputs. The finite tests inspect a list supplied in full. The infinite question supplies only a starting fibre, with the ambient family fixed.
