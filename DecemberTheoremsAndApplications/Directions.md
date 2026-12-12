# Universal membership on primitive central directions

The [three-subgroup reduction](Triple.md) can realize every computably enumerable subset of the positive integers **in one fixed group with the same three fixed subgroups**. Only a direction in a fixed central plane needs to change.

Let $W_e$ be a standard effective enumeration of the computably enumerable subsets of $\mathbb N$, including the empty set. There are three fixed abelian retracts $A,B,C$ of a fixed direct power of the discrete Heisenberg group, and two distinct central coordinate generators $z_1,z_2$, such that, for $g_e=z_1 z_2^e$ and all $e\ge0$,
$$
 \{n\in\mathbb Z:g_e^n\in ABC\}=\{0\}\cup\{1+j:j\in W_e\}.
$$
All the directions $g_e$ are primitive. Every integral point in the central plane belongs to the image of the product in every finite quotient, including points on no such direction. These assertions are unconditional.

## One universal plane

Consider the following computably enumerable relation on $\mathbb Z^2$.
$$
 R=\{(0,0)\}\cup\{(n,en):n\ge1,\ e\ge0,\ n-1\in W_e\}.
$$
The positive rays for distinct $e$ are disjoint. One can enumerate $R$ by running the enumerations in parallel. By [Diophantine representation](https://math.mit.edu/~poonen/slides/h10.pdf) this relation is given by a fixed equation $P(T,U,Z)=0$ with existential integer witnesses $Z$. Equivalently use the theorem on the two nonnegative inputs and enforce nonnegativity of both inputs and all natural witnesses by sums of four squares.

Use the equation of [the smooth family](RationalFibers.md) with this $P$, including the factors $2a-1$ and $3b-1$, and the same circuit construction, now setting $T=t$ and $U=u$ in the first two rows. It is soluble over the integers precisely on $R$ and has both polynomial sections over the entire plane. At $(0,0)$ find one integral solution by enumeration, which terminates by the definition of $R$. Translate by this solution so the constant terms disappear. The binomial presentation and the three homomorphisms in the linked reduction apply without changes. Instead of the old right side use $(t,u,0,\ldots,0)$ in the central block. This proves the assertion including all finite quotients. The origin is necessary because every subgroup product contains the identity.

## The complexity of testing a whole cyclic subgroup

To obtain a statement for whole cyclic subgroups replace $R$ by $R\cup(-R)$ at the beginning. Denote the resulting fixed triple product by $D$ and again use $g_e$ for the primitive directions in its central plane. Then
$$
 \langle g_e\rangle\cap D
 =\{1\}\cup\{g_e^{\pm(1+j)}:j\in W_e\}.
$$
In particular the following problems, with only the nonnegative integer $e$ as input, have exact arithmetical hierarchy classifications under computable many-one reductions.

| Question | Complexity |
|---|---|
| Is the entire cyclic subgroup contained in $D$? | $\Pi^0_2$-complete |
| Is its intersection with $D$ infinite? | $\Pi^0_2$-complete |
| Is its intersection with $D$ finite? | $\Sigma^0_2$-complete |
| Is the intersection cofinite in the cyclic subgroup? | $\Sigma^0_3$-complete |

Here are direct reductions, in the style of [Marks, §17.2](https://math.berkeley.edu/~marks/notes/computability_notes_v1.pdf#page=72). For containment and infinitude the upper bounds follow by asking, respectively, that each number be enumerated and that for every bound a larger number be enumerated. Finiteness is complementary. Cofiniteness adds a leading existential cutoff to the containment test.

For a decidable predicate $P$, turn $\forall x\,\exists y\,P(i,x,y)$ into an enumeration of all $n$ for which every $x\le n$ has a witness. This produces either the whole of $\mathbb N$ or a finite initial segment. The program index is computable from $i$, proving both lower bounds at level two and the complementary one.

For $\exists k\,\forall x\,\exists y\,P(i,k,x,y)$ use a marker for each $j\in\mathbb N$, introducing marker $j$ at stage $j$. At stage $s$ and for $k\le s$ compute the largest $l\le s$ such that all $x<l$ have witnesses $y\le s$ for that $k$. When this length increases for $k$, move all currently present markers with $j\ge k$. On a move enumerate the old position into the output set. Each new or moved marker takes the next unused natural number, in order. Use any fixed order within a stage. Every number is eventually assigned, since a new marker appears at each stage. The complement of the output consists precisely of the final positions of markers that eventually stop moving.

A successful $k$ has unbounded length and hence moves every marker with $j\ge k$ infinitely often. Only finitely many omissions remain. If no $k$ succeeds, each marker $j$ moves only finitely often since only $k\le j$ can affect it and each such length is bounded. Infinitely many omissions remain. This gives the last lower bound.

These classifications concern a product of subgroups as a set. Its intersections with cyclic groups need not be subgroups. The construction shows how much information is lost even if all finite quotients are available.
