# A prime extension gives a single exponential in the geometric deficit

Let $k=\mathbb F_q$ be fixed of characteristic two. A concise cube $T:X\times Y\to Z$ has side $N$. Suppose that over the algebraic closure the first two modes admit invertible contractions and the geometric border rank is $N$. Write
$$
             r=N-\max_{\lambda\in Z_{\bar k}^*}
                             \operatorname{rank}(\lambda T_{\bar k}).
$$

**Theorem.** All joint determinant triples attained by comparisons to any target can be found with ordinary TI decisions over $k$ in randomized **always correct** expected time
$$
                        q^{O(r)}\operatorname{poly}(N).
$$
The expectation is solely over the algorithm's random choices. The same bound includes query sizes. In particular $r=O(\log N)$ suffices for expected polynomial cost. The algorithm needs neither $r$ nor a certificate of border rank. As in [KernelList](KernelList.md), one can replace the border rank hypothesis by centroid dimension at least $N$.

The earlier geometric bound in [KernelList](KernelList.md) is deterministic but has the side length in the base of the exponential. The improvement is to choose a **much larger** auxiliary field. Its extension degree is a prime bigger than the input side. An invariant quotient of small dimension over this field can then be handled by a stabilizer chain with small steps over $k$. This avoids the cost of listing even one full vector orbit over the large field. The method uses the distinction between the original field and the field of comparison, related to the introduction of [OpenAI, *Adelic comparison for tensors and Hodge filtrations*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf). The argument uses only finite fields.

## 1. A small quotient over a large prime extension

Let $E/k$ have prime degree $p>N$. Let $M$ have dimension at most $N$ over $k$. Suppose a named system of tensors has an induced action on $M$.
For a comparison problem one can expose $M_E=M\otimes_k E$ with the action extended from $M$ and identity on $E$. Include a pinned $k$-basis of $E$ and the tensor product map. Give corresponding subspaces
$$
                   P\subseteq U\subseteq M_E,\qquad H=U/P
$$
over $E$ on the two objects. Require all remaining comparisons to respect them. Let $h=\dim_E H$ on the source.

**Lemma.** Assuming feasibility with the current marks, the action on the entire quotient $H$ can be prescribed by successive choices of at most $q^h$ candidates per step, with polynomially many steps and ordinary TI decisions. Every feasible choice has a completion obtainable this way. For automorphisms the identity path is a stabilizer chain.

**Proof.** Form the unital $k$-algebra
$$
                 R=\{a\in\operatorname{End}_k M:
                         a_E U\subseteq U,\ a_E P\subseteq P\}.
$$
Compute it by linear equations, ignoring any other constraints of the original system. Its radical $J$ and matrix factors
$$
                  R/J=\prod_i M_{b_i}(k_i)
$$
are computable by the fixed-characteristic finite algebra algorithms of [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). Every simple factor type occurs in $M$ since the action is faithful. Indeed lift a central factor idempotent modulo $J$ to an idempotent by taking a sufficiently large characteristic power of any lift. If that type were absent the idempotent would lower a composition series, making it nilpotent and hence zero. Thus $b_i[k_i:k]\le N$.

Now $k_i\otimes_k E$ is a field since the two degrees are coprime. The simple types of $R\otimes_k E$ therefore have dimensions $b_i[k_i:k]$ over $E$. The extended radical is nilpotent and the displayed quotient remains semisimple, so there are no other types.
The action on $H$ is a module for this extended algebra. Any simple type occurring there has dimension at most $h$. On restriction to $R$ such a simple is a direct sum of copies of the corresponding simple over $k$, of the **same numerical dimension** over $k$ as the extended simple had over $E$. Hence every simple $R$-factor of $H$ has $k$-dimension at most $h$. Compute an invariant flag with these widths by taking the layers $J^aH/J^{a+1}H$ over $k$ and using matrix units to split each into simple summands. In a matrix factor this amounts to taking a basis over its center field of the image of the first diagonal unit and applying the first-column units.

To obtain the corresponding target flag we only need a map in the enlarged linear problem. Compute the space $L$ of all $k$-linear maps $M\to M'$ whose extensions take $U,P$ into $U',P'$. If $g$ is a genuine feasible map then $L=gR$, since $g$ transports both subspaces onto their partners. Find a right generator of $L$ by taking a regular module generator modulo $LJ$ and lifting. Explicitly on $M_b(k_i)$ the first diagonal unit on the right cuts out a $b$-dimensional space over $k_i$. Take a basis $v_1,\ldots,v_b$ and sum $v_j e_{1j}$, then combine over factors. The image of this generator under identification with the regular module is invertible modulo $J$, hence any lift gives $g$ times a unit of $R$. Its induced map transports the computed flag exactly as every feasible comparison does. This use of the enlarged problem only identifies subspaces. Actual choices still use the original feasibility tests.

