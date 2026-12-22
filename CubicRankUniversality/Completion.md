# Prescribed Hessian schemes without losing spectral profiles

This chapter connects the [smooth cubic construction](Cubics.md) to the [universal inequalities](Inequalities.md). Work over any characteristic-zero field. The distinction between ordinary rank and asymptotic rank matters here. The correction below has small **ordinary** rank, so it is small for every spectral point at once.

## 19. A linear-rank completion theorem for smooth rational cubics

**Theorem.** Use the spaces and fixed data of Theorem 1. Split off a subspace $W_0$ of the unused $W$ coordinates with dimension $\lfloor h/3\rfloor$. Prescribe any mixed cubic $H_0(e,b)$ of bidegrees $(2,1)$ and $(1,2)$ independent of $W_0$. There exists a smooth rational cubic with the Hessian scheme and gap of Theorem 1 whose polarization differs from the polarization of $H_0$ by ordinary rank $O(h)$. The bound is uniform in $H_0$ with the presentation fixed. The near-extremal rank conclusion is required only when supplied by the prescribed block.

**Proof.** Keep the three fixed terms involving $a$ in Theorem 1. They have bounded rank since their alphabets have fixed sizes. Take $q=8h$ pairs of forms $l_i\in E^*,m_i\in B^*$ and add to $H_0$ the correction

$$
\sum_{i=1}^q\left(c_i l_i(e)^2m_i(b)+d_i l_i(e)m_i(b)^2\right).
$$

The polarization costs at most $6q$ pure tensors. We show that general pairs and then general scalar coefficients work. Put $p=\dim E$, $w=\dim W_0$ and $s=4d+2k$ as in Theorem 1. Take $h$ sufficiently large throughout.

**Derivative conditions.** At every nonzero $(e,b)$ the derivatives with respect to $E,B$ attainable by varying these scalars span the same space as for unrestricted mixed cubics. To prove this, on each of the three strata (both components nonzero, or exactly one nonzero) take a projective functional on the desired derivative space. This space is the full pair of derivative spaces in the first case, the opposite derivative space on each axis. A fixed nonzero functional cannot annihilate both derivatives for every pair $l,m$. Indeed the two kinds of monomials span all mixed cubics by polarization, and the unrestricted evaluation is onto as shown in Theorem 1. Thus each pair incurs at least one independent algebraic condition. The combined dimension of the projective point and functional is less than $4h$, below $q$. Incidence and projection exclude a proper closed subset after taking closures. Consequently the smoothness dimension counts of Theorem 1 apply unchanged to the scalar parameters, since adding a fixed derivative only translates their equations.

**A sparse low-rank locus in the coefficient space.** Write $n_i=m_i|_{W_0}$. For general pairs,

$$
\operatorname{rank}\left(\sum_i t_i l_i\otimes n_i\right)\le s
\quad\Longrightarrow\quad |\operatorname{supp} t|\le s .
$$

Indeed every subset of at most $p$ left columns and at most $w$ right columns is independent on its respective side. For support size at most $p$, left independence gives rank equal to the smaller of the support size and $w$. For a fixed projective coefficient vector of larger support, fix left columns in this open set. Varying the right columns maps onto all $p$ by $w$ matrices, since the active left columns span. The bad rank condition has codimension $(p-s)(w-s)>q-1$. Incidence over the projective coefficient vectors therefore excludes these cases simultaneously. The restriction map from $m_i$ to $n_i$ is onto, so these open conditions can be imposed along with the derivative conditions. Also impose independence for every $h$ of the $m_i$.

**Uniform exclusion.** The $E$ by $W_0$ Hessian block is the displayed matrix with

$$
t_i=2(c_i l_i(e)+d_i m_i(b)).
$$

At each nonzero $(e,b)$ at most $h-1$ indices have both evaluations zero. Requiring support at most $s$ imposes at least $q-h+1-s$ independent conditions on the scalar coefficients for each possible support. This exceeds $\dim\mathbb P(E\oplus B)$. A final incidence argument therefore excludes low rank simultaneously over all nonzero $(e,b)$. This argument is geometric, and all the required nonempty opens have rational points by infinitude.

Use $W_0$ in place of $W$ in the residual-minor argument of Theorem 1. Its linear submatrix is injective, so the same Nakayama argument preserves the entire scheme. Both complementary planes remain, giving rationality. $\square$

## 20. Universal inequalities tested on smooth cubics with independently prescribed geometry

**Theorem.** Fix any finite list of nonempty projective schemes $X_1,\ldots,X_m$ over the field. In Theorem 14, universal validity is unchanged if the $i$th input is required to be the polarization of a smooth rational cubic whose minimum Hessian rank scheme is $X_i$. The ambient dimensions can be equal, the minimum ranks can be equal, and the individual rank exponents can be required arbitrarily close to $2/\sqrt3$. The same test works with multiplication tensors of the strong Lefschetz algebras of Theorem 4 and their prescribed Jordan schemes.

Moreover the entire limiting mixed-power classification of Theorem 15 is unchanged under either restriction.

**Proof.** It suffices to realize finite arrays of nonnegative rows as in Theorem 14, with at least one positive entry in each column. Choose the fixed presentations for the $X_i$ and a common integer $r>4\max_i d_i$, using $k_i=r-4d_i$ repetitions in Theorem 1.

Start with the separated symmetric tensors $B_s$ of the guide, of side $\lceil n^\beta\rceil$, with $R(B_s)=n^{1+o(1)}$. Use two copies of their vector space, one in $E$ and one in the available $B$ coordinates outside $W_0$. On these two copies form the symmetric trilinear tensor $D_s$ equal to $B_s$ on each ordered triple with exactly two inputs from the first copy and one from the second, zero elsewhere. This is the polarization of a mixed cubic. Each ordered block is a restriction and the whole is a sum of three placements. Consequently

$$
R(B_s)\le R(D_s)\le3R(B_s),\qquad
R(D_s\boxtimes D_t)\le9R(B_s\boxtimes B_t).
$$

Here placements use the same symmetric array in the fixed factor order. Thus the new blocks retain separation. Use their actual ranks for the multiplicities in Theorem 14. The resulting direct sums are still polarizations of mixed cubics, since all their alphabets are disjoint within each of the two spaces. They require $n^{\beta+o(1)}$ coordinates per side. Choose a common $h$ large enough to accommodate the largest sum with the reserved space, using a fixed factor of slack, so $h=n^{\beta+o(1)}$.

Apply Theorem 19 independently to the $m$ sums. For every spectral point the absolute change in value is at most the ordinary rank of the correction, by subadditivity in both directions and invariance under sign. This is $O(h)=o(L)$ at the common normalization $L=n^{1+o(1)}$. Therefore every row upper estimate and every row witness survives after normalization. A strict violation in Theorem 14 persists, and the finite approximations in Theorem 15 can be chosen successively as there. Passing to patches approaching equilateral gives the stated exponents.

Finally the algebra multiplication tensor contains the trilinear tensor as its degree-one by degree-one block with output in degree two. After zero extension all remaining entries consist of scalar actions and the two complementary evaluation pairings, of total ordinary rank $O(h)$. The same uniform comparison applies again. The Hilbert functions and Jordan assertions follow from Theorem 4. $\square$

Thus even fixing a different projective scheme for every input imposes no additional universal homogeneous rank inequalities of the specified kind.
