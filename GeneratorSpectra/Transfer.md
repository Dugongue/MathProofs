# Applying the classifier across representations

## An ordered example with no supplied threshold gates

On the chain $0,\ldots,h$ with $h\ge2$ take the monotone unary maps that move a single level one unit up or down and leave all other levels fixed. Every ordered pair $i<j$ reaches $(0,h)$ by moving the lower endpoint down and then the higher endpoint up. The reverse path exists by reversing these individual moves on the tracked pair. This gives exactly the two components of [Recovery](Recovery.md), since none of the unary maps or additional monotone tables can reverse order. The order can even be discarded from the state names and recovered from the pair graph.

Use a nonconstant upper-threshold observation. Add the lattice minimum and maximum as optional tables. With neither table, follow a single path. With maximum alone the answer is NP-complete. With minimum alone it is coNP-complete. Together the answer is PSPACE-complete. Adding reflection $x\mapsto h-x$ changes the deletion problem. Either binary gate with reflection supplies the other by conjugation. To restore single-polarity evaluation while keeping one binary gate, remove reflection and the other binary gate. To restore unary dependence remove both binary gates. These statements classify the indicated menus and do not rely on class separations.

A different observation can change the classification while leaving all tables fixed. With maximum and the unary maps above, label alternating levels false, true, false and so on. There are $h$ changes. The genuine multilevel maximum supplies the missing hypothesis for completeness at the $h$th difference level over NP in [Recovery](Recovery.md). This illustrates information lost by retaining only the existence of a Boolean OR gadget.

## Quantifier depth as a separate resource

Take the same min and max, ordered encoders and thresholds, and restrict the input to a word of Boolean aggregation levels over a circuit of leaf labels. Each block contains an arbitrary number of levels of the same polarity. Maximum implements E and minimum implements U. Thresholding commutes with both. Starting with E and using exactly $j$ nonempty alternating blocks gives $\Sigma_j^P$-completeness and starting with U gives $\Pi_j^P$-completeness. For membership evaluate the thresholded leaf predicate under the corresponding quantifiers. For hardness use a quantified polynomial-time verifier and take its bit output as an endpoint of the chain.

If one permits a coverage operation U E, but its result must pass through an E operation to be used by another coverage test, E alone gives NP, coverage alone gives $\Pi_2^P$-completeness, and the two together give PSPACE-completeness. The return E can bind an ignored bit. Ground evaluation is polynomial. The ubiquitous two roles are polarity and the ability to feed an answer back into another evaluation. Which pair of syntactic operations realizes them depends on the interface. Restricting depth of arbitrary untyped macros by simply counting occurrences of a symbol would not prove these bounds.

## A separate finite-domain transfer through preservation

Consider a finite relational library on $D$, with all singleton pins and equality. A polymorphism is any positive-arity operation preserving each relation under simultaneous coordinatewise application. Suppose there is a total surjection $q:D^m\to\{0,1\}$ such that each polymorphism $f$ induces a projection on this quotient. In detail, for each $f$ there is an input index $i$ such that for all blocks $x_j$,
$$
 q(f^{(m)}(x_1,\ldots,x_r))=q(x_i).
$$
Then arbitrary quantified Boolean truth compiles into quantified conjunctions over the library. Every fixed alternating depth ending existentially also transfers with its starting polarity. This is a sufficient algebraic certificate, not a dichotomy on all finite relational libraries.

**Proof.** Pull back a fixed Boolean relation coordinatewise through $q$. Every polymorphism preserves the resulting relation by the projection hypothesis. To see directly that it has a conjunctive existential definition, list its $t$ rows. Introduce a variable for each vector in $D^t$, impose all library constraints on these variables that hold rowwise, and read out the variables for the listed matrix columns. Assignments are exactly the $t$-ary polymorphisms. They yield only allowed rows by preservation, and projections yield every listed row. Use equality for duplicate columns and conflicting pins for the empty relation. This is the finite polymorphism–invariant argument.

Replace each Boolean variable by $m$ variables with the same quantifier. Surjectivity and totality ensure both quantifiers range over exactly the desired logical alternatives, with no promise about legal codes. Replace signed clauses by their fixed definitions. All auxiliary witnesses go into the final existential block, appending one when unrestricted. Membership follows from the finite-domain prefix evaluation. The use of total codes is important: an existential gadget defining a proper subdomain does not by itself restrict universal choices.

For example, divide a finite alphabet into two nonempty classes. Use the two ternary supports forbidding respectively triples all in the high and all in the low class. Opposite classes for $x,y$ are enforced by imposing both supports on $(x,y,y)$. Introduce opposite copies as final existential witnesses. Every signed clause is now the support forbidding three low inputs on the appropriate copies. This direct argument needs no polymorphism search. Removing either support in the basic language with only these two tests leaves a monotone predicate on class bits: replace universal bits by the adverse extreme and existential bits by the favorable one. This example uses no additional equality or pin tests on the raw alphabet in its removal argument.

## Arithmetic and physical boundaries

An integer observation system with a separately proved finite observation quotient can pass its quotient to the tree tests only if the source is actually a bounded-depth composition in this signature. Alternatively the unrestricted quantified arithmetic case can use the distinct [typed finite-set criterion](../HiddenAlternation/Tensors.md). Finite Boolean control and unbounded integer witnesses are different resources.

For gravitational prediction the [engineered launch transfer](../InternalGenerators/Launch.md) used a forward compilation and a separate inverse argument. The uniform perturbation hypothesis of [Margin](Margin.md) has not been shown on general three-body trajectories. No claim about the space complexity of unrestricted three-body prediction follows from this package.
