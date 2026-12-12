# Singular labels of independent cubes

Let $T:X\times Y\times Z\to k$ be a trilinear form on spaces of dimension $n$ over a fixed finite field $k=\mathbb F_q$. Write $M_x=T(x,-,-):Y\to Z^*$. A label is a nonzero $x\in X$. Its comparison image is $gx$ for a comparison
$$
                   T'(gx,hy,jz)=T(x,y,z).
$$
A frame means an ordered basis in each of $X,Y,Z$, with the comparison acting on all basis vectors. A singular label has singular $M_x$.

**Theorem.** At every singular label there is a deterministic finite tree of choices. Every leaf either fails or supplies a frame. The tree and results transport exactly, with a natural bijection of choices under each comparison. The running time to list them is $C_T(x)\operatorname{poly}_q(n)$ where $C_T(x)$ counts nodes, and a single branch may be followed in polynomial time on **every input**. Put $C_T(x)=1$ on nonsingular labels. Call a singular label marked when even one branch fails.

For independent uniform entries, every fixed nonzero $x$, and every fixed positive integer $p$,
$$
 \mathbb E C_T(x)^p=O_{p,q}(1),\qquad
 \mathbb E\big[C_T(x)^p\mathbf{1}_{x\ {\rm marked}}\big]
                             =O_{p,q}(q^{-n}).
 \tag{1}
$$
Consequently the expected cost in polynomial units over **all marked labels** is bounded even under changes of basis chosen after seeing the source. The expected cost of listing all trees on a fixed or independently sampled half-dimensional subspace is $O_q(q^{n/2})$ in these units.

