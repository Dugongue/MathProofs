# Standard multiplication and register budgets for matrix multiplication

For ordinary matrix multiplication, every fixed budget on scalar multiplications, temporary registers, or both gives a polynomial-time decision problem on matrix dimensions. This conclusion holds for any fixed coefficient field in the straight-line model below, even when the optimal algorithms are unknown. The dot product gives an explicit example in which the entire two-budget feasibility region can be determined.

## Why every fixed budget gives an easy dimension test

Fix a field and ask whether there exists a straight-line algorithm that works on **all** pairs of input matrices of shape $m\times d$ and $d\times n$. The dimensions are the input to this decision problem. The caps are upper bounds. Inputs may be replaced by the constant zero and unwanted outputs discarded. Under a live-register cap, inputs are read-only and output writes do not supply additional storage for later computations.

**Theorem.** For each fixed budget tuple there is a finite list $F$ of excluded shapes such that $(m,d,n)$ is feasible exactly when no member of $F$ is coordinatewise at most $(m,d,n)$. The same statement holds for any fixed number of shape dimensions and any feasibility predicate preserved by decreasing those dimensions.

**Proof.** An algorithm for a larger shape multiplies a smaller pair by zero padding. At the level of its arithmetic instructions this substitutes constants for missing entries and suppresses extra output writes. The same instructions use at most the original number of products and live registers. Thus feasibility is downward closed. For square products alone this already proves that the feasible sizes form an initial segment, possibly empty or infinite.

In a finite power of the natural numbers every antichain is finite. Indeed an infinite sequence of naturals has an infinite nondecreasing subsequence. Either one value occurs infinitely often, or every tail is unbounded and one can select a strictly increasing subsequence. Apply this successively to the finitely many coordinates. The minimal infeasible shapes form an antichain and hence a finite list. Every infeasible shape dominates a minimal one, since the box of smaller shapes is finite. Conversely any shape dominating an infeasible one is infeasible. This proves the claimed test, including for positive dimensions by shifting each coordinate by one. This is the finite-basis property of Dickson's lemma. [Blondin, Finkel and McKenzie, finite bases for well-quasi-orders](https://www7.in.tum.de/~blondin/backup/papers/BFM14.pdf)

For a fixed budget this list is a constant in the decider. Comparing binary dimensions against it takes linear time in the encoded input length. In particular a Halting-complete fixed-budget slice is impossible. NP-completeness of such a slice under polynomial-time reductions would imply P = NP. The proof does not compute the finite list uniformly from an arbitrary budget. It also does not cover an input-dependent resource allowance by simply treating it as a constant.

## Scalar multiplications

