# Finite attainment at four transmissions with arbitrary encoders

A receiver wants its own independent message and knows a specified subset of the other messages. There is one receiver per message. The encoder knows everything and sends a common broadcast. All maps may be arbitrary and decoding must be exact on every input.

**Theorem.** There is a computable family of directed single-unicast index instances with maximum acyclic induced subgraph size four. For messages of $t$ ternary symbols the minimum number of ternary broadcast symbols is always

$$
4t\quad\text{or}\quad 4t+1.
$$

It is undecidable whether the smaller number ever occurs. In a yes instance, at some common positive width the smaller number works by linear codes over **every finite field of odd characteristic**. In a no instance, for **every** finite alphabet of size $q>1$, even an arbitrary encoder with $q^4$ possible broadcasts fails for single letters. The asymptotic rate in both cases is four. No computable function of the number of receivers bounds the first successful ternary width on yes instances.

The proof uses the fourth coordinate to force an abelian group law inside a single fiber of an arbitrary optimal encoder. It gives an exact test at each alphabet size. The one-symbol slack comes from a cyclic permutation and an alternating sign matrix.

## 1. From a presentation to an instance

Start with finitely many group symbols including $1$ and $D$ and a list of product equations $hg=k$. Require $1$ to be the identity. Finite presentations with distinguished words have this format by introducing inverses and partial products.

**Claim.** A broadcast with $q^4$ values exists precisely when there is an abelian group of order $q$ with automorphisms satisfying the equations and with $D-I$ invertible. Moreover, over a field, an assignment of invertible $t$ by $t$ matrices with $D-I$ invertible and all product errors of rank at most $d$ gives a linear broadcast of length $4t+d$. The identity symbol must be exact.

Use four sites. There are four output messages $O_i$ and a set of input messages. Some inputs are edges and the rest are tests. Edges have two sites and parallel edges are allowed. An edge $i\to j$ with map $A$ contributes $x$ at $i$ and $-Ax$ at $j$. Its reverse thus has map $A^{-1}$ after changing its parameter.

* Put one main edge for each symbol on each of $12,23,13$, oriented in increasing order. Put one main identity edge on each of $14,24,34$.
* Specify triangles on $12,23,13$ with labels $(g,h,k)$ for each equation. Include $(1,1,1)$ and $(g,1,g),(1,g,g)$ for every symbol. A triangle specifies that going directly has the same map as going via the middle.
* For **each pair of main edges** meeting at one site with different other endpoints, close a triangle with a fresh auxiliary edge between those endpoints. Its map can always be chosen by composition. No further closure is needed.
* For every main or auxiliary edge add two parallel copies, intended to have its same map.

Here are all the side information rules. Inputs include the copies and the fresh test messages described below. Each test is a separate input, with no site incidence as an edge.

1. Output receiver $i$ knows all tests and the incident edge messages, including copies. It knows no other outputs.
2. A main or auxiliary edge receiver knows all other inputs and both endpoint outputs. The only exception is the main $D$ on $13$, which knows the three outputs at $1,2,3$ and all other inputs except the main identity edges on $12,23$. Use distinct symbols even when relations imply equality. Each copy receiver knows every other input and just one endpoint output, a different endpoint for each copy.
3. For each edge with its two copies, make a test that observes the two endpoint outputs and every input except its own message and this triple. For each specified or closing triangle make a test that observes the three site outputs and every input except its own message and the three edges under test. No test knows any other outputs.

## 2. What an arbitrary encoder forces

Fix one broadcast value in an optimal code. At fixed inputs, the four outputs must give $q^4$ distinct broadcasts, by their receiver rules. Hence in this fiber every input tuple occurs exactly once, and each output is a function $f_i$ of its incident edges and the tests. Every receiver's demand must be determined by its side information within this fiber.

Fix all inputs except an edge triple with its copies and the corresponding test. For distinct values of the test the sets of possible endpoint output pairs are disjoint. Each contains at least $q$ pairs by either copy receiver. Consequently each contains exactly $q$, and both coordinate projections are bijections by the two copy receivers. With the test fixed, varying the original edge alone gives $q$ distinct pairs by its receiver. Even for the exceptional receiver the extra output at site two is unchanged. Thus every edge is Latin at both endpoints, meaning that varying it alone permutes each endpoint alphabet in every context.