This strengthens the local construction in [Tape](Tape.md) from one specified corank to **all singular slices**. It uses the kernel walk suggested in the parallel work on nonsingular labels, followed by disjoint sums and four pencils. In contrast to the inverse transfer in [LinearLaw](LinearLaw.md), the elementary transfer here uses columns indexed by short chains of mutually incident vectors. Every fresh coordinate in an aggregate has its own uniform summand. It is important that the same summand can be forbidden by multiple incidences, a point related to the distinction between shared indices and separate wires in [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). For context on average-case isomorphism and the special-linear question see [Li, Li, Qiao, Tao and Wang](https://arxiv.org/abs/2604.00591v2) and [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). This lemma is about pointed comparison. Matching an unknown label is an additional problem.

## 1. The tree

Work with $n$ sufficiently large. Smaller $n$ can use an immediate failure leaf with constants in (1) adjusted. Start at $x_1=x$ and generate 25 triples, moving through
$$
                      x_i\ \to\ y_i\ \to\ z_i\ \to\ x_{i+1}.
$$
Stop at $z_{25}$. A step chooses any nonzero vector in the next space for which the two consecutive vectors contract $T$ to the zero covector on the remaining space. Require independence from the previous vectors in the same space. If no independent continuation exists the node is a failure leaf.

Each kernel being searched is nonzero. This holds initially by singularity, and subsequently by the preceding incidence and equality of the two matrix dimensions. Testing the span condition takes linear algebra. For enumeration even all vectors rejected as dependent cost only a constant depending on $q$, since at most 25 earlier vectors occur in any one space. A single arbitrary legal choice can be made without enumeration.

For a complete chain take
$$
              H=\ker T(x_1,-,z_1)\le Y.
$$
Require a hyperplane. Divide $x_2,\ldots,x_{25}$ into eight consecutive triples, and let $u_i$ be their respective sums. Put
$$
            A_i=M_{u_i}:Y\to Z^*,\qquad B_i=A_i|_H.
$$
For $1\le l\le4$ take the ordered coefficients by $l$ and degree of the four polynomials in the formal variable $t$ with values in $Z$,
$$
                  v\ \longmapsto\
          \det[\,B_{2l-1}+tB_{2l}\mid v\,],\qquad v\in Z^* .
$$
Use one choice of bases of $H,Z^*$ throughout. Require the coefficients to span $Z$. Use the first independent coefficients as a basis, including every common nonzero scalar multiple as a final choice. A basis change contributes only one common determinant factor by multilinearity. Thus this list of bases is intrinsic as a set. Formal coefficients can be computed in polynomial time, for instance by interpolation over an extension of polynomial size.

Require the stack of the **full** $A_i$ to be injective on $Y$ and the flattening $X\to Y^*\otimes Z^*$ to be injective. Otherwise fail, as also on any earlier failed test. Take the echelon basis of the image of the stack in the coordinates of the chosen $Z$ basis, pulling it back to $Y$. Then use the echelon basis of the flattened image to obtain the basis of $X$. This avoids having to choose a complement of $H$. All steps give the stated transport property. In particular when the source label is singular and unmarked one can try all its branches and **only one arbitrary branch** on the target at the proposed label. Every comparison taking one label to the other is recovered by matching the complete arrays in the frames, since the inverse image of that target branch is among the source branches. If the target label is nonsingular or the chosen branch fails, there can be no such comparison.

## 2. Incidence costs and uniform conditional moments

For any prescribed independent prefix with $r$ steps, the incidence equations have rank at least
$$
                                rn-O(1).
 \tag{2}
$$
Choose coordinates on each space beginning with the prescribed vectors. Each edge sets to zero a line of entries varying the third coordinate. Outside the prescribed indices in the free coordinate the lines are disjoint. There are at most $q^{rn}$ choices of the prefix for given $x_1$. Thus the expected count of prefixes at each depth is bounded.

We need the following stronger observation. Fix subspaces $U_X,U_Y,U_Z$ of bounded dimensions containing the root in $U_X$. Condition on any consistent set of homogeneous linear equations on entries with at least two slots among these subspaces, using bases extending them. Then
$$
                           \mathbb E[C_T(x)^p\mid\text{equations}]
                                            =O_{p,q}(1)
 \tag{3}
$$
with additional dependence on the fixed dimension bound.

Indeed count $p$ ordered prefixes, ignoring any required tests other than incidences and nonzero vectors. Branches of the final scalar choice give a bounded factor. Traverse the lists in order and start from the three prescribed subspaces. Each time a new vector extends its current space, call the step fresh and extend that space. If $b$ steps are fresh, the number of choices is at most $q^{nb+O_{p,q}(1)}$, since all other choices lie in spaces of bounded dimension. For each fixed choice extend the initial bases in this order. Each fresh step sets entries to zero with the fresh vector in one slot, its nonzero predecessor in another and arbitrary coordinates beyond the final enlarged spaces in the third. These give $n-O_p(1)$ independent equations per fresh step. For steps varying different slots the rows use disjoint blocks, as exactly one coordinate is outside the enlarged spaces. For the same varying slot the pairs of vectors are independent as tensors, since each uses a new basis vector absent in all earlier pairs. The equations also have zero intersection with the initial equation span since the fresh vector lies outside the initial spaces. Counting proves (3), and without conditioning gives the first estimate of (1).

If a prefix fails to continue at a singular label, some nonzero kernel vector is dependent on previous vectors in the next space. Sum over the bounded list of such witnesses for each prescribed prefix. There are at least $n-O(1)$ further independent equations in addition to (2). Indeed the last prefix vector is fresh and the proposed dependent neighbor is nonzero. No preceding edge on the same two spaces used that fresh vector. Restrict the remaining slot outside all prescribed vectors as above. Applying (3) conditional on all these incidences shows that the expectation of $C_T(x)^p$ times the indicator of any such failure is $O_{p,q}(q^{-n})$.

## 3. The complete chain

Fix the chain and condition only on its incidences. In bases beginning with the prescribed vectors the entries are still independent uniform except for the prescribed zeros. With rows and columns indexed by $Y,Z$, slice $x_i$ has row $i$ zero and, if $i>1$, column $i-1$ zero. Every slice has the 25 positions $(j,j)$ zero for $1\le j\le25$. These are all the restrictions. A zero functional $T(x_1,-,z_1)$ costs $n-1$ more equations, also handled by (3). Hence we may assume $H$ is a hyperplane.

The eight aggregate matrices are independent of the first slice. At a position outside the 25 common zeros, at most two of the three summands in any aggregate are forced to vanish. All eight aggregates therefore have independent uniform entries outside those common zeros, jointly. For any fixed $H$, probabilities of bad events in these matrices are at most $q^{200}$ times their probabilities for eight unrestricted independent uniform matrices.

Under the unrestricted law the $B_i$ are independent uniform $n$-by-$(n-1)$ matrices. As in [Tape, Section 1](Tape.md), failure of the coefficient span has probability at most
$$
                        q^n(C_q n q^{-n})^4 .
$$
Indeed such failure requires a nonzero $v\in Z^*$ for which the four square pencils after projection modulo $kv$ are singular over $k(t)$. Each has probability at most $C_q n q^{-n}$ by the square pencil estimate there. The stack of the $A_i$ fails injectivity with probability at most $q^n q^{-8n}$. The flattening failure under the chain incidences has probability at most $q^{n-(n-25)^2}$, by testing each nonzero first vector against entries outside the prescribed second and third indices.

Thus conditional on the incidences the probability of failure with a genuine hyperplane is at most $q^{-3n+O_q(\log n)}$ for large $n$. Cauchy–Schwarz with (3) at exponent $2p$ bounds the weighted conditional expectation on this event by $O_{p,q}(q^{-n})$. Summing over all prescribed complete chains costs only a bounded factor by (2). This proves the second assertion of (1), including branches missed by any particular deterministic rule for single-path traversal.

## 4. Costs on subspaces and their limitations

If $A\le X$ and $B\le X'$ are subspaces of dimensions adding up to more than $n$, then every first-mode comparison $g$ has a nonzero $x\in A$ with $gx\in B$. In a method treating the nonsingular labels too one can therefore list all frames on $A$ and test a single branch on each label of $B$, handling marked labels separately. On the singular part, (1) bounds the total expected cost of listing trees on a fixed $A$ by $O_q(q^{\dim A})$ in polynomial units. The same holds if, after an arbitrary source basis change, an independent uniform subspace is used. The target cost for branch generation is always $O_q(q^{\dim B})$ in these units. These are frame generation costs, excluding any processing of collisions or separate comparison procedures for marked labels.

For a subspace $A$ selected after seeing the source, with **no** randomization, the uniform estimate obtained directly here is
$$
                  \mathbb E\max_{\dim A=b}\sum_{0\ne x\in A} C_T(x)
                                  \le q^{b+O_q(\sqrt n)} .
$$
Indeed over all nonzero labels in all modes let $r$ be the largest kernel dimension. A tree has at most $O_q(q^{74 r})$ nodes. For every $s\ge1$ a union bound over labels and over $s$-dimensional kernel subspaces gives $\Pr(r\ge s)\le O_q(q^{n-s^2})$. Summing the tail starting at $2\sqrt n$ proves the estimate.

## 5. A sharper bound for the first step, simultaneously on all subspaces

Here is a separate estimate on the first generation. For every fixed positive integer $p$ there is a constant $D_{p,q}$ such that with probability $1-q^{-\Omega_{p,q}(n^2)}$,
$$
              \sum_{0\ne x\in A}|\ker M_x|^p
                       \le D_{p,q}\,q^{\dim A}
                       \qquad(\dim A\ge n/3).
 \tag{4}
$$
This holds simultaneously for all $A$ and all three modes. It also gives a constant bound on the expectation of the maximum normalized sum by the trivial upper bound $q^{pn}$. Thus even high moments of the first branching cost admit full uniformity. This does not provide the same estimate for the entire tree.

First note a rank fact. Suppose there are at least $q^{n/4}$ pairs of nonzero vectors $(x,y)$ with both projections having fibers of size at most $q^{n/64}$. Then $x\otimes y$ over these pairs span dimension at least $c_q n^2$ for some $c_q>0$. Indeed split the current collection by a hyperplane on the $x$ side. A uniform linear functional is zero on a proportion $1/q$ in expectation. The variance of this proportion is at most $(q-1)q^{n/64}$ divided by the collection size because evaluations on independent pairs of first vectors are independent. Thus while the size is at least $q^{n/8}$ a hyperplane exists keeping between $1/(2q)$ and $3/(2q)$ of the pairs. The discarded pairs span at least $n/16$ dimensions modulo the hyperplane tensored with $Y$, since their second vectors span at least that many by the fiber bound. Recurse on the retained pairs in the hyperplane. There are $\Omega_q(n)$ such steps, proving the rank fact.

Outside a probability $q^{-\Omega_p(n^2)}$ all nonzero contractions in all modes have nullity at most $r=\lfloor n/(128p)\rfloor$ by the tail above. For a subspace $A$ of dimension $b\ge n/3$ take the collection of tuples
$$
                     (x,y_1,\ldots,y_p),\qquad
              0\ne x\in A,\quad
              y_1,\ldots,y_p\text{ independent in }\ker M_x .
$$
If its size is at least $D q^b$ for a large constant $D$, greedily select
$t=\lfloor c_q n^2/(2p)\rfloor$ ordered tuples for which **all** $pt$ pairs $x\otimes y_j$ are independent. At each stage there are at least $Dq^b/2$ choices. Otherwise for at least $Dq^b/2$ blocked tuples the previous span contains $x\otimes y$ for some nonzero $y$ in the corresponding $p$-space. There are at most $q^{pr}$ tuples per first vector. Selecting one such pair per blocked first vector gives at least $q^{n/4}$ pairs. The second projection has fibers of size at most $q^r$ by the nullity bound in that mode. This contradicts the rank fact.

For a fixed $A$ the expected number of sequences with the stated independence is at most
$$
                          q^{(b+np)t} q^{-npt}=q^{bt}.
$$
Indeed independence gives $npt$ independent contraction equations. Markov and a union bound over at most $q^{n^2}$ subspaces prove the required tail on tuple counts upon choosing $D$ large. When a kernel has dimension at least $p$, its ordered independent $p$-tuples number at least $\prod_{i\ge1}(1-q^{-i})$ times its cardinality to the $p$-th power. Smaller kernels contribute at most $q^{p^2}$ per label. This proves (4).
