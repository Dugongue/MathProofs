# When universal membership gives arithmetic

A fixed system for all computably enumerable sets has an index and an input. If these are two copies of a common interpreted domain, a witness for a row can be used again as a value. The following threshold quantifies how little of that access suffices when the sorts start separate.

Take two sorts $I,D$ each externally numbered by $\mathbb N$, a standard enumeration $E(i,x)$ meaning $x\in W_i$, and the graph of a total computable map $f:D\to I$. Allow finitely many named parameters per interpretation. Define width as $\sup_x |W_{f(x)}|$.

* At width at most one there is no positive primitive interpretation of natural arithmetic, even on powers with definable equivalence relations.
* At each finite width $k\ge2$ some injective $f$ with every bridged row of size exactly $k$ permits positive primitive definitions of every computably enumerable relation on a common copy of the naturals.

The second assertion is existence, not a classification of individual functions at higher width.

## Two outputs

Use disjoint computable regions for values $v(n)$ and tuple codes $t(\bar n)$, with computable decoding and room for $k-2$ fixed dummy elements outside both. Enumerate all pairs consisting of a value and a tuple code by member labels $b$. Compute $f(b)$ as a program listing precisely the pair and the dummies. The programs have different outputs for distinct pairs, so $f$ is injective.

Every computably enumerable unary guard on $D$ is available by naming one index. For a relation $R$, guard a tuple code $z$ by the set of codes of tuples in $R$. Guard each input $y_i$ by the value region. Guess labels $b_i$ guarded by the computable list of pairs $(v(n_i),t(\bar n))$ for all tuples of the given arity. Require

$$
 E(f(b_i),y_i)\ \land\ E(f(b_i),z).
$$

The two regions force the correct endpoints, proving exactness. Function notation abbreviates an existential graph constraint. The same proof works with identity access to indices in an ordinary acceptable enumeration, using the computably enumerable lists of program codes for the indicated pairs as the guards. Thus any positive primitive presentation of standard universal membership on a common numbered domain with equality and named representatives already gives positive primitive arithmetic. No program translation on arbitrary rows is needed.

## One output

Suppose there is an interpretation of arithmetic with zero, one, addition and multiplication. Fix its finite parameters. Keep all of $D$, the range of $f$, the named indices and one index for the universal set. Retract all other indices to the universal one. This is a homomorphism preserving the parameters and the bridge. It induces an endomorphism of the interpreted arithmetic by preservation of positive primitive formulas. Every such endomorphism is the identity since it fixes zero and successor. Thus every class has a representative in the image. Positive primitive truth on fixed tuples is the same in the image by inclusion and retraction, so the interpretation survives.

Split off the finitely many exceptional indices (named indices and the universal index) by finite cases. Their incident relations are unary colors, including the preimages under $f$. On the remaining disjoint union one partial unary function suffices. It sends members to their bridged index when retained as nonexceptional, and nonexceptional indices to their sole output when present. Add sort and domain colors and totalize by loops elsewhere. This represents the original atoms on each case, including equality.

Every positive existential formula there is a finite disjunction of conjunctions of unary conditions and equalities $F^a(x)=F^b(y)$ for the resulting function $F$, allowing arbitrary unary predicates. To eliminate an existential variable $z$, fold all its self-tests into a unary condition $U(z)$. If no other link occurs, test nonemptiness. Otherwise choose a link $F^a(z)=t$ with least exponent on $z$. Replace every other link $F^b(z)=s$ by $F^{b-a}(t)=s$, and require $t\in F^a(U)$. These conditions suffice by taking a preimage in $U$. This proves the form inductively.

A fixed formula on $m$ sample tuples realizes only polynomially many subsets of the samples as parameters vary. Each equality across the sample and parameter sides picks one equality class among at most $m$, or none. Parameter-only tests contribute at most two possibilities each and sample-only tests are fixed. Finite case splits, even for exceptional coordinates of sample tuples, preserve a polynomial bound.

By DPRM, arithmetic positively existentially defines universal computably enumerable membership. On any $m$ distinct represented numbers it realizes all $2^m$ subsets by finite sets, contradicting the bound. This also rules out avoiding the obstruction by coding numbers as equivalence classes of long tuples.

## Scope of the converse

In [the integral group construction](Integral.md) representatives of the same number can fill either input role using the interpreted order. This is stronger than merely knowing the truth table on external powers. Without a definable domain of representatives and access between the two roles, a universal family alone does not supply this converse.