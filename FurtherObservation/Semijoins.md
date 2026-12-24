# Semijoin formulas, natural choices and guarded descriptions

Phokion G. Kolaitis raises three questions in [Semijoin Functions on Annotated Relations, §6, p. 17](https://arxiv.org/pdf/2603.00448#page=17). We give a closed formula for bags, characterize when semijoin programs express the semiring semijoin, and give a guarded-fragment extension for finite annotations. The last two questions permit choices of language, specified below.

## Definitions

In a positive commutative monoid $`K`$, $`a+b=0`$ implies $`a=b=0`$. Write $`a\preceq b`$ if $`a+c=b`$ for some $`c`$, and compare relations pointwise. A $`K`$-relation $`R`$ on attributes $`X`$ assigns weights to tuples with finite support. Projection $`R[Z]`$ adds weights over each fibre of restriction to $`Z\subseteq X`$. Two relations are consistent if both are projections of one relation on the union of their attributes.

For $`R(X),T(Y)`$ put $`Z=X\cap Y`$. Following [Definition 1, p. 8](https://arxiv.org/pdf/2603.00448#page=8), a semijoin function returns $`U=S(R,T)`$ on $`X`$ satisfying

1. $`U=R`$ if the inputs are consistent.
2. $`U\preceq R`$.
3. $`U[Z]\preceq T[Z]`$.
4. If $`T[Z]\preceq R[Z]`$ then $`U[Z]=T[Z]`$.

Consistency implies equality of the projections to $`Z`$ by transitivity of summation.

## 1. A closed formula for bags

For $`K=\mathbb N`$ fix a linear order on left tuples, for instance lexicographic from fixed attribute and value orders. In the fibre over $`z=x|_Z`$ put
```math
 u_x=\sum_{y|_Z=z,\ y<x}R(y),\qquad t_z=T[Z](z).
```
Then
```math
 \boxed{ S(R,T)(x)=
 \min(t_z,u_x+R(x))-\min(t_z,u_x). }
```
This uses finite sums, order and arithmetic without recursion. The difference lies between zero and $`R(x)`$. It counts the part of the interval $`[u_x,u_x+R(x))`$ before $`t_z`$. These intervals partition the left mass, so the projected answer is $`\min(R[Z](z),t_z)`$. All four axioms follow.

An order is allowed by the definition. If equivariance under arbitrary renamings is required, no bag semijoin function exists. Two interchangeable left rows of weight one in the same fibre and one right row of weight one force an invariant pair of equal integers summing to one.

The same intervals give a consistency witness for equal masses. Partition the right mass in each fibre by the right rows as well. Give a matching pair the length of the intersection of its two intervals. Both projection requirements follow by partitioning. This is northwest-corner transport. Among all transports it maximizes the mass in every rectangle of initial rows and initial columns simultaneously, since it attains the lesser of their two masses. These rectangle totals determine the entries by successive differences.

### When can the order be removed?

Let $`G`$ be a nonzero additive subgroup of $`\mathbb R`$ and $`K=G\cap[0,\infty)`$. Consider rules acting separately on each overlap fibre. Permutations and coalescences below operate on the finite lists of rows on either side in a fibre. A coalescence replaces a group of rows by one row of their total weight. Commutation requires summing the corresponding output rows on the left and leaving the output unchanged under coalescences on the right.

**Symmetry theorem.** A permutation-equivariant rule exists exactly when $`G`$ is divisible. A rule also commuting with all coalescences exists exactly when $`G`$ is a positive scalar multiple of a subfield of $`\mathbb R`$.

For necessity in the first statement take $`n`$ equal left weights $`t>0`$ and demand $`t`$. The outputs must all be $`t/n`$. Conversely group the left rows by equal weight, order the classes by weight, use the interval formula on the class totals, and divide each class allocation equally. Divisibility keeps the result in $`G`$.

For the second statement suppose such a rule exists and fix total left mass $`r>0`$ and right demand $`0\le t\le r`$. Merge all right rows. Let $`\lambda(x)`$ be the first output for the two left weights $`x,r-x`$. Any selected row of weight $`x`$ in any decomposition of $`r`$ now has this output, by merging all other rows. At the endpoints the values are $`0,t`$ by the axioms. Merging two rows in a three-row list gives
```math
 \lambda(x+y)=\lambda(x)+\lambda(y)\qquad (x,y\ge0,\ x+y\le r).
```
Thus $`\lambda`$ is monotone. Divisibility gives $`\lambda(qr)=qt`$ for every rational $`q\in[0,1]`$. Squeezing by rational multiples of $`r`$ gives $`\lambda(x)=xt/r`$.

Rescale $`G`$ to contain $`1`$. With $`r=1`$, products of elements of $`G`$ in the unit interval belong to $`G`$. Dividing by large integers and restoring signs and integer factors gives closure under all products. With $`x=t=1`$ we get $`1/r`$ for $`r\ge1`$ in $`G`$. For $`0<r<1`$ invert a sufficiently large integer multiple and multiply back. Thus the rescaled group is a field. Conversely for a scaled subfield allocate $`x\min(r,t)/r`$ to each row of weight $`x`$ if $`r>0`$, and zero otherwise. This lies in the group, has the required total and commutes with every coalescence.

The same field criterion characterizes transportation rules on equal totals commuting with coalescences on both axes. Indeed the entries in a column of mass $`t`$ of a two-column problem with masses $`t,r-t`$ obey the preceding argument, including divisibility by the equal-row test. Merging the remaining columns forces every entry of every such transport to be $`x_i y_j/r`$ for positive total $`r`$. Conversely this formula works and the zero-total matrix is forced. This supplies a natural-choice criterion for the witness comparison question in [Atserias and Kolaitis, p. 50](https://arxiv.org/pdf/2312.02023#page=50).

## 2. Expressing the semiring semijoin

Let $`K`$ be a commutative unital semiring with positive additive monoid. The semiring semijoin is
```math
 J(R,T)(x)=R(x)\,T[Z](x|_Z).
```
We use the program language of [Definition 4, p. 13](https://arxiv.org/pdf/2603.00448#page=13). Assignments replace a relation by the result of a semijoin function with that relation on the left. We also allow copies and arbitrary fixed compositions of semijoin functions, possibly different at different nodes. There are only the two input leaves, with repetitions allowed. There are no extra operations on weights.

**Program theorem.** Such programs express $`J`$ on all pairs of schemas if and only if $`K`$ is a bounded distributive lattice with addition join and multiplication meet. Thus composition adds no further cases to the single-operation result of Kolaitis.

Take distinct unary schemas with disjoint attributes and one possible supported tuple on each, bearing weights $`a,b`$. By axiom 2, every intermediate result has support contained in its left input, so we may follow only the weights, including zero for empty support. The final output on the first schema has weight $`ab\preceq a`$. In particular $`b\preceq 1`$ for every $`b`$. On equal inputs in weight, any two intermediate singletons with weight $`a`$ are consistent, witnessed by their common assignment of weight $`a`$. Thus $`a^2=a`$ by axiom 1.

If $`a\preceq b`$ and $`b\preceq a`$, every node returns the weight of its right argument by axiom 4. This holds also for nodes with equal schemas, because all copies on that schema have the same possible tuple. The expression therefore returns the weight of its fixed rightmost leaf. Swapping $`a,b`$ and using commutativity of the target forces $`a=b`$. The canonical preorder is a partial order.

Now $`1+1=1`$ by the bound and antisymmetry. Distributivity gives $`x+x=x`$. Addition is join, and the product is a lower bound of its factors. If $`z\preceq a,b`$, monotonicity gives $`z=z^2\preceq ab`$. This proves the lattice assertion. Conversely on such a lattice $`J`$ is bounded by $`R`$ and projects to $`R[Z]\wedge T[Z]`$ by distributivity. Equal projected weights preserve every left row. This proves all four axioms.

For bags the negative result survives additional operations. Allow additive union, selections, ordinary projections, renamings and any difference returning a subbag of the first argument. For every fixed expression its total output mass is bounded by a constant times the sum of the two input masses. Induction uses additivity at unions, conservation at projection and axiom 2 at semijoins. Two matching rows each of weight $`n`$ give target mass $`n^2`$, contradicting this bound. Arbitrary auxiliary arithmetic is outside these expression languages.

## 3. A guarded-fragment extension with finite annotations

We specify the annotation tests and output convention. See Leinders, Marx, Tyszkiewicz and Van den Bussche, [The semijoin algebra and the guarded fragment](https://documentserver.uhasselt.be/bitstream/1942/955/1/semijoin.pdf), Definitions 1–2 and Theorems 6 and 10, for the Boolean setting.

Fix a finite nontrivial positive commutative monoid $`K`$. Use finite relational vocabularies. On the logic side use a relation symbol $`R_a`$ for each nonzero weight $`a`$ of each input $`R`$. An output tuple is eligible if it occurs as a projection of a nonzero input tuple onto an ordered list of **distinct** positions. Repeated values are permitted. The empty list is permitted. The query is zero off eligible tuples. On eligible tuples each nonzero output label is described by a formula of the ordinary guarded fragment on the label predicates. This fragment permits Boolean operations and existential blocks guarded by a relational atom containing all free variables of the body and the quantified variables. Equality is allowed as a test.

On the algebra side use additive union, projection by summation onto distinct positions in any order, equality selections, difference retaining the left weight when the right is zero and returning zero otherwise, every zero-preserving unary operation on labels, and one semijoin function $`S`$. Columns can be renamed. Inputs of binary operations on the same schema are aligned. This is an extension with explicit label tests.

**Guarded description theorem.** The two classes of queries agree for all finite vocabularies and output arities at most the maximum input arity for some choice of $`S`$ if and only if addition is idempotent and the resulting join order is a distributive lattice. Equivalently, among finite positive monoids admitting a semijoin function, the exact condition is additive idempotence.

For necessity compare one and two elements, each bearing the same single nonzero unary label $`a`$, with no other predicates true. Every guarded sentence has the same truth value in both structures. Indeed on assignments giving every free variable the same element, use induction. Any successful relational guard is unary and either fixes that element or starts a fresh one-variable test with the same label. Boolean operations preserve agreement. But projection onto the empty list returns $`a`$ and $`a+a`$, respectively. Hence $`a+a=a`$ for all $`a`$.

In a finite join semilattice with zero, meets exist by joining all common lower bounds. For $`t\le x\vee y`$ take two left rows of weights $`x,y`$ and a single demand $`t`$ in their common fibre. Axioms 2 and 4 give $`t=u\vee v`$ with $`u\le x`$ and $`v\le y`$. Taking $`t=z\wedge(x\vee y)`$ gives $`u\le z\wedge x`$ and $`v\le z\wedge y`$, proving meet distributivity over join.

Conversely take $`S(R,T)=R\wedge T[Z]`$ with the second weight read at the overlap. It satisfies the four axioms as above. Translate weighted expressions to Boolean semijoin algebra, maintaining one expression per nonzero label. At a projection, for each possible label ask whether it occurs on some projecting tuple. Its multiplicity is irrelevant. Classify the resulting nonempty sets of labels by unions, intersections and differences of the projected label relations, and take their joins. In a semijoin the right projection is already available. Its labels on the overlap can be tested on the left by Boolean semijoins, including absence by relative difference. Pointwise operations use their finite tables, testing for a zero operand by absence within the union of the supports. Every output is eligible.

In the other direction each predicate $`R_a`$ can be extracted by a unary operation returning top at $`a`$ and zero elsewhere. Operations on zero and top implement Boolean semijoin algebra. A semijoin with multiple equality conditions between columns is obtained by first enforcing equalities within either side forced by those conditions, then aligning one representative per shared class by renaming, keeping all other column names disjoint. At the end relabel each disjoint answer predicate to its prescribed weight and take their union.

For clarity, the Boolean correspondence holds directly with the stated eligibility convention. Let $`U_j`$ be the union of all $`j`$-column projections of the input label predicates. It describes eligible tuples by a guarded formula, one existential input atom for each choice of positions. To translate Boolean algebra into logic, union, difference and equality selection are immediate. A projection existentially quantifies the discarded coordinates. Guard the old tuple by expanding its eligibility into the finite disjunction of input atoms with fresh variables filling the unused positions. Each atom guards one existential block including those fresh variables. For a natural semijoin conjoin the left formula with the projection of the right formula to the shared variables.

Conversely evaluate a formula relative to $`U_j`$ on a list of distinct variables containing its free variables. Atomic relations are tested by equality semijoins with the corresponding input, and equality by selection. Negation is difference from $`U_j`$. For an existential block evaluate the conjunction of its guard and body on the distinct variables of the guard. Every guard match is eligible there, by choosing one occurrence of each variable. Project to the free variables of the block and semijoin this answer against the outer $`U_j`$ on those variables. This proves the translation by induction, including sentences on eligible empty tuples, and completes the theorem.

## 4. Earlier transportation questions and simultaneous witnesses

Three questions on [p. 50 of the Atserias–Kolaitis preprint](https://arxiv.org/pdf/2312.02023#page=50) have answers from classical results. They concern finite axiomatizability and decidability for finite and finitely presented commutative monoids. We separate these consequences from the semijoin questions above.

The transportation property asks for a matrix with given row and column sums whenever their totals agree. Its single two-by-two instance suffices. This is the classical refinement property, see [Jacobs, Lemma 4.2.8](https://pages.jh.edu/rrynasi1/NewFoundations4Math/Literature/Coalgebras/Jacobs2012IntroductionToCoalgebra-TowardsMathematicsOfStates%2BObservations.pdf#page=72). Indeed, for two rows group the last columns into one, apply two-by-two refinement, and split the grouped column recursively with its two newly obtained entries as row sums. For more rows group the last rows into one, solve the two-row problem, then split the grouped row recursively with the newly obtained entries as column sums. Single rows or columns are immediate. Thus a single first-order sentence suffices. On finite addition tables this is a fixed finite-depth formula of unbounded fan-in by expanding each quantifier as a conjunction or disjunction over the table indices.

For a finite commutative presentation with $`d`$ generators, representatives are in $`\mathbb N^d`$. Each defining pair $`u,v`$ permits moves $`u+w\leftrightarrow v+w`$ for every nonnegative $`w`$. Reachability is the presentation congruence, since it is translation invariant and is contained in every congruence identifying the pairs. This is a reversible Petri net, whose full reachability relation is effectively semilinear by [Leroux and Sutre, Proposition 5.4 and Remark 5.5](https://drops.dagstuhl.de/storage/16dagstuhl-seminar-proceedings/dsp-vol06081/DagSemProc.06081.4/DagSemProc.06081.4.pdf#page=12). Thus equality of represented elements has a Presburger definition. Replace equality by this relation, addition by vector addition and quantifiers by quantifiers on representatives. This translates every first-order monoid sentence into decidable Presburger arithmetic, including refinement.

The same translation provides a simultaneous choice principle. Fix any finite diagram of marginal constraints with finite tuple domains and specified input and witness slots. A constraint equates two sums of slots, as in projection and consistency. Over any given finitely presented commutative monoid the admissible inputs and a choice of the entire witness diagram on them are effectively Presburger definable on representatives. For existence quantify all witness vectors at once. For choice impose that no lexicographically smaller concatenation of witness vectors satisfies all constraints. Lexicographic order in a fixed finite power of the naturals is a well-order and Presburger definable. The chosen vectors are unchanged under replacing input representatives by congruent vectors, since the feasible set is unchanged. This gives simultaneous witnesses even for cyclic diagrams whenever feasible. The order of witness slots is fixed, with no assertion of permutation symmetry or compatibility under deleting constraints.

## 5. Largest supports in two classes of monoids

Atserias and Kolaitis ask in [Consistency Witnesses for Annotated Relations, §8](https://sigmodrecord.org/publications/sigmodRecord/2506/pdfs/03_Principles_Atserias.pdf#page=11) which positive commutative monoids admit a witness whose support contains that of every other witness whenever two relations are consistent. We characterize this property in two classes. Call a monoid atomless if every nonzero element is a sum of two nonzero elements.

**Largest-support theorem.** Suppose the positive commutative monoid $`K`$ is finitely generated **or** has the transportation property. Then all consistent pairs have largest-support witnesses if and only if $`K`$ is atomless.

Work separately over each common overlap value. Matching tuples on the two sides give a matrix, with their weights as its row and column sums. Positivity excludes all rows and columns outside the projected supports, so the relevant matrices are finite. Conversely arbitrary finite matrices arise by taking disjoint unary schemas. Two permutation matrices with both nonzero entries equal to $`a\ne0`$ have the same margins $`(a,a)`$ on both sides. A largest witness would have all four entries nonzero, forcing a decomposition of $`a`$. This proves necessity in every monoid.

For sufficiency start at any witness. It suffices to be able to turn on any one missing cell $`ij`$ having weight $`a\ne0`$ in another witness, preserving every previously nonzero entry. There are only finitely many cells. Write $`r_i,c_j`$ for the given margins, so $`a\preceq r_i,c_j`$.

**Finitely generated case.** Below $`a`$ there is a nonzero $`b`$ minimal for the canonical preorder up to mutual comparability. Indeed there is no infinite strictly descending chain. Choose representatives in $`\mathbb N^d`$ for a fixed finite generating set. Any infinite list has two terms in their original order weakly increasing in every coordinate, by successively extracting infinite nondecreasing subsequences in each coordinate. Their images cannot belong in that order to a strictly descending chain.

Write $`b=c+d`$ with both terms nonzero. Minimality gives $`b\preceq c`$, say $`c=b+e`$. Hence $`b=b+(e+d)`$ absorbs the nonzero element $`e+d`$. The same holds for $`a`$ and both margins. Put $`e+d`$ into the empty cell. Neither margin changes. This proof works whenever the nonzero elements satisfy the indicated descending chain condition.

**Transportation case.** Use refinement of the decomposition of $`r_i`$ into current row entries against its decomposition as $`a`$ plus a remainder. This gives a decomposition of $`a`$ into pieces respectively below the entries in row $`i`$. Do the same in column $`j`$. Refine the resulting two decompositions of $`a`$ against each other. Some common piece $`b`$ is nonzero. It lies below two current entries $`i\ell,kj`$ with $`\ell\ne j`$ and $`k\ne i`$, by positivity and emptiness of $`ij`$. Split $`b=c+d`$ with both terms nonzero. Write each of these two entries as $`c+d`$ plus a remainder and replace it by $`d`$ plus that remainder. Add $`c`$ at both $`ij`$ and $`k\ell`$. This preserves every margin and every old nonzero cell. No cancellation is needed.

### Why atomlessness alone has a limit

Let $`K`$ be the image of $`\mathbb Q_{\ge0}^4`$ in the additive group
```math
 \mathbb Q^4/\mathbb Z(1,1,-1,-1).
```
The subgroup in the denominator consists of **integer** multiples. The sum of coordinates is well defined and strictly positive on every nonzero element of $`K`$, so the monoid is positive. It is cancellative. Splitting a nonzero representative into two equal halves proves atomlessness.

Let $`e_i`$ denote the four coordinate images and set $`a=e_1+e_2=e_3+e_4`$. Use two row sums $`a,a`$ and the four column sums $`e_1,e_2,e_3,e_4`$. One witness puts the first two columns entirely in the first row and the last two in the second. Another interchanges the rows. Yet no full-support witness exists. Each $`e_i`$ has a unique nonnegative representative, since adding any nonzero integer multiple of the defining vector makes some coordinate negative. Hence a full-support witness would give a representative of the first row sum with all four coordinates strictly between zero and one. The only nonnegative representatives of $`a`$ are $`(1,1,0,0)`$ and $`(0,0,1,1)`$. This contradiction shows why the two classifications above do not settle the full question for arbitrary positive monoids.
