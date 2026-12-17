## 6. Prescribing the initial orbit state

Let $H$ have finite index in a group $G$. Suppose $D=HDH$ and
$D\cap D^{-1}=\varnothing$. Write $d$ for the number of left cosets of $H$
in $D$. There is a word of length $2d$ over $D$ such that **no nonempty
consecutive product lies in $H$**. The sequence of partial products, including
the identity, therefore visits $2d+1$ distinct cosets. The initial coset may
be prescribed by left translating the entire sequence.

**Proof.** Put $xH\to yH$ when $x^{-1}y\in D$. Changing either representative
preserves the test by double invariance. Inverse disjointness excludes loops
and reverse arcs. The neighbors of $xH$ are exactly the $d$ cosets in $xD$.
Apply [Brukhman's directed path theorem](https://arxiv.org/abs/2612.09406v2)
to this finite graph, with the singleton path sufficient for $d=0$.
Left multiplication preserves the relation, so we may start at $H$.
Choose representatives $x_0=1,x_1,\ldots,x_{2d}$ of the path. The letters
$x_{i-1}^{-1}x_i$ telescope on every interval. Membership of an interval
product in $H$ would identify its two endpoint cosets. This proves the claim.

The factor two is sharp even for cyclic groups. In $\mathbb Z/(2d+1)$ take
the trivial subgroup and the residues $1,\ldots,d$. Any longer word repeats
a partial sum.

## 7. Exactly when symmetry permits a tournament

Let $G$ act transitively on a finite nonempty set $X$, and let $K$ be its
image in the permutation group. A $G$-invariant tournament exists on $X$
if and only if $|K|$ is odd. Whenever one exists, every such tournament admits
a Hamilton path from **each** specified point. If $|X|>1$, no
ordered Hamilton path can itself be fixed by the entire action.

**Proof.** An even-order $K$ contains a nonidentity involution, since otherwise
pairing each nonidentity element with its inverse would make $|K|$ odd.
The involution interchanges two distinct points, reversing their edge.
Conversely, if some element swaps two points then its order is even, which
is impossible in an odd-order group. The orbits of ordered distinct pairs
thus come in disjoint reversal pairs. Choosing one orbit from each pair
defines an invariant tournament. Transitivity makes the outdegree constant,
hence equal to $(|X|-1)/2$ by counting edges. The path theorem gives a
Hamilton path and transitivity moves its start as required. Finally an
invariant ordered path would have a fixed first vertex, impossible under
nontrivial transitivity.

This distinguishes the existence of an invariant comparison from the
selection of a representative respecting all symmetries. It asserts no
complexity separation for canonical forms.

## 8. Nearly spanning determinant paths for the special linear group

Let $q$ be an odd prime power. Choose a set $S$ containing exactly one
element of each pair $\{a,-a\}$ of nonzero field elements. Choose $T$
containing one element of each inverse pair in
$\mathbb F_q^\times\setminus\{1,-1\}$. From any prescribed nonzero vector
in $\mathbb F_q^2$, one can list $q^2-2$ distinct nonzero vectors so that
each consecutive pair $u,v$ satisfies

$$
\det(u,v)\in S \quad\text{or}\quad v=t u\text{ for some }t\in T.
$$

**Proof.** Direct arcs by the displayed rule. Reversal negates a nonzero
determinant or inverts the scalar, so the relation is oriented. At a fixed
$u\ne0$ each nonzero determinant value occurs $q$ times by linearity and
the one-dimensional kernel. Collinear choices are disjoint from those
fibers. Thus twice the outdegree is
$q(q-1)+(q-3)=q^2-3$. Brukhman's theorem supplies the required number of
vertices. The determinant-one group acts transitively, since every nonzero
vector extends to a basis of determinant one. Its action preserves both
tests, hence the initial vector is arbitrary.

The omitted antipodal edges are forced by symmetry. The central matrix $-I$
swaps their endpoints, so no invariant orientation can use them. The rule
above orients every other pair. This proves optimality of the invariant
outdegree, without claiming optimality of the path length.

## 9. Avoiding a nonnormal subgroup in the Heisenberg group

Over $\mathbb F_q$ for odd $q$, use triples $(x,y,z)$ with $x,y\in
\mathbb F_q^m$, $m\ge1$, and $z\in\mathbb F_q$. Multiply by the rule
$$
(x,y,z)(u,v,w)=(x+u,y+v,z+w+x\cdot v).
$$
Let $H=\{(x,0,0)\}$. Choose $A$ containing one of each pair of opposite
nonzero vectors, and $B$ containing one of each pair of opposite nonzero
scalars. There is a word of length $q^{m+1}-1$ in letters $(u,v,w)$ with
either $v\in A$ or $v=0$ and $w\in B$, such that on every nonempty
interval $I$ at least one of the two quantities
$$
\sum_{i\in I}v_i,\qquad
\sum_{i\in I}w_i+\sum_{i<j\text{ in }I}u_i\cdot v_j
$$
is nonzero. This length is maximal.

**Proof.** Right multiplication by $H$ changes only the first coordinate,
so left cosets are indexed by $(y,z)$. Left multiplication by $(x,0,0)$
also adds $x\cdot v$ to the last coordinate of a letter. For $v\ne0$ this
ranges over the entire field, showing both why $H$ is nonnormal and why
the first test ignores $w$. For $v=0$ it vanishes. The allowed set is
therefore double invariant. Inversion sends $(u,v,w)$ to
$(-u,-v,-w+u\cdot v)$, reversing the relevant sign in each case.
The allowed coset count is
$q(q^m-1)/2+(q-1)/2=(q^{m+1}-1)/2$.
Result 6 gives the word. Induction using the multiplication law gives
exactly the displayed coordinates for each interval. A longer word would
repeat one of the $q^{m+1}$ cosets among its partial products.

## 10. An undecidable path test on groups of order three or nine

There is a fixed finitely generated group of computable permutations for
which the following promise problem is c.e.-complete. The input gives
three words $s_0,s_1,s_2$ in its generators. The subgroup they generate
has order three or nine, and the set of their values is inverse-disjoint.
Does its right Cayley digraph contain a simple directed path of six arcs?
The presentation of the input matters. With an explicit multiplication
table the problem is finite search.

**Proof.** Use the classical undecidability and c.e.-completeness of the
diagonal halting set. On
$\mathbb Z\times\mathbb N\times\mathbb F_3^3$ with coordinates
$(n,t,x,y,z)$ take four permutations, leaving unmentioned coordinates fixed.

* $T$ adds one to $n$.
* $X$ adds one to $x$ if $n\ge0$ and machine $n$ on input $n$ halts within
  $t$ steps.
* $Y$ adds $x$ to $y$ if $n=0$.
* $C$ adds one to $z$.

Each operation and its inverse is computable by bounded simulation or
arithmetic. Compose from right to left. For machine index $e$, put
$U_e=T^{-e}XT^e$ and $F_e=U_e^{-1}Y^{-1}U_eY$.
On the slice $n=0$, applying the four operations in succession changes
$y$ by $x-(x+b)=-b$, where $b$ indicates halting by time $t$.
Elsewhere $F_e$ acts trivially. Thus $F_e$ is the identity for nonhalting
and has order three for halting. It commutes with $C$, and their cyclic
subgroups intersect trivially by the $z$ coordinate.

Output $C,CF_e,CF_e^2$. They generate $\langle C,F_e\rangle$ and all
increase $z$ by one, excluding inverses. In the nonhalting case there
are only three vertices. In the halting case the three distinct outgoing
choices give a six-arc path by Brukhman's theorem. Thus **path existence
is c.e.-complete**, and **path absence is co-c.e.-complete**.
For the upper bound translate any candidate path to the identity. There
are finitely many six-letter words to try. Inequality of two permutation
products has a finite witness, a point where they disagree. Dovetailing
those tests for all pairs of partial products and all candidate words
semidecides existence.

More generally, membership of $g$ in a finitely generated subgroup $H$
of a computable group is c.e. by enumeration of products in the generators
and their inverses. Replacing the bounded halting test in $X$ by bounded
search for such a witness at input index $n$ makes the same construction
a reduction from subgroup membership. This transfers the decision problem
to a fixed permutation group, with no assertion that the original group
contains these permutations.

