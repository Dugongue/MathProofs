# Input-dependent arithmetic budgets for matrix multiplication

**Uniform decision theorem.** Fix a finite field, $\mathbb R$, or $\mathbb C$. There is one algorithm that, on input $(m,d,n,r,s)$, decides whether all $m\times d$ by $d\times n$ matrix products can be computed using at most $r$ nonscalar multiplications and $s$ temporary scalar registers. The five integers can be binary encoded. Every computable rule assigning finite caps to each shape therefore yields a decidable language of shapes. In particular no such rule gives a Halting-complete regime.

Here the programs are division-free scalar straight-line programs. Inputs are read-only, registers start at zero, and outputs are write-only copies of register values. A binary arithmetic instruction writes to a register and can overwrite a source. Addition, subtraction, arbitrary constants of the chosen field, and multiplication by such constants are free in the product count. There is no limit on the number of free operations. The inputs to the *decision problem* are dimensions and numeric caps. The program sought must work for every assignment to all operand entries of those dimensions.

## A finite description even when free operations have unbounded length

Let $z$ denote the $N=md+dn$ input entries and $v$ the $s$ register contents. Mark the paid products and the output writes of a successful program. It suffices to write each of the $mn$ outputs once, since an earlier overwritten output cannot be read. There are at most $r+mn$ marked events. Between consecutive events the registers undergo an affine transformation

$$
v\longmapsto Mv+Uz+b .
$$

This follows by composing the free instructions. A value which is constant on all inputs may also be replaced by that field constant. The converse is essential because the space bound remains in force.

**Same-width realization.** Every such affine transformation is executable with the same $s$ registers and zero charged products. Row and column elimination over a field writes $M=P D Q$, where $P,Q$ are invertible and $D$ is diagonal with entries zero or one. Apply $Q$, then $D$, then $P$ to the register vector. Invertible matrices are products of elementary row operations. A row scaling uses one register, a swap uses three in-place additive instructions, and for $a\ne0$ the row operation $v_i\gets v_i+a v_j$ uses

$$
v_i\gets a^{-1}v_i,\qquad v_i\gets v_i+v_j,\qquad v_i\gets av_i .
$$

The inverse is a program constant. This sequence also adds $a z_j$ to a target register by reading an input in the middle instruction. Apply these updates and the constant additions after the linear part. This proves the realization for every $M$, including singular matrices which discard register values. The zero-register case cannot emit a positive-size output under the stated convention. [Lean proof of the same-width linear realization](FormalProof.md)

**Decision procedure.** Enumerate the finitely many orders of at most $r$ products and exactly $mn$ output events, together with their operand, destination, and output labels. Allow an arbitrary affine block before each event. For each order introduce unknown coefficients for its affine blocks. Symbolically evaluate the resulting registers, starting at zero. The event count bounds the degree in $z$ by $2^r$, and the symbolic computation terminates for each order. Every correct program supplies one satisfying order and choice of coefficients. Conversely, the realization theorem turns any satisfying choice into a legal program with the specified two caps.

