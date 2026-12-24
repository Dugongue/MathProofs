# Removing crossing dependencies by response dictionaries

For a fixed finite table, several observers may require answers determined by whole question strings. This note gives a sufficient condition for eliminating all the requirements at once in the exponential rate. The replacement is one explicit finite graph. Its unrestricted codes may be larger at finite lengths. We also obtain an exact formula when the observers recover the same hidden label using their own questions, even when none of the questions determines another.

## The model

Let $`\mathcal T`$ be a finite nonempty set of table letters. Each $`t\in\mathcal T`$ carries a nonempty finite simple graph $`G_t`$. At each position send $`t`$ and a vertex of $`G_t`$. Different table letters are distinguishable. For the same letter, vertices are distinguishable if distinct and nonadjacent. The resulting alphabet graph is the disjoint union of the $`G_t`$. Two words are distinguishable when at least one position distinguishes them. This is the independence rule for the strong graph power.

Fix $`m\ge1`$ pairs of finite-valued functions $`X_i,Y_i`$ on $`\mathcal T`$. A code is a pairwise distinguishable set of words. We require that for each $`i`$ two codewords having the same **entire** $`X_i`$ string have the same entire $`Y_i`$ string. The functions are applied to table letters alone. For the maximum size $`M_n`$ under these requirements, put
```math
 R=\lim_{n\to\infty}n^{-1}\log M_n.
```
All logarithms have base two. Concatenation gives the limit as the supremum. With singleton graphs and the accepting table of a finite multiplayer game, taking each player's question and answer gives the maximum number of joint question strings won in parallel repetition. Indeed each permitted table family specifies a partial strategy, which extends arbitrarily on unused inputs. Distinct plays in the family have distinct joint questions. Conversely the winning strings of a deterministic strategy give such a family. See [Goel, Section 2](https://hexagonmath.org/pdf/2612.03670v1#page=5) for the distinction between column constraints and the powers of a one-letter conflict graph.

For a nonempty finite graph $`G`$, ordinary Shannon capacity is
```math
 \Theta(G)=\lim_{n\to\infty}\alpha(G^{\boxtimes n})^{1/n},
```
where $`\alpha`$ is the independence number. No requirements on column strings are imposed in this definition.

## Types and mixed products

For a nonnegative integer vector $`v`$ indexed by $`\mathcal T`$, let
```math
 P(v)=\mathop{\boxtimes}_{t\in\mathcal T} G_t^{\boxtimes v_t},
 \qquad
 F(v)=\log\Theta(P(v)).
```
Use a single vertex for the empty product. The function $`F`$ extends uniquely by homogeneity and continuity to the nonnegative orthant. Indeed integer scaling follows by taking subsequences of powers. On integer arguments both $`F(v)`$ and $`\log\alpha(P(v))`$ satisfy the Lipschitz estimate with right side
```math
 \sum_t |v_t-v'_t|\log |V(G_t)|.
```
For comparable vectors, fix the extra symbols for the lower bound and group by the extra symbols for the upper bound, also in all powers. The general estimate follows through the coordinatewise minimum. Clearing denominators and taking limits gives the extension.

For any probability vector $`p`$ and integer vectors $`v(n)`$ with $`v(n)/n\to p`$ one has
```math
 n^{-1}\log\alpha(P(v(n)))\longrightarrow F(p).
```
Compare with $`\lfloor n/d\rfloor v`$ for a nearby rational vector $`v/d`$. The assertion on this ray follows from the capacity definition, and the Lipschitz bounds give the result by letting $`v/d`$ tend to $`p`$.

Write $`T`$ for a random table letter of law $`p`$, and $`X_i,Y_i`$ also for its observations. A type is the empirical distribution of a string. At any length $`n`$ realizing $`p`$, a fixed table string of that type supports exactly $`\alpha(P(np))`$ words in a maximum code on that string. These choices are independent across distinct table strings. The number of table strings of a given type is $`2^{nH(T)+O(\log(n+1))}`$. Given a string of one marginal of a joint type, the number of compatible strings of another marginal has the same estimate with the corresponding conditional entropy. These estimates follow from multinomial coefficients and Stirling's formula, omitting empty classes. Their upper bounds also hold without the error term by using the type probabilities. All alphabets below are fixed as $`n`$ varies.

