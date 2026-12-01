# A common directed quotient limit in a parametrized family

**Theorem.** Fix the slice count $m$ and the number $s$ of family parameters. Over any explicitly presented finite field $k$, take any listed number of fixed-slice source tensors $X_1,\dots,X_t$. The endpoint dimensions agree within the input. Let $Y(v)$ be a tensor whose coordinates are given as polynomials in $v\in\mathbb A^s$, and let $U$ be a prescribed locally closed parameter set given by polynomial equations and inequations. Work over $\bar k$, and write $\pi$ for the quotient by the two special-linear endpoint actions. In deterministic polynomial bit time, decide whether there is a $v\in U$ such that
\[
\pi(Y(v))\in\bigcap_{i=1}^t\overline{\mathrm{SL}_m\pi(X_i)}.
\]
On yes instances output a common $v$ and one explicit Laurent slice arc for each source over compatible finite étale algebras with a shared nonzero sample algebra. On no instances output a polynomial-size Nullstellensatz identity in the family parameters and one auxiliary variable, using pulled-back polynomial relations of the source quotient images. The running time is polynomial for fixed $m,s$ in the dense tensor input, its field description, the listed number of sources, and the polynomial degrees and coefficient descriptions. The theorem permits both endpoint dimensions to grow through the rectangular embedding in the directed algorithm.

## Finite projection conditions for every family parameter

Use the polynomial parametrization $g(z)$ of the slice group with a dense cell in its image as in the directed algorithm, and let $r$ be its fixed number of variables. For each source $i$, maintain a finite list of endpoint-invariant circuits $f_{ij}$ with the degree and coefficient bounds of directed refinement. Set
\[
P_i(z)=(f_{ij}(g(z)X_i))_j,\qquad b_i(v)=(f_{ij}(Y(v)))_j.
\]
The list defines the approximate relation $b_i(v)\in\overline{P_i(\mathbb A^r)}$. An empty list imposes no condition. Expand the coordinates of $P_i$ and $b_i$ by truncated fixed-variable coefficient arithmetic. The number and bit length of displayed coefficients stay polynomial.

The direction projection enumeration applies uniformly to every possible $b_i(v)$. In fact, the moment-curve grid size and the list of $(r+1)$-tuples of forms are functions of the output count, the degree bound, and $r$. For every value of $v$, a tuple in the same list avoids the projective direction variety from that point. It follows that the approximate relation is equivalent to $\ell(b_i(v))\in\overline{\ell P_i(\mathbb A^r)}$ for every enumerated $\ell$. Eliminate the $z$ variables from the graph ideal for each projected image. A Gröbner basis in its fixed number of variables provides defining polynomials in at most $r+1$ image coordinates. Substitute $\ell(b_i(v))$ into each. The degrees and all displayed dense polynomial lengths remain polynomial. These conditions are equations in just the $s$ family parameters, even when the number of sources grows. Use a single explicitly computed grid field for the duration of the algorithm, fixing a large enough bound for all later rounds.

## Sample and refine

Solve the family equations and all the approximate projection equations with the fixed-variable sampler. The inequations $q_a(v)\ne0$ are encoded by $w\prod_a q_a(v)-1=0$ using one additional variable. The sampled $v$ is represented over a nonzero finite étale algebra. For each source, use the fixed-variable curve sampler to get one Laurent arc for the full $P_i$ and that value of $b_i$. Perform the curve computations by dynamic evaluation and retain one nonzero successful part of the approximate arc algebra. An empty list admits the constant identity slice arc. Each source computation starts from a quotient of the original sample algebra, without adjoining the arc coefficients from earlier sources.

If the approximate arc fails on a nonzero algebra factor, the directional witness procedure applied to that factor gives another polynomially bounded endpoint invariant $f$. For that source append the pair
\[
\big(f(g(z)X_i), f(Y(v))\big).
\]
Here the second entry is considered as a polynomial in the formal variables $v$, even though its failure was identified on one concrete algebraic sample. The pair is independent of all earlier pairs for that source. Indeed, if it were a linear combination, evaluating the polynomial in $v$ at the chosen sample and substituting the current Laurent arc into the polynomial in $z$ would give the required constant residue, since all earlier pairs are attained. This would contradict the new pole or wrong residue. The full pair space has polynomial dimension with $s,r$ fixed. Thus the total number of refinement rounds is polynomial. If a list becomes infeasible, it already proves impossibility for the original problem, because every true incidence satisfies every retained projection equation. The bounded-degree effective Nullstellensatz in $s+1$ variables yields the promised identity by Macaulay linear algebra.

If an arc verifies on a nonzero part, replace the current sample algebra by its quotient by the kernel of the map into that part. This retains exactly the sample factors witnessed by that particular arc algebra. Earlier arc algebras are restricted by base change to the smaller sample algebra, which preserves the existence of a witness over each surviving factor. If a failure triggers refinement, discard the current sample and start the next round. If every source passes, a nonzero common sample algebra survives, and for each source there is a successful arc algebra over it.

## Joint coefficient representation

The constructive output has polynomial length. Each successful arc algebra has polynomial dimension over the original grid field. The output consists of the shared sample algebra and a successful finite étale arc algebra over it for each source. While a compositum may have degree equal to a least common multiple of extension degrees, the algorithm keeps its input algebras as separate multiplication tables. The fiber product of the spectra is nonempty and finite étale, and the displayed circuits for the arcs are valid over that fiber product. Its factored description, together with the faithful structure map from the common sample algebra into each arc algebra, is the polynomial-size certificate. No expansion of the product algebra is needed.

[Uniform directed quotient comparison and bounded arcs](https://github.com/Dugongue/MathProofs/blob/e22f750/FiniteTensorOrbitsAndGraphFamilies/DirectionFinite.md) · [Uniform geometric sampler](https://github.com/Dugongue/MathProofs/blob/e22f750/GrochowDirectionalAndGraphClosures/UniformFiniteFields.md) · [Effective Nullstellensatz](https://doi.org/10.1090/S0894-0347-1988-0944576-7)
