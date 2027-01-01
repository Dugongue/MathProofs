# Hiding the order of three tensor slots at a fixed cut profile

**Theorem.** Let $T,U\in(K^n)^{\otimes 3}$ be concise, $n\ge2$, over any field. There are explicit seven-site tensors $F_q(T)$, $q\ge2$ an integer, of equal local dimension $nq^6$, with the following properties.

* All labelled cut ranks depend only on $n,q$. Every local isomorphism between two outputs at the same parameters fixes all sites, even when permutations are allowed.
* Ordered GL-equivalence of $T,U$ is equivalent to GL-equivalence allowing site permutations of $F_2(T),F_2(U)$.
* Ordered SL-equivalence of $T,U$ is equivalent to SL-equivalence allowing site permutations of $F_q(T),F_q(U)$ for **both** $q=2,3$.

For fixed $q$ there are $(nq^6)^7$ entries, each zero or an input entry. Thus the reduction has polynomial dense size. The constants are large. The integer $q$ does not specify the field.

## Construction and intrinsic order

Put $T$ on sites $A=\{1,2,3\}$ and $\Delta_B(n)$ on $B=\{4,5,6,7\}$. Denote their product on disjoint sites by $P(T)$. Now take a multigraph with cross multiplicities from $A$ to $B$ given by

$$
W=\begin{pmatrix}
0&1&4&1\\
2&3&0&1\\
3&1&1&1
\end{pmatrix}.
$$

Inside $B$ add one edge from each of $4,5,6$ to $7$. There are no other edges. Every degree is six. Put a two-site diagonal of dimension $q$ on each edge occurrence, giving a network $N_q$, and set $F_q(T)=P(T)\boxtimes N_q$.

Each cut has rank

$$
n^{\mathbf 1_{\text{cut splits }A}+\mathbf 1_{\text{cut splits }B}}
q^{\#\text{ crossing edge occurrences}}.
$$

Indeed every nontrivial cut of the three-site tensor is a one-site cut, while the four-site diagonal has rank $n$ across every nontrivial cut of its sites.

Use the multiplicative invariant $h_S$ of [Recovery](Recovery.md). The unique four-set with $h_S>1$ is $B$, where the value is $n$. All pair factors have value one on four-sets. The factor on $A$ has value one because every four-set meets a trivial site of that factor, and similarly for the factor on $B$ except at $B$ itself. Hence every admissible permutation preserves the two parts. Across parts we have

$$
h_{\{i,j\}}(F_q(T))=q^{2W_{i,j-3}},\qquad i\in A,\ j\in B.
$$

The row multisets of $W$ are distinct, so every row is fixed. The four columns are then distinct and fixed. This proves the full permutation claim even when the active tensor has extra symmetry.

## Removing the extra factors

By [cancellation](Cancellation.md), a single comparison for GL or the two comparisons for SL recover ordered equivalence of $P(T),P(U)$. Indeed $N_q$ has 21 edge occurrences, so the two products $2^{21},3^{21}$ are coprime. In the other direction all maps extend by identities.

An ordered equivalence of the products on disjoint sites must send $T$ to $cU$ and $\Delta_B(n)$ to $c^{-1}\Delta_B(n)$ for some nonzero $c$, by equality of nonzero simple tensors across $A\mid B$. For GL the scalar is absorbed at one active site.

For SL, the four matrices carrying the diagonal to a scalar multiple are monomial with the same permutation. Indeed the primitive block projections in the transfer algebra are the coordinate projections, as follows from the four-site diagonal splitting in [Cancellation](Cancellation.md). Scaling does not change them. Thus each coordinate line moves by the same permutation at every site. For each label the product of the four nonzero multipliers is $c^{-1}$. Multiply over labels. The four permutation signs cancel, so the product of the determinants gives $c^{-n}=1$. Multiplication by $c^{-1}I_n$ on one active site now has determinant one and removes the scalar. This proves the theorem.

The construction also gives ordered GL recovery for arbitrary equal-format three-tensors by embedding the three spaces into a common dimension $n\ge2$ and padding with zeros. Local supports recover the original GL comparison by restriction and extension, and the permutation proof for nonzero inputs did not use concision. Zero is detected separately. The fixed cut formula above uses concision in the equal dimensions. Zero padding can change SL-equivalence, so the SL statement retains its hypotheses.
