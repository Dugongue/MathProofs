# Successor lengths, integer projections and Kreisel's conjecture

ProofAtlas 432 fixes Kleene's Hilbert presentation of Peano arithmetic (PA) and counts proof lines. It asks whether a bound $k$ on proofs of every numeral instance of $A(x)$ implies a proof of its universal closure. We retain that presentation. The [minimality principle result of Hrubeš](https://users.math.cas.cz/~hrubes/PDFs/KCrev-JSL.pdf) concerns another presentation. The [finite algebraic target theorem](https://doi.org/10.1007/s00153-026-01029-z) distinguishes a finite vocabulary of proof analyses from the arithmetic needed to pass to a universal theorem.

We give a sufficient condition and a necessary quantitative obstruction to a counterexample. There is no bound here on the size of the formulas in a line. We have not proved that the line bound alone suffices.

## Fixing a proof while varying all successor runs

Take a concrete proof of $A(\bar n)$ and record its justifications, including all schema witnesses. Keep every formula tree, variable name, binder, binary operation, leaf and substitution site. Write every term tree as a tree with nodes $0$, variables, $+$ or $\cdot$, and a nonnegative integer at every node giving the number of successive $S$ symbols immediately above it. Include runs of length zero. Make the run lengths in the proof lines and in the freely chosen witnesses independent unknowns. Shared schema arguments use the same witness. Preserve the literal symbols of the rules, the fixed arithmetic axioms and the pattern $A(x)$. Use a further coordinate $N$ for the run in the inserted numeral $S^N0$.

Expanding each justification gives a finite list of syntactic equalities. For example a modus ponens justification compares its premises to $P$ and $P\to Q$ and the conclusion to $Q$. For quantifier instantiation compare the actual line with the designated quantified formula implying its capture-free instance. In an induction instance retain the common matrix and compare at the prescribed arguments, including the successor step. Keep the final comparison with $A(\bar N)$. These comparisons, including copies of witnesses, amount to

$$
P=\{u\in\mathbb R_{\ge0}^{m}: Lu=b\}
$$

with integral data and $N$ one coordinate of $u$. Indeed a substitution replaces a variable leaf by a fixed tree shape, adding the old leaf run and the incoming root run. Other runs are copied. Literal successors add constants. Thus aligned runs have affine lengths. All other syntactic comparisons already hold by the given proof. The free-variable, freshness and capture tests remain true because runs never change variable occurrences. Where variable renaming is used, retain exactly the old renaming. Each integral point recovers a proof with the original number of lines by writing out the runs.

One may add any linear equalities satisfied by the recorded witness, restricting the family. Alternatively retain all the equalities above and project away some coordinates if there is an integer lifting rule, as below. Call the resulting polyhedron a chart and retain its proof data.

**Internal implication.** For each fixed chart PA proves that the existence of a nonnegative integral solution with coordinate $N$ implies $A(N)$. Here signed equations move negative summands to the other side. This assertion about each fixed chart requires no reflection principle.

To see it before projection, choose fresh parameter variables for the coordinates. Replace a run of variable length $v$ above a term $t$ by $t+v$. A literal finite run can be left as successors. Under the simultaneous equations, corresponding terms are provably equal by induction on the fixed trees, using associativity, the successor equations and congruence. In particular grafting a term gives a nested sum, equal to the sum for the combined length by commutativity and associativity. Equality replacement through each fixed formula yields provable equivalences, renaming bound variables away from the parameters. The last line is equivalent to $A(N)$ since $0+N=N$.

Now replay each justification in PA under the equations. A logical or arithmetic schema still has its translated witnesses and its prescribed literal operations, up to the proved equivalences. In particular the translated induction matrix is a single ordinary formula with parameters, so full induction applies to it. Rules with variable side conditions are sound under the extra assumptions since the parameter variables are fresh and the assumptions involve only them. This is the ordinary deduction argument with those assumptions, allowing unrestricted proof length. Generalize the parameters and quantify the auxiliary coordinates. This proves the internal implication.

## A joint criterion allowing unbounded steps of progression

For a chart $P$ let $C$ be its recession cone. If $C$ has no positive $N$ direction, let $H(P)=\max_P N$. Otherwise put

$$
d(P)=\gcd\{N(v)>0:v\in C\cap\mathbb Z^m\}.
$$

These alternatives exhaust the possibilities by rational polyhedrality. For any integral point of the second kind of chart, with coordinate $n$, PA proves $A$ on a tail of the residue class $n\bmod d(P)$. Indeed adding a nonnegative combination of finitely many integral directions attaining this gcd preserves feasibility, provably by linear arithmetic. After dividing their steps by the gcd, one obtains positive integers generating all sufficiently large natural numbers. To see this fix one step $a$. The nonnegative sums modulo $a$ form a subgroup, necessarily the whole group. Choose one sum per residue and add multiples of $a$ above the largest representative. This finite argument also works inside PA. The internal implication now gives the claimed tail.

