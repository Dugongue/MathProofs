# A single prime suffices for a tree-dependent integral splitting problem

Fix any prime $p$. Write $F=\bigoplus_{\mathbb N}\mathbb Z$ and $B=\bigoplus_{\mathbb N}\mathbb Z[1/p]$. For each tree $T\subseteq\mathbb N^{<\mathbb N}$ there is a countable torsion-free abelian group $G_T$ with a short exact sequence

$$
0\longrightarrow F\longrightarrow G_T\longrightarrow B\longrightarrow0
$$

and a distinguished basis vector $x_{\varnothing}\in F$ with the following properties.

1. Every homomorphism from $F$ to $\mathbb Q$, to $\mathbb Z[1/p]$, to any $\ell$-adic integer ring $\mathbb Z_\ell$, or to any finite cyclic group extends to $G_T$. Every assignment of integer values on the **whole basis** of $F$ extends over any finite list of the presenting relations.
2. A homomorphism $G_T\to\mathbb Z$ taking $x_{\varnothing}$ to one exists exactly when $T$ has an infinite branch.
3. If there is no branch then $\operatorname{Hom}(G_T,\mathbb Z)=0$. If there is a branch then $G_T$ has a free direct summand of countably infinite rank.

The subgroup $F$ is pure because the quotient is torsion-free. In particular the root generates a pure cyclic subgroup even when no nonzero integer-valued functional exists. The prime and the two end groups stay fixed while the extension varies.

## The expanding integral matrix

Use

$$
A=\begin{pmatrix}0&-p\\1&1\end{pmatrix},\qquad
Q(a,b)=a^2+ab+p b^2,\qquad e=(0,1).
$$

Two elementary facts are essential. First, $Q$ is positive definite and $Q(Au)=pQ(u)$. Hence $\bigcap_{j\ge0}A^j\mathbb Z^2=0$. Second, the row $eA^j$ is primitive for every $j$. Modulo $p$ it is $(1,1)$ for $j\ge1$, and modulo every other prime $A$ is invertible. Thus a whole vector cannot pass unchanged through an arbitrarily long sequence of these divisibility constraints unless it vanishes, yet one fixed scalar coordinate can take any integer value through any finite length.

## The presentation

Use nodes $v$ of the full tree on $\mathbb N\times\{1,2\}$ and let $\bar v$ forget the second labels. Call the root active and call every other node active if $\bar v\in T$. Use one free symbol $x_v$ for every node, including inactive ones. Introduce columns $u_{v,j}$ of two additional group generators for $j\ge0$. Impose only

$$
x_v=e u_{v,0},\qquad
u_{v,j}=b_{v,j}+A u_{v,j+1},
$$

where the two entries of $b_{v,j}$ are the symbols $x_{v(j,1)},x_{v(j,2)}$ when those children are active, and zero otherwise. In this notation the coefficients of $A$ give additive group relations. When a functional is applied to all symbols, the columns become vectors of values.

Every assignment of the $x_v$ in $\mathbb Z[1/p]$ extends by starting with $u_{v,0}=(0,x_v)^\top$ and solving forward using the inverse matrix. This proves that the $x_v$ generate a copy of $F$, since each finite nonzero combination can be detected by such an assignment. The same argument works over any ring where $p$ is invertible.

After killing all $x_v$, the remaining presentation splits by nodes. At one node, retaining the recurrences through $u_{v,J}$ and eliminating earlier columns leaves two generators with the single relation given by the primitive row $eA^J$. This is infinite cyclic. Passing to $J+1$ multiplies its primitive generator by $p$ up to sign. Indeed on row coefficients the transition is right multiplication by $A$, taking the primitive relation to the next primitive relation. Completing the two relations to integral bases, the induced map on the remaining coordinate has absolute determinant $|\det A|=p$. The direct limit is $\mathbb Z[1/p]$. This proves the exact sequence, and torsion-freeness follows from the two end groups.

## Local extension and finite consistency

Fix any assignment of all $x_v$. For an integer solution on a finite prefix at node $v$, one must solve

$$
e A^J u_{v,J}=x_v-\sum_{i<J} eA^i b_{v,i}.
$$

Primitivity gives a solution for every integral right side. Recover the preceding columns backwards. These choices are independent once all $x_v$ are fixed, so every finite subsystem works. Reducing finite prefixes is unnecessary for the stronger simultaneous modular statement below.