## Bounds with a common dictionary

A response dictionary $`u`$ is a tuple of functions $`f_{i,u}`$ on the respective question alphabets with values in the answer alphabets. A joint law of $`T,U`$ on the table and the finite set of dictionaries is valid when
```math
 Y_i=f_{i,U}(X_i)\quad\text{almost surely for every }i.
```
Equivalently $`U`$ can be any finite auxiliary variable making each $`Y_i`$ a function of $`(U,X_i)`$. For the optimization below, replacing this variable by its dictionary after completing all unused entries cannot increase any $`I(U;T\mid X_i)`$, by data processing. This type of auxiliary variable is related to [conditional graph entropy](https://arxiv.org/abs/2209.00283). We use only elementary counting and entropy identities.

**Theorem 1.** For an arbitrary table, with no comparability assumption on its observations,
```math
 \begin{aligned}
 \max_{p,U}\big\{H(T)+F(p)-\max_i I(U;T\mid X_i)\big\}
 &\le R\\
 &\le\max_p\big\{H(T)+F(p)-\max_i H(Y_i\mid X_i)\big\}.
 \end{aligned}
```
The lower maximum uses valid joint laws. Both maxima exist by compactness and continuity. For each valid law,
```math
 I(U;T\mid X_i)=H(Y_i\mid X_i)+I(U;T\mid X_i,Y_i)
```
by the chain rule. The last term measures the extra information carried by the dictionary beyond that observer's question and answer.

For the upper bound restrict to one type $`p`$. For each $`i`$ there are at most $`2^{nH(X_i)}`$ question strings. Each fixes an answer string among the chosen words, leaving at most $`2^{nH(T\mid X_i,Y_i)}`$ table strings. Each supports at most $`2^{nF(p)}`$ codewords. Minimize over $`i`$ and use
```math
 H(X_i)+H(T\mid X_i,Y_i)=H(T)-H(Y_i\mid X_i).
```
Summing over at most $`(n+1)^{|\mathcal T|}`$ types proves the upper bound.

For the lower bound fix a rational valid joint law and lengths divisible by its denominator. Put $`a=\min_i I(U;X_i)`$. If $`a>0`$, fix $`0<\epsilon<a`$ and take $`\lfloor 2^{n(a-\epsilon)}\rfloor`$ independent uniform strings of type $`p_U`$, called centers. If $`a=0`$, take just one center. Attach to each center all the table strings with the prescribed joint type relative to it. Before deleting any attachments each center carries
```math
 2^{nH(T\mid U)+O(\log(n+1))}
```
strings.

Delete an attachment whenever, for some $`i`$, the attached string's question word has the prescribed joint type of $`(X_i,U)`$ with a center at any other index. For a fixed attachment conditional on its own center, the probability for one other center and one $`i`$ is at most
```math
 2^{-nI(U;X_i)+O(\log(n+1))}
```
by taking the ratio of conditional and marginal type counts. The union bound shows that the expected fraction deleted tends to zero. This includes repeated centers, and there is nothing to delete for a single center.

In a choice retaining at least the expected fraction, each surviving question word identifies a unique center index. A table string cannot survive at two indices. Given the center, the dictionary at each position determines the corresponding answer from that question. The surviving table family therefore meets all requirements. Add maximum graph codes separately on the surviving strings and pass to normalized logarithms. Letting $`\epsilon`$ decrease to zero when needed gives
```math
 R\ge H(T\mid U)+\min_i I(U;X_i)+F(p).
```
Since $`X_i`$ is a function of $`T`$, this is the asserted lower expression. Rational valid laws are dense by approximation on their support. This proves Theorem 1.

## One ordinary graph for a specified observer

For observer $`j`$ form
```math
 K_j=
 \bigsqcup_x\ \bigvee_y\
 \bigsqcup_{\{t:X_j(t)=x,\ Y_j(t)=y\}} G_t,
```
omitting empty parts. A join $`\bigvee`$ adds all edges between different parts. In particular a question disagreement separates two letters, while a question agreement with an answer disagreement cannot separate them at that position.

**Theorem 2.** For every $`j`$,
```math
 \log\Theta(K_j)
 =\max_p\Phi_j(p),\qquad
 \Phi_j(p)=H(T)-H(Y_j\mid X_j)+F(p).
```
This equals the bit rate with just the one dependency $`X_j\to Y_j`$. In addition, imposing all dependencies gives $`2^R=\Theta(K_j)`$ if some maximizer $`p`$ of $`\Phi_j`$ admits a valid dictionary with
```math
 \max_i I(U;T\mid X_i)\le H(Y_j\mid X_j).
 \tag{1}
```
The graph $`K_j`$ uses no accuracy parameter.

Write $`X=X_j`$, $`Y=Y_j`$. Every code satisfying the single dependency is independent in the corresponding power of $`K_j`$. Indeed different question strings already distinguish. For equal question strings the answer strings agree, so every original distinction still works. Theorem 1 with the one observer and $`U=Y`$ gives the lower bound for $`\log\Theta(K_j)`$.

The converse requires controlling arbitrary codes in powers of $`K_j`$, including ones without the dependency. Fix a type $`p`$ of the table letters at length $`n`$ and a particular question string of that type. Let $`M`$ be the size of a code on this part. Put $`c_{xy}=np(X=x,Y=y)`$ and ignore empty pairs. Make a separate slot for each pair $`(x,y)`$, carrying the graph
```math
 J_{xy}=\bigsqcup_{\{t:X(t)=x,\ Y(t)=y\}}G_t .
```
In every position put the transmitted letter in its own slot and blanks in all others. Within the chosen question string, distinctions must occur in a slot occupied by both words. Each word occupies exactly $`c_{xy}`$ positions of each slot.

We use a type-preserving version of the blank-filling argument of [Universal inequalities for zero-error codes, Section 8.1](https://hexagonmath.org/pdf/2612.03090v1#page=29). For an integer $`a\ge1`$ consider a fully occupied array with $`ac_{xy}`$ positions in slot $`(x,y)`$ and prescribed counts $`anp_t`$ in total for each table letter. Its independence number is
```math
 D_a=\left(
 \prod_{x,y}\binom{ac_{xy}}{(anp_t)_{t:X(t)=x,\ Y(t)=y}}
 \right)\alpha(P(anp)).
```
Indeed different table assignments are distinguished inside a slot, and all assignments have the indicated product graph for their remaining vertex choices.

Choose $`b\ge2`$ with $`bc_{xy}\ge n`$ in each nonempty slot. Pad each slot of each partial word to $`bc_{xy}`$ positions with blanks. Concatenate $`l`$ partial words and fill the blanks, in a fixed order within each slot, with a full code counted by $`D_{(b-1)l}`$. Different partial tuples remain distinguishable at a common occupied position. Equal partial tuples have identical blank locations, so all distinctions of the filling code survive. All resulting arrays have the counts for $`D_{bl}`$. Thus
```math
 M^lD_{(b-1)l}\le D_{bl}.
```
The type formula and the mixed product limit give
```math
 \lim_{a\to\infty} a^{-1}\log D_a=n\big(H(T\mid X,Y)+F(p)\big).
```
Taking logarithms, dividing the inequality by $`l`$ in log scale and sending $`l`$ to infinity proves
```math
 \log M\le n\big(H(T\mid X,Y)+F(p)\big).
```
Restore the question strings at a factor at most $`2^{nH(X)}`$ and then the polynomially many types. This gives the matching upper bound for the ordinary graph. Condition (1) now follows immediately from the lower bound in Theorem 1 and the one-observer upper bound.

## Exact cases with crossing observations

**Common recoverable label.** Suppose $`Z`$ is a function of $`T`$ such that for every $`i`$ the pairs $`(X_i,Z)`$ and $`(X_i,Y_i)`$ determine one another on the table. In particular the answers need not be identical. Taking $`U=Z`$ gives
```math
 R=\max_p\{H(T)+F(p)-\max_i H(Z\mid X_i)\}.
 \tag{2}
```
If a maximizer of $`\Phi_j`$ also has $`H(Z\mid X_j)\ge H(Z\mid X_i)`$ for all $`i`$, one ordinary graph $`K_j`$ realizes the base. Even when the maximizing observer changes with the law, (2) holds. With singleton graphs (2) is a computable finite entropy optimization by continuity with effective modulus on a finite simplex. For example one may use the elementary bound $`|s\log s-t\log t|\le-\delta\log\delta`$ for $`|s-t|\le\delta\le1/4`$ on the unit interval. Consequently this singleton common-label case cannot already contain a rate of halting degree.

**An explicit family with arbitrary graph payloads.** Take
```math
 \mathcal T=\mathcal Z\times\mathcal X\times\mathcal D,
 \qquad G_{(z,x,d)}=H_z,
```
where all sets are finite nonempty and the graphs $`H_z`$ are arbitrary nonempty finite graphs. One observer has question $`X=x`$ and answer $`Z=z`$. Every additional question can be an arbitrary function of the table, and each additional answer may be any function of that observer's own question and $`Z`$. Then
```math
 2^R=\Theta\left(\bigvee_z\ \bigsqcup_{(x,d)\in\mathcal X\times\mathcal D} H_z\right).
 \tag{3}
```
In fact the graph in (3) suffices without needing to know any of the individual capacities. To see this, write $`q`$ for the marginal of $`Z`$. Since the graph factors depend only on $`z`$, $`F(p)=F_H(q)`$ where $`F_H`$ is the mixed product rate for the $`H_z`$. The upper objective of the first observer is
```math
 H(X)+H(T\mid X,Z)+F_H(q)
 \le \log|\mathcal X|+\log|\mathcal D|+F_H(q).
```
Equality holds by taking $`X,D`$ independent uniform and independent of $`Z`$. This makes $`H(Z\mid X)=H(Z)`$, so $`U=Z`$ satisfies (1) even though other receivers may be unable to recover $`Z`$ from their own question and answer. To obtain exactly the graph in (3), apply Theorem 2 with the same table, a constant question and answer $`Z`$. Its objective $`H(T\mid Z)+F_H(q)`$ has the same maximum. This argument also holds simultaneously after adjoining any graph $`B`$ once per position, by replacing $`H_z`$ by $`H_z\boxtimes B`$. The graph in (3) after this replacement has the same capacity as the original graph in (3) tensored with $`B`$. For that last claim, the constant-question proof still works with a common $`B`$ coordinate outside the join. In the blank argument keep this coordinate in an extra slot occupied at every position. The full array count $`D_a`$ acquires the factor $`B^{\boxtimes an}`$ **inside** the independence number, and the same cancellation applies.

**Examples requiring distinct inputs.** One may take $`T=(z,x,d)`$ with all entries binary, and require both $`x\to z`$ and $`d\to z\oplus d`$ on whole words. Neither input determines the other, and either input alone may repeat in many different codewords. The value in (3) is the ordinary capacity of the join of four disjoint copies of $`H_0`$ with four disjoint copies of $`H_1`$. With singleton payloads this is four.

The graph formulas above do not assume that an arbitrary game admits a common recoverable label or satisfies (1). In particular the one-letter upper objective with singleton payloads is computable for each observer. Equality to such an objective would be incompatible with a noncomputable game rate. A construction of a first finite graph of noncomputable ordinary Shannon capacity would require additional mathematics.
