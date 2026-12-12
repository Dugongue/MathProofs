# An undecidable tensor rank gap along two fixed unipotent generators

Assume the discrete [integer orbit construction](../TensorMethodsIntegerOrbits/Branches.md). Its input $n$ specifies $t(n)=(0,\ldots,0,1,n)$. For fixed integer $v,D$ and fixed upper unitriangular $U,V$ generating a metabelian group, the set of $n$ admitting $Dgv=t(n)$ is computably enumerable complete. Here words may use inverses, and $gv$ always contains an unchanged coordinate equal to one.

**Theorem.** For every fixed order $k\ge2$ and integer $d\ge1$, there are two fixed integral automorphisms of a fixed tensor space, simultaneously upper unitriangular in a coordinate ordering, and an affine integral family $T(n)=T_0+nT_1$ with the following dichotomy.

* A yes input admits an orbit tensor of rank one.
* For a no input, **every** orbit tensor has CP rank, CP border rank, ordinary partition rank and every nontrivial flattening rank exactly $d+1$. Its Frobenius distance to every tensor of CP border rank at most $s\le d$ is at least $\sqrt{d+1-s}$ over the reals or complexes.

Distinguishing the cases is computably enumerable complete on the yes side. The entire evolving state is the tensor being tested. The automorphisms mix slots and can have signed coefficients. Independent invertible changes of basis on the individual slots would preserve ranks.

## Embedding the whole orbit

Write $h=gv\in\mathbb Z^m$ and $r=Dh-t(n)\in\mathbb Z^b$. In a first factor of dimension $m+db$ give $h$ and $d$ copies of $r$ disjoint coordinate blocks. Write $\iota_j$ for the injection of block $j$, starting with block zero for $h$. All other factors have dimension $d+1$. Set

$$T(h,r)=\iota_0(h)\otimes e_0^{\otimes(k-1)}
+\sum_{j=1}^d \iota_j(r)\otimes e_j^{\otimes(k-1)}.$$

Start at $T(v,Dv-t(n))$. To define the action on the *whole* ambient tensor space, extract its distinct scalar coordinate blocks $h,r_1,\ldots,r_d$ in these positions, allowing the $r_j$ to be unrelated. For $G=U,V$ update

$$h\longmapsto Gh,\qquad r_j\longmapsto r_j+D(G-I)h,$$

fixing all unused entries. These are upper unitriangular with the $r_j$ first and $h$ last. The assignment respects composition since $(G-I)H+(H-I)=GH-I$. It is faithful on the $h$ block, so the group remains nilpotent and metabelian. Induction, including inverse letters, gives exactly $T(gv,Dgv-t(n))$. There is no postselection or deletion of coordinates.

## Why the gap holds simultaneously

When $r=0$ only the nonzero anchor remains. Otherwise the first-factor vectors occupy disjoint blocks and all have norm at least one. Across any nontrivial cut the simple summands have mutually orthogonal factors on both sides. The nonzero singular values are therefore $\|h\|$ once and $\|r\|$ repeated $d$ times. Flattening ranks lower-bound CP border rank by the closed minor equations. The displayed decomposition attains this lower bound. The distance estimate follows by projecting onto the orthogonal complement of the candidate flattening's column space. At most $s$ units of squared projection of an orthonormal family can lie in an $s$-dimensional space.

Send each nonzero first-factor vector to its matching $e_j$ by a linear map. This gives the diagonal tensor of size $d+1$. Its [partition rank is $d+1$](https://arxiv.org/abs/1701.04475), and a slotwise map cannot increase partition rank. The same argument applied to tensor powers gives all the listed exact ranks equal to $(d+1)^a$ for the $a$-th power, with corresponding slots grouped. Thus the asymptotic CP rank has the same undecidable minimum gap. Enumeration detects a rank-one witness by testing flattening minors.

## Absolute and relative error

The full-state bound is absolute. Large hidden coordinates in $h$ could dominate relative error. For a separate **projected** variant, retain only the invariant one in block zero and all residual blocks. The singular values on a miss become $1,\|r\|,\ldots,\|r\|$. As $\|r\|\ge1$, the squared Frobenius norm divided by the squared largest singular value is at least $d$. Hence approximating to CP border rank $s<d$ requires relative Frobenius error at least $\sqrt{1-s/d}$. On a hit this projected tensor still has rank one.

**Audit and scope.** In the discrete source proof the ordered substitution respects $YX=0$ because every term of the second increment contains $Y$ and every term of the first contains $X$. The tensor-square controls read against the fixed empty-word coordinate. The integer homogeneous anchor condition excludes zero normalization. The continuous loop argument is unnecessary here. This is an orbit minimum over a fixed discrete group, distinct from determining one supplied tensor's rank. Earlier [tensor network undecidability](https://arxiv.org/abs/1205.3315) concerns network constructions from a library. A targeted search on rank reachability and unipotent matrix groups did not establish priority for this full-state formulation.
