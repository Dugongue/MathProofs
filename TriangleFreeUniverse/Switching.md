# Recovering the matrix with five variable names

Write $`G,M,A,B,D_0`$ as in the [construction](Theorem.md). The graph does not name either side, any bit or any index. We recover the reflexive matrix as a quotient whose representatives are individual graph vertices.

We use the following convention throughout. An already defined relation on at most five arguments with a five-variable definition can be used as an atomic test within a five-variable formula. Expand the test by renaming its free slots to the required names, using the remaining names locally under quantifiers. In particular a variable needed outside a subformula may be rebound inside it when it is not a free argument of that subformula. Identified arguments can be handled by first reserving distinct names for the free arguments actually used. This observation concerns substitution of variables, without any built-in functions or counting.

## The two sides

Let $`P(u,v)`$ say that $`u,v`$ are distinct and have at least three distinct common neighbors. This uses five names. By the distance proof it means same side and different indices. Thus
```math
S(u,v)\quad\Longleftrightarrow\quad\exists w\ (P(u,w)\land P(w,v))
```
means same side. On one side, index equality means failure of $`P`$. The two vertices at each index are mates.

## Undoing the bit choices

For $`P(u,v)`$ consider the opposite indices at which $`u,v`$ have the same neighbor. This is a definable class of indices $`C(u,v)`$. On a representative $`z`$ of an opposite index the test is simply that the two adjacency bits to $`z`$ agree. It does not depend on the mate chosen for $`z`$.

If $`u,v`$ project to $`x,y`$, let $`\Delta_{xy}=N(x)\mathbin{\triangle}N(y)`$, where $`N(x)`$ is the support of row $`x`$ of $`M`$. Then $`C(u,v)`$ equals $`\Delta_{xy}`$ for different bits, and its complement for equal bits. We distinguish these possibilities by a first-order test.

**Claim.** The bits differ exactly when $`C(u,v)`$ is disjoint from some $`C(u',v')`$ arising from a different unordered pair of indices on the same side.

For the forward direction choose two new indices whose neighborhoods are disjoint from $`N(x)\cup N(y)`$. Such indices exist. In $`B^4`$ take a translating vector with four distinct nonzero coordinates, all chosen afresh so that after adding $`x`$ or $`y`$ its entries remain nonzero and pairwise different. One can choose each entry in turn avoiding finitely many values. No vector with four distinct nonzero entries is a sum of two allowed matrix steps. Two axial steps leave zeros, two diagonal steps agree in every coordinate and one of each agrees in at least three coordinates. Thus the new index has the desired disjointness. Repeat with another fresh choice and take different bits at the new indices.

For the reverse direction two complements always intersect, as one can avoid all four neighborhoods. For any different unordered index pair choose one of its indices outside $`\{x,y\}`$. By the four-line argument in the [construction](Theorem.md) that index has a neighbor belonging to none of the other at most three neighborhoods. This witnesses that the new symmetric difference meets the old complement. This proves the claim.

The test takes two more names for $`u',v'`$ and one for an opposite representative to test disjointness. All side and index comparisons are binary subformulas. Equal bits on the same side are now defined also at a repeated index, where equality of bits is just equality of vertices.

## Orienting a single column

For opposite vertices $`u,v`$, take the neighbors of $`v`$ on the side of $`u`$ whose bit equals the bit of $`u`$. Call this class $`H(u,v)`$. It has a fixed representative per participating index. Its index support is $`N(y)`$ for differing bits and the complement for equal bits, where $`y`$ is the index of $`v`$.

The former case holds exactly when some $`v'`$ on the side of $`v`$ at a different index satisfies
```math
H(u,v)\cap H(u,v')=\varnothing.
```
Indeed one can choose a disjoint neighborhood by the preceding fresh-coordinate argument and choose the appropriate bit. Two complements meet, and a different neighborhood always has a point outside the first neighborhood. This test uses only $`u,v,v'`$ and a test point, with the previously defined bit and side predicates.

We have recovered bit equality even across sides. For opposite representatives the matrix entry is one precisely when adjacency holds with differing bits or fails with equal bits. Denote the resulting opposite-side incidence by $`I`$.

## Identifying the same index across sides

Call two indices aligned when their difference belongs to one of the four coordinate directions or the entire diagonal direction, including zero. On the same side this is equivalent to having at least three distinct common opposite **indices** for $`I`$. This test uses five names, comparing the three witnesses by same-side index inequality.

To verify it, any four of the five directions are independent, in the sense that a sum of one vector in each of at most four distinct directions vanishes only when each is zero. If the diagonal occurs, inspect a coordinate missed by the other directions first. Thus a difference outside all the directions has at most one expression as the sum of two steps up to interchange, giving at most two common indices. For a coordinate difference there is a full line of common indices. For a diagonal difference $`(t,t,t,t)`$ write $`t=(S,F)`$ and $`U=S\cup\bigcup F`$. Then
```math
t=(U,F)+(U\setminus S,\varnothing).
```
Both summands are diagrams and remain so on adjoining the same new isolated label to each. Varying the label supplies arbitrarily many common indices.

For opposite representatives of $`x`$ and $`y`$, their indices agree precisely when **every** index on the side of $`x`$ incident by $`I`$ with $`y`$ is aligned with $`x`$. This holds at equality. If $`y`$ is unaligned, use $`y`$ itself on the side of $`x`$. If $`x\ne y`$ are aligned, move from $`y`$ by a nonzero coordinate step in a direction different from that of $`y+x`$. The resulting index is incident with $`y`$ and unaligned with $`x`$ by independence of three directions.

This finishes the full equivalence relation for index equality. The relation $`M`$ on arbitrary representatives can be tested by replacing one with an opposite representative of the same index and applying $`I`$. All tests use at most five variable names. Quantification over a single index takes one vertex variable, so any five-variable sentence in this interpreted matrix translates with the same bound.

## Consequence for symmetries

An automorphism acts on the index quotient by an automorphism of $`M`$, and on the two side classes and two bit classes by independent permutations. These three actions determine it, since every triple occurs once. Conversely all three choices act by graph automorphisms by the construction. In particular
```math
\operatorname{Aut}(G)\cong\operatorname{Aut}(M)\times C_2\times C_2.
```
The two involutions are the global bit flip and the side exchange. Neither a selected bit nor a selected side is used in any definition.
