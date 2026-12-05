# Arithmetic budgets over the integers and rationals

Let $D$ be $\mathbb Z$ or $\mathbb Q$. Given five positive-size or nonnegative-budget integers $(m,d,n,r,s)$ in binary, ask whether some division-free straight-line program with constants in $D$ computes every $m$ by $d$ times $d$ by $n$ product, using at most $r$ nonscalar multiplications and $s$ temporary scalar registers. Inputs are read-only, outputs are write-only copies of register values, additions and scalar scalings are free in the product count, and program length is unrestricted. A yes-instance has a checkable witness. The results below do not settle decidability or Halting-hardness for the full five-input problem.

## An exact result for tensor-power scaling

Consider the classical bilinear multiplication count, with enough registers to evaluate a decomposition. Fix a rectangular base shape $(u,v,w)$ with positive dimensions and a real budget base $b\ge1$. At parameter $k\ge0$ take shape $(u^k,v^k,w^k)$ and product cap $\lfloor b^k\rfloor$. For each choice of $D$, shape base and budget base, **the feasible values of $k$ form an ultimately periodic set**. Consequently this language of exponents is in P, including when $k$ is encoded in binary. The statement is per fixed choice of bases.

**Proof.** An ordinary matrix-multiplication tensor for the componentwise product of two shapes is the tensor product of the two ordinary multiplication tensors, up to reindexing. Indeed, identifying a matrix index with a pair of indices makes each defining Kronecker delta the product of the two corresponding deltas. Tensoring two decompositions therefore multiplies their numbers of summands, with coefficients still in $D$. If $k$ and $\ell$ are feasible, then their product construction has at most $\lfloor b^k\rfloor\lfloor b^\ell\rfloor\le\lfloor b^{k+\ell}\rfloor$ summands. Thus $k+\ell$ is feasible. At exponent zero, one scalar product suffices.

If zero is the only feasible value, the assertion follows. Otherwise choose a positive feasible $p$. In each of the $p$ residue classes, either no exponent is feasible or there is a least feasible representative $h_i$. The feasible members of that class are exactly $h_i,h_i+p,h_i+2p,\ldots$, by closure under addition of $p$. Testing a residue and comparing with a fixed threshold takes polynomial time on binary $k$. This yields no uniform procedure for finding $p$ and the thresholds from arbitrary bases. [Lean proof of the residue thresholds](FormalProof.md)

## Scaling at all square sizes

Write $R_D(n)$ for the exact bilinear rank of ordinary square matrix multiplication over $D$, and define

$$
\gamma_D=\inf_{t\ge2}\frac{\log R_D(t)}{\log t}.
$$

Use a pure power cap $\lfloor n^\alpha\rfloor$. For every fixed $\alpha<\gamma_D$, no size $n\ge2$ is feasible. For every fixed $\alpha>\gamma_D$, every sufficiently large size is feasible. In particular the only exponent whose slice could be outside P is $\gamma_D$. Varying this scalar exponent cannot give three distinct P, NP-complete and Halting-complete phases. This proof needs no numerical value for $\gamma_D$ and makes no assertion equating its integer and rational values.

**Proof.** The lower side follows immediately from the definition of the infimum. On the upper side choose $t\ge2$ with $\beta=\log_t R_D(t)<\alpha$. Zero-padding and tensor powers give, for $n\ge2$,

$$
R_D(n)\le R_D(t)^{\lceil\log_t n\rceil}\le R_D(t)n^\beta .
$$

Eventually the right side is at most $n^\alpha$. Since $R_D(n)$ is an integer, taking the floor of the cap preserves the conclusion. The tensor-power theorem also covers the critical exponent on each fixed ray $n=q^k$ by taking $b=q^{\gamma_D}$. Independent register caps and independent integer product budgets are outside these bilinear scaling conclusions.

## What is uniform for arbitrary numeric caps

**Semidecision.** Enumerate finite programs with constants in $D$ and at most $s$ registers. Their intermediate and output polynomials have computable coefficients in $D$. Expand them symbolically, count products with two nonconstant operands, and compare each output polynomial with the corresponding entry of $AB$. Polynomial identity is equivalent to correctness on all inputs here because both domains are infinite integral domains. Enumeration accepts every feasible tuple.

One can also eliminate the arbitrary length of the free part for both constant domains. Mark the at most $r$ paid products and the $mn$ final output writes. Between events the registers undergo a transformation $x\mapsto Mx+Uz+c$ in the live state $x$ and original inputs $z$. Over $\mathbb Q$, Gaussian elimination implements every $M$ at the same width. Over $\mathbb Z$, apply **Smith normal form**: write $M=P\Delta Q$ with unimodular $P,Q$ and integral diagonal $\Delta$, including the singular case. Unimodular transformations use row swaps, sign changes and additions of integer multiples of another row. An added multiple can be performed by repeated addition or subtraction without a spare register. A swap needs three additive instructions. Diagonal scaling uses allowed integer constants. The input term and translation can then be added to each register, one input at a time. Thus every proposed affine block can actually be implemented over the required domain with the stated width.

