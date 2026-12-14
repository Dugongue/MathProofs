# Kreisel's question in Kleene arithmetic via deformations of successor runs

## 1. What the result covers

The question is whether proofs of $A(\bar n)$ for every standard $n$ with a common **line** bound force a proof of $\forall x\,A(x)$, in exactly [Kleene's postulates, p. 82](https://www.cs.cornell.edu/courses/cs5860/2014fa/documents/Kleene-Introduction%20to%20Meta%20Mathematics-pg%2082.pdf). Here $\bar n=S^n0$ and $x$ is the only possible free variable of $A$. We refer to rank 477 of the [December 13 ProofAtlas edition](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). The unrestricted question remains open here.

Our result isolates two costs. One controls how far a proof may be exceptional. The other controls the spacing of instances to which it extends. They distinguish induction from term instantiation. A large induction formula can affect the first bound without increasing the second. Arbitrarily large binary term trees are allowed.

Use a particular justification of each line of a proof $\pi$ ending at $A(\bar n)$. For a use of postulate 10 or 11 with matrix $B(v)$ and substitution term $t$, let $m$ count free occurrences of $v$ in $B$. For a use of 13 count the free occurrences of the induction variable in its matrix once. Define
$$
 P(\pi)=\prod_{\substack{\text{uses of 10 or 11}\\ t\text{ starts with }S}}\max(1,m),
 \qquad
 I(\pi)=\sum_{\text{uses of 13}}m.
$$
Use the empty product one. Thus a substitution term whose outermost symbol is addition or multiplication costs nothing in the product, however many copies enter the formula. Nor does a single-use substitution increase the product. Write $C_A=1+\#S(A)$ with all abbreviations expanded.

**One-proof theorem.** If $x$ occurs freely and
$$
 n>(C_A+I(\pi))P(\pi),
$$
then for some $1\le p\le P(\pi)$,
$$
 \mathrm{PA}\vdash\forall z\ A(\bar n+\bar p\cdot z).
 \tag{1}
$$
In fact $A(\overline{n+pj})$ has a proof by the very same postulates on the very same lines for every standard $j\ge0$. One may substitute the smaller determinantal costs of Section 3. There is also a tradeoff allowing some instantiations to be paid for additively.

**Uniform consequences.**

* If every numeral instance has a proof, and for all sufficiently large $n$ proofs can be chosen with $P(\pi)$ bounded and $I(\pi)=o(n)$, then $\mathrm{PA}\vdash\forall x\,A(x)$. This even allows unbounded line counts.
* The same conclusion holds with $P(\pi)=o(\log n)$ and $(C_A+I(\pi))P(\pi)<n$ eventually.
* In particular the bounded-line conjecture holds if at most $q\ge1$ quantifier substitutions per proof have positive initial successor length and use their variable at least twice, and the maximum of all the multiplicities in 10, 11 and 13 is $o((\log n)^{1/q})$. If there are no such substitutions, a sublinear total induction multiplicity suffices.
* In any counterexample there is, for **each** integer $D\ge1$, an entire residue class modulo $\operatorname{lcm}(1,\ldots,D)$ on which every proof has $P(\pi)>D$ or $(C_A+I(\pi))P(\pi)\ge n$. Moreover infinitely many $n$ force $P(\pi)=\Omega(\log n)$ or the latter alternative, simultaneously for all proofs at each such $n$.

This is a restricted positive answer and a quantitative necessary condition on a negative answer. Neither the number of variable uses nor the product is bounded by the number of lines alone in an arbitrary proof.

### Relation to earlier work

[Piazza's finite algebraic theorem](https://link.springer.com/article/10.1007/s00153-026-01029-z) explains why the continuation language of a proof pattern does not by itself control its numeral realizations. Parikh's Presburger analysis there is for relational arithmetic. Here the binary symbols remain functions. We fix one **realized** proof, keep the full binary trees and vary only successor runs. We never claim all proofs of the same line pattern have one semilinear set of final numerals. Indeed [Krajíček and Pudlák, Theorem 4.1](https://www.karlin.mff.cuni.cz/~krajicek/scan9.pdf#page=9) show how powerful unrestricted second-order term unification can be. [Hrubeš's characteristic equations](https://www.math.ias.edu/files/Hrubes_KCrevisited.pdf) motivate keeping track of substitution, but his positive theorem uses minimality. [His counterexamples](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/theories-very-close-to-pa-where-kreisels-conjecture-is-false/F79D0311D9A493644E3880E58B5F619B) concern other presentations. Below we work directly with 10, 11 and 13 in Kleene's list, without any general equality-substitution postulate.

## 2. A linear system extracted from the actual proof

In a term delete all successor symbols. Each remaining node is a variable, zero, addition or multiplication. Record at each such node the number of consecutive successors immediately above it, possibly zero, stopping at the parent binary node or at the top of the term. For example $S(Su+S^3v)$ has run lengths $1,1,3$. Give every run position in every line an independent nonnegative variable, even if the printed terms happen to coincide. For each quantifier instantiation used nonvacuously include a detached copy of its substitution term with its own run variables as well.

There is one common anchor of value zero. Each constraint has the form
$$
 R_v-R_u=c+\alpha N+\sum_j \beta_j X_j.                    \tag{2}
$$
Here $N$ is the final numeral length. The $X_j$ are one per nonvacuous quantifier instantiation with positive initial successor length, with no identification between distinct uses. All variables other than the anchor are nonnegative. Each row is a directed edge from $u$ to $v$. Edges are formed by the following rules.

1. For direct comparisons of identical formula occurrences required by a postulate or rule, put zero edges between corresponding run positions. Use one actual occurrence as representative when several copies must agree. This treats propositional postulates, modus ponens and both generalization rules, including the shared subformulas within quantified formulas. Fix the logical structure, binder names and variables of every line.
2. In 10 and 11 compare the matrix at the binder with the indicated substitution instance. Outside the substituted leaves all surviving runs match directly. At a substituted leaf the old run and the root run of $t$ merge. Tie the detached root to $X_j$ by an edge from the anchor if its original length was positive, and to zero otherwise. For each substituted leaf the new run minus the old one equals $X_j$ or zero accordingly. All **proper descendants** of the inserted root match the detached copy by zero edges. Vacuous substitutions need no length variable.
3. In 13 compare the matrix in the premise of the induction step with the final matrix directly. Compare with the base instance by substitution of zero, with no increment. Compare with the step conclusion by substitution of $Sv$, with increment one at each free occurrence. Thus this postulate contributes $m$ unit increments.
4. For the fixed arithmetic formulas 14–21 pin each run to its literal length. To avoid any multiplicity cost for those pins use one extra run variable $e$ with a single pin $e=1$. Pin each arithmetic run to the anchor or to $e$ by zero edges. Those postulates have runs only of lengths zero and one.
5. Pin all run positions of the final line to their lengths in $A(x)$, adding $N$ at each free occurrence of $x$ replaced by the numeral. Keep the zero leaf at such a position. Each pin is from the anchor.

Each detached root constraint in item 2 would give an extra occurrence of $X_j$ beyond $m$. Eliminate the detached root and its constraint instead. That root has **no other use** because only its proper descendants are matched directly. Keep $X_j$ itself as the length at the detached root. Thus each $X_j$ has exactly $m_j$ entries of magnitude one. The total absolute column sum of the constants is at most $C_A+I(\pi)$. The number of occurrences of $N$ can be large but will not enter either estimate.

All original lengths give a solution with $N=n$. Conversely **every nonnegative integer solution** prints a proof of $A(\bar N)$, inserting the designated lengths literally. In particular the run changing at the root of a binary term never has to be distributed over its arguments. Capture avoidance, the sets of free variables and side conditions on generalization are unaffected. No search for new terms or for a new proof is required.

There is a stronger return principle. Introduce fresh arithmetic parameters for all lengths, and express each variable run of length $r$ above a term $u$ by $u+r$. Document nonnegativity by using natural number variables. Under the conjunction $\Phi$ of (2), expressed as natural number equalities with negative contributions moved to the other side, PA proves
$$
 \Phi\ \longrightarrow A(N).
 \tag{3}
$$
To see this, for each fixed line take the universal closure of its translated formula in the original variables, leaving the fresh parameters free. Under $\Phi$, corresponding subterms are provably equal by ordinary PA arithmetic, using $(u+r)+s=u+(r+s)$ at mergers and $u+1=Su$ at induction steps. All compared formulas are therefore provably equivalent under $\Phi$ by the equality theorem of PA applied to the fixed finite formulas. Instantiation with a translated detached term commutes with translation up to precisely these comparisons. A translated induction line follows by induction on the translated matrix with all fresh parameters held fixed. Generalization is legitimate since no original variables occur in $\Phi$. Applying the postulates successively under the hypothesis therefore gives (3), including the final numeral pins. This proof can be arbitrarily long. It uses ordinary derived reasoning of PA only for the returned theorem, with no bound claimed for that reasoning.


## 3. Geometry and arithmetic of the projection

Write (2) as $M y=c$ with $y\ge0$ and the coordinate $N$ listed separately. Removing $N$ and all $X_j$ gives a submatrix of a transposed directed incidence matrix with the anchor column removed. Every square minor of this submatrix is $0,1$ or $-1$. Indeed expand along any row with at most one nonzero entry. If all rows have two, their column sum as vectors is zero. This argument includes parallel edges and loops.

Let $\Delta$ be the maximum absolute minor, including the empty minor, after removing the $N$ column. Let $\Delta_c$ be the maximum absolute minor after removing $N$ and adjoining $c$, requiring $c$ to occur in the minor. Successive expansion along the extra columns gives
$$
 \Delta\le P(\pi),\qquad
 \Delta_c\le (C_A+I(\pi))P(\pi).                              \tag{4}
$$
These estimates do not use the number of incidence rows or columns.

**Projection lemma.** Either the original solution has $n\le\Delta_c$, or there exists a nonnegative integral direction $w$ with $M w=0$ and $1\le w_N\le\Delta$.

For a direct proof, start from the original nonnegative rational solution. Whenever its positively supported columns are dependent, take a minimal dependent subset. It supports an integer kernel vector given by signed maximal minors on independent rows of that submatrix, including the empty determinant in the case of a zero column. Its $N$ coordinate has absolute value at most $\Delta$ since the corresponding minor omits $N$. Orient the vector so that the $N$ coordinate is positive if nonzero. If it then has no negative entry we have the desired direction. If the $N$ coordinate is zero, orient so there is a negative entry. Move in the resulting direction until a first positive coordinate vanishes. This rational step preserves feasibility, does not decrease $N$ and strictly reduces the support. If no desired direction was found, the process ends at a solution supported on independent columns. Its $N$ coordinate is at most $\Delta_c$ by Cramer's rule on independent rows since the denominator is a nonzero integer. This proves the lemma.

Apply the direction to the **original integer solution** $y_0$ rather than the intermediate rational ones. The solutions $y_0+jw$ give all asserted line-preserving instances. PA proves $\Phi(y_0+zw)$ uniformly in $z$ by fixed linear identities. Substitution into (3) proves (1) with $p=w_N$.

One may freeze the original leading length $b_j$ of any chosen detached term. Its $m_j$ merging edges then have constant value $b_j$ instead of a variable. For any set $J$ of frozen terms with positive leading lengths, replace the costs by
$$
 P_J=\prod_{j\notin J}m_j,\qquad
 C_J=C_A+I(\pi)+\sum_{j\in J} b_jm_j
$$
where the product runs over the remaining nonvacuous positive-root uses. The same theorem holds with period bound $P_J$ and exceptional threshold $C_J P_J$. This includes substitutions of a single successor on any number of occasions at an additive cost only.

The two determinants can be evaluated on a smaller matrix for any particular proof. For instance, one may contract the zero edges first, identifying their run variables or setting them to zero in components containing the anchor. Equations and directions lift by copying nonnegative coordinates. This can decrease the elementary bounds when many merge rows become identical and duplicates are discarded.

## 4. Consequences for a putative counterexample

Suppose every standard numeral instance is provable but $\forall x A(x)$ is not. By completeness take a model $M_0$ of PA and a nonstandard $\eta$ violating $A$. For every positive integer $D$ put $L_D=\operatorname{lcm}(1,\ldots,D)$ and take the standard residue $r_D$ of $\eta$ modulo $L_D$. If $n\equiv r_D\pmod{L_D}$ then **no** proof of $A(\bar n)$ can have both
$$
 \Delta\le D,\qquad n>\Delta_c .
$$
Otherwise (1) gives a progression containing $\eta$ inside the model, since $p$ divides $L_D$ and $\eta$ is greater than every standard integer. This proves the entire progression obstruction, valid also after any choice of frozen terms. If $A$ is closed, a single instance already proves its universal closure.

For the quantitative consequence choose $D$ growing through powers of two and take a representative $D<n\le D+L_D$ of that residue. We have $L_D\le 4^D$ on these powers. Indeed the quotient $L_{2m}/L_m$ divides $\binom{2m}m$, since it contains a prime once exactly when a power of it occurs in $(m,2m]$, giving a carry in the factorial valuation formula. Iterate from $L_1=1$. Thus infinitely many distinct $n$ satisfy $\log n\le 3D$ and every proof there has $\Delta\ge(\log n)/3$ or $\Delta_c\ge n$, with natural logarithms. Equations (4) imply all the uniform consequences in Section 1. For the $q$-substitution assertion, at fixed line bound $k$, a maximum multiplicity $h\ge1$ gives $P\le h^q$ and $I\le kh$.

There is also a finite certificate formulation. Provided every numeral instance has a proof, PA proves $\forall x\,A(x)$ if and only if a finite list of **actual** proof deformations has projected integer sets covering every natural number. For sufficiency, the cover is a true Presburger sentence (existential quantification over the auxiliary lengths followed by finite disjunction and universal quantification over $N$). PA proves true Presburger sentences, so apply (3). For necessity instantiate a proof of the universal closure by postulate 10 and modus ponens, using a fresh detached term $\bar 1$. All earlier run positions can stay fixed as the detached term becomes $\bar N$, and the final line varies accordingly. The projected set for this proof already contains every natural number. This is a certificate equivalence, without a stopping rule for negative instances.

## 5. What would still be needed

At the level of (2) the product estimate cannot be replaced by an absolute bound. For any integers $m_1,\ldots,m_s\ge2$ use $s$ paths from the anchor. The $j$th consists of $m_j$ steps each labeled $X_j$, and the endpoint is pinned from the anchor at $X_{j+1}$ for $j<s$, or at $N$ for $j=s$. The projected solutions are exactly the nonnegative multiples of $\prod_j m_j$. For the literal column-sum estimate the occurrences of $X_j$ for $j>1$ include their extra endpoint pins. With just one path the estimate is exact. These graphs illustrate the linear mechanism only. They are not a construction of arithmetic proofs or of a counterexample.

Even tautological formulas in Kleene's system can carry arbitrarily many active sites at fixed line count. Take an instance of 10 with a matrix consisting of arbitrarily many copies of $v=v$ joined by conjunction, and term $S0$. It can occur as an unused line, or as a premise of a detour deriving a previously proved sentence by propositional weakening and modus ponens. Thus simply bounding the cost of every proof by its line count fails. To finish the unrestricted positive argument it would suffice to control the two projection costs for **some** proofs on the hard residue classes. Another possibility is to leave the fixed binary skeletons and find a common definable interpretation across several unbounded proof patterns. Neither step follows from the line bound here.

[Check.py](Check.py) tests the integer projection mechanism on small incidence systems, including merge chains, arithmetic pins, unanchored components and a concrete deformation of a Kleene instantiation. It is a diagnostic for the linear argument, not a formal verification of PA proof theory. No priority claim is made.


## 6. A finite set of answer regions for simultaneous parameters

The same construction works with a fixed formula $A(x_1,\ldots,x_s)$ and several numeral inputs. There is now one $N_i$ per input, with $+N_i$ on its final pins. Assume fixed bounds $P(\pi)\le B$ and $C_A+I(\pi)\le H$. **Regardless of the number of proof lines or the sizes of intermediate formulas, only finitely many different sets of numeral tuples can occur as projections of the deformations above.** A finite list containing all possible sets is computable from $A,B,H$.

To prove this, first eliminate every $X_j$ with $m_j=1$. Its only occurrence is an edge equation $R_v-R_u=X_j$, so imposing nonnegativity converts that equation to $R_v\ge R_u$. All other free lengths $X_j$ number at most $\lfloor\log_2 B\rfloor$. Write each remaining run equality as two directed inequalities and include $R_v\ge0$ from the anchor. For fixed integers $N_i,X_j\ge0$ the remaining problem is a graph of lower bounds
$$
 R_v\ge R_u+w_{uv}(N_1,\ldots,N_s,X_1,\ldots).
$$
Its exact integer feasibility condition is that every simple directed cycle have nonpositive total weight. Necessity follows by summing. For sufficiency take the maximum weight of walks from the anchor to each vertex. Every vertex is reached, and deleting nonpositive cycles makes these maxima finite, attained on simple paths. The anchor gets value zero, and appending each edge proves its inequality. Recover the eliminated single-use variables by differences.

In the cycle tests the constants have absolute value at most $2H$. Each coefficient of an $X_j$ has absolute value at most $2B$, and each coefficient of $N_i$ is bounded by twice the number of free occurrences of $x_i$ in $A$. These bounds follow by summing the absolute column entries, allowing both orientations. Thus there are only finitely many possible inequalities in a fixed number of coordinates. Rename and pad the $X_j$ arbitrarily up to the bound. Enumerate all subsets of the resulting finite list of inequalities, conjoin nonnegativity and existentially project out the $X_j$. This gives the claimed computable family of Presburger regions. Deciding which of these regions are realized by proofs is a separate question.

For any Presburger set $D\subseteq\mathbb N^s$, if every tuple in $D$ admits a proof of its instance with those two bounds, PA proves
$$
 \forall x_1\cdots\forall x_s\,\big(D(x_1,\ldots,x_s)\to A(x_1,\ldots,x_s)\big).
$$
Indeed choose one actual proof per realized region from the assumed collection. Its projected set gives a PA implication by the several-variable version of (3). The finite union covers $D$, a true Presburger assertion in the original systems of length equations. This generalizes the finite certificate argument without a bound on logical skeletons. It still leaves open the case of unbounded active reuse in boundedly many lines.
