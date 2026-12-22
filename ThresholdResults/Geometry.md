# Three thresholds for degrees and extensions of maps

These informal deductions take the indicated manuscript results as inputs. Write $D(M,N)$ for the set of degrees of continuous maps of closed connected oriented manifolds of equal dimension.

## 1. An arbitrary connected-sum threshold with one target

There is one smooth closed oriented aspherical nine-manifold $N$ with the following property. For every $k\ge2$ there is a smooth closed connected oriented nine-manifold $M$ such that membership in $D(\#^r M,N)$, for each fixed $r\ge1$, is

* decidable in polynomial time on binary integers for $r<k$,
* computably enumerable complete for every $r\ge k$.

In particular the jump can occur arbitrarily late even when every summand is identical.

**Proof.** Use the [fixed nine-dimensional target theorem](../OneAsphericalNineManifoldRealizesAllMappingDegreeSets/Proof.md) realizing all computably enumerable integer sets containing zero. For this target, connected sum on the source gives addition of sets. The pinch to the wedge induces an isomorphism on fundamental groups by van Kampen. As the target is aspherical, every map factors up to homotopy through this pinch by the classification of maps to a classifying space. Conversely the summand maps may be based at a common point. The pinch sends the fundamental class to the sum of the fundamental classes.

Let $K$ be a computably enumerable complete set of natural numbers, and put

$$
P_j=2^{(j+3)!},\qquad C_n=P_{2n},\qquad B_t=P_{2t+1}.
$$

At stage $t\ge0$ simulate machines of indices $n\le t$ for $t$ steps in a fixed halting presentation of $K$. Include $B_t$ and, for each observed halt, the integer $-(k-1)B_t+C_n$. Together with zero these numbers form our set $A$. Choose $M$ realizing $A$. It suffices to analyze the $r$-fold sumset.

If $r<k$, in any nonzero collection of at most $r$ nonzero summands consider the largest stage $t$ used. The coefficient of $B_t$ cannot vanish. Indeed balancing $b\ge1$ negative terms would require $(k-1)b$ positive terms. All lower terms together have absolute value at most $rkP_{2t}$. Thus outside finitely many fixed stages the sum has absolute value at least $B_t/2$. For input $d\ne0$ one need only generate those exceptional stages and stages with $B_t\le 2|d|$. The stage indices are bounded by a constant plus the bit length of $d$, and each stage uses polynomial time in that length by bounded universal simulation. Factorials used for the cutoff can be capped once they exceed the required bit length. Enumerating tuples of fixed length $r$ therefore takes polynomial time. Zero always belongs.

Fix now any $r\ge k$. If $n\in K$, a witnessing stage supplies $C_n$ as a sum of $k$ terms, padded with zeros. Conversely in a representation of $C_n$ move the target to the left and collect powers $P_j$. The sum of absolute coefficients is at most $rk+1$. Since $P_j/P_{j-1}$ tends to infinity, the largest index with nonzero coefficient cannot exceed a fixed bound depending only on $r,k$ in a vanishing combination. For all sufficiently large $n$ the coefficient of $P_{2n}$ must therefore vanish, forcing an observed halt of $n$. This gives the reduction, since removing a finite initial segment of a complete halting set preserves completeness by hardcoding its finitely many answers and fixed yes and no instances. Enumeration gives the upper bound. $\square$

## 2. A sparse degree predicate replaces multiplication on Witt vectors

There is a fixed pair of smooth closed connected oriented nine-manifolds $M',N$, with the same target as above, for which $A=D(M',N)$ consists of nonnegative integers, is polynomial-time decidable in binary and has $O(\sqrt{\log X})$ elements up to $X$ for $X\ge2$.

On the additive group of either the $p$-typical or the big Witt vectors of $\mathbb Z$, name the constant one and the single predicate $P(w)$ saying that **every ghost coordinate** belongs to $A$. The problem of solving finite conjunctions of equations and positive predicate instances is computably enumerable complete. Adding just one Frobenius, the usual shift for the $p$-typical vectors or $F_p$ for the big vectors, makes it $\Sigma^1_1$-complete. The same pair works for all primes.

**Proof.** Enumerate all triples $(x_n,y_n,b_n)$ of integers infinitely often by successively listing the boxes $[-j,j]^3$ for $j=0,1,\ldots$, starting at index zero. The coordinates at index $n$ have absolute value at most $n+1$ and are computable in polynomial time in $n+1$. Write

$$
B_n=n!\,2^{100(n+1)^2}+b_n,\quad h_n=11B_n+5,\qquad
(a_{n,1},a_{n,2},a_{n,3})=(x_n,y_n,x_n y_n).
$$

Take zero and the seven numbers in each block

$$
h_n,\qquad h_n\pm(11a_{n,j}+j)\quad(1\le j\le3).
$$

They have distinct residues modulo eleven within a block. They lie between $0.99h_n$ and $1.01h_n$, and successive centres grow by a factor greater than ten. These estimates follow directly from $|a_{n,j}|\le(n+1)^2$. This gives the count and the binary decision bound by generating blocks until their lower bound exceeds the input. Apply the fixed target theorem to this set.

In the additive language the graph of multiplication $z=xy$ is defined by the following conjunction with one existential variable $w$. Put $h=11w+5$ and $(u_1,u_2,u_3)=(x,y,z)$, and require

$$
P(h),\qquad P(h+(11u_j+j)),\quad P(h-(11u_j+j))\qquad(1\le j\le3).
$$

