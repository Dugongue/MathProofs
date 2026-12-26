# Prescribing many-one degrees of norm equations and smooth surfaces in one field

Informal proof. This construction uses a different field from the [parameter threshold theorem](../ConicParameterThreshold/README.md). It isolates arbitrarily many prescribed decision problems in different coefficients of the same equation.

For a set $A$ of natural numbers let $C(A)$ be the problem of deciding whether **all** entries in a given finite list belong to $A$. Allow a permanent false symbol and the empty true list. Let $D_h(A)$ be the disjunction of at most $h$ such tests and $D(A)$ the version with no fixed bound. These definitions refer to actual languages with effective finite encodings. No claim of strictness between their degrees is needed.

## Theorem

Given any uniformly computably enumerable sequence $(A_k)$, write $A$ for its indexed disjoint union. There is one infinite totally real multiquadratic field $L$ with decidable membership and effective Northcott property in every finite extension, with the following **many-one equivalences**.

* Over each finite extension $M/L$, solubility of one arbitrary affine quadratic equation with coefficients in $M$ is equivalent to $C(A)$.
* Given a number field $E$ with $M=EL$ and an index $k$, one can choose a prime $a$ such that representation of positive integers by $U^2-aV^2$ over $M$ is equivalent to $C(A_k)$. The same coefficient works for every intermediate field between $L$ and $M$.
* For each such coefficient over $L$, put $B=Y^2+XY+(1-a)X^2/4$. With either $H=B-t$ or $H=B+at(t-1)W^2-t$, solubility of $H(H+1)=Z^3$ on $t>1$, $t\equiv2\bmod a$, is equivalent to $D_2(A_k)$. These are smooth geometrically integral quartics with smooth integral points locally at every prime and real points.
* For each $m\ge1$ one smooth geometrically integral surface family in three variables of degree $\max(4,3m)$ realizes $D_{2m}(A_k)$ over $L$, under the same local conditions. Allowing $m$ to vary realizes $D(A_k)$.

In particular the truth-table degrees of the fixed norm and quartic tests in a row are exactly that of $A_k$, since the finite Boolean tests are nonadaptive and singletons recover membership. The construction allows computable rows alongside undecidable rows in one field.

