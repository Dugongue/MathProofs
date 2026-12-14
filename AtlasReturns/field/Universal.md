# When the degrees alone guarantee rational sections

For [the named-parameter question](Proof.md) one can also ask about the order of quantifiers. Given the format, does **every** choice of coefficients admit a rational point? We give an exact criterion for a family of incidence patterns, with explicit negative examples in the integer input language. A format failing the criterion may contain both soluble and insoluble systems.

Let block $j$ have $n_j\ge1$ coordinates, interpreted as a point of $\mathbf P^{n_j-1}$ over $\mathbb C(t)$. Equation $i$ is multihomogeneous of degrees $d_{ij}$, with coefficients in $\mathbb Z[t]$. Assume each row has some positive entry. Degenerate choices including the zero polynomial are allowed. Projective solvability is a field problem by requiring a linear combination of the coordinates of each block to equal one, with extra variables as coefficients.

Suppose the sets $S_j=\{i:d_{ij}>0\}$ are **laminar**, meaning any two are nested or disjoint. Suppose also that on these sets
$$
 d_{ij}=q_i c_j \qquad(i\in S_j)
$$
for positive integers $q_i,c_j$. This includes arbitrary laminar incidences of multilinear equations. A single equation may have arbitrary multidegrees.

**Theorem.** Universal solvability holds if and only if for every nonempty set $I$ of equations some block touched by $I$ satisfies
$$
 \sum_{i\in I} d_{ij}< n_j . \tag{1}
$$
Sufficiency needs neither structural hypothesis. For necessity it suffices that the hypotheses hold after restriction to **one** obstructing set $I$. The test is implemented by repeatedly removing all remaining rows touching a block satisfying (1) on the current rows. A set failing (1) cannot lose its first row under this rule.

## Positive direction

Use the elementary polynomial ansatz of [Tsen's theorem](https://www.math.ens.psl.eu/~debarre/NotesGAEL.pdf#page=6). For polynomials homogeneous in $n$ variables of positive degrees $b_i$ with coefficient degrees in $t$ at most $D_i$, there is a nonzero polynomial solution of coordinate degrees at most $H$ as soon as
$$
 n(H+1)>\sum_i(b_iH+D_i+1).
$$
Indeed the polynomial ansatz gives that many unknown coefficients on the left and at most the number of homogeneous equations on the right. Over an algebraically closed field fewer homogeneous equations of positive degrees than variables have a common nonzero zero by the height theorem. If $n>\sum_i b_i$ one can take $H=\sum_i(D_i+1)$.

Take a block as in (1), set its incident equations aside, and recursively solve the remaining equations, which do not involve that block. Choose arbitrary constant projective values for unconstrained blocks. Substitute polynomial representatives into the set-aside equations. The preceding argument solves all of them simultaneously in the chosen block. A computable height bound results from substituting $D_i=\deg_t F_i+\sum_{\ell\ne j}d_{i\ell}H_\ell$ with the previously obtained bounds and taking zero for a missing coefficient degree. The construction works over any algebraically closed constant field.


## Negative direction

Let $I$ violate (1) and replace $S_j$ by $S_j\cap I$. Use an array of $q_i$ slots for row $i\in I$, and write $U_j$ for the union of the slots on $S_j$. Ignore empty $U_j$. The supports $U_j$ remain laminar, and with $m_j=|U_j|$ the failed inequalities say $n_j\le c_jm_j$.

For every $a\ge1$ use the degree-$a$ field extension of $\mathbb C(t)$ given by $z^a=t$, irreducible by Eisenstein. Multiplication in the power basis has structure constants in $\mathbb Z[t]$. Its norm $N_a$ is a homogeneous form of degree $a$ with coefficients in that ring, vanishing only at the zero vector.

For each block pad its coordinates with zeros to length $c_jm_j$, split into $m_j$ consecutive groups of length $c_j$ and apply $N_{c_j}$ to each group. The resulting vector represents a nonzero element of the degree-$m_j$ field whenever the block is nonzero. Its multiplication matrix $M_j$ is then invertible and every entry is homogeneous of degree $c_j$ in that block. Let $M_j$ act on just the slots $U_j$.

Start with a nonzero constant vector of zeros and ones in the whole slot space. Apply these operations with larger supports first, breaking ties arbitrarily. Every updated slot is homogeneous of degree $c_j$ in each processed block whose support contains that slot, with degree zero in all other processed blocks. Indeed any earlier support meeting a current support contains it, so the mixed entries all have identical earlier multidegrees. The new vector is nonzero at every tuple of projective inputs, since every operation is invertible at that tuple.

Finally impose $N_{q_i}=0$ on the $q_i$ slots of each row. The equations have exactly the required multidegrees (with zeros allowed). Together they force every slot to vanish, a contradiction. Add arbitrary equations on rows outside $I$. This gives an explicit insoluble input. The projective condition on each block is indispensable to the argument.

For example, the three equations with block degrees $(1,1),(1,1),(1,0)$ on blocks of sizes three and two fail (1) on all rows together. The construction multiplies first in the cubic extension, then acts on the first two slots by quadratic multiplication. The three output coordinates cannot vanish simultaneously. Increasing either block size by one makes (1) hold on every nonempty subset.

This argument concerns solvability over $\mathbb C(t)$, where the norm forms remain anisotropic. Geometric solutions after extending that field to its algebraic closure would be a weaker conclusion. The method does not resolve the necessity of (1) for arbitrary overlapping block supports.