The gcd can be taken on the entire lattice in the real span of $C$. In fact an integral relative interior point exists by summing integral ray generators. Any lattice point in the span becomes a cone point after adding a sufficiently large multiple of this interior point. Thus the group generated by integral cone points is the full lattice in the span. In particular large primitive ray steps need not cause a large period.

**Criterion.** Suppose for each $n$ a proof of at most $k$ lines admits a chart containing it such that in the bounded case $H(P)$ is uniformly bounded and in the unbounded case $d(P)$ is uniformly bounded. Then PA proves $\forall x\, A(x)$.

Take a common multiple of all possible periods. In every residue modulo that common multiple take one instance above the height bound. Its chart gives the required PA tail on this residue. Combine the finitely many tails by residue division and use the original proofs below their common cutoff. Neither the individual ray sizes nor the tail starting points have to admit a uniform bound in advance.

More generally, each unbounded chart point gives a cylinder $n+d(P)\widehat{\mathbb Z}$ in the profinite integers. Covering that space by these cylinders suffices, by compactness and the same argument. This only uses descriptions of individual proofs and their simultaneous equations.

## A graph test independent of the lengths of the formulas

Keep as global coordinates the target $N$ and the root lengths of terms inserted at substitution sites. More precisely, take one such coordinate per term argument used for substitution in the finite rule patterns, shared by every copy of that argument in a single schematic instantiation. If a term argument is assembled first, name the intermediate term and compare it to its construction. Literal terms of fixed root length need no coordinate. In Kleene's rules, each fixed schema uses boundedly many such arguments, irrespective of the number of occurrences of a substituted variable. Thus the number $q$ of global coordinates is bounded in terms of $k$ and the fixed conclusion pattern. Denote the vector by $z$.

The remaining runs are vertex potentials $p_i$ with one additional vertex of potential zero. Each comparison has form

$$
p_i-p_j=c+v\cdot z.
$$

Indeed a copied run contributes one potential, and additions at variable leaves involve only global coordinates or literals. A side made wholly of global coordinates and literals uses the zero vertex. A comparison between two such sides gives a loop there. Include the equations naming global root runs in this convention. The edge label $(c,v)$ changes sign on reversal.

Project to $z$ by imposing zero signed sum around every fundamental cycle of a spanning forest. On the component of zero impose also that the path sums from zero to each vertex are nonnegative, orienting edges by potential increase. These and $z\ge0$ suffice. On every other component arbitrary root translation is available. Taking the largest of zero and all negatives of the root path sums gives a nonnegative integral lift for integral $z$. These finite choices and verifications are provable in PA, so the internal implication survives projection. Hereafter take $P$ to be this projected chart.

Let $B$ be at least one and bound the absolute coordinates of all these **signed sums**, including constants. Only the sums on the fundamental cycles and on the anchored tree paths are needed. Long paths with cancellation impose no extra cost. If $N$ is bounded, a maximizing vertex exists since the nonempty polyhedron is pointed. Cramer's rule gives

$$
H(P)\le q! B^q .
$$

If unbounded, a positive extreme ray of the recession cone has a nonzero integral generator given by signed maximal minors of $q-1$ independent active rows, with orientation chosen into the cone. This includes $q=1$ by the empty determinant convention. Hence

$$
d(P)\le(q-1)! B^{q-1}.
$$

Consequently bounded signed sums suffice for Kreisel's implication even with unboundedly many term nodes and arbitrary formula trees.

## What a counterexample would require

Suppose all instances have proofs within $k$ lines but no universal proof exists. Take all the projected charts above for all such proofs and forests. By the cylinder argument some profinite integer $\xi$ is missed. For every positive integer $D$ there are arbitrarily large ordinary $n$ with

$$
n\equiv\xi\pmod{\operatorname{lcm}(1,\ldots,D)}.
$$

For each such $n$, **every** proof within the bound, with **every** forest, must either have bounded projection with $q!B^q\ge n$, or have unbounded projection with $(q-1)!B^{q-1}\ge d(P)>D$. In the latter case a period at most $D$ would cover $\xi$. In fact even a larger period dividing the displayed modulus is excluded.

This locates a simultaneous obstruction across proof analyses. The graph can have arbitrarily many vertices within a line bound, and the argument does not rule out the required growth or prove that the profinite cylinders cover. The unrestricted question remains open here.
