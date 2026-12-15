# Exact tensor subrank and polynomial feasibility over a field

For a field $K$ let $Q_K(T)$ be the largest $r$ for which three linear maps over $K$ take $T$ to $U_r=\sum_{i=1}^r e_i^{\otimes 3}$. Let $H_K$ denote feasibility over $K$ of finite systems of polynomial equations with integer coefficients. We encode coefficients and exponents in binary, or use arithmetic circuits.

**Theorem.** For every fixed field $K$, deciding $Q_K(T)\ge r$ for explicitly given binary three-tensors is polynomial-time equivalent to $H_K$ under deterministic many-one reductions. A single construction works simultaneously over every field. For the hard direction one may impose all of the following conditions.

* The format is $n\times n\times m$ with $m\ge n$, and the threshold is $n$. All three flattenings have full rank.
* The third slices are symmetric zero-one matrices of matrix rank at most two, each with at most eight ones. All but at most $n$ have matrix rank one.
* A coordinate restriction to $U_{n-1}$ and a degeneration to $U_n$ are supplied. The asymptotic subrank is $n$ even over finite fields.
* The same instances encode the same decision at threshold $n^k$ in **every** positive grouped tensor power $k$. For a negative instance no auxiliary tensor of format $a\times a\times b$ can raise the grouped product to subrank $na$, for any $a\ge1$.

Thus the real decision is $\exists\mathbb R$-complete, the complex one is equivalent to the complex Hilbert Nullstellensatz decision problem, and over each fixed finite field it is NP-complete. Over the rationals this gives equivalence with Hilbert's tenth problem over $\mathbb Q$, whose decidability we do not assume. The construction recovers a solution from any full restriction.