For a triangle, apply the same argument to its test and the three site outputs. Every pair of outputs takes all $q^2$ values by fixing the edge joining those two sites and varying the other two. The output triples therefore number exactly $q^2$ for each fixed test value. Any two determine the third. This holds with arbitrary fixed values for all other inputs.

Fix base values for all inputs. At each site mark the base output as zero. Identify an incident edge alphabet with the site alphabet by varying that edge alone from the base. These identifications are site specific.

**Transport of equalities.** Suppose two main edges $x,y$ at site $i$ go to different neighbors $j,k$. Changing a third edge $z$ from $i$ to the remaining neighbor preserves all equalities between values of $f_i(x,y)$ with other variables fixed. Indeed use the closing triangle for $x,y$. At fixed $x,y$ vary its closing edge. The output at $i$ stays fixed. The $q$ pairs of outputs at $j,k$ exhaust the class giving that output at $i$, since any two triangle outputs determine the third and all pairs occur. Thus two choices of $x,y$ give equal site outputs exactly when their sets of pairs coincide. These sets are independent of $z$.

### The three directions at a site

Take one main edge to each neighbor. In the normalized coordinates the resulting ternary function $f$ satisfies $f(x,0,0)=x$ and the two analogous identities. Equal outputs with one slot zero stay equal when the same arbitrary value is placed there. Moving a single nonzero input between two slots while keeping the third fixed therefore gives

$$
 f(x,y,0)=f(x,0,y)=f(0,x,y)=f(y,x,0).
$$

Writing $x+y=f(x,y,0)$, collapsing a pair into one slot gives $f(x,y,z)=(x+y)+z=x+(y+z)$. Latinness gives inverses. This is an abelian group. Changing any one edge to another with the same endpoints retains the operation on the unchanged two slots. All such choices are connected by single changes, so one group works at the site for every main pair with different neighbors. We need this conclusion only with all remaining inputs at base.

### Extraction of the equations

An oriented main edge now has a zero-preserving bijection $A$ from its first group to its second. Namely take the negative of its second unary value as a function of its first. In any specified triangle let the three bijections be $A,B,C$. Vary only those three messages. The outputs are

$$
 x+z,\qquad -A(x)+y,\qquad -B(y)-C(z).
$$

Put $y=A(x)$ and compare with $(0,0,x+z)$. The first two outputs agree. The third must agree too, giving

$$
 C(x+z)=B(A(x))+C(z).
$$

Thus $C=BA$ and $C$ is additive. The triangle of identities gives an additive direct edge, but its two factors still need justification. To ensure the same argument in **all orientations**, note that on reversing an edge the new bijection is $u\mapsto -A^{-1}(-u)$, whether or not $A$ is additive. Reorder the three sites to make each chosen edge direct in turn. All three bijections are therefore group isomorphisms.

Use the identity edges to identify the three groups. The two consistency triangles for each symbol then give a single automorphism for that symbol, satisfying all the product equations. Finally vary just the two main identity edges on $12,23$ and the main $D$ on $13$. Parameters $(-z,-z,z)$ give outputs $(0,0,z-Dz)$. The exceptional receiver must recover $z$, so $I-D$ is injective and hence invertible.

## 3. Construction of broadcasts

For the converse send the four output messages plus the respective sums of edge contributions and test contributions. In a vector code append $d$ extra coordinates, initially zero. Each test contributes only at its observed sites and possibly in the extra coordinates. All other receivers know its value.

For a copy test the three unknown edges together span the graph of $-A$, with a complementary copy of the group on the second site. Put the test there. For a triangle test the displayed triple of contributions has third coordinate determined by the first two when $C=BA$. More explicitly, writing the first two coordinates as $u,v$, the third is

$$
 -Bv-Cu+(C-BA)x .
$$