Over an infinite field, equality for all inputs is equivalent to equality of polynomial coefficients. Matching each emitted polynomial with its prescribed entry $\sum_{j=1}^d A_{ij} B_{jk}$ gives a finite system of polynomial equations in the block coefficients. Over $\mathbb R$ decide the existential system by real quantifier elimination. Over $\mathbb C$ split unknowns and equations into real and imaginary parts and use the same algorithm. Over a fixed finite field enumerate the block coefficients and evaluate on every field-valued input. Pointwise evaluation here also handles different formal polynomials that represent the same function. All loops are finite or use a decision procedure. The runtime can be very large. [Tarski, *A Decision Method for Elementary Algebra and Geometry*](https://www.ucpress.edu/books/a-decision-method-for-elementary-algebra-and-geometry/epub-pdf)

The same infinite-field proof works over a fixed field with an effective decision procedure for existential polynomial equations with prime-field coefficients. If the input entries are restricted to integers but the allowed constants and exact arithmetic are real or complex, equality on all integer inputs still forces a polynomial identity. If the implementation constants themselves must lie in $\mathbb Q$ or $\mathbb Z$, real quantifier elimination does not enforce that restriction. No claim of uniform decidability or Halting-hardness for those restricted-constant matrix-multiplication families follows here. An arbitrary polynomial feasibility instance and the special equations generated by ordinary matrix multiplication are different families.

## The classical scalar-product count

For bilinear algorithms with no register cap, the proof is shorter. A candidate with budget $r$ has the form

$$
AB=\sum_{h=1}^r \ell_h(A)\,q_h(B)\,C_h .
$$

The entries of the linear forms and output coefficient matrices are the unknowns. Matching each left-input/right-input basis pair gives explicit cubic equations. This is uniform in all four numbers $(m,d,n,r)$ and yields the same finite-field, real and complex decision procedures. If only the register cap is supplied in the general straight-line model, it already has a direct test in characteristic zero: for positive dimensions one register suffices for inner dimension one and two suffice for every inner dimension. With one register the quadratic part of any intermediate of degree exactly two must be a scalar multiple of a product of two linear forms. Addition with a raw input preserves that invariant, combining the register with itself doubles or erases it, and a nonzero product of degree two has factor degrees $1+1$ or $0+2$. Its Hessian has rank at most two, whereas a length-$d$ dot product has Hessian rank $2d$. Over a fixed finite field, register-only feasibility can alternatively be decided by finite-state reachability: each register stores a function on a finite input space, and the subset of correctly emitted output labels is finite. [Brent, *Algorithms for Matrix Multiplication*](https://maths-people.anu.edu.au/~brent/pub/pub002.html)

## The NP question depends on how dimensions are encoded

A decision procedure rules out Halting-completeness by itself. It does not establish polynomial time. There is a separate obstruction to an NP-complete middle regime under ordinary polynomial-time many-one reductions. If a fixed scaling law is evaluated on a canonical tuple of **unary dimensions**, only polynomially many distinct valid input strings have length at most $L$. Its language is sparse. By Mahaney's theorem, NP-completeness of such a language would imply P = NP. This observation applies regardless of the field. For the bilinear multiplication count with unary dimensions and a separately supplied binary $r$, first replace $r$ by $\min(r,mdn)$, which preserves feasibility by the classical multiplication formula. The normalized input language is sparse for the same counting reason. If the original problem were NP-complete, the normalized language would also be in NP and NP-hard. The sparsity argument makes no such assertion for compact binary dimensions. [Mahaney, *Sparse Complete Sets for NP*](https://www.sciencedirect.com/science/article/pii/0022000082900022)

## Where an actual Halting cutoff can enter

Supplying a numeric cap for one size and asking whether a supplied budget program works **at all sizes** use different quantifiers. The distinction already appears for a dot product. A length-$d$ dot product in the bilinear model needs exactly $d$ products, since its coefficient matrix is the identity of rank $d$; summing the $d$ coordinate products attains the bound.

Given a Turing machine $e$, let $r_e(d)=d$ if it has not halted in its first $d$ steps and $r_e(d)=d-1$ otherwise, for $d\ge1$. This rule is total, computable, nondecreasing and within one unit of $d$. At any supplied size its feasibility is decidable. Yet there exists a size where the rule fails exactly when $e$ halts. Over a promised total budget rule, a violating size can be found by enumerating sizes and evaluating the rule. In particular the displayed, syntactically uniform family indexed by $e$ gives a Halting-complete failure question and a co-Halting-complete all-sizes feasibility question. The extra power comes from quantifying over sizes with a program as input. A single supplied matrix size and numeric budget have neither feature.

The same-width linear realization has been checked in Lean. The affine extension, finite event enumeration, decision theorem, sparsity observation and all-sizes reduction have written proofs.