Subtraction can equivalently use additive inverse witnesses. At any ghost coordinate the centre must be some $h_n$ by residue. Two entries averaging to $h_n$ must both belong to its block. A later entry alone exceeds $2h_n$, while an earlier entry or zero paired with any entry no later than this block falls short. The residues now force the three indicated values, proving multiplication coordinatewise.

Conversely suppose $z=xy$. For the $p$-typical coordinate $i\ge0$, choose a matching pair with $b_n=0$ so late that $p^{i+1}$ divides $B_n$, and set $w_i=B_n$ in ghost coordinates. This gives the adjacent congruence modulo $p^i$ for $i\ge1$.

For big Witt coordinates $i\ge1$ proceed in increasing order. Impose $w_i\equiv w_{i/\ell}\pmod{\ell^{v_\ell(i)}}$ for every prime $\ell$ dividing $i$. The simultaneous congruences have an integer solution $b$ by the Chinese remainder theorem, since the earlier coordinates are fixed. Choose a sufficiently late occurrence of the matching pair and this $b$ so the factorial vanishes modulo all required powers and put $w_i=B_n$. The assigned ghosts therefore satisfy exactly the Witt congruences. This gives the global multiplication witness.

Without a shift, projection to the first ghost and the constant-sequence embedding show that satisfiability is exactly satisfiability over the integers with this decidable predicate. Enumeration and the Diophantine representation theorem give completeness. With a shift, replace every multiplication gate in [Frobenius alone, Theorem 1](../FrobeniusAloneOverWittVectors/Proof.md) by the displayed conjunction. Its two hardness conclusions apply since the ghost congruences and operations are those of that theorem. The upper bound follows by existentially quantifying integer sequences and checking all congruences and predicate instances arithmetically. $\square$

## 3. A fixed link with two central winding numbers

Let $Y$ be the compact three-dimensional integral Heisenberg nilmanifold. For maps prescribed on disjoint embedded oriented circles with values in its central fibre circle there is a dimension threshold among closed connected oriented source manifolds.

* On surfaces extension is decidable.
* In dimension three one fixed smooth link in one fixed connected sum of copies of $S^1\times S^2$ suffices for a computably enumerable complete extension problem. Only the second winding number varies. The first is always one, and all others are zero. More generally each computably enumerable subset of $\mathbb Z$ is realized by choosing the link and source once.

This refines the two-dimensional complex construction of [the virtually nilpotent extension theorem, Section 2](../VirtuallyNilpotentExtension/README.md) under the additional manifold and disjoint-circle requirements.

**Proof.** Write the integral Heisenberg group as generated by $X,Y_0,Z$ with $[X,Y_0]=Z$ central and infinite cyclic centre generated by $Z$. In horizontal coordinates, a commutator has exponent equal to the two-by-two determinant. This follows at once by collecting powers in the presentation, or by multiplying upper unitriangular three-by-three matrices. The real group is contractible, so the nilmanifold is a classifying space.

Cut a surface along the prescribed circles. In each resulting component the boundary relation is the product of boundary loops and handle commutators, using boundary orientations. Conjugating the boundary loops has no effect. In genus zero the signed sum of boundary windings must vanish, and this suffices. In positive genus any sum can be cancelled by one commutator $[X^a,Y_0]$. These tests suffice simultaneously by assigning the connecting arcs constant images after normalizing the boundary maps at marked points, then filling the relation discs. Homotopy extension restores the given maps. The criterion is effective on triangulated pairs with winding numbers.

For dimension three let $A$ be any computably enumerable subset of the integers. By Diophantine representation it has a fixed integral equation with one distinguished variable $n$ and existential witnesses. Write its computation using constants, additions, multiplications and equalities. Use free letters $U,V$ for a frame, and $P_i,Q_i$ for each arithmetic variable, including gates. Our first link word is $[U,V]$ and its prescribed winding is one. Thus the horizontal vectors of $U,V$ form a unimodular basis. Write $\delta(A,B)$ for the exponent of $[A,B]$. Impose the residual equations

$$
\delta(P_i,U)=\delta(Q_i,V)=0,\qquad
\delta(P_i,V)=\delta(U,Q_i).
$$

They force the horizontal vectors to be $a_i U,a_i V$ respectively in that basis. Use $\delta(P_i,V)$ for each value, $\delta(U,V)$ for one and $\delta(P_i,Q_j)$ for a product. Thus every remaining equation becomes a linear combination of commutator exponents equal to zero.

Take the second word to be $[P_n,V]$, using the distinguished variable, with prescribed winding the input integer. For every residual equation take one further word formed by multiplying the indicated powers of the commutators, with prescribed winding zero. All these words are fixed independently of the input. The unimodular frame argument proves necessity. Conversely take $U=X,V=Y_0$ and their appropriate powers for the variable letters to realize any integral solution.

Finally realize the free letters by the standard generators of the fundamental group of a connected sum of copies of $S^1\times S^2$, one per letter. Represent the finitely many words by loops. Simultaneous general position in dimension three changes the loops within their free homotopy classes into disjoint embedded circles, since $1+1<3$. Any homomorphism to the Heisenberg group is realized by a map to the classifying space. On each circle its free homotopy class is prescribed exactly by equality with the central element, because that conjugacy class is a singleton. The link inclusion is a cofibration, so homotopy extension changes the restrictions to the precise prescribed maps. Conversely an extension supplies the required homomorphism. This proves the realization and, by choosing a complete set, the threshold. $\square$