Only the prime $p$ remains to treat over the adic rings. The polynomial $X^2-X+p$ has distinct roots modulo $p$, namely zero and one. Each lifts by Hensel's lemma to a root $\rho\in p\mathbb Z_p$ and a unit root $\lambda\in\mathbb Z_p$. The vectors $(\rho-1,1)^\top$ and $(\lambda-1,1)^\top$ give an eigenbasis over $\mathbb Z_p$ since their determinant is a unit. Write superscripts for the corresponding coordinates. Use the convergent series

$$
u_{v,j}^{\rho}=\sum_{i\ge j}\rho^{i-j}b_{v,i}^{\rho}.
$$

Both eigenvectors have second entry one. Set $u_{v,0}^{\lambda}=x_v-u_{v,0}^{\rho}$ and solve the unit-root recurrence forward. This gives the desired extension for every assignment in $\mathbb Z_p$. Reduction from adic integers at the prime-power factors and the Chinese remainder theorem give extension for any prescribed finite cyclic target.

## Integer functionals and branches

If a nonzero integer functional exists then some $x_v$ is nonzero, since a zero assignment on all of $F$ would factor through $B$ and $\operatorname{Hom}(B,\mathbb Z)=0$. A node with $x_v\ne0$ must have a nonzero active child. Otherwise $u_{v,0}$ belongs to every $A^j\mathbb Z^2$, contradicting $e u_{v,0}\ne0$. Iterating gives a branch. Inactive nodes cannot have active children by prefix closure.

Conversely use a branch and any chosen integer at the root. At a node with assigned value $x$, let $j$ be the next branch entry. Choose $w\in\mathbb Z^2$ with $e A^j w=x$. Assign the entries of $w$ to the two children of index $j$ and zero to other children. Use $u_{v,i}=A^{j-i}w$ for $i\le j$ and zero afterward. Continue recursively, with all descendants of a zero node set to zero. This defines a functional taking the prescribed value at the root.

## Infinitely many split coordinates from one branch

In the binary tree of second labels over the chosen branch, choose a countable antichain, for example labels $1^r2$ for all $r\ge0$. At each such node start with value zero but choose a primitive vector $w$ in the kernel of the primitive row $eA^j$ for the next index $j$. Assign its entries to the two children and proceed below by the branch construction. Give the chosen node the corresponding tail columns and set everything outside its subtree to zero. This is consistent with the parent because the starting value was zero.

The resulting functionals have disjoint generating supports. They together give a homomorphism $G_T\to\bigoplus_{\mathbb N}\mathbb Z$, since each generator contributes in at most one coordinate. At each chosen node an integral combination of its two child symbols evaluates to one there by primitivity of $w$, and to zero for all other functionals. These elements give a section. This proves the direct summand assertion.

## Bounded witnesses and sphere interpretations

A bounded assignment on all generators with root one yields a bounded branch. If $j$ is the first nonzero child index at a nonzero node, $Q(u_{v,0})=p^j Q(u_{v,j})\ge p^j$. A common bound on entries bounds $j$. Conversely suppose a branch has entries at most $M$. Write $H=\max_{0\le j\le M}\|e A^j\|_\infty$. For $|x|\le H$ one can solve $e A^j w=x$ with $\|w\|_\infty\le H$. If the largest coefficient magnitude $a$ is one, use that coefficient alone. Otherwise choose the coordinate multiplying the smaller coefficient by a centered residue modulo $a$, bounded by $a/2$ in absolute value. The remaining coordinate is bounded by $|x|/a+a/2\le H$. Thus induction from root one bounds all child variables, and finitely many matrix powers bound all tail columns.

For fixed $p$ these linear relations have bounded size and each variable occurs a bounded number of times. In the sphere construction of [AllFinite.md](AllFinite.md) they can replace the two scalar recurrences. For the connecting tree use one vertex for each column $u_{v,j}$ and connect successive column vertices, hanging each child system from the column where its symbol occurs. Attach the two coordinate spheres and $x_v$ by separate short edges at their corresponding column vertices, using the initial column for $x_v$. Then every equation uses a uniformly bounded subtree. The inactive components may be connected along their initial vertices by extra edges in a chain of components. This gives the same finite-test and bounded-branch distinctions with just one prime inverted in the quotient. The group presentation alone proves all three algebraic assertions independently of this topological interpretation.
