# Full finite types from one order of colorings

There exists one fixed finite system of scalar arithmetic-progression implications with pins such that the **pure first-order order theory** of its colorings under pointwise comparison is computably equivalent to full second-order arithmetic. No address, bit evaluation, shift or pin is named in that order language.

More generally write $`L`$ for this order and $`D(Q)`$ for all downward-closed subsets of a poset $`Q`$, ordered by inclusion. For every $`j\ge0`$,

```math
\mathrm{Th}(D^j(L))\ \equiv_m\ 
\text{true full arithmetic of order }j+2.
```

Both sentence translations are uniform in $`j`$. The combined problem, with $`j`$ part of the input, is equivalent to truth in the full finite-type hierarchy on $`\mathbb N`$. All subsets at the relevant types are used. Downward-closed sets are not required to be directed or topologically closed.

## A two-level incidence order

Construct a computable poset $`P`$ with only two levels. Begin with seven sorts of minimal points, each indexed by $`n\in\mathbb N`$, denoted

```math
N_0,\ N_1,\ M_0,\ M_1,\ U,\ V,\ W.
```

For the sort numbered $`i=0,\ldots,6`$, attach to every point two private maximal points. Each lies above this point and $`4+i`$ fresh private dummy minimal points. Each dummy has just one successor. Thus the original points are exactly the minima with at least two strict successors. Their sort is read from the existence of a successor with exactly $`5+i`$ predecessors.

For each $`n`$ link $`N_0(n)`$ to each of its six copies by a maximal point whose only predecessors are those two. In addition put a maximal point above exactly $`N_0(a),U(b),V(c)`$ when $`a+b=c`$ and above exactly $`N_0(a),U(b),W(c)`$ when $`ab=c`$. There are no other comparabilities. These extra maxima have just two or three predecessors, so the sort tests are unaffected. The natural numbers, addition, multiplication and all the copy identifications are definable in the pure order. Index points effectively without gaps, for example listing a single addition and multiplication incidence per ordered pair of inputs.

Impose one implication from each vertex bit to each predecessor bit. By the progression construction of [One chain](OneChain.md) this computable graph has a finite scalar presentation in which every auxiliary bit is constant or a copy of a vertex bit. Its solution order $`L`$ is isomorphic to $`D(P)`$. This particular solution order need not be a chain.

## Recovering the previous stage

In $`D(Q)`$ the principal sets $`\,\downarrow q`$ are exactly the elements having a greatest strictly smaller element. Indeed their predecessor is obtained by removing $`q`$. Conversely if $`A`$ has such a predecessor $`B`$, choose $`q\in A\setminus B`$. The principal set of $`q`$ is contained in $`A`$ but not in $`B`$, so must equal $`A`$. Thus the previous order and membership of previous elements in current sets are first-order interpretable, since $`q\in A`$ means $`\downarrow q\subseteq A`$. This works at every iteration, regardless of cardinality.

At the first stage every subset of the number points is a downset. Hence second-order arithmetic is available. We give a uniform construction that retains enough incomparable elements to repeat this argument at every stage.

## Paired names and reserved markers

Write $`X_0=\mathbb N`$, $`X_{r+1}=\mathcal P(X_r)`$. At stage $`Q_r=D^r(P)`$ maintain a definable antichain with paired names $`a_r(x,0),a_r(x,1)`$ for every $`x\in X_r`$, and spare markers $`m_r(i,0),m_r(i,1)`$ for all $`i\ge r`$. The two copies and their pairing are definable, and the markers retain their number indices via the embedded arithmetic. The initial names are $`N_0,N_1`$ and the markers $`M_0,M_1`$.

At the next stage define

```math
a_{r+1}(S,b)=
\downarrow\left(\{a_r(x,\mathbf1_S(x)):x\in X_r\}
\cup\{m_r(r,b)\}\right),\qquad
m_{r+1}(i,b)=\downarrow m_r(i,b)\quad(i>r).
```

The new names are exactly the downsets containing the indicated marker, exactly one member of each previous pair, and no elements except those below some selected point or that marker. These are first-order requirements by the preceding interpretation. Pair the two names by agreement on the selected previous members. The selected one-slot records membership. Since the previous names and markers were an antichain, taking downward closure creates no unintended selected elements. Different sets disagree on a pair, and different tags disagree on the marker. Unused markers remain incomparable with all these sets and with each other. This proves the induction.

Thus $`Q_{j+1}=D^j(L)`$ interprets all types through $`X_{j+1}`$ with full membership. Conversely $`P`$ has an arithmetical presentation on the naturals and each downset is a subset of the previous domain satisfying the downward-closure formula. Restricting quantifiers recursively to these subsets gives the uniform upper translation. Any finite-type sentence uses only finitely many types, proving the combined assertion. $`\square`$

## Distinguishing the levels

The second-order truth set is beyond every individual finite lightface projective level. If it had such a definition it would be definable in second-order arithmetic itself, contrary to the diagonal undefinability of truth. At each finite type the next full type can code the truth relation for the previous language on assignments, by coding finite tuples of lower objects into its highest old type using tags. Quantification over an assignment table satisfying the compositional clauses then defines the old truth set at the new level. This also defines the Turing jump of the old truth set and gives strict increases. No claim about an effective enumeration of all elements of a full type is involved.
