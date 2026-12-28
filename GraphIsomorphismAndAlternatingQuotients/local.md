# Local consistency of cosets with alternating symmetry

## A bounded-support theorem

Let $L$ be a set of $m$ labels. Each of finitely many variables $i$ has a group $H_i$ and a specified support $S_i\subseteq L$ of size at most $d$. An assignment is an element of the product of the groups. Constraints involve at most $r$ distinct variables each, $r\ge2$. On the variables $I$ of a constraint the allowed set is a left coset $a_I C_I$ of a subgroup of $\prod_{i\in I} H_i$. Multiple constraints with the same variables can be intersected first. When nonempty the intersection is a coset of the intersection of the subgroups. Missing constraints are full. A restriction to $U\subseteq L$ keeps all variables supported inside $U$ and all constraints entirely on those variables.

A homogeneous symmetry permutes the labels, permutes the variables compatibly with supports, and uses group isomorphisms at the variables. It must carry each subgroup $C_I$ to its counterpart. It need not preserve the translating elements or even the original affine sets.

Assume the following lifting property. For every subset $T$ of at most $rd$ labels, every even permutation fixing $T$ pointwise admits a homogeneous symmetry above it fixing **all** variables supported in $T$, with identity maps on their groups. We require no simultaneous choice respecting composition.

**Theorem.** If every restriction to at most $rd+2$ labels is soluble, the full instance is soluble. The groups need not be abelian or solvable.

We allow zero supports and include empty constraints. The case $d=0$ follows immediately by restriction to the empty set. We give a double induction on $d$ and then $m$. The case $m\le rd+2$ is immediate. Let $m\ge rd+3$ and remove one label $x$. Call a variable old if its support misses $x$, and new otherwise. By induction there is a solution $a$ on the old variables. Indeed on removing $x$ the lifting property descends by extending permutations to fix $x$. We show that **any** such $a$ extends.

## 1. Local extensions with all old values fixed

If $U\subseteq L\setminus\{x\}$ has size at most $rd$, then $a$ on the old variables supported in $U$ extends to a solution on $U\cup\{x\}$. Choose $y,z$ distinct outside $U\cup\{x\}$. By hypothesis take a solution $b$ on $U\cup\{x,y\}$. On $U\cup\{y\}$ the assignment $b^{-1}a$ satisfies every homogeneous constraint there. This is the left-coset convention and requires no commutation.

Move $y$ to $x$ by a three-cycle on $y,x,z$ and use a homogeneous lift fixing the variables over $U$ pointwise, including their values. It transports the homogeneous assignment to one over $U\cup\{x\}$. Multiply the restriction of $b$ on the right by this transported assignment. The result still satisfies its original cosets, and over $U$ it agrees with $a$.

## 2. Removing the labels of fixed parameters

Substitute the old values of $a$. The new variables have supports $S_i\setminus\{x\}$ of size at most $d-1$. Each original constraint on new variables $I\ne\varnothing$ and old variables $J$ now has an allowed set $D_{I,J}$ on $I$. It is nonempty by Section 1 since the union of the original supports with $x$ removed has size at most $rd-1$. It is a coset with subgroup
$$
 C_{I,J}^0=\{h\in\prod_{i\in I}H_i:(h,1_J)\in C_{I\cup J}\}.
$$
Intersect these cosets over all $J$ at each fixed $I$, with $|I|+|J|\le r$. This includes $J=\varnothing$. We must show that this intersection imposes no hidden obstruction on small label sets. It is insufficient to observe that each individual coset is nonempty.

Fix $I$ and let $F=\bigcup_{i\in I}(S_i\setminus\{x\})$. For an occurrence $J$ write $B$ for the union of its supports outside $F$. Let $U$ be any set of exactly $rd$ remaining labels containing $F$. We claim that the coset $D_{I,J}$ also occurs for some $J'$ supported in $U$. If $b\in B\setminus U$, choose $c\in U\setminus(F\cup B)$ and another spare label $e$ outside $F\cup B\cup\{x,c\}$. These choices exist since $|F\cup B|\le rd-1$ and $m\ge rd+3$. Use a three-cycle sending $b$ to $c$ on $b,c,e$, with a lift fixing all variables over $F\cup\{x\}$ pointwise. This set has size at most $1+|I|(d-1)\le rd$.

The lift fixes the new variables in $I$ with identity group maps, and takes $J$ to an old set $J_1$. Thus $C^0_{I,J}=C^0_{I,J_1}$. Moreover the union of both constraints' supports outside $x$ has size at most $rd$, since only one new label was introduced. Section 1 gives a solution with all old values there fixed, so the two cosets intersect. They are equal. Repeating replaces all outside labels and proves the claim, without assuming any symmetry of $a$.

Consequently every restriction of the new system to at most $rd$ labels is soluble. Enlarge that label set to a set $U$ of size $rd$. One application of Section 1 to $U$ satisfies every constraint with parameters there, which by the claim includes a copy of every needed coset on every tuple of new variables over $U$. In particular the intersections defining the new constraints are nonempty.

## 3. Passing the symmetry hypothesis down

The subgroups of the intersected cosets are the intersections of the $C^0_{I,J}$. A homogeneous symmetry of the original system fixing the label $x$ permutes the old and new families separately and transports these intersections, since it takes identity parameters to identity parameters. To lift an even permutation on the remaining labels fixing $T$ of size at most $r(d-1)$, extend by fixing $x$ and apply the old lifting property to $T\cup\{x\}$. Its size is at most $rd$. This fixes every new variable supported in $T$ in the new sense.

The new problem thus has the lifting property for $d-1$. Its required local size is $r(d-1)+2\le rd$. By induction there is a full solution. Combined with the chosen old values this solves every original constraint. This finishes the proof.

The theorem only bounds the size of label sets on which compatibility must be tested. It does not assert that the group elements, the constraints or the required lifts can be found efficiently from arbitrary implicit data.

## 4. Why fixing the values matters

It would not suffice to lift the even permutations merely by group isomorphisms on the fixed variables. Take $m\ge5$, one variable per label, supported on itself, with
$$
 H_i=\{h_i\in\mathbb F_2^{L\setminus\{i\}}:\sum_{j\ne i} h_i(j)=0\}.
$$
On every unordered pair require $h_i(j)+h_j(i)=c_{ij}$, taking exactly one right hand side equal to one and all others zero. Simultaneous relabeling of variables and of their coordinates gives all symmetric group permutations as homogeneous symmetries. Each proper label subset admits a solution. Assign the two bits on each internal pair to satisfy its equation, then adjust the parity of each retained row at an outside label. On the full set summing the equations gives $0=1$.

In this example the homogeneous pair subgroup determines, in row $i$, the kernel of its coordinate at $j$ by setting row $j$ to zero. These kernels differ for different $j$. A permutation fixing $i$ and moving $j$ therefore cannot be lifted with the identity action on $H_i$. This is exactly the missing hypothesis. In the [application to permutation groups](alternating.md) simultaneous correction supplies it.