In flag order prescribe the image of each basis vector of a layer modulo the previous flag member. This costs at most $q^h$ trials. Refine each image down through a complete flag inside that previous member, whose map is already known. Each refinement costs $q$ trials. Empty quotients need no choices. The conditions are inclusions, quotients and vector pins. They can all be imposed on the $k$-spaces, even when the flag members are not $E$-spaces.
The compilation of [Operators, Section 3](Operators.md) and [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4) gives ordinary TI tests at polynomial overhead. Any genuine comparison meets a candidate in each trial, so greedy completion from a feasible prescription is sound. On the self identity path each prescription fixes the corresponding point or coset under the preceding subgroup. This proves the lemma.

## 2. One cyclic module and its successive images

Pass to commutative local multiplication tensors as in [KernelList, Section 1](KernelList.md). The first two invertibility hypotheses are only used there. Compute the algebra isomorphism determinant sets for local pairs as follows. The ordinary existence test for a unital comparison is itself a tensor-system test. Reject impossible pairs. For Frobenius factors use [Frobenius](Frobenius.md) directly.

Let $A$ now be a non-Frobenius local factor, $J$ its radical, $d=[A/J:k]$, $M=A^*$. Write $r_A$ for the local geometric deficit. We have $d\le r_A$. In fact over the closure the factor splits into $d$ conjugate factors. The socle of each has dimension at least two since formation of the annihilator of $J$ commutes with extension and the residue field splits. Each therefore contributes at least one to the deficit. As usual deficits add under direct products.

Take $E$ as in Section 1. The algebra $A_E$ remains local, with radical $J_E$ and residue the field $(A/J)\otimes_k E$ by coprimality. Choose $\lambda\in M_E$ outside $J_E M_E$. Put
$$
     L=A_E\lambda,\qquad t=\dim_E(M_E/L),\qquad
     U_i=L+J_E^i M_E\quad (0\le i\le s),
$$
where $J^s=0$ and $J^0=A$. Here the action is $(a\lambda)(x)=\lambda(ax)$. Thus $t$ is exactly the deficit of the chosen product pairing and $t\ge r_A$.

Suppose we have already prescribed that $U_i$ maps to a particular target subspace $U'_i$, for the dual action $m_\phi=(\phi^{-1})^*$ of a unital algebra comparison $\phi$. Start with $U_0=M_E$. Then
$$
         P_i=J_E U_i=J_E L+J_E^{i+1}M_E\ \subseteq\ U_{i+1}
$$
has **known** target $P'_i=J'_E U'_i$. Moreover for $i<s$,
$$
               \dim_E U_i/P_i\le d+t\le2t .
$$
Indeed $L/J_E L$ has dimension $d$ as the top of a nonzero cyclic module over a local ring, and $U_i/L$ has dimension at most $t$.

Apply Section 1 to prescribe the map on $U_i/P_i$. This determines $U'_{i+1}$ as the preimage of the prescribed image of $U_{i+1}/P_i$. Feasibility implies this is an $E$-subspace, since the actual dual comparison is extended from $k$. All earlier choices remain in place. Continue to $i=s-1$. We have now transported the entire flag down to $L$, even though its partner was never guessed from a list. We also know the induced maps on every $U_i/U_{i+1}$ and the image of $\lambda$ modulo $J'_E M'_E$ by the step at $i=0$.

The dual action is imposed by evaluation, the ideal actions by multiplication, and all scalar extensions are just tensor products with a pinned vector space. The dimension cost is polynomial in $p,N$. The prescription is valid for any feasible prefix, since at the next step the required pair of subspaces already has known source and target.

## 3. Why this determines the determinant

Use fixed dual bases of $M,M'$ and extend them to $E$. At the end of a feasible path let $L'$ be the identified image of $L$.
Choose $\lambda'\in L'$ lifting the prescribed image of $\lambda$ modulo $J'_E M'_E$. This is possible by feasibility. In fact
$$
                      m_\phi\lambda=u\lambda',\qquad
                         u\in 1+J'_E
                   \tag{1}
$$
for every comparison on this path. To see it, $m_\phi\lambda$ generates $L'$ and has nonzero image in $M'_E/J'_E M'_E$. Any two representatives in $L'$ with that same image differ by an element of $J'_E L'$ since the map on the simple top of $L'$ is nonzero and therefore injective. This proves (1).

