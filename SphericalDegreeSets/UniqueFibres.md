# Exact closed witness spaces on a single open five-manifold

Let $U$ be a smooth open manifold, and give the set of spherical integral classes in degree two the topology of pointwise convergence of their evaluations on homology, using discrete integers. A class is spherical if it is the pullback of the orientation class under a map to $S^2$. Write $S(U;A)$ for the spherical classes evaluating to one on $A\in H_2(U;\mathbb Z)$.

**Theorem.** There is one simply connected one-ended smooth open five-manifold $U$ with $H_3(U)=\mathbb Q$, a computably indexed free basis of $H_2(U)$ in a computable exhaustion by finite homotopy models, and a primitive affine family $A_e=P+eR$ in one compact stage with the following property. For the standard enumeration $C_e$ of effectively closed subsets of $\mathbb Z^{\mathbb N}$ by enumerated forbidden prefixes, a fixed coordinate projection
$$
                     S(U;A_e)\longrightarrow C_e
$$
is a homeomorphism, computable with computable inverse uniformly in $e$. Empty and singleton sets are included. Every compact subset containing a chosen embedded sphere in the marked class retracts onto it, for every $e$.

These are spaces of cohomology classes of retractions. Homotopies or pointwise choices of the maps may contain further data. The assertion concerns the degree coordinates, with no identification of distinct classes.

## An inequality with exactly one certificate

For an input integer $x$, we want integral quadratic equations with exactly one solution in the new coordinates when $x\ne0$, and none when $x=0$. Start with $x_0=x$, $a_0=1$. For each $j\ge0$ impose
$$
 x_j=2x_{j+1}+r_j,\qquad r_j^2=r_j,\qquad
 a_{j+1}=a_j(1-r_j),\qquad
 y_j=a_{j+1}(1+4y_{j+1}).
$$
The divisions are unique even on negative integers. If $x\ne0$, the first nonzero remainder occurs at $k=v_2(x)$. Then $a_{j+1}=0$ for $j\ge k$, so all $y_j$ from $k$ on are zero and the earlier ones are uniquely determined backwards. These values are computable from $x$. If $x=0$, then $y_0=1+4+\cdots+4^{n-1}+4^n y_n$ for every $n$, so $3y_0+1$ is divisible by every $4^n$, which is impossible. This uses a countable system. It does not give a finite unique-witness Diophantine definition.

## The uniform system

Use coordinates $h,s,l$, with $hl=s^2$, and the mark
$$
 A_e=(1+3e)e_h-3e_s
$$
on the dual homology basis. Its coefficients are relatively prime. The equation $(1+3e)h-3s=1$ gives $\gcd(h,s)=1$. Thus $hl=s^2$ forces $h=\pm1$, and reduction modulo three gives $h=1$. Then $s=e$ and $l=e^2$.

Introduce the sequence coordinates $v_0,v_1,\ldots$. Dovetail all enumerations of forbidden prefixes using one slot per finite simulation event, including slots with no output. For a prefix $(b_0,\ldots,b_{m-1})$ forbidden at index $i$ set
$$
       hx=(s-ih)^2+\sum_{j<m}(v_j-b_jh)^2 .
$$
For an unused slot set $x=h$. Use a distinct copy of the inequality test for every slot. Homogenize each equation to degree two with $h$, multiplying each linear term by $h$ and constants by $h^2$. Identify $x_0$ with $x$ and set $a_0=h$. All variables and equations now have computable indices and every polynomial has finite support.

On the degree-one slice a slot fails exactly for a forbidden prefix at index $e$ matching $v$. For every $v\in C_e$ the entire remaining assignment is unique. Each individual output coordinate is obtained from $e$ and a finite prefix of $v$ by a terminating computation on the domain. The inverse reads off $v$, and both maps are continuous for the product topologies.

Apply [Theorem 1 of the five-manifold construction](OpenFiveManifolds.md) to this single homogeneous system. Its spherical classes in the indicated basis are exactly the integral solutions. Put the initial three coordinates in the first stage. Signed parallel copies of the cores joined by tubes give embedded representatives there. The stage wedges admit all choices of degrees. A degree-one restriction can be homotoped to the identity on the sphere by homotopy extension in a stage and then restricted to the compact subset. The same argument on the whole manifold identifies the degree-one spherical classes with those attained by retractions. This proves the theorem. $\square$

## Consequences for choosing and counting

Selecting a sequence in a nonempty effectively closed set given its index and selecting the complete degree sequence of a retraction for a solvable mark are uniformly equivalent. A single correct answer to either task yields one for the other, retaining the input index. The same transformations identify the Turing degrees of individual answers, since $e$ is finite. For example, take two disjoint computably inseparable computably enumerable sets. Forbid nonbinary entries and forbid any failure to take value one on the first set and zero on the second. These exclusions can be enumerated by finite prefixes. This gives a sphere that retracts but for which no induced degree sequence is computable.

More generally the homeomorphism preserves cardinalities, isolated points and all transfinite derived sets. In particular it realizes a closed countable witness set with one accumulation point by taking the all-zero sequence and the binary sequences with exactly one one. The compact-stage tests alone have no access to that distinction.
