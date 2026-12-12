# Unordered subspaces, with no bound on the permutation group

**Informal theorem.** Over a fixed finite field, attach to each tensor a polynomial-size family of distinct subspaces of its label space, with optional colors. Require every ordinary tensor isomorphism to carry the family onto the other, respecting colors. Suppose the family is recoverable in deterministic polynomial time. The subspaces can be geometric, each presented over an explicit extension of polynomial degree, with compatible embeddings for pairwise comparisons supplied or computable in polynomial time. Form the rational algebra
$$
 \Lambda=\{a\in\operatorname{End}_k(V):a L\subseteq L\text{ for every member }L\}.
$$
If every simple factor modulo the radical is a field or has bounded dimension over $k$, prescribed-determinant decision reduces to ordinary TI by a deterministic polynomial-time Turing reduction. The permutation group of the family can be arbitrary. The subspace dimensions and multiplicities may grow with the input. Here multiplicities can be encoded by colors.

This removes the commutative semisimple condition of the unordered line argument in [Descent](Descent.md). For example, the pointwise algebra of an unordered collection of independent blocks spanning a proper subspace may have both full matrix factors and a radical of unbounded dimension.

## Forcing a partial match

First find the permutation of one transporter by ordinary TI queries. Begin with an unrestricted comparison. If successful, force the image of the next member, trying each target member of the right color and dimension. A feasible partial match can always be extended by the hypothesis of intrinsic recovery. At most quadratically many queries are needed.

To justify these queries, for each requested pair choose a common field $K_i$ by extending to the least common multiple of the two degrees. This has polynomial degree. Interpret geometric data with consistent embeddings. Equivalently one can supply each matched pair in a common model with the specified embeddings. For families presented by Frobenius orbits one must label the members consistently before asking queries, for example using compatible finite-field presentations. In particular there is no embedding choice for rational subspaces.

Pin the vector space $P=\bigoplus K_i$ over $k$ by a first basis vector and its full nilpotent shift. A tensor product map forces the action on $P\otimes V$ to be $1\otimes f$. In it mark the direct sum of the indicated source $K_i$-subspaces by an injection from an auxiliary space, and similarly mark the corresponding target sum. The injection intertwines exactly when the image subspaces match. The summands cannot mix under $1\otimes f$. Together with the original tensor this is a constant number of tensors of order at most three, so [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135) gives one ordinary TI query. This construction does not restrict the determinants of the original maps.

On the source itself compute generators of the induced permutation group. In an ordering of the members, fix each prefix pointwise and query each possible image of the next point. Complete successful choices to full permutations by the same procedure. At each level the resulting permutations are transversals modulo the next stabilizer, so together they generate. Neither a tensor witness nor enumeration of the full group is required.

## Evaluating one full permutation

For any feasible full matching $L_i\mapsto L'_i$ compute by linear equations
$$
 U=\{a:V\to V':a L_i\subseteq L'_i\text{ for all }i\}.
$$
For any invertible matching $f_0$ the inclusions are equalities, and $U=f_0\Lambda$. In particular $U$ is isomorphic to the right regular module. Here is how to get an invertible matching without the witness to the oracle answer.

Write $I=\operatorname{rad}\Lambda$. Work in $U/UI$ over $\Lambda/I$, computed with matrix units as in [the repeated-summand argument](Application.md). For each simple factor $S=\operatorname{Mat}_a(E)$ take a basis $u_1,\ldots,u_a$ of $(U/UI)e_{11}$ over $E$. Its dimension is $a$ by regularity. Then $\sum_i u_i e_{1i}$ generates that component, since right multiplication by $e_{ji}$ gives $u_j e_{1i}$. Sum these generators over factors and lift to $u\in U$. The quotient by $u\Lambda$ equals its own product with $I$ and therefore vanishes by nilpotence. Hence $u=f_0 r$ with $r\Lambda=\Lambda$, making $r$ a unit. Thus $u$ is invertible. The entire label condition for that matching is $u\Lambda^\times$. The [mixed algebra theorem](Mixed.md) evaluates the full determinant set on it.

Compute this set for the chosen base permutation between the inputs, and on the source for the identity permutation and every generator obtained above. The latter sets generate the entire determinant image of the automorphisms. Indeed products of generator lifts and their inverses realize every induced permutation, and the difference from any other lift is in the identity fiber. Translating this subgroup by any base triple gives exactly the answer. The determinant group has constant size for a fixed field.

## A family in raw coordinates

Take a label space $V=L_1\oplus\cdots\oplus L_s\oplus R$ with nonzero summands of dimensions at most a fixed $b$. Use equal multiplicities $a+1$ of each elementary pencil $E_{L_i}$ from [Application](Application.md), together with any additional pencil of input dimension $a$. The elementary types of multiplicity at least $a+1$ have exactly these kernels, since additional input dimension $a$ cannot contain that many copies of any further elementary type. Equivalently one can group all elementary types by multiplicity and take the top $s$ when $s$ is given, with a strict gap. For a test with no supplied parameters simply try every integer threshold up to the input dimension on the source, use the same threshold on the target, and take any passing pointwise algebra. Every ordinary transporter preserves these multiplicities.

The ordered kernel algebra consists of arbitrary endomorphisms on each $L_i$ and on $R$, together with all blocks from $R$ to $\bigoplus L_i$. Its strictly off-diagonal ideal squares to zero and its quotient is a product of matrices of size at most $b$. The theorem therefore applies to the full tensors. With equal block dimensions and zero additional data all permutations of the $s$ blocks occur by permuting the corresponding elementary summands and using the induced maps of quotients. This includes symmetric groups of unbounded degree. All determinants are evaluated on the original spaces, including the elementary summands.
