# A change of one quantifier over observations

View binary tapes $C$ as integers with infinitely many binary digits written low bit first. Addition and subtraction at depth $j$ are modulo $2^j$. Write $\ell$ for fair probability. A reply $s:C\to C$ is measurable for its completion. Take a test on

$$
(z,x,s(x),y,s(y))
$$

with parameter tape $z$. Success must hold almost surely for each permitted law of $(x,y)$. All laws have both marginals $\ell$, so the answer depends only on the equivalence class of the reply modulo null sets. We ask for existence of a reply.

**Theorem.** The exact parameter classes are as follows. Each column allows any effective sequence of the indicated basic conditions. The lower bounds already work with constant replies.

| Laws | Countable intersection of open conditions | Countable union of closed conditions |
|---|---|---|
| The single shift $y=x+1$ | $\Sigma^1_1$ | $\Sigma^1_1$ |
| All shifts $y=x+h$ | $\Sigma^1_1$ | $\Sigma^1_2$ |
| All couplings of fair marginals | $\Sigma^1_1$ | $\Sigma^1_2$ |

Here $\Sigma^1_1$ means existential real quantification over an arithmetic test, and $\Sigma^1_2$ adds a universal real after the existential one. The opens are enumerated cylinder unions and the closeds are complements of such opens. A program index can be included as a finite prefix of $z$ to use one universal test in each column.

## Upper bounds

A reply has a Borel representative given almost everywhere by a converging sequence of finite clopen tables. Approximate its first $j$ bit sets by cylinder unions with total error below $2^{-j}$, padding by zeros. Such approximations exist by closure under complements, countable unions by truncation, and null modifications. The probability of any error after stage $m$ tends to zero. Conversely use the limit where it exists and zero elsewhere. Convergence almost everywhere and the resulting cylinder probabilities of $(x,s(x))$ are arithmetic in the sequence. Indeed convergence and a prescribed prefix are fixed arithmetic conditions on the input. Their masses can be described using number quantifiers by evaluating clopen masses and passing through a fixed finite number of countable unions and complements. At a union take increasing limits of finite subunions, distributing finite intersections at the preceding level and using inclusion and exclusion. Equivalently one may take summably accurate tables as codes, with explicit bounds on successive disagreement probabilities.

Let $\lambda$ be this law of $(x,s(x))$. Self-couplings of $\lambda$ are exactly the lifts of couplings of $\ell$, since both sampled pairs lie on the representative's Borel graph almost surely. In the shift version also require $y-x$ constant almost surely. With one prescribed shift, success has an arithmetic mass test by the preceding argument. In general a counterexample is a real code of consistent finite cylinder weights for a coupling with positive failure probability, and a shift if required. All checks are arithmetic given those codes. Consistent cylinder weights yield a law, for instance by recursively partitioning a unit interval into subintervals of the given lengths. This proves the second-column upper bound.

In the first column failure is a union of closed pieces. For a fixed piece $F$ take decreasing clopen approximations $F_j$ depending on length $j$ prefixes, by processing just the first $j$ exclusion steps and cylinders of length at most $j$. Existence of a coupling charging $F$ is equivalent to the following arithmetic assertion. For some rational $q>0$ and every $j$, a finite rational probability table on the two depth-$j$ prefix spaces puts at least $q$ on $F_j$ and has both marginals within $2^{-j}$ in total variation of the corresponding marginals of $\lambda$. For shifts also require support where $y-x$ has one common residue modulo $2^j$.

To prove necessity, round a finite projection with slack in $q$, keeping the same support. For sufficiency pass to a diagonal subsequence on every fixed prefix space, including the shift residues if applicable. Finite-dimensional compactness gives consistent limits with exact marginals, supported on one shift in the shift case. Every fixed approximation retains mass at least $q$ by nesting, hence so does $F$. All closed pieces are tested by number quantifiers. Only the initial real for the reply remains existential.

## Lower bounds

Requiring $s(x)=s(y)$ forces a constant almost surely under the single shift and hence under either larger family. For each bit its one-set is invariant modulo null sets. The shift permutes cylinders of each fixed length transitively, so the set meets each cylinder in the same proportion as the whole space. Clopen approximation makes its mass equal to its square. Countably many bits now give one constant tape $b$.

Every analytic assertion is existence of a path in a tree of finite integer sequences with effective finite tests relative to the parameter. Put the arithmetic matrix in prenex form, supply each existential number by a function of preceding universal numbers and reject violations detected in bounded time on the current prefixes. This gives the path representation and makes the negation of an analytic predicate well-foundedness of such a tree.

Code a path in $b$ by runs of ones terminated by zeros. Require equality of replies and no finite path violation, both closed requirements. Require also infinitely many delimiters, an effective intersection of opens. For the union-of-closed version replace this last test by the open requirement that $x$ has its first zero after some $n$ ones and $b$ has at least $n$ zeros. Every $n$ has positive probability and the all-ones input is null. An open intersected with a closed set is a union of closed cylinder restrictions. This proves all the analytic lower bounds.

Finally take an arbitrary assertion $\exists b$ such that the tree $T(z,b)$ is well founded. Require equality of replies, and require that $y-x$ does **not** code an infinite path of this tree with $b=s(x)$. This is a countable union of closed conditions by the delimiter and finite violation rules. A valid $b$ works against every coupling. Conversely a single infinite path with code $h$ would violate the condition almost surely under the shift by $h$. This proves both remaining lower bounds. Strict separation follows by diagonalizing the universal analytic relation, whose complement is in the second class and cannot be analytic.

[Games](Games.md) changes the experiment further by allowing independently addressed fibers and arbitrarily many moves.
