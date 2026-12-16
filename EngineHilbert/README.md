# Adaptive recovery on a Hilbert ball

The unknown $h$ belongs to a real Hilbert space, possibly infinite-dimensional. We know a norm bound and finitely many linear inequalities, possibly strict. We can purchase noisy threshold bits on arbitrary bounded linear observations. The objective is to estimate several other linear observations, minimizing the worst absolute coordinate error.

The [executable planner](Source.md) gives the exact minimax error at a given budget and a least-price adaptive tree attaining that error. All that is needed of the space is the rational Gram matrix of the observation vectors. Dependencies and zero vectors are allowed. The proof below uses projection onto active faces, exact square-root comparisons and the Universal Engine's planner. It is a mathematical proof with executable checks.

## Integration from two bits

Consider absolutely continuous $f$ on $[0,1]$ with $f(0)=f(1)=0$ and $\int |f'|^2\le1$. We want $\int f$ using threshold questions at the midpoint. In the derivative inner product, point evaluation at $s$ is represented by $G_s(x)=\min(s,x)-sx$, and integration by $g(x)=x(1-x)/2$. Direct integration against $f'$ on either side of $s$ gives $f(s)$, and integration by parts against $g'$ gives $\int f$. Therefore $\langle G_s,G_t\rangle=G_s(t)$, $\langle g,G_s\rangle=g(s)$ and $\|g\|^2=1/12$. The function bridge constructs this Gram matrix for any rational sites.

```json
{"gram":[["1/4","1/8"],["1/8","1/12"]],"square":1,"constraints":[],"tests":[[[1,0],"-1/4",0,1],[[1,0],0,0,1],[[1,0],"1/4",0,1]],"outputs":[[0,1]],"budget":2}
```

Ask first whether $f(1/2)\le0$. Depending on the answer ask about $-1/4$ or $1/4$. The optimal error is $1/8+\sqrt3/24$. Every fixed pair of the three tests has strictly greater error. For example on $0<f(1/2)\le1/4$ the integral ranges in closure from $-\sqrt3/12$ to $1/4$, giving the stated half-width. The other central interval is its reflection. The outer intervals have smaller width. Omitting the middle test merges the central intervals, and omitting an outer test merges one central interval with an outer one.

## Interface

Save the example as case.json and run `python hilbert.py < case.json` with [the listings](Source.md) beside the [base Engine](../EngineArithmetic/Source.md). Run `python test_hilbert.py` for checks including 40 rank-one instances, strict tangencies, noise and adaptive integration.

Each vector $a$ denotes a linear combination of the listed Gram vectors, with value $a(h)=\langle a,h\rangle$. The field square bounds $\|h\|^2$. A constraint $[a,b,s]$ means $a(h)<b$ if the Boolean flag $s$ is true and $a(h)\le b$ otherwise. A test $[a,b,e,c]$ has positive integer price $c$ and returns whether $a(h)+\eta\le b$ for an unknown fixed error $|\eta|\le e$. Each test has its own error, with no joint restrictions. Thus true is possible for $a(h)\le b+e$ and false for $a(h)>b-e$. Zero error gives deterministic thresholds. Rational data are integers or fraction strings. The budget is a nonnegative integer. An empty prior region is rejected.

A real output is encoded as a list of pairs $[c,d]$ meaning the sum of $c\sqrt d$. The empty list means zero. A leaf is a JSON string encoding one such list per output. Question indices are zero-based.

## Exact optimization in each cell

Project onto the finite span of all listed vectors. Projection preserves every observation and cannot increase the norm. Every projected feasible point is itself a valid input. Use the Gram matrix for all inner products, requiring positive semidefiniteness by symmetric elimination. A zero diagonal of a positive semidefinite matrix forces its entire row to vanish by testing linear combinations of two coordinate vectors.

First fix a full reply string and weaken all strict inequalities. The resulting set is compact. For every linearly independent subset of normals, impose equality in its constraints. Write $u$ for the minimum-norm point of this affine space. The inverse Gram matrix of the selected normals, applied to the right sides, gives the coefficients of $u$ in those normals. If $\|u\|^2>R^2$, discard the subset. For a target vector $y$ let $p$ be its projection perpendicular to those normals, computed by subtracting the analogous Gram solution for $\langle y,a_i\rangle$. The extremizers over this affine slice of the ball include

$$u\pm\sqrt{(R^2-\|u\|^2)/\|p\|^2}\,p$$

when $p\ne0$. Use $u$ alone otherwise. Keep candidates obeying all weakened constraints.

To prove completeness, take a maximizer of smallest norm on the weakened set and choose a basis among the constraints tight there. All other tight equalities follow on the resulting affine space because their normals are linear combinations and their right sides agree at this point. A better point anywhere on the affine slice would give a better feasible point by moving a sufficiently small positive fraction toward it, since all remaining inequalities are slack. The same argument excludes a lower-norm point of equal value. The displayed maximizer, or $u$ for a constant objective, must therefore be retained. Reversing the target gives the minimum. This proof handles tangent slices and prior equalities encoded by opposite inequalities.

For each strict constraint compute the minimum of its left side on the weakened set. It must be strictly below its bound. If all pass, average one witness per strict constraint to satisfy all strictly at once. When there are none, ordinary feasibility suffices. Interpolating toward a strict witness shows every point of the weakened set is a limit of original feasible points. Thus the computed extrema give the exact infima and suprema, even when unattained.

## Pricing and arithmetic

All candidate coordinates are rational plus a rational multiple of one square root. Widths, centers and comparison differences can involve several square roots. For a sum represented by products of chosen radicals, split off the last one as $A+B\sqrt d$, where $d>0$. Equal signs need no further work. With opposite signs the result has sign $\operatorname{sgn}(A)\operatorname{sgn}(A^2-dB^2)$. Products reduce repeated radicals by their squares. Each recursive comparison removes one generator. This works even with algebraic dependencies.

At a leaf, take the envelope of each output interval over every reachable full string consistent with the transcript. Coordinatewise midpoints achieve half the largest width. Approaching opposite endpoints forces at least this error. Candidate widths are therefore differences of a computed upper and lower bound on the same coordinate, possibly from different strings. Exclude widths below the widest single-string interval. For every remaining candidate scanning all questions works. The Engine stops whenever a common midpoint vector fits. Otherwise it minimizes query price plus the worse child price over every splitting question. Induction on the number of strings proves this optimal. Binary search on the sorted widths gives the least affordable error.

The search is exponential in the number of bits and can enumerate many active sets for each string. It uses the finite Gram data independently of the dimension of the original space.