On $L$ form the nonsingular symmetric pairing
$$
                   B_\lambda(a\lambda,b\lambda)=\lambda(ab).
$$
It is well-defined by the annihilator of $\lambda$ and is perfect by the definition of the dual action. Compute its matrix by taking any lifts of the chosen basis of $L$ to $A_E$. Use the analogous construction on $L'$ with $\lambda'$. On the target replacing $\lambda'$ by $u\lambda'$ as generator changes the pairing to
$$
                 B_{u\lambda'}(x,y)=B_{\lambda'}(u^{-1}x,y).
$$
Its determinant is unchanged because $u^{-1}$ acts unipotently. Now $m_\phi$ takes $B_\lambda$ isometrically to $B_{m_\phi\lambda}$. Hence
$$
              \big(\det_E(m_\phi|_L)\big)^2
                  =\det B_\lambda/\det B_{\lambda'} .
$$
In characteristic two this determines the determinant uniquely, with square root computable by Frobenius. For the other layers use the prescribed maps of Section 2, viewed over $E$. Multiply the determinants including the fixed adaptation factors from the chosen bases of the full spaces to the layer bases. This gives $\det_E m_\phi=(\det_k\phi)^{-1}$ in the original extended dual bases. The answer belongs to $k$, since the comparison was required over $k$ throughout.

## 4. All determinant values and running time

Use an identity path on the source, taking the same $U_i$ at both ends and identity prescriptions in each application of Section 1. For every feasible next choice following earlier identity choices, complete it greedily through the **entire** remaining procedure and record its determinant. These choices include the images of a point, or of a vector modulo a subspace whose image is already known. Thus, in the subgroup respecting all preceding identity choices, the completed comparisons give representatives modulo the next point stabilizer. No explicit lift to the original comparison matrices is necessary. The terminal stabilizer has determinant one by Section 3, applied to the same path as the identity. By removing representatives successively we conclude that the recorded determinants generate the entire determinant subgroup. Compute it by multiplication inside $k^\times$. One completed cross path translates this subgroup to the full determinant set for an isomorphic target factor. With $p$ polynomial in $N$, the total cost is $q^{O(t)}\operatorname{poly}(N)$, since there are polynomially many steps and only polynomially many steps per completion. The number of trials adds along a stabilizer chain because only the identity path requires exploring all its immediate alternatives.

Return from local factors to global algebras and to raw inputs by [Frobenius, Section 4](Frobenius.md), including all permitted permutations of isomorphic factors, unit multiplications and coordinate changes.

To see the expected bound, choose a prime $p$ between $N^2+2$ and $2(N^2+2)$ by trial division and Bertrand's postulate. Use a random monic irreducible polynomial of degree $p$ over $k$ to construct $E$. Rejection sampling monic polynomials takes polynomial expected time. Indeed $(q^p-q)/p$ are irreducible since every element of the degree-$p$ field outside $k$ has degree $p$, and one can check that the candidate divides $x^{q^p}-x$ and the absence of a linear factor by modular powering and gcd. These two tests suffice since $p$ is prime.

In each non-Frobenius source factor choose $\lambda$ uniformly outside $J_E M_E$ by rejection. Some minor of the generic product pairing of size $\dim_k A-r_A$ is a nonzero polynomial of degree at most $N$. The random evaluation bound gives
$$
                     \Pr(t>r_A)\le 2N q^{-p},
$$
where the factor two covers conditioning on the top being nonzero. This calculation does not require knowing that minor. Even on failure we have $t\le N$ and the procedure remains correct. Thus the expected cost is $q^{O(r_A)}\operatorname{poly}(N)$ because the exceptional contribution is at most $2N q^{-p+O(N)}\operatorname{poly}(N)$. Summing over polynomially many comparisons with $r_A\le r$ proves the theorem.

For a deterministic variant given any prime extension of polynomial degree greater than $N$ and a functional outside the radical multiple of each dual, the cost bound with the observed $t$ holds unconditionally. The randomized choice above avoids needing an algorithm for finding a maximum-rank functional on the generic pencil.

The prime degree ensures that the linear action on a small quotient can be recovered with small steps. It does not eliminate the determinant sign left by the perfect pairing in odd characteristic. See [Spin](Spin.md) for the orthogonal obstruction there. For a third contraction deficit as large as $N^\epsilon$ the reduction question still retains the full problem by [TwoSocle](TwoSocle.md).

