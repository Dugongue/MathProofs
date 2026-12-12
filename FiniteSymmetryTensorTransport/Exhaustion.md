# Exhausting small representations before the determinant test

**Informal result.** Fix $k=\mathbb F_q$, a word degree $d\ge2$ and $b=\max(2,\lceil C\log_2(N+2)\rceil)$ for a fixed $C>0$ and the original input length $N$. There is a deterministic polynomial-time Turing reduction of simultaneous determinant recovery to ordinary TI and to determinant recovery on the following residual comparisons. These are the original tensors with polynomially many explicitly described additional restrictions. Every residual comparison passed an ordinary TI feasibility test.

For the source with its restrictions, let $R$ be the truncated word algebra of Section 1 of [the pairing argument](Torus.md), in the **original variables**, with the extra linear equations on word entries described below. The action on the empty word gives an algebra homomorphism $\epsilon:R\to k$. Then

* the only simple $R$-module of dimension at most $b$ **over $k$** is the one-dimensional module given by $\epsilon$,
* the ideal $I=\ker\epsilon$ satisfies $I=I^2$,
* equivalently, every finite-dimensional $R$-module all of whose simple constituents have dimension at most $b$ has scalar action $r\mapsto\epsilon(r)1$.

All source restrictions and the resulting algebra are computable without an isomorphism oracle. A single chain on the source suffices for the base comparison and all stabilizer computations. If the resulting algebra is just $k$, ordinary TI queries suffice to recover an actual transporter and generators of the full automorphism group. More generally, it suffices for determinant recovery that the terminal simple multiplicities on each of the three original modes vanish modulo $q-1$ outside the trivial factor.

The importance of repeating the operation is that fixing a small representation can expose new ones. The theorem gives a stopping rule and a maximality statement for this procedure. Neither refers to all representations of an unknown abstract automorphism group.

## 1. Allowed linear restrictions

Let $W$ be the word space with matrix $\rho$, including the empty word. Entries include all monomials of degree at most $d$. For a self-comparison, $R$ is the annihilator of the truncated relation space in these matrix coordinates. It contains $1$ by identity evaluation. Each actual source automorphism has word matrix in $R^\times$. The empty coordinate of a general element of $R$ can be arbitrary. An actual word matrix has empty coordinate $1$.

Choose any unital representation $\pi:R\to\operatorname{End}_k(U)$, given by linear maps, with $\dim_k U\le b$. We can impose on the source the equations
$$
 \pi(r)=\epsilon(r)1_U .
 \tag{1}
$$
For actual self maps this means acting trivially on $U$. These are linear forms on $R$, hence on word entries by any linear extension. Different extensions differ by old relations. Add these equations to the old relations and take the same truncated closure. The new annihilator $R'$ is a unital subalgebra of $R$.

Here are details justifying that last assertion and the versions for two endpoints. For substitution of a composite, the word matrix becomes the product of the two word matrices. Testing the substituted form against a pair of old functionals amounts to evaluating the form on that matrix product. On the subspace cut out by (1) products still satisfy (1). Thus the substituted equations vanish against all pairs of new functionals, which says exactly that they lie in the sum of the new relation spaces tensored with the unrestricted polynomial spaces in the two orders. To see that closing under multiplication does not require assuming the conclusion, use the generators first. The new functionals already kill the specified equations. The same assertion for their polynomial consequences follows from the filtered kernel argument in [Section 1](Torus.md), restricting both factors to degree $e$ before multiplying a consequence of degree $e<d$. This proves closure under composition. Identity evaluation annihilates the new equations. On actual automorphisms the kernel of $\pi$ in the group sense is a subgroup.

## 2. Finding every possible further step

Use the semisimple quotient of $R$ and its matrix factors, available over a fixed field by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495). Every simple module is the column representation of a matrix factor. If any such module other than the augmentation module has $k$-dimension at most $b$, take it for $\pi$. This makes a strict decrease in $\dim R$.