For each of finitely many event orders and choices of source and destination labels, unknown block coefficients now give a finite system of polynomial equations over $D$ by output coefficient matching. This reduces ordinary budget feasibility **to** general polynomial feasibility. It gives no reduction in the reverse direction. Shitov's universality theorem builds an input-dependent tensor for a given polynomial system. Ordinary multiplication supplies only its dimensions and the tensor with the prescribed multiplication-table entries. [Shitov, *How hard is the tensor rank?*](https://arxiv.org/abs/1611.01559)

**Effective height criterion.** For this event description, uniform decidability is equivalent to a total computable bound in the binary input length on the bit lengths of a sufficient witness's block coefficients. For rationals count the numerator and positive denominator in reduced form. A bound permits finite enumeration of all event patterns and coefficient tables. Conversely, given a decider, list the finitely many valid inputs up to length $L$, discard the no-instances, find one witness for each remaining input by enumeration, and record the maximum height, or zero for an empty list. This concerns effective affine coefficients. Bounding only the values of literal constants in individual instructions leaves unbounded additions available.

There is also an exact relation for **bilinear rank without a register cap**. For any integral multiplication tensor $T$, rank at most $r$ over $\mathbb Q$ is equivalent to the existence of some positive integer $h$ for which $hT$ has rank at most $r$ over $\mathbb Z$. Clear the denominators of all three factors in every summand and take a common multiple of their denominator products. Conversely divide the output factor of every integral summand by $h$. This does not produce an integral decomposition of $T$ itself at that rank. Concrete schemes whose symmetry orbits contain no rational representative illustrate another limitation of descent; that statement concerns an orbit, not all decompositions of that rank. [*Complex to Rational Fast Matrix Multiplication*](https://arxiv.org/abs/2602.13171)

Monotonicity, tensor-product upper bounds and a polynomial upper bound cannot alone decide the exact frontier. As a logical example, let $K$ be a computably enumerable complete set supported on integers at least two, set $f(1)=1$, and set $f(n)=n^2+1+\mathbf 1_{n\notin K}$ for $n\ge2$. This function is increasing and upper semicomputable, lies between $n^2$ and $n^3$, and is submultiplicative: for $a,b\ge2$, $(a^2+1)(b^2+1)>(ab)^2+2$. Yet $f(n)\le n^2+1$ detects $K$ on $n\ge2$. This example is an abstract function, with no claim that an ordinary multiplication rank realizes it.

## What explicit dimensions rule out

With canonical **unary dimensions and binary budgets**, the full joint feasibility problem cannot be NP-complete under polynomial-time many-one reductions unless P = NP. This holds for both $D$ and for general division-free straight-line programs with the stated conventions.

Put $T=mdn$. First replace $r$ by $\min(r,T)$. When $s\ge2$, the ordinary dot-product algorithm uses at most $T$ products and two registers. When $s=0$, no positive-size result can be emitted. When $s=1$ and $d=1$, one register computes every outer-product entry and $T$ products suffice. For $s=1$ and $d\ge2$, even a length-two dot product is impossible. Indeed, whenever the single register contains a degree-two polynomial its quadratic homogeneous part is a product of two linear forms up to a scalar. An addition with a raw input preserves this property, combining the register additively with itself doubles or erases it, and a nonzero product of degree two has factor degrees $1+1$ or $0+2$. Such a quadratic part has Hessian rank at most two. The polynomial $x_1y_1+x_2y_2$ has Hessian rank four over $\mathbb Q$ and is obtained by specialization from any of the claimed shapes.

Next replace $s$ by $\min(s,r+3)$ using the normalized $r$. Every program with at most $r$ products can be evaluated by storing those product values permanently. Each next operand is an affine form in the inputs and earlier stored products. Two accumulator registers and one scratch register suffice to form both operands and store their product, with only free work in assembling the forms. Outputs are affine forms in the same list. This simulation works over $\mathbb Z$ and $\mathbb Q$ and preserves the counted product budget.

The normalized budgets are at most $T$ and $T+3$. After normalization each number in the tuple ranges over only polynomially many possibilities for an input of unary dimension length at most $L$. The normalized language is sparse, and normalization is polynomial-time and preserves the answer. If the original problem were NP-complete, the normalized language would likewise be NP-hard and in NP, contradicting Mahaney's theorem unless P = NP. This argument does not apply to succinct binary dimensions, and sparseness alone does not exclude completeness for computably enumerable sets under computable reductions. [Mahaney, *Sparse Complete Sets for NP*](https://www.sciencedirect.com/science/article/pii/0022000082900022)

The residue-threshold theorem has a kernel-checked Lean proof. Tensor closure, the off-critical power-law result, the arithmetic normal form and the sparsity result have written proofs. None decides the unrestricted binary tuple or proves it Halting-complete.
