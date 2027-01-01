# Universal comparison of weighted graph and tensor symmetries

Combine [the cut construction](Comparison.md) for the universal $\Sigma^0_2$ preorder $U$ with the graph family $G_m$ and tensor family $T_m$ of [the orbit construction](Orbits.md). The graph, tensor, stabilizer generators and true orbits at a given size will all be identical across parameters. The only change will be a scalar in the rule assigning weights.

Use the same sets $A_k,S_a$ and interpolating polynomials $p_m$ as in the cut construction, with special sizes now given by $m_0=2$ and $m_{k+1}=2^{m_k^2}$. This larger spacing pays for the complete automorphism sum at every earlier special size.

Choose two vertices of the fixed backbone path. Put $y=1$ at the first, $-1$ at the second and zero elsewhere. Let $v$ range over all centered vectors vanishing on those two vertices, parametrized by $N-3$ free coordinates. For a real parameter $T$ set

$$
u=y+p_m(T)v,\qquad
c=\frac{1}{2^N(1+\|u\|^2)},\qquad
W=\frac{J+c uu^\top}{N}.
$$

For each nonnegative integer $a$, let $L_a$ be the language of $(1^m,v,Y)$ with $m\ge 2$ and $Y=Z_{G_m}(W)$ at $T=a$, using the free coordinates as inputs. Equivalently use the sum over the full tensor stabilizer modulo scalars. The joint test including $T$ belongs to real parallel polynomial time by explicit parallel summation. For every real $T,v$ the vector $u$ is centered and nonzero. All weights are symmetric positive semidefinite doubly stochastic of rank two and satisfy $|NW_{ij}-1|<2^{-N}$. Each fixed-size test is a smooth real graph, since the denominator stays strictly positive.

