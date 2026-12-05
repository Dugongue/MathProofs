# Exact complexity cutoffs for eliminating a column in matrix multiplication

A numerical limit on a multiplication routine gives polynomial-time, NP-complete and Halting-complete cases at zero, one and two scaling passes. The only input to the decision problem is a signed integer matrix $A$. A successful choice of coefficients must implement $B\mapsto AB$ for every integer right operand of compatible size. All instances use the same arithmetic formula.

## The restriction

Write $A=[D\mid c]$, with $m$ rows and $s^2+1$ columns, $s\ge1$. Lay out the retained columns $a_{ij}$ of $D$ as an $s$ by $s$ table in row-major order. We require the multiplication routine to eliminate the final column $c$ from its left factor. Split the rows of a right operand into $B_{ij,:}$ and the final row $B_{\star,:}$. The proposed implementation is

$$
\sum_{i,j} a_{ij}\bigl(B_{ij,:}+W_{ij}B_{\star,:}\bigr).
$$

Each summand is a column times a row. We can store $D$ and the coefficients needed to generate $W$, and use this formula for every future $B$. This is exact column interpolation with a restriction on the interpolation coefficients. Column interpolation is a standard matrix factorization technique. [Cheng, Gimbutas, Martinsson and Rokhlin, *On the Compression of Low Rank Matrices*](https://amath.colorado.edu/faculty/martinss/Pubs/2004_skeletonization.pdf)

The table $W$ starts at all ones. A row-scaling pass multiplies row $i$ by a freely chosen $x_i\in\mathbb N=\{0,1,\ldots\}$. A column-scaling pass multiplies column $j$ by $y_j\in\mathbb N$. A pass scales the entire table in one chosen direction. The numerical limit $k$ is the maximum number of these passes. The vectors may depend on $A$ and must work for all $B$. All integers in the input have ordinary signed binary encodings.

**Correctness criterion.** The routine works for every $B$ if and only if

$$
\sum_{i,j}W_{ij}a_{ij}=c.
$$

Indeed the difference between its output and $AB$ is the outer product of the residual column $\sum W_{ij}a_{ij}-c$ with $B_{\star,:}$. One may test necessity on the single column vector $B=e_\star$. Conversely a zero residual gives equality for every right operand and every output width. In matrix terms this is the exact factorization $A=D[I\mid\operatorname{vec}(W)]$.

## The cutoff theorem

| Pass limit | Coefficient tables obtainable | Complexity of existence |
|---:|---|---|
| $0$ | $W_{ij}=1$ | In deterministic polynomial time |
| $1$ | $W_{ij}=x_i$ or $W_{ij}=y_j$ | NP-complete |
| Every $k\ge2$ | $W_{ij}=x_i y_j$ | Computably enumerable complete |

All row and column scaling operations commute. Repeated row passes combine by multiplying their scale factors coordinatewise, as do repeated column passes. Thus two passes exhaust all obtainable tables, including the zero table. Equivalently the two-pass interpolation vector has the Kronecker product form $x\otimes y$.

**Zero passes.** Sum the retained columns and compare the result with $c$. These additions take polynomial bit complexity.

**One pass.** Sum each group of retained columns occupying the same table row to obtain vectors $d_i$. A row pass works exactly when $\sum_i x_i d_i=c$ with $x\ge0$ integral. A column pass gives the corresponding system for column groups. Each system has a polynomial-bit solution whenever feasible, by the small-solution bound for integer linear programming. Guess the direction and that solution. [Papadimitriou, *On the Complexity of Integer Programming*](https://dspace.mit.edu/entities/publication/9e3bac47-5459-4374-b9f2-2488412c6f05)

For hardness, take an arbitrary system $Mz=b$ over nonnegative integers. Put column $M_{:i}$ at position $(i,i)$ and put zero columns off the diagonal. Use $c=b$. Either pass direction now gives exactly $Mz=b$. To see NP-hardness directly, for a SUBSET SUM instance $(h_1,\ldots,h_n,T)$ include rows $z_i+t_i=1$ and $\sum_i h_i z_i=T$. The nonnegative integer solutions select exactly the subsets of weight $T$. The dense table still has polynomial size.

**Two passes.** Membership in the computably enumerable sets follows by enumerating all nonnegative integer pairs $(x,y)$ and checking the matrix equation. For hardness, an arbitrary finite system of equations on natural numbers using constants, equality, addition and multiplication suffices. Polynomial equations reduce to such systems by splitting positive and negative parts and giving intermediate values distinct variables. The Diophantine representation theorem supplies a computable many-one reduction from the halting set. [Matiyasevich, *The Diophantineness of Enumerable Sets*](https://www.mathnet.ru/php/archive.phtml?jrnid=dan&option_lang=eng&paperid=35274&wshow=paper)

Index both directions of $W$ by a distinguished $0$ and one index for every variable. Write $W_{ij}=x_i y_j$. Use the following rows of the single input matrix $A$. Each equality $\sum h_{ij}W_{ij}=t$ means that the new matrix row has integer $h_{ij}$ in retained column $(i,j)$ and $t$ in the final column. Coefficients at repeated positions are added.

| Required relation | Matrix row written as an equality |
|---|---|
| Fix the unit | $W_{00}=1$ |
| Identify the two copies of variable $i$ | $W_{i0}-W_{0i}=0$ |
| $z_i=h$ | $W_{i0}=h$ |
| $z_i=z_j$ | $W_{i0}-W_{j0}=0$ |
| $z_i+z_j=z_l$ | $W_{i0}+W_{j0}-W_{l0}=0$ |
| $z_i z_j=z_l$ | $W_{ij}-W_{l0}=0$ |

Since the factors are nonnegative integers, $W_{00}=1$ forces $x_0=y_0=1$. The copy rows now give $x_i=y_i=z_i$. Substitution makes every other row its displayed arithmetic equation. Conversely, extend any solution $z$ by a unit coordinate and take that same vector as both factors. The resulting table satisfies every row. This proves both directions without auxiliary instructions, control flow or an execution certificate.

**Fixed-dimension sharpening.** There exist fixed $m,s$, a fixed retained matrix $D$, and a last column $c(e)$ with just **one varying entry** such that two-pass elimination works exactly when machine number $e$ belongs to the halting set. Choose a single Diophantine polynomial for that set, translate it once into the finite gate system above, and reserve one variable $z_h$ for the input parameter. The only extra row is $W_{h0}=e$. Consequently only that row's final entry changes with $e$. This is an existence construction from the representation theorem. It gives no small numerical bound on the fixed dimensions. The general one-pass NP-hardness reduction allows the dimensions to grow.

## Why one more pass matters

For a small example let the four retained columns form $D=I_4$ and take $c=(1,2,2,4)^\mathsf{T}$. The only correct interpolation table is

$$
W=\begin{pmatrix}1&2\\2&4\end{pmatrix}.
$$

It varies in both directions, so neither possible one-pass orientation works. Two passes with $x=y=(1,2)$ give this table. The same product $x_i y_j$ that permits this elementary interpolation is what makes the multiplication row of the reduction possible.

The following consequences isolate the relevant assumptions.

- **Unrestricted integer weights give a simpler decision problem.** Allowing a separate nonnegative integer $W_{ij}$ at every position gives one integer linear system, hence an NP-complete problem over varying dimensions. Requiring the entire table to factor as $xy^\mathsf{T}$ makes exact feasibility Halting-complete. Thus imposing a storage format on the coefficients alone can take a decidable synthesis problem to an undecidable one.
- **Signed input entries matter.** If $A$ is entrywise nonnegative, two-pass feasibility is NP-complete. Let $H=\max(1,\max_r c_r)$ for a matrix with at least one row. On any solution, a cell with a positive dictionary coefficient in some row satisfies $W_{ij}\le H$. Truncating every factor to $H$ preserves those cells. A zero product stays zero and a positive product at most $H$ already has both factors at most $H$. All other cells have zero dictionary coefficients. This gives a polynomial-bit certificate. The preceding diagonal SUBSET SUM construction uses nonnegative matrix entries, and on its diagonal the products $x_i y_i$ range independently over the natural numbers. It proves NP-hardness in this regime as well.
- **There is no computable precision bound preserving all yes-instances.** If a computable bound on the required factor magnitudes existed as a function of input length, finite enumeration would decide the two-pass language. With a supplied finite bound, enumeration does decide the bounded question. Over any fixed finite field the analogous search also terminates by enumeration.
- **The limit measures a property of the multiplication implementation.** It counts the scaling passes used to represent the column-elimination coefficients. A pass may have many entries and the coefficients may be large. The theorem neither supplies a speedup for evaluating $AB$ nor establishes a transition in the optimal scalar-multiplication count. Exact synthesis with this fixed factor format is the decision problem classified here.

The complexity bounds and the fixed-dimension strengthening have written mathematical proofs. The universal column-folding identity and the equivalence between arithmetic constraints and anchored separable tables have Lean proofs. [Lean statements and proofs](FormalProof.md)