[Wigderson and Zuiddam, pp. 27–28](https://www.math.ias.edu/~avi/PUBLICATIONS/Wigderson_Zuiddam_Final_2025.pdf#page=27) discuss the complexity question for subrank. [Schaefer and Štefankovič](https://arxiv.org/abs/1612.04338) prove a field-theoretic equivalence for tensor rank, where the unit tensor is the source. Here it is the target. We make no priority claim. This is a written proof for independent review.

## 1. An affine chart for full restriction

Index the first two modes by $0,\ldots,n-1$. Let $W$ be the span of the third slices. A full restriction exists exactly when $W$ contains $u_i v_i^t$ for two bases $(u_i)$ and $(v_i)$ of $K^n$. Indeed, the first two maps $A,B$ must be invertible by the flattening ranks of the output. The third map then picks the matrices

$$
A^{-1}e_i e_i^t B^{-t}.
$$

Conversely, use the two inverse basis matrices and pick the indicated combinations of slices.

Suppose $W$ is symmetric and contains $E_{ii}=e_i e_i^t$ for each $i>0$. Then

$$
Q_K(T)=n \quad\Longleftrightarrow\quad
xx^t\in W\text{ for some }x\text{ with }x_0=1. \tag{1}
$$

Every nonzero symmetric rank-one matrix has proportional left and right vectors, including in characteristic two. Some $u_i$ has nonzero zeroth coordinate, so normalizing it gives the right side without taking square roots. In reverse use $x,e_1,\ldots,e_{n-1}$ as both bases. In fact the first two maps can be identical. Thus the same hardness holds if those two maps must coincide.

## 2. Binary slices of matrix rank at most two

Present the system by wires with unknown values $z_1,\ldots,z_l$, the constant $1$, and equations

$$
u v = w,\qquad u+v=w,\qquad u=0
$$

where arguments are wires or the constant. Allow repeated arguments. Arithmetic circuits give this presentation with polynomial overhead. Double and add to build constants, use repeated squaring for powers, and impose $x+y=z$ with $z=0$ for negation. Gate values are uniquely determined by the original variables. A redundant wire set to zero may be added to ensure $l\ge1$.

Rewrite a multiplication as $uv=w\cdot1$, an addition as $u\cdot1+v\cdot1=w\cdot1$, and a zero test as $u\cdot1=0$. Give each displayed product its own **pair** of new indices, one per factor occurrence, even for squares or constants. For $p$ products we now have $n=1+l+2p$ indices, consisting of index zero, one index per wire, and these occurrences.

Define $W$ by the following rules for a symmetric matrix $M$.

1. The entry $M_{00}$ and the first-row wire entries are independent parameters. At an occurrence of a wire copy its first-row entry, and at an occurrence of $1$ copy $M_{00}$.
2. At each designated pair $\{i,j\}$ use the off-diagonal entry $M_{ij}$ as the product value. In a multiplication equation the two pair entries are $(s,s)$. In an addition they are $(s,t,s+t)$. In a zero test the pair entry is zero. Use fresh parameters in each equation.
3. All other entries away from row and column zero, including every diagonal entry there, are free subject to symmetry.

For $M=xx^t$ with $x_0=1$ the first rule copies the wire values and the constant into the occurrence coordinates. The second rule is precisely the system of equations. Every solution extends uniquely to this $x$. Even scheme-theoretically, the section $M_{00}=1$ of the rank-at-most-one locus inside $W$ is the affine solution scheme. The two-by-two minors with row and column zero eliminate $M_{ij}$ as $M_{i0}M_{0j}$, all other minors then vanish identically, and the copy rules eliminate the occurrence coordinates. These substitutions work over $\mathbb Z$.

Here is the actual slice basis, writing $P_{ij}=(e_i+e_j)(e_i+e_j)^t$ for distinct positive indices.

* Use one matrix per first-row parameter with that parameter set to one and all others zero, supported on the first row and column. Each has matrix rank at most two.
* For each independent parameter in rule 2 use the sum of the $P_{ij}$ for the pairs in which it occurs. There are two such pairs per parameter. They are disjoint, even for repeated arguments, so the sum is binary of matrix rank two.
* Use $P_{ij}$ on every undesignated positive pair and $E_{ii}$ for all positive indices.

The extra diagonal entries in $P_{ij}$ are allowed by rule 3. Reading the first row, then the independent pair parameters and the free off-diagonals, then the residual diagonal gives unique coefficients over every field. Thus the slices are a basis. At most $1+l+p\le n$ of them can have rank above one. There are at least $n$ slices from the positive diagonals and the $M_{00}$ parameter alone. Those same slices have column spaces spanning $K^n$, and likewise for the rows. This proves conciseness. The dense output has $O(n^4)$ entries.

### Bounding the number of ones

The following modification also bounds the first-row slices. Use a single positive index $c$ representing the multiplier $1$ in the rewritten expressions $u\cdot1$. Every original argument, even a literal $1$, still gets a private occurrence index. For each wire split its occurrences into separate copies, and require successive copies to agree by equations $u\cdot1=v\cdot1$. Give each argument of these new equations a fresh occurrence index tied by the first-row rule to the corresponding copy. The multiplier in every such pair uses $c$. A copy now has at most three occurrences, one original and at most two in equalities. Use the same chain for the literal $1$, fixing only its first copy to the constant. The first copy is an endpoint with at most two occurrences.

Set $M_{0c}=M_{00}$ and tie the occurrences of the first copy of the literal $1$, if present, to that same parameter. Its slice has at most $1+2(1+2)=7$ ones. For every free copy retain one wire index and a common parameter on that index and its occurrences in the first row. This includes one free copy for every unused variable. Each such slice has at most $2(1+3)=8$ ones. Normalization forces the multiplier to one, so the additional equalities identify all copies as required.

No designated unordered pair repeats, since each has a private occurrence. For an equality use a common parameter on the two pairs. Whenever the two pairs for a parameter share $c$, put ones just in the two pairs and their transposes, without any diagonals. This matrix is a star of rank two. Disjoint pairs still use two $P_{ij}$ and have eight ones. The basis argument is unchanged. If there are $p'$ designated pairs and $l'$ free copies, then $n\ge 2+l'+p'$ since each pair has its own private occurrence. There are at most $1+l'+p'$ rank-two slices. The size remains linear in the circuit description before listing the tensor.

The matrix rank bound of two is sharp in one elementary sense. For symmetric rank-one slices, full first flattening rank already supplies a basis of column directions among the slices. Their row directions are proportional, giving a full restriction immediately.

## 3. Degeneration, asymptotic subrank and exact products

Select the $M_{00}$ slice and the positive diagonals, labelling them by $0,\ldots,n-1$. The only entries beyond $U_n$ have indices $(0,j,0)$ or $(j,0,0)$ with $j>0$. Multiply the positive coordinates of each of the first two modes by $t$, and the positive slice labels by $t^{-2}$. The result is $U_n+tR$ for a fixed tensor $R$. This formal degeneration gives geometric border subrank $n$ over an algebraic closure. Discarding index zero everywhere gives an exact restriction to $U_{n-1}$.

In the grouped $k$th power of the selected tensor, project in all modes onto words having exactly $h$ zeros. A non-diagonal entry would have fewer zeros in at least one of the first two words than in the label word. Hence the projection is a unit tensor of size $\binom{k}{h}(n-1)^{k-h}$. For some $h$ this is at least $n^k/(k+1)$ by summation. Taking $k$th roots and using the dimension upper bound proves the asymptotic claim.

For the exact claim, let $S$ have format $a\times a\times b$ and slice space $V$. A full restriction of the grouped product $T\otimes S$ yields rank-one matrices in $W\otimes V$ whose left and right vectors form two bases of $K^{na}$. Pick one $uv^t$ for which $u_{0,\alpha}\ne0$ at some auxiliary index $\alpha$. Choose $\beta$ such that the column vector $(v_{j,\beta})_j$ is nonzero. Taking the auxiliary row and column indices $\alpha,\beta$ gives a nonzero rank-one matrix in $W$, with left vector having nonzero zeroth coordinate. Symmetry gives the witness of (1). Thus any such product restriction solves the original instance. Conversely a full restriction tensorizes with any full restriction of $S$. Iteration proves the power assertion. It also proves that a product of several constructed instances attains the product threshold exactly when every input system is feasible.

For fixed $k$ the power has polynomial dense size. Even the question whether **some** positive power attains its full threshold on this family reduces to a single copy. These conclusions concern exact attainment. They give no hardness for border or asymptotic subrank on the family.

## 4. Complexity and the size of witnesses

For the upper reduction, reject thresholds exceeding a mode dimension and write out the equations for the three maps taking $T$ to $U_r$. This is a polynomial-size system over the integers. The reverse reduction is (1) and Section 2. For real inputs in the existential theory, $f>0$ can be written as $\exists y\,fy^2=1$ and $f\ge0$ as $\exists y\,f=y^2$. Over any field nonvanishing is equivalent to having an inverse. After pushing negations down to atoms, conjunction joins systems and disjunction uses a Boolean selector multiplying one system by the selector and the other by its complement. Using circuits keeps the size polynomial. Boolean circuit satisfiability embeds over every field by $x^2=x$, multiplication for AND and $1-x$ for NOT. Over fixed finite fields the maps themselves give polynomial certificates.

The extraction also gives unconditional examples of costly exact witnesses. Over characteristic zero impose $z^{2^d}=2$ by $d$ squarings. The format has $n=O(d)$, but any field of definition of a full restriction contains a root, of degree $2^d$ over $\mathbb Q$ by Eisenstein's criterion at two. For rational examples instead start at two and square $d$ times, leaving the final wire unconstrained beyond its defining equation. Every full rational restriction recovers the integer $2^{2^d}$ as a ratio of entries of a column of $A^{-1}$. If the numerators and denominators of $A$ have at most $L$ bits, clearing denominators by rows and bounding the minors by expansion bounds the bit length of any such reduced ratio by $O(n^2L+n\log n)$. Thus some entry of the first map requires exponentially many bits in $d$ under explicit rational encoding. This does not bound the size of representations by arithmetic circuits.