**Claim.** The relation $a\ U\ b$ is equivalent to efficient verification of $L_a$ with adaptive membership queries to $L_b$, simultaneously for deterministic, existential, universal and existential-then-universal real verifiers. This holds with either uniform machines or nonuniform polynomial-resource trees. In the deterministic and existential cases one may additionally use any fixed finite list of $\mathrm{NP}_{\mathbb R}$ oracles, including graph and real tensor isomorphism. Comparison and recognition of efficient verification without the target oracle are both $\Sigma^0_2$-complete, subject to the permanent lower bound in [Everett's Theorem B](https://github.com/samueleverett01/NP_R-neq-PAR_R/blob/0dbcbbdf59adf6654c0d6611792e5c18ed4878a0/main.pdf).

**Proof.** At $p_m(a)=0$ the sum is the known constant $2^{m^2}(1+c)^2/N^N$, because both marked positions are fixed by every permutation and all other entries of $u$ vanish. When $S_a\subseteq^* S_b$, use direct computation at the finitely many exceptional sizes, the constant test when inactive and an identity query otherwise.

When $S_a\setminus S_b$ is infinite, take its sufficiently late special sizes $m$. Then $p_m(a)=1$ and $p_m(b)=0$. The target oracle disappears at polynomial cost. All nonspecial sizes and size $m$ use the constant test. At any earlier special size $r$ direct enumeration uses $2^{r^2}\operatorname{poly}(r)$ operations, polynomial in $m$. No later special size is accessible. Eliminate additional existential oracles, when present, by the guessed transcript and universal check of negative answers. This leaves a verifier with at most one existential block followed by one universal block, padding absent blocks with zero coordinates.

It remains to extract a permanent graph verifier from the resulting graph verifier at size $m$. In the orbit construction all vectors $v_0$ used in the first interpolation vanish on the two backbone positions, since the balancing entry uses the leaf. Evaluate the active sum on $v=\lambda v_0$ for $N+1$ distinct positive integer values of $\lambda$. The two fixed positions contribute independent factors, so

$$
\frac{N^N}{(1+c)^2} Z_{G_m}(W)
=Z_{G_m}(J+c\lambda^2 v_0v_0^\top),\qquad
c\lambda^2=\frac{\lambda^2}{2^N(3+\lambda^2\|v_0\|^2)}.
$$

The last parameter is strictly increasing in $\lambda>0$. Thus the right side gives enough samples of a polynomial of degree at most $N$ to evaluate it at parameter one. This recovers the exact $F(v_0)$ needed in the permanent extraction. All requested values are fixed by the matrix input. Guess them together with the existential certificates, check their graph predicates with independent universal blocks and check the recovered permanent against the proposed value. The unique true answers give completeness, and a false answer fails its graph predicate. Concatenating the polynomially many blocks of each type gives a polynomial-resource existential-then-universal verifier for the permanent graph on infinitely many sizes, contradicting the stated lower bound.

Without the target oracle, finiteness of $S_a$ is necessary and sufficient by the same proof. The universal preorder and its complete lower cone therefore give both completeness assertions. These results concern weighted aggregation over isomorphisms of fixed objects with themselves.

## The whole hierarchy and adaptive comparisons

The two universal comparison constructions admit a simultaneous strengthening. Use the ordinary version of the universal polynomial family or the weighted graph and tensor family above. Allow a verifier with any fixed number of unrestricted real quantifier blocks of polynomial total length. Inside the terminal tree allow all of the following at once.

* Arbitrary bounded-arity scalar gates and predicates definable in a common o-minimal expansion of the real field, which may vary with input length.
* Polynomially many adaptive queries to the target and to a fixed finite menu of auxiliary real polynomial hierarchy languages, including real tensor isomorphism, graph isomorphism and real algebraic feasibility.

Keep the explicit query cost and polynomial resource bounds. The comparison relation is still exactly $U$ in both constructions, and recognition without the target remains $\Sigma^0_2$-complete. This conclusion uses [the quantifier theorem and the degree-component lower bound](Quantifiers.md). It holds even if the auxiliary languages have nonuniform polynomial-resource tests with a fixed block bound and bounded gate arity in the same structure. In that version require one common structure for all tests encountered at a given outer input size.

To prove this, at a separating length remove the target oracle deterministically as before. For each setting of the outer quantified variables, guess the entire adaptive answer transcript in a new existential block. Run the tree on these answers and demand acceptance. Each auxiliary answer asserts a quantified formula or its negation. Flip quantifiers for negations and pad with dummy blocks to a common alternating pattern. Formulas for all answers can share the same block pattern, with independent tuples. For conjunction this follows by induction, since both existential and universal quantification distribute across conjunctions on disjoint variables over nonempty domains. The choice of query and polarity depends only on the already fixed transcript, input and outer variables. A terminal tree can replay the transcript and dispatch the padded tests according to those data. No strategy for guessing answers is used outside its quantifier scope. For a true transcript the checks hold, and any erroneous transcript fails at its first error.

This costs polynomial resources and adds only a constant number of blocks. For the weighted construction, guessing the interpolation values takes one further block, and the graph tests for these values combine by the same rule. Thus either negative comparison would give fixed-block bounded-arity tests for the permanent graph along infinitely many increasing sizes. The quantifier theorem excludes this. All positive comparisons already hold deterministically. The same proof with no target gives recognition. The arithmetic conclusions concern the integer indices of these families, so no encoding of arbitrary definable gates as finite strings is needed.

The argument applies also to the local graph tests for the centered polynomial $F$ in [the orbit construction](Orbits.md). In fact, even a weak or strict threshold on a nonempty open patch forces the block-plus-arity lower bound of [the quantifier theorem](Quantifiers.md), by the polynomial-cost border extraction there and in the orbit construction. Substitution of the centered rank-two weights preserves the inequality direction because the normalization is positive. Since $N$ grows polynomially in $m$ and $N\ge m$, the same asymptotic bound holds with $N$ in place of $m$.
