# A multiplicity gap for subset sums

Let $G$ be a nontrivial abelian group of odd prime-power order with cyclic factors of orders $q_i$ and underlying prime $p$. Put $D=\sum_i(q_i-1)$. For $D+k$ **nonzero** elements, repetitions allowed, let $N_g$ count indexed subsets summing to $g$. Assume $k\ge1$.

**Theorem.** Every represented target satisfies

```math
N_g\ge 2^k\min\left\{1+\frac{\eta}{4},\frac{2^k}{|G|}\right\},\qquad
\eta=\begin{cases}1&p=3,\\2&p\ge5.\end{cases}
```

In fact if the first bound fails, after permuting positions there is an injective map $L$ from $k$ bits to $D$ bits with each output constant, a bit or its complement, such that $(L(y),y)$ represents $g$ for every $y$. Thus for $k>D$ the first bound always holds.

[Chang, Chen, Qu, Wang and Zhang](https://arxiv.org/abs/1101.4492) give the general bound, here $2^k$, using the Davenport constant. Our estimate adds a gap for $2^k>|G|$. We combine the group algebra in Claude's [note 213](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000213-additive-basis-conjecture-proof) with rigidity on Boolean faces.

## Proof

Over $\mathbb F_p$ the target indicator $f$ on the Boolean cube has multilinear degree at most $D$. Take the coefficient of $X^g$ in the group algebra product

```math
\prod_j(1+x_j(X^{a_j}-1))
```

where $a_j$ are the given elements. For cyclic generators $e_i$ write $z_i=X^{e_i}-1$. Then $z_i^{q_i}=0$ by Frobenius, and each $X^{a_j}-1$ is a polynomial in these variables with zero constant term. Products of more than $D$ such factors vanish.

A nonzero multilinear polynomial of degree $s$ has at least $2^{D+k-s}$ nonzeros. Fix all bits outside a top monomial arbitrarily. Its coefficient persists, so some completion is nonzero. Degree below $D$ therefore suffices. Otherwise split off a degree-$D$ monomial with variables $x$, leaving $k$ free bits $y$. Write $C_y$ for its completions to the target. Interpolation gives the same nonzero field element

```math
c=\sum_{x\in C_y}(-1)^{D-|x|}
```

for all $y$, with $|x|$ the Hamming weight. If no completion set is a singleton the first bound holds. Otherwise $c=\pm1$. For $p\ge5$ no sum of two signs equals $c$ in the field. Thus each nonsingleton costs at least $\eta$ extra points.

If the first bound fails, more than three quarters of the inputs have unique completions. On these inputs the $i$th completion bit equals

```math
L_i(y)=c^{-1}\sum_{x\in C_y}(-1)^{D-|x|}x_i.
```

This expression is affine on the entire cube. Its numerator is the coefficient of the product of the other $D-1$ pivot variables after setting $x_i=1$ in $f$, hence has degree at most one in $y$.

An affine form taking Boolean values on more than three quarters of the cube is constant Boolean or a literal. If two slopes are nonzero, every square in these directions has a non-Boolean corner. Otherwise both steps from its initial corner must go to the opposite bit and the last corner has value $2$ or $-1$, impossible in odd characteristic. With at most one slope the claim is immediate.

Interpret literals as ordinary bits or complements. The sum selected by $(L(y),y)$ is affine in the bits with coefficients in $G$. It equals $g$ on more than half the cube, hence everywhere by pairing along any direction with nonzero coefficient. Each free bit must occur in some output literal to cancel its own nonzero element, proving injectivity.

Write $B(y)$ for the free-position sum and $m_h$ for the number of inputs with $B(y)=h$. Whenever $B(y)=B(y')$, the pair $(L(y),y')$ represents $g$. These pairs are distinct, so

```math
N_g\ge\sum_h m_h^2\ge4^k/|G|.
```

## Bases

Take $2(q-1)$ bases of $(\mathbb Z/q\mathbb Z)^n$, $q$ an odd prime power and $n\ge1$. The additive basis theorem of note 213 supplies every target. Here $k=D=n(q-1)$, and $2^{q-1}/q$ is $4/3$ for $q=3$ and at least $16/5$ for $q\ge5$. Every target therefore has at least $(1+\eta/4)2^D$ representations. Four copies of $1$ modulo three attain the factor $5/4$ at target one, via the four singletons and the full set. Extra nonzero elements preserve the factor by summing over all choices on them.
