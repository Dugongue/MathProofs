# Reading the additive defect with placed tensors

Let $U,W$ be finitely generated abelian groups. Fix a map $F:U\to W$ whose free output coordinates are integer-valued rational polynomials on the free input coordinates and whose torsion output factors through a finite quotient. Write
$$
f=F-F(0),\quad D(x,y)=f(x+y)-f(x)-f(y),\quad
J=\langle D(x,y)\rangle,\quad N=\{x:D(x,\cdot)=0\}.
$$
This is the setting of the additive-defect classification for sums of evaluations on integer affine forms. We give a geometric reading of the same invariant. The observations below are complex tensors built from $F$. Their ranks do not measure the running time of an algorithm.

## An exact capacity

A probe is the function $x\mapsto\chi(D(x,y))$ for an input $y$ and a complex unitary character of $W$. Take finitely many such functions and products of them, including the constant 1, and evaluate them on a finite row list. Let $v_x$ be the row vector. At $m\ge2$ distinct sites use the tensor
$$
\sum_{x\in S}v_x\otimes\cdots\otimes v_x,
$$
where $S$ contains at most one representative of each coset modulo $N$. Let $C$ be the supremum of the number of shared levels, meaning the largest diagonal size obtainable by local linear maps, over finite choices of rows and columns.

**Theorem 5.** $C=|U/N|$, using infinity for infinite index. Consequently $C=1$ for zero defect, $1<C<\infty$ for finite nonzero defect and $C=\infty$ for infinite defect. For a placement with normalized mean width $w$ of the convex hull, the supremum of the Euclidean cost in bit units is
$$
w\log_2 C.
$$
Here we use the shared-bit price theorem in OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (24 November 2026, Theorem 1.1). The proof needs only monotonicity under local maps and the diagonal price. The latter follows from the two-level price by tensor powers and squeezing $r^n$ between neighboring powers of two.

Indeed $N$ is a subgroup by composing translations. The profiles $D(x,\cdot)$ and $D(x',\cdot)$ agree exactly when $x-x'\in N$, by writing the equality as constancy of the translation increment by $x-x'$ on all of $U$. Characters separate points of $W$. For each $x$ in a list of $r$ distinct cosets and each $x'\ne x$ choose a probe $p$ separating them. Multiply the $r-1$ functions $(p-p(x'))/(p(x)-p(x'))$ for this $x$. This isolates its row by a linear combination of products of length at most $r-1$. Thus the rows are independent with finitely many columns. Each site can map them to distinct basis vectors, and the reverse map sends those vectors back. The tensor is locally equivalent to the $r$-level diagonal. For arbitrary columns the tensor is always a local image of that diagonal, giving the upper bound.

If $J$ is finite then the free part is affine and a period subgroup of finite index for the torsion table lies in $N$. Conversely if $N$ has finite index the defect descends in each argument to $U/N$. To see that its **generated subgroup** is finite, for each $x$ take $a>0$ with $ax\in N$. In free coordinates the function $t\mapsto f(tx)$ on integers satisfies $f((t+a)x)=f(tx)+f(ax)$. A polynomial with constant first difference of step $a$ is affine. Hence all free homogeneous parts of degree at least two vanish on every lattice vector and therefore identically. Only torsion defect remains.

## Two probes suffice on every nonlinear prime-field line

For an odd prime $p$ and a nonaffine function $g : \mathbb F_p\to\mathbb F_p$, let $\zeta=\exp(2\pi i/p)$ and put
$$
v_x(y)=\zeta^{g(x+y)-g(x)-g(y)+g(0)}.
$$
**Theorem 6.** The $p$ vectors $v_x\otimes v_x$ are linearly independent for every such function. One copy need not suffice. Thus at any number of sites the sum over $x$ of the associated products of doubled rows has exactly the local linear content of a $p$-level shared diagonal and costs $w\log_2 p$.

To prove it, write $a(x)=\zeta^{g(x)}$. Up to nonzero column scalings the columns of the row matrix are translates of $a$ multiplied by $a(x)^{-1}$. The translates span exactly the Fourier characters with frequencies in the support $S$ of $\widehat a$, by finite Fourier inversion. A coefficient at $t$ vanishes precisely when
$$
\sum_x \zeta^{g(x)-tx}=0.
$$
The prime cyclotomic polynomial is $1+X+\cdots+X^{p-1}$. Counting the $p$ residues in this sum shows that vanishing is equivalent to $x\mapsto g(x)-tx$ being a permutation. Therefore $S$ is the set of slopes determined by distinct graph points. There are no vertical slopes. By [Rédei–Megyesi's direction theorem](https://link.springer.com/article/10.1007/s00013-024-01979-x) a nonlinear graph determines at least $(p+3)/2$ directions. Thus $S+S=\mathbb F_p$ since $S$ meets $t-S$ for every $t$. The columns of the doubled row matrix span all pairwise products of the original columns, hence all characters multiplied by $a^{-2}$. This proves rank $p$. The cubic on $\mathbb F_5$ is a nonaffine permutation, so frequency zero is missing from its one-copy matrix.

If $J$ is infinite, some free polynomial coordinate restricted to an integral line $tv$ has degree at least two. Choose $v$ away from the zero set of its leading homogeneous part. For every sufficiently large prime, reduction avoiding the denominators and leading coefficient gives a nonaffine function on the prime field, since its degree is less than $p$. The characters of the integral output coordinate modulo $p$ realize exactly the preceding experiment with $x,y=0,\ldots,p-1$ on that line. Hence unbounded shared cost needs only two probes per local row and a single character at each prime. The construction uses local tensor products before summing over the common label. This is distinct from taking the square of the already summed tensor.

## Why ordinary defect alone cannot classify partial tensor observations

For a multilinear form $T$ of order at least two, its ordinary additive defect as a function on the product lattice can be infinite even for a simple product. The language of [partial restrictions](Powers.md) does not allow arbitrary affine substitutions. The appropriate vanishing test there uses the minors
$$
T(a,b,c)T(a',b',c)-T(a,b',c)T(a',b,c),
$$
where $c$ denotes a common choice of all remaining slots and the two active slots vary. These all vanish exactly in the zero or simple case. Indeed if they vanish, every two-slot contraction has rank at most one. At a generic tuple the projective class of the functional in any fixed slot then stays unchanged as each other input is varied separately. Successive replacement makes this class constant, so each flattening has rank one for $T\ne0$. Conversely simple products give zero minors. Any nonzero minor exposes a matrix of rank at least two whose square has rank at least four. This is the geometric test behind the two-copy threshold. It shows explicitly why changing the allowed observations requires changing the invariant.