In the bilinear model, $r$ multiplications mean at most $r$ products of a linear form in the left input with a linear form in the right input, followed by linear recombination. For a fixed shape the exact feasibility threshold is its multiplication tensor rank. For square matrices at least $n^2$ such products are necessary: all possible output matrices lie in the span of the $r$ output coefficient matrices, and setting the left input to the identity realizes every output matrix. The classical formula gives an upper bound of $n^3$. In particular, a fixed $r$ can cover only the finitely many square sizes $n\le\lfloor\sqrt r\rfloor$. [Brockett and Dobkin, *On the Optimal Evaluation of a Set of Bilinear Forms*](https://www.sciencedirect.com/science/article/pii/0024379578900125)

The variable-budget question is also decidable in the bilinear model over a fixed finite field, over the reals, and over the complexes. With the dimensions and $r$ supplied, write the coefficients of the two input forms and the output weights for every product as unknowns. Matching each input-pair coefficient in every output gives finitely many cubic equations with integer coefficients. A fixed finite field permits exhaustive search. Real quantifier elimination decides real feasibility. For complex feasibility split every coefficient into real and imaginary parts and use the same decision procedure. The field matters for this uniform argument. [Brent, *Algorithms for Matrix Multiplication*](https://maths-people.anu.edu.au/~brent/pub/pub002.html) · [Tarski, *A Decision Method for Elementary Algebra and Geometry*](https://www.jstor.org/stable/jj.8501420)

## An exact joint cutoff

Use a characteristic-zero field, division-free scalar straight-line instructions $+,-,\times$, read-only inputs, and write-only outputs. Each binary instruction writes to a temporary register and may overwrite a source register. An output copies a register. There is no fused multiply-add. Count products of two nonconstant quantities, and allow unlimited additions, constant scalings and input rereads.

For the $1\times d$ by $d\times1$ product with $d\ge1$, the following two inequalities are jointly necessary and sufficient:

$$
r\ge d,\qquad s\ge \min(d,2),
$$

where $r$ counts nonscalar multiplications and $s$ counts temporary scalar registers.

**Sufficiency.** Compute the first product in an accumulator. For each subsequent pair compute its product in a second register, then add it to the accumulator. This uses exactly $d$ products. For $d=1$ the second register is unnecessary.

**Multiplication lower bound, including mixed operands.** Regard each intermediate value as a polynomial in the $2d$ inputs. At the origin, the Hessian of $uv$ is

$$
u(0)H_v+v(0)H_u+\nabla u(0)\nabla v(0)^{\mathsf T}+
\nabla v(0)\nabla u(0)^{\mathsf T}.
$$

Only the last two terms are new, and their sum has rank at most two. Input and constant Hessians vanish; additions and constant scalings take linear combinations of previous Hessians. By induction the output Hessian belongs to the span of at most $r$ matrices of rank at most two, one for each paid product. Its rank is at most $2r$. The dot product has Hessian with zero diagonal blocks and identity off-diagonal blocks, of rank $2d$, giving $r\ge d$.

**Register lower bound.** With one scalar register, whenever its polynomial has degree exactly two, its homogeneous quadratic part is a scalar multiple of a product of two linear forms. To prove this invariant, the only non-input polynomial available to an instruction is the current register value $P$. Adding or subtracting an input or constant leaves a quadratic part unchanged up to sign. Combining $P$ additively with itself doubles it or gives zero. An overwritten value formed only from raw operands satisfies the invariant directly. For a nonzero product, total degrees add. A quadratic result therefore comes either from two affine factors or from a constant times a quadratic already satisfying the invariant. This exhausts the instructions, including ones that discard a high-degree intermediate.

The Hessian of a product of two linear forms has rank at most two. For $d\ge2$ this contradicts the dot product's Hessian rank $2d$. At least one register is needed even for $d=1$ under the stated output convention. This proves the joint criterion.

Consequently the minimum register count alone for **every** positive rectangular shape is one when $d=1$ and two when $d\ge2$. Compute the outputs successively for the upper bound. For the lower bound, retain only one input row and one input column, specialize other input entries to zero, and extract their dot product. The exact register numbers depend on the instruction and output conventions; a fused multiply-add permits accumulation in one register.

## What changes when the left matrix is supplied

Suppose instead that a particular signed integer matrix $A$ is given to a compiler and the program must compute $AB$ for every $B$. If only multiplications and temporary scalar registers are charged, **zero multiplications and one accumulator always suffice together**. For each output entry start from zero and add or subtract each appropriate entry of $B$ exactly $|A_{ij}|$ times, then emit and reuse the accumulator. This can use many additions. It proves feasibility under exactly the two stated budgets, including when integer constants have large binary encodings.

This explains why an undecidability result for selecting constrained interpolation coefficients cannot be transferred to the ordinary resource budgets. The coefficient-selection rules restrict which implementations qualify. The ordinary budgets permit the direct algorithms above.

The finite-basis statement for every finite number of dimensions has a kernel-checked Lean proof. The arithmetic specialization, complexity interpretation, and exact dot-product bounds have written proofs. [Lean proof](FormalProof.md)