Otherwise test $I/I^2$ by linear algebra. If nonzero choose any nonzero linear functional on this quotient and extend to $\delta:R\to k$ with $\delta(1)=0$. Writing $r=\epsilon(r)1+x$ and multiplying gives
$$
 \delta(rs)=\epsilon(r)\delta(s)+\delta(r)\epsilon(s).
$$
Use the two-dimensional representation
$$
 \pi(r)=\begin{pmatrix}\epsilon(r)&\delta(r)\\0&\epsilon(r)\end{pmatrix}.
$$
This also strictly decreases $\dim R$. It detects a translation that no list of simple factors alone would detect.

If both tests fail, take any module with all simple constituents small. Its composition factors are trivial. In a composition basis $I$ acts strictly triangularly, so $I^s$ acts by zero for $s$ the length of the module. Since $I=I^2$ we have $I=I^s$, proving trivial action. Conversely a nontrivial small simple or the two-dimensional representation above violates that conclusion. Iteration takes at most $\dim R_{\rm initial}$ strict steps.

**Order independence within this procedure.** Regard every algebra in the chain as a subspace of the original word matrices. Suppose $S\subseteq R_{\rm initial}$ is any unital subalgebra equal to the annihilator of a degree-$d$ closed relation space containing the original relations and satisfying the terminal property. If $S\subseteq R$ before a step, restricting $\pi$ to $S$ gives a representation of dimension at most $b$, hence trivial apart from the augmentation. Thus all added equations vanish on $S$. Its relations are already closed, so $S\subseteq R'$ as well. This proves that the terminal algebra contains every such $S$ and is independent of the choices. The same reasoning covers any simultaneous operation which fixes a whole representation with small composition factors, even of large total dimension. Under restriction to $S$ a composition series refines to one with factors no larger than the old ones.

## 3. Realizing the source chain on a target

Store a feasible comparison by a matrix space $M$ of truncated functionals in word coordinates. Initially use $M=M_{AB}$. For any genuine surviving transporter $g$ we maintain
$$
 M=\rho(g)R.
 \tag{2}
$$
This holds initially by composition with $g$ and its inverse. Obtain a nonsingular right-module generator $P$ of $M$ as follows. If $J$ is the radical of $R$, then $M/MJ$ is the right regular module of $R/J$. For a factor $\operatorname{Mat}_t(E)$ choose an $E$-basis $u_1,\ldots,u_t$ of $(M/MJ)e_{11}$. The element $\sum u_i e_{1i}$ generates that component by multiplication by the matrix units. Lift the sum over all components to $P$. The remaining quotient equals its own product with $J$, hence is zero. By (2) any generator differs from $\rho(g)$ by a unit of $R$, so is invertible. This does not require knowing $g$.

For the next source representation $\pi$, a genuine comparison gives an invertible matrix
$$
 Q_g=\pi(P^{-1}\rho(g)).
$$
Find a feasible $Q$ one column at a time. Each column has at most $q^b$ possibilities, polynomial in $N$. Require the images of the basis vectors chosen so far, retaining the entire original comparison and previous restrictions. These queries are ordinary TI, as justified below. Once $Q$ is fixed, add the relations
$$
 \pi(P^{-1}w)=\epsilon(w)Q,\qquad w\in M ,
 \tag{3}
$$
where $\epsilon(w)$ denotes its empty word entry. All actual solutions have this entry one. For formal solutions, $P^{-1}w\in R$ but the entry of $P$ on the empty word need not be one. Equation (3) uses the empty entry of $w$ itself.

To verify (2) for the new spaces, choose any true $g$ realizing $Q$ for the proof only. Multiplication $r\mapsto \rho(g)r$ identifies the old spaces. It takes the kernel of (1) exactly to the solution space of (3), because $\pi(P^{-1}\rho(g)r)=Q\pi(r)$ and $\epsilon(\rho(g)r)=\epsilon(r)$. This identification commutes with truncated closure. In polynomial coordinates the change is substitution by the invertible linear changes given by the fixed matrices of $g$ on natural and contragredient variables. A linear change and its inverse preserve the degree filtration and multiplication by all linear forms. Hence they carry the closed relation spaces into one another. This proves (2) after the step. It also shows why no compatibility of the successive chosen $P$ matrices needs to be assumed.

