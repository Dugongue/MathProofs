# Extracting diagonal tensors over the ground field

This is a family result in the direction of the rank and extension questions in [Chen and Ye, Section 8](https://arxiv.org/pdf/2506.16132#page=19). We use inequalities and make no claim to prove their general conjectures.

Let $K$ be a number field, $A$ a central simple algebra of degree $n$ over $K$, and $d\ge3$ fixed. Consider
$$
 T(x_1,\ldots,x_d)=\operatorname{Trd}(P x_1\cdots x_d)
$$
for $P$ of nonzero reduced rank $k$, meaning rank over a splitting field. Every nonzero scalar linear observation of the product has this form by nondegeneracy of reduced trace. Let $Q$ be subrank, the largest size of a diagonal unit tensor obtained by separate linear restrictions. For every field extension $F/K$,
$$
 kn\exp(-O_d(\sqrt{\log(2n)}))\le Q_K(T)\le Q_F(T_F)\le kn .
$$
In particular the asymptotic subrank, defined by taking roots of grouped power subranks, is **exactly $kn$** over both fields. The finite-copy lower bound is constructed over the original field.

## A cyclic decomposition

Write $A=M_s(D)$ with $D$ division of degree $r$, so $n=sr$. The [cyclicity theorem for division algebras over number fields](https://www.mathi.uni-heidelberg.de/~roquette/brhano.pdf) gives $D=\bigoplus_{i=0}^{r-1}Lu^i$ for a cyclic extension $L/K$ of degree $r$, with $u$ normalizing $L$ and $u^r\in K^\times$. Include the split case with $r=1$. Set $E=L^s$ on the diagonal and use the cyclic shift $U$ with wrap entry $u$. Then $U^s=uI$, $U$ normalizes $E$, and
$$
 A=\bigoplus_{j\bmod n}EU^j .
$$
Indeed each cyclic matrix diagonal has independent entries in the $r$ summands of $D$ as the exponent advances in steps of $s$. Reduced trace is zero off degree zero. For a diagonal power with exponent $si$ this follows for $i\not\equiv0\bmod r$ by conjugating by an element of $L$ whose $i$th conjugate differs from it: the commutators span $Lu^i$. On $E$ the trace is the sum of the field traces.

By invertible operations on the first and last modes and cyclicity of reduced trace, replace $P$ by a diagonal idempotent with $k/r$ entries one using division-ring row and column reduction. Then $PE$ is étale of dimension $k$.

## Isolating many independent blocks

Choose a set $S$ of nonnegative integers less than $n/(d-1)$ such that
$$
 j_1+\cdots+j_{d-1}=(d-1)j_d,\qquad j_i\in S
$$
forces all equal. One can take $|S|\ge n\exp(-O_d(\sqrt{\log(2n)}))$. Here is the equal-sphere argument. Use $h=\lceil\sqrt{\log n}\rceil$ digits in base $(d-1)b$, choosing the largest $b$ with $((d-1)b)^h\le n/(d-1)$ for sufficiently large $n$. Restrict digits to $0,\ldots,b-1$. At least $b^h/(1+hb^2)$ vectors have the same squared Euclidean norm. There is no carry in the displayed equation, and strict convexity forces equality of all digit vectors. The bound follows by taking logarithms, enlarging the constant for small $n$.

Restrict the first $d-1$ modes to degrees $j\in S$ and the last to degrees $-(d-1)j$. Modular equality of a sum to zero is ordinary equality in the stated range. Thus only equal labels contribute. In each surviving block the shifts act by automorphisms of $E$ on the coefficients. The total exponent is zero, so after undoing those automorphisms and restricting to $PE$ one obtains the trace of a product in $PE$.

## The cost per block

Any finite étale algebra of dimension $k$ over an infinite field has a primitive element: choose an element separating its distinct geometric embeddings by avoiding finitely many proper linear subspaces. Write $PE=K[t]/(g)$ with $\deg g=k$. Put $b_0=1+\lfloor(k-1)/(d-1)\rfloor$. In each of the first $d-1$ modes interpolate polynomials of degree below $b_0$ on $b_0$ distinct ground-field points. Their product has degree below $k$, so no reduction changes it. By the perfect trace pairing the last mode can apply any linear combination of evaluations to its degree-below-$k$ representative. This gives a diagonal of size $b_0$ in each block, proving the lower bound.

The first flattening factors through $x_1\mapsto P x_1$ of dimension $kn$, also after extension. This bounds subrank, slice rank and partition rank from above. For the $a$th grouped power the algebra has degree $n^a$ and the readout rank is $k^a$ by splitting. The lower bound loses only $\exp(O_d(\sqrt{a\log(2n)}))$, which disappears on taking roots. The argument also works on mixed products of fixed arity by multiplying the degrees and reduced ranks.
