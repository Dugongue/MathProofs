# Quantifier blocks and short tests

Fix a finitely generated virtually nilpotent group with named generators, outside the virtually abelian case. With arbitrary Boolean combinations of word equations, truth for $j$ alternating nonempty blocks starting existentially is $\Sigma^0_j$-complete, and starting universally is $\Pi^0_j$-complete. The lower bounds use a fixed formula per level with an input numeral in a power. With a final universal block and a **conjunction of equations** the last block can instead be removed effectively. These two matrix conventions matter.

## Exact levels

The upper bounds enumerate words and use decidable word problem. For the lower bounds take complete predicates on natural numbers with alternating blocks and recursive matrix. Use the positive primitive interpretation of the naturals in [the integral construction](Integral.md). Each variable is represented by a tuple and its existential domain witnesses. At an existential block conjoin their validity, and at a universal block use validity as antecedent. The validity tests are then quantifier-free. Every number has valid representatives and invalid universal tuples impose nothing.

For a last existential block apply DPRM to the recursive matrix, absorbing its witnesses and all interpretation witnesses there. For a last universal block apply this to the complement and negate. Include the input assignment with the same polarity as the final matrix, using the single power test there. The input has a representative for every numeral. Moving the guarded blocks to the front preserves their order since the group is nonempty. This proves the exact bounds under computable many-one reductions.

## Short universal tests in class $c$

For a generating alphabet closed under inverses, an equation in a nilpotent group of class $c$ holds identically in a tuple of variables if and only if it holds on all tuples whose **total** word length is at most $c$. Constants and other fixed parameters are allowed. For a nontrivial group of class exactly $c$ the bound cannot be lowered, as witnessed by a nontrivial simple commutator of length $c$ on distinct variables (the word $x$ for class one).

To prove sufficiency, spell any tuple and give every letter position a separate switch, reusing that position each time its variable appears. In the free nilpotent group of class $c$ on switch letters and formal constants write $w_S$ for the word with only switches in $S$ retained. Order subsets by size with arbitrary fixed tie breaks and define

$$
 h_S=\left(\prod_{T\subsetneq S}^{\rm ordered} h_T\right)^{-1}w_S.
$$

Deleting a switch in $S$ kills $h_S$. Indeed by induction deletion removes exactly the preceding factors containing that switch, leaving the ordered expansion of the deleted word. Other deletions fix $h_S$.

For $|S|>c$ this forces $h_S=1$. If $h_S$ lies in $\gamma_i$, pass to $\gamma_i/\gamma_{i+1}$. The commuting deletion operators $d_j$ give a product $\prod_{j\in S}(1-d_j)$ fixing its class. Yet that product annihilates each generating weight $i$ commutator, which misses at least one switch when $i\le c$. Induct down the series. For smaller $S$, evaluation makes $w_S=1$ by the short tests, hence also $h_S=1$ by induction. Expanding the full word proves the assertion, including in groups with torsion.

For $k$ variables and fixed generating alphabet this uses $O((1+k)^c)$ tests by distributing at most $c$ letters among the slots.

## Finite extensions and the final block

Take a normal nilpotent subgroup of finite index and enumerate cosets of the universally quantified variables. Split each variable into a representative and a subgroup word. Move the subgroup letters to the left using conjugation by the intervening constants. The remaining constant product must be trivial, as tested at the empty subgroup tuple. Each switch letter now occurs through finitely many conjugates by fixed group elements, all in the normal subgroup. Treat these as separate formal letters deleted together by a single switch. The same proof works because a commutator of weight $i$ involves at most $i$ switch labels. The test list is independent of earlier parameters. Coset enumeration can be exponential in the number of slots.

Thus a trailing universal conjunction is replaced by a finite conjunction of equations in the preceding variables. In particular existential then universal conjunctions are computably enumerable complete here, with hardness already supplied by the existential fragment. There is no corresponding elimination claim for unrestricted negations.