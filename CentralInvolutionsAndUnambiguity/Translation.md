# Computing all translations of filtered equation spaces

For one background comparison see [Dvir, Oliveira and Shpilka](https://arxiv.org/abs/1401.3714) on shift equivalence of individual polynomials. Here the input is an explicitly represented **linear space** of equations. Its generators may mix under translation. We give a direct deterministic algorithm in a filtered representation, including in characteristic two.

## Linear transporter lemma

Let $F$ be an explicitly represented finite field of characteristic $p$. Take a filtration

$$
  0=V_{-1}\subseteq V_0\subseteq\cdots\subseteq V_D=V
$$

of finite-dimensional spaces over $F$. Suppose the additive group $A=\mathbb F_p^m$ acts by known linear maps $\tau_a$, with $\tau_{a+b}=\tau_a\tau_b$, and

$$
              (\tau_a-1)V_j\subseteq V_{j-1}.
$$

Generators acting on $V$ suffice, using matrix powers to evaluate a given element. Given subspaces $I,J\le V$, one can compute the empty set or an affine subspace over the prime field giving **all** $a$ for which $\tau_a I=J$. The time is polynomial in the explicit linear data and field bit length. No enumeration of $A$ is required.

**Proof.** Let $I_j=I\cap V_j$ and similarly for $J_j$. Check equal dimensions at each level. Start with every translation at level $-1$. Given a representative $a$ carrying $I_{j-1}$ onto $J_{j-1}$ and the space $H$ stabilizing $J_{j-1}$, work in $Q=V_j/J_{j-1}$. The images of $\tau_a I_j$ and $J_j$ in $V_j/V_{j-1}$ must coincide, since the action there is trivial. If they agree choose matched bases in the two spaces modulo $J_{j-1}$ with the same leading vectors. Write $u_i,v_i$ for these matched classes in $Q$. The new condition is exactly

$$
                   \tau_h u_i=v_i\quad\text{in }Q\quad\text{for all }i,\qquad h\in H .
$$

Indeed the map from either space modulo $J_{j-1}$ to the leading space is injective. The action of $H$ on $Q$ is defined because it stabilizes the denominator.

To solve the simultaneous vector problem, give $Q$ the induced filtration $Q_l=(V_l+J_{j-1})/J_{j-1}$ for $l\le j$. Suppose the current parameter set is $h_0+K$ and the equations hold modulo $Q_l$. Here $K$ is the stabilizer of the target tuple modulo $Q_l$ inside $H$. Initially take $h_0=0$, $K=H$, $l=j-1$. For $k\in K$ the list

$$
        ((\tau_k-1)v_i\bmod Q_{l-1})_i \ \in\ (Q_l/Q_{l-1})^{t_0}
$$

is additive in $k$, where $t_0$ is the number of matched basis vectors. In the product expansion the cross term acts by a difference on $Q_l$ and so lies in $Q_{l-1}$. This is therefore a linear map over the **prime** field, computable on a basis. Solve for its value to equal the list $v_i-\tau_{h_0}u_i$ modulo $Q_{l-1}$. This is precisely the required correction since $\tau_k$ acts trivially on the current errors modulo $Q_{l-1}$. Inconsistency rules out all transporters. Otherwise add a particular solution to $h_0$ and replace $K$ by the kernel. This kernel is the new stabilizer modulo $Q_{l-1}$.

Descend to $Q_{-1}=0$, then replace $a$ by $a+h_0$ and $H$ by the final $K$. Fixing the target tuple in $Q$ is exactly stabilizing $J_j$ among the available translations, by injectivity on the leading space. This proves the induction and the complexity bound. $\square$

## A sound recovery procedure for the unique maximum

Take the full product $S$ in [Periods](Periods.md) **before** imposing the parity and first-active tests. Include local forced wires separately in each row. Impose validity by separate local equations, with no global wire depending on several rows. Each row point has just one extension. The winning toggle is still a fixed translation on all these coordinates, since its two local assignments are fixed and all other rows are unchanged. Conversely any translation preserving the extended set projects to a period of the primary set. A period with zero projection is zero by unique extension. Hence the group of periods is exactly $\{0,t\}$.

Take squarefree binary polynomials filtered by degree, with translations acting by substitution. These satisfy the lemma since substitution changes a monomial by terms of strictly lower degree. For fixed $E\ge D\ge2$, generate consequences of the local quadratic validity equations through degree $E$ as in [Restriction](Restriction.md), then intersect with degree at most $D$. Denote this equation space by $I$. It contains the defining equations, and every member vanishes on the extended product. Thus its zero set is exactly that product. Any translation stabilizing $I$ preserves the zero set and is either zero or $t$.

**Theorem.** The linear transporter algorithm applied with $J=I$ either recovers the unique maximum and its output in deterministic polynomial time or reports inconclusive. In particular it succeeds whenever the actual toggle preserves the computed consequence space. A positive-dimensional stabilizer is a directly checkable test for success. No validation of a claim that a row is empty is required. One may run a fixed finite list of degree choices or a uniform polynomial family of polynomial-size filtered representations, provided each has the stated zero-set and projection guarantees.

For a concrete sufficient condition it is enough to derive on the winning row alone all linear equations of the line through its blank and native records, including their local wires. Use the sum of separately computed row spaces, with the constant coordinate identified. On that row its zero set consists of exactly the two points. If all affine linear equations of the line are available at degree one, and their multiples through degree $D$ are available in $I$, then $I$ on that row is the whole degree-$D$ vanishing space. Indeed change affine coordinates so that the line is the first axis. Every squarefree polynomial vanishing at both points has only monomials containing a coordinate off the axis, hence is generated by the corresponding linear equations within the degree bound. Affine substitutions in the Boolean function algebra preserve the filtration. The multiples are automatically included when using the iterative multiplication closure described in [Restriction](Restriction.md). The whole vanishing space is translation invariant under the toggle. The other rows are fixed pointwise by it, so their consequence spaces require no completeness.

The test is on equation spaces and differs from checking all translations of the solution set. A small system can have consequences whose bounded-degree derivations are unknown. The algorithm uses only the explicitly constructed spaces.

