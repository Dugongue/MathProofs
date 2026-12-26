# Every additive submonoid occurs as the ranks of quantum four-colourings

## 1. Statement

In a quantum four-colouring, each vertex carries a partition of the identity into four orthogonal projections on the same finite-dimensional complex Hilbert space. Projections of a common colour at adjacent vertices have zero product. Zero projections are allowed. Let $D_4(G)$ be the set of possible dimensions and $R_4(G)$ the set of possible uniform ranks, meaning that all projections have that rank. Adjoin zero to both sets.

**Theorem.** For every additive submonoid $M$ of $\mathbb N_0$ there is a finite graph $G$ containing a four-clique with
$$
R_4(G)=M,\qquad D_4(G)=4M.
$$
There are absolute bounds on maximum degree and pathwidth. Given positive generators $d_1,\ldots,d_\ell$ the number of vertices needed is $O(1+\sum_i\log(1+d_i))$. Thus the uniform rank sets at four colours are exactly the additive submonoids.

Indeed direct sums give the necessity. The least positive element, if any, and the least representative of each other occurring residue class modulo it generate $M$. The empty generating set is handled by $K_5$. If one is a generator, use just the reference square graph in Sections 2 and 3. Its normal form forces dimension divisible by four, and Section 5 gives every uniform rank.

The issue with a generator two is that ordinary partition and orthogonality constraints in dimension two always descend to dimension one, by marking one line from each complementary pair. We will realize the rank arithmetic inside a multiplicity space of two Pauli pairs. A conditional change of the Pauli axes imposes evenness on only the desired summand. The game-to-graph transfer here uses relative changes in answers, with no prescribed colours or external rank conditions. For background on transfers between games and graph colouring see Harris [1].

## 2. Graph rules

Use signs, represented by self-adjoint involutions. A context consists of three distinct variables required to commute with product a specified sign. Each variable has one of the three nonzero labels $a,b,c=a+b$ in $\mathbb F_2^2$, with all three present in each context. The vertices for a context form a four-clique, indexed by the four sign assignments of the specified product. Join vertices in different contexts if they disagree on a shared variable. We will also forbid particular pairs of assignments in different contexts by adding edges. Every such extra prohibition is invariant under the four simultaneous shifts
$$
\sigma(u)\longmapsto (-1)^{t\cdot u}\sigma(u),\qquad t\in\mathbb F_2^2,
$$
where $u$ is the label.

Fix one colour in a four-colouring. Its four projections on a context sum to $I$, because the sums for the four colours are each at most $I$ and add to $4I$. For each variable the sum over assignments giving it sign $+1$ is independent of the chosen context, by orthogonality to the opposite signs in either direction. Twice this sum minus $I$ represents the variable. The context equations follow and its four projections are the joint sign projections. Extra prohibitions give zero products between the indicated joint projections.

Conversely, suppose we have such variables and all extra zero products, with each joint assignment projection of rank $r$ in dimension $4r$. At a vertex use as its colour-$t$ projection that of its shifted assignment. Shifts act regularly on the four assignments, since the labels sum to zero and span the plane. Conflicts and all prohibitions persist under the same shift, giving a uniform rank-$r$ colouring.

For two commuting variables of distinct labels, the instruction to impose commutation means adding a positive context with their product as fresh third variable, labelled by the sum. All auxiliary symbols are fresh unless explicitly reused.

## 3. Recovering a multiplicity space

Use the Peres–Mermin square $S(A,B,C,D)$ consisting of the row and column contexts in the following arrays of variables and labels.
$$
\begin{pmatrix}
A&B&E\\
C&D&F\\
H&J&T
\end{pmatrix},
\qquad
\begin{pmatrix}
a&b&c\\
c&a&b\\
b&c&a
\end{pmatrix}.
$$
All products are positive except that of the last column. We get
$$
E=AB,\quad F=CD,\quad H=AC,\quad J=BD,
\qquad ACBD=BDAC=T=-ABCD .
$$
The pair $A,D$ commutes across to $B,C$. Cancellation gives $CB=-BC$ and $DA=-AD$. Conversely these relations suffice, by the same products. From now on $E$ refers to the reference square's $AB$.

Represent the first and second anticommuting pairs on separate two-dimensional factors as $(X,Z)$, where
$$
X=\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad Z=\operatorname{diag}(1,-1).
$$
This is always possible. The joint eigenspaces of $D,C$ are identified by $A,B$ flipping their respective signs and commuting. Transport a basis from the $+,+$ space $K$ to the other three spaces this way. The full space is $\mathbb C^2\otimes\mathbb C^2\otimes K$, and operators commuting with all four act just on $K$ by the same eigenspace argument. We write products without identity tensor factors.

For any projection symbol $P$ to be encoded on $K$ introduce $A_P,B_P$ of labels $a,b$. Use
$$
S(A_P,B,C,D),\qquad S(A,B_P,C,D)
$$
and impose commutation of each new variable with $E$. Thus $A_P$ commutes with $B,C$ and with $A=EB$, and anticommutes with $D$. Similarly $B_P$ commutes with $A,D,B$ and anticommutes with $C$. It follows that $A_P=A h$, $B_P=B k$ for involutions $h,k$ acting just on $K$.