To implement the queries, expose the word action by tensor products and duality pairings. Embed $R$ in copies of $W$ by its columns and on the target by the columns of $PR$. The maps forced on these copies are the same word action on each column. The induced map on $R$ is left multiplication by $P^{-1}\rho(g)$. On copies of $R$ use the surjection
$$
 (r_1,\ldots,r_s)\longmapsto\sum_{j=1}^s\pi(r_j)e_j
$$
for a basis of $U$ of size $s$. It forces the action $Q_g$ on $U$, and marked vectors prescribe any prefix of its columns. All distinguishable slots can be packed by pinned coordinate idempotents, one slot per space and one per map occurrence, identifying occurrences by identity links. Bundle the arrows of each arity into direct sums with zero mixed terms. A first basis vector and its forward shift pin the coordinate space. Thus a constant number of tensors of order at most three suffices, as explained in [the packing proof](Reduction.md). The ordinary TI compiler is [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135).

The witnesses forced in these auxiliary spaces are never included as new polynomial variables of the truncated closure. Its dimension stays bounded by the original word count. Every successive group restriction is recorded by another polynomial-size collection of ordinary arrows, and all of them are packed together only at query time.

## 4. Avoiding an exponential tree

Let $G_i$ be the actual source automorphism group after $i$ steps. Then $G_{i+1}$ is the kernel on $G_i$ of the representation used next. The number of possible matrices of size $b$ can be superpolynomial. No enumeration of that many cosets is needed.

For each $i$ use a self-comparison with all preceding source restrictions, choosing the identity for those preceding actions. At the next action take $P=1$. Fix the first $j-1$ basis vectors and try all $q^b$ images of the $j$th. Complete every feasible image to a full action as in Section 3. The feasible completed matrices give representatives of the successive point stabilizer cosets in the image. Taken over all $j$, they generate that image. This is the elementary stabilizer-chain argument obtained by removing the image of the first basis vector, then the next, and continuing.

For each completed comparison use **the rest of the same source chain**, completing just one feasible profile at each further step. Also complete the initial comparison between the two tensors in this way. All resulting comparison sets are nonempty cosets of the same terminal group. Include the source terminal self-comparison. There are polynomially many terminal calls, since the transversal loop is performed just once at each source step and no subtrees of new transversals are needed.

If the determinant sets at these terminal calls are available, their self-comparison sets and lift sets generate the full source determinant group, by induction up the successive kernels. Translating by any determinant of the completed base comparison gives the answer. In the case $R=k$ each terminal comparison has a unique actual word matrix. Normalize the generator of $M$ at its empty entry and read off the one-letter matrices. This gives actual group generators and a base transporter by the same argument. When the three nontrivial multiplicity rows vanish modulo $q-1$, each genuine $r=P^{-1}\rho(g)$ has known augmentation $1/\epsilon(P)$, and its determinant on each natural mode is determined by that scalar alone. Indeed on each simple constituent the determinant is a norm of a field determinant, raised to its composition multiplicity. The radical filtration proves this directly. Multiply by the determinant of the appropriate block of $P$.

## 5. What remains

These terminal tasks also reduce to unrestricted special-linear decision with polynomially many queries. The systems have original natural spaces and a polynomial number of linear and bilinear arrows. Pins may be written as arrows from a common one-dimensional space pinned by a nonzero multiplication on that line. That multiplication forces its invertible self map to be the identity. Force duals by evaluation into the same line. The [finite comparison construction](Finite.md) accepts any such ordered system at its first step. Apply the Frobenius equations to every system space, assign determinant exponents only on the three designated spaces and cancel the contributions of all others by identity copies. The size remains polynomial because $q$ is fixed. A prescribed triple is reduced to the all-one test by diagonal changes on the output cube. There are at most $(q-1)^3$ triples.

The stated property of the residual algebra is measured on the original word variables with the recorded linear restrictions. We make no assertion that a fresh truncation of the expanded cube preserves those dimensions or that all abstract finite-group quotients have been exhausted. The remaining problem can involve a determinant on a large irreducible constituent even when the genuine automorphism group is tiny.
