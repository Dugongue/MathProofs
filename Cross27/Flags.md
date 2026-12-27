# Rank repair along arbitrary flags with different unitary tests on each quotient

This combines the Fox cokernel argument of [Sussman, §3](https://hexagonmath.org/2612.09574v1) with the fixed-tuple theorem of [Li](https://hexagonmath.org/2612.09555v1). The resulting estimate allows the tests, their gaps and the bases to change at every level. Even the generators need only approximately preserve the flag, in the simultaneous sense below.

Let a perfect group have a finite presentation with $m$ generators and relator list $\mathcal R$. Assume every complex representation of dimension at most $b$ is trivial. For example, take the group in Sussman's Theorem 1.1 with any $b$. For a tuple of invertible complex matrices $A_s$ put
$$
 \mu(A)=\dim\sum_s\operatorname{im}(A_s-I),\quad
 \alpha(A)=\sum_{r\in\mathcal R}\operatorname{rank}(r(A)-I),
 \quad L=\sum_{r\in\mathcal R}|r|.
$$
Fix any flag and any invertible flag-preserving tuple $B_s$ with $e=\sum_s\operatorname{rank}(A_s-B_s)$. On quotient $i$ let $T_s$ denote the induced tuple, suppressing $i$. Choose an inner product and unitaries $U_1,\ldots,U_h$ there with commutant $\mathcal C$ and gap
$$
 \kappa\operatorname{dist}_F(X,\mathcal C)^2
 \le h^{-1}\sum_j\|[U_j,X]\|_F^2
$$
for all $X$, in Frobenius norm, with $\kappa>0$. Let $w_i$ be the total dimension of isotypic summands where the irreducible multiplicity exceeds $b$, and set
$$
 \delta_i=\frac{8}{\kappa h}\sum_{j,s}\operatorname{rank}[U_j,T_s].
$$

**Theorem.** The following bound has no flag-length factor:
$$
 \mu(A)\le (1+mb)\alpha(A)
 +[1+(1+mb)L]e
 +m\sum_i\big((1+bL)\delta_i+w_i\big).
$$
In particular it gives simultaneous repair to the trivial representation with all generators unchanged on a common subspace of codimension at most $m$ times the right side. One can also use the right side itself as a bound on the rank cost per generator. Neither the dimensions of the irreducible unitary representations nor the number of their types enters the estimate.

## Quotient estimate

Li's rank repair theorem supplies for each $T_s$ an element of $\mathcal C$ within rank $4\sum_j\operatorname{rank}[U_j,T_s]/(\kappa h)$. In the unitary decomposition the commutant is a direct sum of full matrix algebras on multiplicity spaces tensored with identities. On each block a singular matrix can be made invertible at rank cost equal to nullity by matching its kernel to a complement of its image. With the identity repetitions this still costs exactly the total nullity, bounded by the distance to the original invertible matrix. Thus there is an invertible tuple $Z$ in the commutant with total distance at most $\delta_i$.

On each small multiplicity space either all relators are exact, hence the action is trivial, or the relator cost is at least one and the moved dimension is at most $b$. Counting identity repetitions gives $\mu(Z)\le b\alpha(Z)+w_i$. Telescoping words, including inverses since inversion preserves rank distance, gives
$$
 \mu(T)\le b\alpha(T)+(1+bL)\delta_i+w_i.
$$

## Gluing

Form the block row $X=(B_s-I)_s$ and a block matrix $F$ with one column per relator by expanding $r(B)-I$ as a sum of letter differences times the suffix after the letter. For an inverse use $B_s^{-1}-I=-(B_s-I)B_s^{-1}$. Thus $XF$ has the relator differences as columns. Writing $\zeta$ for cokernel dimension of $F$ gives $\mu(B)\le\alpha(B)+\zeta(B)$.

For any tuple the moved space is invariant, with trivial action on the quotient. There $F$ becomes the exponent-sum matrix tensored with identity. Perfectness makes the integer matrix surjective by abelianization. Thus $\zeta(T)\le m\mu(T)$. Block triangularity along the flag gives $\zeta(B)\le\sum_i\zeta(T_i)$ and $\sum_i\alpha(T_i)\le\alpha(B)$, since rank dominates the sum of diagonal ranks for filtered maps. Combining these inequalities with $\alpha(B)\le\alpha(A)+Le$ and $\mu(A)\le\mu(B)+e$ proves the theorem. Intersecting the fixed spaces proves the common-subspace assertion.

For instance, on each quotient individually one may take a multiplicity-free unitary action of arbitrarily large dimension. Even if all the strictly upper triangular blocks of every generator are unrestricted, the estimate then applies with $b=1$ to any finitely presented perfect group. This argument assumes control of the indicated commutators. It gives no unconditional separation of the two matroid classes studied by Sussman.