Add a context for $(A_P,B_P)$ imposing commutation. Against the reference context $(A,B,E)$ forbid assignments in which **exactly one** of the first two signs changes. Indeed the two pairs commute across and $h,k$ commute. On a reference sector with signs $\alpha,\beta$, the new signs are $\alpha h,\beta k$. This forces $h=k$ on $K$. We write $h_P=I-2P$ for the common involution. The symbol $A_P B$ already appears as a third variable of the first new square.

We can impose the following constraints.

* For $P=I$, forbid assignments of the $(A_P,B)$ row and the reference row in which the first signs agree.
* For $R=P+Q$ as an orthogonal sum, use a positive context
$$
(A_P,B_Q,A_R B)
$$
and forbid both first and second signs changing together against the reference row. The context gives $[h_P,h_Q]=0$ and $h_P h_Q=h_R$. The double change is the joint $(-1,-1)$ sector of $h_P,h_Q$, so $PQ=0$. Now the product identity says exactly $P+Q=R$.

All comparisons are invariant under simultaneous shifts since corresponding labels match. Conversely any projections obeying these constraints give the indicated variables, contexts and zero products. Partition lists can therefore be imposed by successive orthogonal sums ending in the identity, since every partial summand is below its sum.

## 4. A projection of even rank

Let $P$ be a distinguished encoded projection, with $h_P$ as above. We add instructions extendible exactly when $P$ has even rank.

First construct two label-$a$ variables
$$
U=A(I-P)+DP,\qquad V=D(I-P)+AP.
$$
To force $U$, impose commutation with $B$ and compare the resulting $(U,B)$ context to the contexts $(A,B_P)$ and $(D,B_P)$ from the second square for $P$, ordering their signs as indicated. Against $(A,B_P)$ forbid unequal first signs and equal second signs. Against $(D,B_P)$ forbid unequal first signs and unequal second signs. Within a fixed $B$ sector the first rule makes $U=A$ on $I-P$ and the second makes $U=D$ on $P$. More explicitly, each simultaneous eigenspace of $B,A$ on $I-P$ is contained in the matching eigenspace of $U$, by orthogonality to the other sign. The same holds with $D$ on $P$. These spaces span, so the formula holds without assuming beforehand that $U$ commutes with $P$. Interchange $A,D$ in the rules for $V$. Again each comparison uses matching labels.

Introduce label-$a$ variables $L,N$. Use
$$
S(L,B,C,D),\qquad S(N,B,C,V).
$$
Impose commutation for the following pairs, using $UB$ from the construction of $U$ and $NB$ from the new square.
$$
(L,E),\quad (L,B_P),\quad (N,B_P),\quad (N,UB),\quad (L,NB).
$$
By Section 3, $L=A l$ with $l$ an involution on $K$. Both $L,N$ commute with $B$ and $B_P$ and hence with $P$. Also $N$ commutes with $U$ and anticommutes with $V$. Thus
$$
N=A n_0\text{ on }I-P,\qquad N=D n_1\text{ on }P,
$$
where $n_0,n_1$ act on the corresponding subspaces of $K$. This follows as before by multiplying by the indicated Pauli variable to commute with the whole reference square on that summand. Finally $L$ commutes with $N$ by the last pair. On $PK$ we obtain $l n_1=-n_1 l$, forcing even dimension since $n_1$ exchanges the sign spaces of $l$ there.

Conversely, use $l=n_0=I$ on $(I-P)K$ and any anticommuting pair $l,n_1$ on $PK$, obtained by copies of $X,Z$. All equations and comparisons hold, including commutation of $L,N$ by cancellation of two minus signs on the second summand. Zero summands cause no difficulty.

## 5. Checking all ranks

For the constructions in Sections 3 and 4, let $r=\dim K$. Each variable in every context has trace zero in the constructed model. For any square this follows from the two-pair normal form, since each entry is a signed Pauli product with a nonidentity factor. The variables $U,V$ have trace zero separately on the two summands. Products in the comparison and commutation contexts outside the squares have zero trace as well, as follows.

* $A_P E$ has the bare second factor $X$, while $B_P E$ has the bare first factor $X$. The products $A_P B_Q$ have both, including the case $P=Q$.
* $UB$ and $LE$ have second factor $X$. In each of $LB_P,NB_P,NUB,LNB$ the same second factor occurs on both summands, since $L,N,U$ act trivially on that factor.

This exhausts the extra contexts. For two entries $Y,Z$ of any context, the third is $\pm YZ$. Hence the projection
$$
\tfrac14(I+\alpha Y)(I+\beta Z)
$$
has trace $r$ for each choice of signs $\alpha,\beta$. Section 2 now converts every solution on $K$ into a uniform rank-$r$ four-colouring. Conversely, in **any** colouring the single-colour argument and reference square give a solution on $K$ of dimension one quarter of the whole. No uniformity is used for this direction.

