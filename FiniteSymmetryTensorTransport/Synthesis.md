# Combining the reductions on the same transporter

Fix $q,d,C$ as in [the exhaustion theorem](Exhaustion.md). Here is a sufficient criterion for recovering all simultaneous determinant triples by ordinary TI. It allows different parts of the same comparison to be solved by different arguments. It is important to keep the actual tensor and the previous restrictions in the query.

## 1. The source algebra after the restrictions

Write $R$ for the terminal source algebra, $W$ for the original word space and $*$ for the operation of taking the transpose with natural and dual letters exchanged. The terminal algebra is preserved by $*$, even if an intermediate restriction is not. Indeed the initial equations are closed under inverse substitution. The substitution is linear on the entry variables and preserves degree and truncated closure. Thus $R^*$ is another closed unital subalgebra in the initial one. Passing to the opposite algebra preserves dimensions of simple modules by vector-space duality, preserves the augmentation and preserves the idempotence of its kernel. The maximality statement in [Section 2](Exhaustion.md) gives $R^*\subseteq R$, hence equality.

Fix a terminal comparison from Section 4 of that proof. It has matrix space $M=PR$. Its actual maps on the words are $\rho(g)=P r$ with $r\in R^\times$. On each natural mode choose a composition series for $R$. Its image under the appropriate block of $P$ is exactly its image under every actual $g$. For each simple type $S_j$ in these three series let $t_j$ be the matrix size of its factor over the endomorphism field $E_j$. Use one occurrence $U_j$ of this type in a natural mode. With arbitrary fixed bases at both ends the induced map on it has determinant
$$
 \det(g_{U_j})=\det(P_{U_j})\,z_j,\qquad
 z_j=N_{E_j/k}(\det_{E_j} r_j).
$$
On any other occurrence it is the same $z_j$ multiplied by the corresponding known basis factor. Thus the unknowns for the three outputs are shared scalars. Denote the three multiplicities by $m_{ij}$. It suffices to determine the possible products $\prod_j z_j^{m_{ij}}$ jointly. The omitted factors $\det(P_i)$ on the whole modes are known.

## 2. Sufficient conditions

One may work separately modulo each maximal prime power $\ell^a$ dividing $q-1$. For one such modulus consider every $j$ with a multiplicity nonzero modulo $\ell^a$. Require at least one of the following on each such factor, on each terminal comparison.

* $t_j=O(\log N)$. This includes small matrix sizes over arbitrarily large extension fields.
* On $U_j$ the trivial-line pairing calculation of [Torus](Torus.md) determines the determinant modulo this prime power. In particular a nonsingular alternating intertwining form suffices, and for odd primes a nonsingular symmetric one suffices. One can also use a line twist when its multiplier is included in the joint comparison. For twisted pairings require the intertwining test on the doubled word as in that note.
* A polynomially constructible covering action as in [Reduction](Reduction.md) is given for the induced maps. For this clause require either one covering coset per factor, or a polynomial list of **joint** choices across all factors using this clause.
* There are polynomially constructible source and target Pauli frames as in [Rigid](Rigid.md), matched as unordered sets by every genuine map on that occurrence. The exponent $b$ of the determinant read by the frame must be prime to $\ell$. Alternatively it suffices that each required $m_{ij}$ be divisible by the $\ell$-part of that exponent.

The conclusion is deterministic polynomial-time Turing reduction over $k$. These are tests on a bounded-degree algebra or concrete additional structures. No promise of an available determinant routine is being made.

## 3. Assembly

All designated maps on simple subquotients can be exposed inside the terminal comparison. An inclusion exposes a subspace and a projection exposes its quotient. At the target take the images under $P$. Every true comparison induces the intended actions. Conversely keeping the original equations excludes any extra comparison.

For small $t_j$ expose the column action of $r_j$ by left multiplication on $R$ and the first-column quotient. Exterior multiplication over $E_j$ followed by the norm gives a line with multiplier $z_j$. The constructions in [Section 1 of Torus](Torus.md) give polynomial dimension. In the form case use the transported form from the double word and its determinant or Pfaffian formula. For a multiplier line use the actual induced action on that line. The group construction supplies a determinant line for each allowed action, including the specified basis factors. In the Pauli case the line in a bounded tensor power supplies the indicated power of $z_j$ up to a known factor.

Choose a CRT exponent $e$ equal to one modulo $\ell^a$ and zero modulo the other maximal prime powers in $q-1$. For any line reading the power $z_j^b$ one needs an exponent $s$ with $bs=e m_{ij}\bmod(q-1)$. The condition in the last clause, or invertibility at $\ell$ in the other cases, gives it. Known constants are moved to the prescribed target value. Multiply powers of lines by binary multiplication maps, with the value on the final line fixed by a vector. Perform this for all three target products in the **same** query, trying all allowed joint choices. Every witness survives in a covering branch. Every successful branch has the required three primary values by the determinant identities. Query all possible primary triples, a constant number for fixed $q$.

The original terminal comparison is nonempty and its true determinant set is a translate of a subgroup. Every such translate is the product of its primary projections, since applying the CRT exponents to a subgroup shows that it contains all its separate components. Therefore it is legitimate to combine different primary answers. It would generally be incorrect to combine independent answers on the three modes at the same prime. Apply the stabilizer-chain assembly of [Exhaustion](Exhaustion.md) to finish.

In particular if all surviving natural simple modules are self-dual and the field has characteristic two, the symmetric or alternating test suffices on every one of them. For odd characteristic, self-duality alone determines all odd-primary components. The possible missing orthogonal signs are genuine issues in that argument. For a general tensor there may be large non-self-dual factors with no known efficiently constructible covering action or frame.