Thus in the exact case an arbitrary test value on the third site is recoverable after subtracting the known inputs and outputs. In the vector case the unwanted space in the three observed blocks and extra coordinates has dimension at most $2t+d$. Choose a disjoint $t$-space for that test and map its message isomorphically onto it. These choices are independent since a test knows every other test. Use the same edge maps on copies and choose closing edges exactly. Ordinary edge receivers can invert their known endpoint coefficient. For the exceptional receiver summing its three residuals gives $(I-D)z$. Output receivers simply subtract all contributions at their own site. This proves the claim.

## 4. A finite quotient and one spare symbol

We use [Slofstra, *The set of quantum correlations is not closed*](https://arxiv.org/abs/1703.08618), Corollary 1.4 and Theorem 3.2 in the preprint. For the solution group $\Gamma$ of a binary linear system game it is undecidable whether its distinguished central involution $J$ survives in a finite-dimensional unitary representation. Equivalently it is undecidable whether $J$ survives in a finite quotient. In one direction apply the regular representation. In the other apply residual finiteness of finitely generated linear groups (Malcev's theorem) to the image, separating the image of $J$ from the identity.

Adjoin independent generators $S,X,A,K$ and impose

$$
 SXS^{-1}=X^2,\qquad AX=KXA,\qquad K^2=1,\qquad KX=XK,\qquad D=JK.
$$

In every finite group $X$ has odd order $m$, since its square is conjugate to it. Since $K$ commutes with $X$, $AX^m=K^mX^mA$ forces $K=1$. Consequently existence of a code at equality over any alphabet of size greater than one produces a finite quotient of $\Gamma$ with $J$ nontrivial, by the claim applied to the finite automorphism group.

Conversely suppose $J$ survives in a finite quotient $H$. Over every odd-characteristic field take the subspace of the regular representation spanned by $e_h-e_{Jh}$. It is invariant by centrality, has dimension $|H|/2$, and $J$ acts as $-I$. Set all four new generators to the identity. The claim gives equality at this common width.

For a near solution at **every** width $t\ge1$ over any field of odd characteristic, take the trivial representation of $\Gamma$, set $K=D=-I$, let $X$ cyclically permute the basis starting at index zero, and put $Ae_i=(-1)^i e_i$. The equation $AX=KXA$ fails by rank at most one, only at the wrap when $t$ is odd. If $t$ is odd then $X^2$ is a single cycle. If $t$ is even then $X^2$ has two cycles. Swap the successors of one element of each to join them into a single cycle. This changes the matrix by rank one since the two changed columns are opposite differences. Choose $S$ to conjugate $X$ to the single cycle. All remaining equations hold exactly. When introducing partial products, evaluate each side exactly and compare only at the last equation, using a product with identity to test equality. This keeps every product error of rank at most one. The claim now gives the upper bound.

Four output messages force four transmissions. Any acyclic induced set can be decoded given all outside messages by successively decoding sinks in the side-information digraph. The upper bound at arbitrarily large widths thus rules out an acyclic set of size five. The same bounds give the asserted limiting rate. A computable bound on a first success would decide the finite quotient question by finite search through ternary codes. This finishes the proof.

### Exact spectra and scope

For a fixed instance from the construction, equality over an alphabet of size $q$ is equivalent to $q$ being odd and, for every prime power $p^a$ exactly dividing $q$, existence of an $a$-dimensional representation of $\Gamma$ over the prime field with $J=-I$. Indeed in the extracted action $K=1$ and $(J-I)(J+I)=0$ forces $J=-I$. Doubling is invertible, so the group has odd order. Take the direct sum of the successive quotients by multiplication by $p$ in each primary component. Conversely use the product of the resulting vector groups and set the auxiliary generators to the identity. Thus even at each fixed ternary width unrestricted attainment agrees with linear attainment on these instances.

The result concerns finite zero-error attainment. It does not decide whether an analogous unrestricted theorem holds at three transmissions or provide an asymptotic separation. The proof above is a written argument. [The Lean lemma](Star.lean) checks the normalized three-slot identities only.