## 6. Multiplication by an arbitrary generator

We give the remaining rank arithmetic to specify the size bound. We first need a constant-size list test for three projections to be mutually orthogonal of equal rank, with no restriction on the complement.

Use real lines in three-space. Take the coordinate basis and compare each of $e_2,e_3$ to $e_1$ through the intermediate line $e_1+e_i$, thus using only pairs of distinct nonorthogonal rays. For each such pair insert the finite set of Hrushovski and Pitowsky [2, Theorem 2], where a scalar state cannot have values one and zero on that pair. Use every orthonormal basis in each set as a partition list, completing each orthogonal pair to a basis as well. Consequently nonnegative weights summing to one on these lists restrict to states on the chosen sets. Append one common complement symbol to all lists. On the orthogonal complement of its projection, vector states of a projection realization give the scalar weights. A rank difference would supply a unit vector in the larger range perpendicular to the smaller, contrary to the comparison. Hence the axes have equal ranks. Conversely the real ray projections tensored with an identity give any common rank and may be unitarily transported to the prescribed axes, using the common complement for the remaining space. Denote this fixed test by $J(A',B',C')$ for its three axis symbols. If desired the finite lists can also be located by enumerating finite basis systems with this comparison property, testing the scalar exclusions by linear programming and the real ray realizations by real quantifier elimination.

To constrain $Q$ to rank a multiple of $d\ge3$, use a symbol $S$ for a rank unit and start at $(d,Q)$. All sums below are orthogonal. Use a common complement to impose equality.

* At $(1,Y)$ require $Y=S$.
* At $(2,Y)$ require $Y=S+Z$ and $J(S,Z,H)$ with fresh $H$.
* At $(n,Y)$ with $n=3q+b\ge3$, $0\le b<3$, require
$$
Y=Y_1+Y_2+Y_3+\sum_{i=1}^b F_i,\qquad
J(Y_1,Y_2,Y_3),\qquad J(S,F_i,H_i)\quad(1\le i\le b)
$$
using fresh symbols. Recurse on $(q,Y_1)$ alone, retaining $S$.

Induction gives $S\le Y$ and $\operatorname{rank}Y=n\operatorname{rank}S$. Conversely, if $Q$ has rank $dk$, choose $S\le Q$ of rank $k$. At each division take children of rank $qk$ with the first containing $S$, and extras of rank $k$. The auxiliary third projections for equal-rank pairs exist even at a final two, since the full space $K$ has dimension at least $3k$. These auxiliary projections need no mutual constraints. This proves the exact test with $O(1+\log d)$ operations.

## 7. Assembly and sparsity

Remove repeated generators. Partition $I_K$ into one projection for each generator, using the test in Section 6 for generators at least three and Section 4 for a generator two. This system has precisely the possible dimensions $r\in M$, allowing zero multiplicities. Sections 2–5 give the two asserted equalities, since a uniform rank-$r$ four-colouring has dimension $4r$.

Here are details of the width and degree bounds. Perform the partition by splitting off one summand from the residual projection at a time, starting with the identity and ending at the last summand. Process each summand immediately. Per recursion level there are boundedly many symbols and constraints. Across a cut between levels only the residual, the rank unit and the next child are needed. The selector for two costs a constant number of instructions. Thus the symbols active between first and last occurrence at any step are bounded in number. Auxiliary sums for a list can all be local to that list.

Introduce each projection's fixed collection of contexts when first needed. Each operation adds only boundedly many more. To avoid unnecessary long-range edges in Section 2, for each sign variable impose disagreement edges only between consecutive occurrences in context order. Equality of the sign marginals propagates, so all deductions and constructions still hold. Retain the most recent context of each still needed variable and the reference contexts throughout their use. Also retain each projection's defining contexts during its lifetime for any extra comparisons. Taking these vertices together with the current operation as bags covers all edges with bounded bag size and a linear number of bags in the operation count. Contexts needed for several purposes stay continuously from introduction to their last such use. This is a path decomposition.

Finally replace each vertex by one copy in each of its bags, placing each edge in a witnessing bag. Join successive copies to all three members of a fresh triangle. In each colour the sum rule on both resulting four-cliques forces the copies equal. Conversely extend equal copies by the three other cyclic shifts to the triangle, retaining uniform ranks when present. Hence both spectra are unchanged. Original copies now have bounded degree, and the new triangle vertices have degree four. Consecutive bags of copies together with their linking triangles give bounded width and the vertex count remains linear. Keep a reference clique in one bag. This proves the theorem.

## References

1. S. J. Harris, [Universality of graph homomorphism games and the quantum coloring problem](https://arxiv.org/abs/2305.18116).
2. E. Hrushovski and I. Pitowsky, [Generalizations of Kochen and Specker's Theorem and the Effectiveness of Gleason's Theorem](https://arxiv.org/abs/quant-ph/0307139).