We use the norm coding of [T. Zhu, 2612.08156, Theorems 2.6–2.7](https://hexagonmath.org/abs/2612.08156v1) and the elliptic restriction and quartic idea of [T. Zhu, 2612.08158, Lemma 3.2 and Sections 3–4](https://hexagonmath.org/abs/2612.08158v1). Precisely, for $P$ the primes $1\bmod24$ at which $2$ is a noncube, the affine points of $y(y+1)=x^3$ over the compositum of their square root fields are $(0,0),(0,-1)$. This last input is needed only for the surface families. The prime prescription, inertia estimate and local quadratic criterion are detailed in the linked parameter threshold proof.

## Simultaneous construction

Enumerate rows $(K,k)$ for all finite Galois number fields $K$ and indices $k$. Include an additional row for each $K$ carrying the entire set $A$. Write $S$ for a row's assigned set. Initialize rows successively, choosing a fresh prime $a\equiv17\bmod24$ unramified in $K$ and congruent to one modulo every existing label. Dirichlet's theorem applies. All fresh primes exceed every earlier selected prime, the current stage $s$, $2^s$ and any cutoffs specified below.

A label in this row is a fresh prime $\ell$ split completely in the compositum of $K$, the current multiquadratic layer, $\mathbb Q(\zeta_{24})$ and the square roots of every other initialized row coefficient, but inert in $\mathbb Q(\sqrt a)$. Chebotarev applies since this compositum is unramified at $a$ and the tower uses only primes in $P$. Thus $a$ is nonsquare at all its own labels and square at every foreign label, including those assigned before initialization. All labels are $1\bmod24$. Give each label a mark, either a candidate member of $S$ or the false symbol.

Dovetail the following finite tasks for all initialized rows, completing each task in a single stage.

1. For a list, allocate one distinct label per entry marked by that entry. Return their product, with empty product one.
2. For $2m$ lists in pairs, allocate a distinct label per occurrence and return integers $t_1,\ldots,t_m$ as specified below. Increase the cutoff for all subsequent fresh primes past every $t_r+1$.

At the end of each stage adjoin $\sqrt q$ for one fresh $q\in P$ which is a nonsquare modulo each label whose mark has appeared in its row's enumeration so far, square at every other label and nonsquare at every nonlabel prime $3<p\le s$. These prescriptions are possible by the Chebotarev argument for $P$. The assignments and outputs require no decision oracle. One may run the enumeration up to the scheduled task to recover its output.

The private prime argument of the parameter threshold proof applies with radicands $q$ alone, proving the field assertions. At a label the tower was split on assignment and eventually has the unramified quadratic local extension exactly when the mark belongs to $S$. Otherwise it remains split. At 2 and 3 it splits. Elsewhere the unramified quadratic extension is present, together with $\sqrt p$ if $p$ was a generator prime. The latter status and label status are decidable by stage $p$.


## Quadratic classification

For a quadratic input over $M$ use a finite layer containing $E$ and all coefficients. Completing squares disposes of linear and constant cases, zero translated target and rank one by elementary tests and decidable square roots. In the other cases homogenize and apply the local criterion from the parameter threshold proof. Only finitely many rational primes require tests. At a label compute the answer both without and with the unramified quadratic extension, combining all places above that prime. Solubility persists under extension, so this test is constant or precisely the mark bit. The total answer is a conjunction of bits and constants giving a many-one reduction to $C(A)$. For the norm in a given row every foreign label is automatic by splitting of $a$, giving $C(S)$ as upper bound.

For the converse take $K$ containing the normal closure of $E$, and the product from task 1. A failed mark leaves its prime split in $KL$, where the corresponding local norm requires even valuation, while the product has valuation one. If all marks succeed, each chosen label acquires the unramified quadratic extension, making $a$ square there. At 2 the coefficient is square, at 3 the target is a unit, and at $a$ the target is a unit which becomes square over the unramified quadratic extension. This extension is present since $a$ is a nonlabel. Every other odd prime has a unit target and a split or unramified norm. The real norm splits. The local criterion gives representation already over $L$. This proves both lower bounds by choosing the appropriate row, including the row carrying $A$.

## Paired clauses

For task 2 let $z_r=2r$ for $1\le r\le m$, and set $g(Z)=\prod_r(Z-z_r)$. Before allocating labels choose a positive integer $d$ divisible by 24 and by all $|g'(z_r)|$. Take new labels greater than $d$. Prescribe each $t_r>1$ as follows.

* Require $t_r\equiv4\bmod 8$, $t_r\equiv2\bmod3$, $t_r\equiv2\bmod a$. Require a common residue modulo $d$ extending the compatible parts of these prescriptions, for example 4 at the 2-primary part and 2 at all odd primary parts.
* At a new label $\ell$ belonging to the first list of pair $r$ require $t_r\equiv\ell\bmod\ell^2$. For its second list require $t_r\equiv1+\ell\bmod\ell^2$.
* At all other currently assigned labels require $t_r\equiv2\bmod\ell$.

These conditions are compatible by the Chinese remainder theorem. Future labels are too large to divide $t_r(t_r-1)$. Thus for $u=t_r$ or $t_r-1$ precisely the labels of the corresponding list divide $u$, each once.

If that list succeeds then $u$ is represented by the norm over $L$. The local argument for task 1 still applies. At any additional odd nonlabel divisor above 3 the unramified quadratic extension makes the unit $a$ square, and $a$ itself divides neither target. At 3 both targets are units. A failed list excludes the norm by odd valuation at its failed label. It also excludes $B+at_r(t_r-1)W^2=u$ since the target divided by the coefficient of $W^2$ has nonsquare residue $-1/a$ or $1/a$ there. This is the same valuation argument as in the parameter threshold proof.

For $m=1$ elliptic rigidity forces the two branches, proving the lower bound for both quartics. Conversely each branch is a quadratic test with automatic solubility at foreign labels, so two conjunctions suffice. Smoothness and geometric integrality follow by the split-coordinate argument in the linked proof. At $a$ take the target $t-1\equiv1\bmod a$. At other odd primes a unit target has a smooth representation, and at 2 the odd target lifts using the $X$ derivative at $(0,1)$ modulo 2. Real solubility follows by splitting.

## A single surface for any number of pairs

Use integer polynomials $S_0$ of degree at most $m$, with $S_0(z_r)>1$ congruent to 2 modulo $a$, and with $S_0(S_0-1)-g^3$ squarefree. These are decidable input restrictions. Take the surface
$$
(B-S_0(Z))(B-S_0(Z)+1)=g(Z)^3.
$$
Elliptic rigidity with $x=g(Z)$ forces $Z=z_r$ and one of the two norm tests there. This proves the upper bound including when $m$ varies.

For the reverse reduction interpolate $T(z_r)=t_r$ in degree less than $m$. Subtracting $t_1$ before Lagrange interpolation shows integrality since $g'(z_r)$ divides $d$. Take $S_0=T+\lambda g$ for an integer $\lambda$. We verify that all but finitely many choices work.

The curve $y(y+1)=g(Z)^3$ is smooth and geometrically integral. Indeed $1+4g^3$ is squarefree. For $m>1$ each critical point of $g$ lies between successive roots, one per interval by Rolle's theorem and degree. There $|g|$ at its extremum is at least its value in absolute value at the odd integer midpoint, hence at least one. For $m=1$ there are no critical points. Thus the discriminant has simple roots and cannot be a rational function square.

On this curve $-(y+T)/g$ is nonconstant since $y$ is not rational in $Z$. Outside the nodes $g=0$, its fibres have simple points except over finitely many critical values in characteristic zero. At nodes $y+T$ never vanishes. Consequently $y+S_0$ has only simple zeros for generic $\lambda$. Eliminating $y$ from its zero scheme gives exactly $S_0(S_0-1)-g^3=0$, proving squarefreeness and termination of a search for $\lambda$.

After splitting $B=uv$ the surface becomes $uv=y+S_0$ over the smooth curve. It is geometrically integral by embedding its coordinate ring into the Laurent polynomial ring in $u$ over the curve ring (reduce mixed monomials using the relation). At $u=v=0$ smoothness follows from the simple zeros, and elsewhere from a fibre derivative. At any node the previous local representations give smooth integral points by the binary derivatives, and real points likewise. The degree is $\max(4,3m)$ since $3m>2m$ and the binary quartic part survives. This completes the reductions. All degree classifications here concern field points.
