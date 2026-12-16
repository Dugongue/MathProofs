# Integral reduction when the two cross blocks span three dimensions

**Proposition.** For two summands of integral excess two, a saving with $k=h=3$ is impossible if the third slices of **either** summand generate the full integer lattice in their rational span.

Use the notation of [the small-excess theorem](SmallExcess.md) and the case division of [the rational-obstruction proof](TwoGaps.md). We give integral arguments for the remaining cases in which rational lifting was used. Here $k$ is the dimension of the span of the pairs of cross blocks $(\alpha,\beta)=(ad^t,cb^t)$ and $h$ is the excess of the given decomposition length over the sum of the flattening ranks. The full coefficient map $f$ is an isomorphism onto $W_A\oplus W_B$ when $k=h$. Write $p_A$ for the number of pure terms at $A$, $n_A$ for the number of singles assigned to $A$, and $d_A=r(A)-p_A$. Similarly define $p_B,n_B,d_B$. A single has just one nonzero cross block, so it contributes to at most one diagonal. Assign any single with zero diagonal contribution arbitrarily. A double has both cross blocks nonzero. Both $d_A,d_B$ are positive by the coefficient isomorphism and the assumed excesses.

## Splitting off single-term cancellations

The mixed projection $V_A$ of $f^{-1}(W_A)$ has dimension $d_A$. Suppose $n_A$ singles assigned to $A$ occur on $g$ distinct cross-pair lines. On each line all these terms have a common left or a common right direction on $A$, and they vanish on $B$. The coefficient vectors supported on a single group cancelling its cross pair belong to $V_A$. Their lattices together have rank $n_A-g$. Each group costs at most its lattice rank in integral products by the common-factor argument.

Within a group express the cross vector of each term in integer multiples of one primitive vector, and divide the resulting list of multipliers by its content. The resulting primitive linear functional on the group coordinates admits an integral section by Bézout. In $V_A\cap\mathbb Z^m$, where $m$ is the mixed length, subtract the group cancellations so that each group is represented just by this fixed section times its scalar. This splits off all the cancellation lattices as direct summands. There remain

$$
q=d_A-n_A+g
$$

integer basis vectors. In their diagonal contributions each group supplies a scalar multiple of one fixed matrix of rank at most one, since its terms share a factor. We also retain the contributions from the doubles. If $q\le2$ and these matrices lie in a two by three rectangle or its transpose, their integral cost is at most $q+1$. For $q=1$ split a single matrix by Smith normal form. For $q=2$ choose saturated coordinate bases and permute the tensor modes to obtain at most three slices of size two by two. A nonzero integral linear form vanishes on those three slices. The hyperplane argument in [the small-excess theorem](SmallExcess.md) supplies three integral products. Thus the full cost on $A$ in this situation is at most $p_A+(n_A-g)+(q+1)=r(A)+1$.

## A primitive relation on one side

Suppose the slices of $A$ generate every integer matrix in their rational span. Call this the split condition. Its pure matrices generate a saturated lattice. Indeed the inverse under $f$ of an integral matrix in their rational span is integral by the split condition, since the actual slices have integral lifts. The inverse is unique and supported on the pure coordinates of $A$.

Suppose a list of integral outer products in $W_A$ has a nontrivial rational relation modulo the pure matrices. There is an integral relation with relatively prime coefficients on the list, excluding the pure coordinates. Scale the rational relation to make these coefficients primitive and apply saturation to the resulting integral matrix in the pure span.

Here is the form in which we use that relation. There is a group of products with common left factor $a_0$, including either one center $a_0b_1^t$ or two centers $a_0b_1^t,a_0b_2^t$. All remaining products belong to groups with common right factor $b_1$ or $b_2$, indexed by the centers present. Choose primitive integral directions for the common factors, absorbing scalars in the other factors or the slice coefficients. We can eliminate one product without changing the pure matrices or losing integral generation.

For one center, denote the noncentral coefficients in the left and right groups by vectors $x,y$, and the center coefficient by $t$. Adding multiples of the center to the right group can change $t$ by any integer combination of $y$. If $x\ne0$, choose these multiples so $t$ is nonzero modulo every prime dividing $\gcd(x)$, by primitivity and the Chinese remainder theorem. The left group now has primitive coefficient vector. If $x=0$, the right group including the center already has primitive coefficients.

For two centers use $x$ for the left group excluding centers, $y,z$ for the two right groups excluding centers and $t,u$ for the two centers. If $(x,u,z)=0$, the first right group including its center has primitive coefficients. Otherwise change $t$ by combinations of $y$ to make $(x,t,u,z)$ primitive as above. If $(x,t)=0$, the second right group including its center has primitive coefficients. Otherwise change $u$ by combinations of $z$ to make $(x,t,u)$ primitive. These changes are unimodular and preserve the common factors. Within a group having primitive coefficients, a unimodular basis change takes its coefficients to a unit vector. The relation now eliminates one product integrally. All arguments apply after transposing.

## The disconnected case

The exceptional connected sublist has one double, first cross direction $a_0d_0^t$ and second cross direction $c_0b_0^t$. If the separate one-dimensional component consists of singles, replace those by their diagonal projections as in the rational-obstruction proof and use [the integral $k=2$ case](TwoCross.md) for the same two tensors. Otherwise it remains to consider a separate component of two doubles contributing at most one term per block. Then $d_A=n_A,d_B=n_B$. If a side has singles of only one type, say $A$, its $n_A-1$ single cancellations leave one basis vector. The exceptional center is aligned with its single group, and the extra component contributes only one rank-one direction. The last vector thus has rank at most two, giving excess at most one. Both sides must therefore have both types of singles.

All first-side exceptional products can be prescribed separately over $\mathbb Q$ by setting the other component to zero and using the second-side singles to balance the cross blocks. Since $f$ has image $W_A\oplus W_B$, all these first-side products belong to $W_A$. The $n_A+1$ products including the center are dependent modulo the pure terms. If $A$ is split, one can be eliminated by the primitive relation argument. The other component costs just one more term, contradicting excess two. The same holds if $B$ is split instead.

## Projection dimensions three and one

Let $\alpha$ have span of dimension three and $\beta$ of dimension one in the connected case. As shown in the rational-obstruction proof, it suffices to handle three doubles, $d_A=n_A,d_B=n_B$, and joint factor dimensions two on each side of $\alpha$. The $\alpha$ matrices of all singles lie in the two-dimensional kernel of the functional giving $\beta$ on the pair span.

If all singles share a left direction $a_0$, the first diagonal mixed matrices lie in the sum of the space with that common direction and a space of dimension at most two with fixed row direction $b_0$ from the doubles. Modulo $a_0$ on the left their image has dimension at most one. In the lattice of actual residual slices take a basis of the kernel of this projection and extend to an integral basis. All but at most one matrix have rank at most one, and the last has rank at most two. This yields excess at most one. A common right direction works on $B$ instead.

Otherwise the singles occupy two distinct lines, by the rank-one pencil dichotomy. Thus $q=g\le2$. For $A$ the remaining basis vectors have column support of dimension at most two. Their row support has dimension at most three, one per single group and one from the doubles. The rectangle argument above therefore rules out a saving **without a split hypothesis**.

## Projection dimensions one and two

Let $\alpha$ have direction $a_0d_0^t$ and $\beta$ use two lines $c_1b_1^t,c_2b_2^t$ with independent factors on each side. As in the rational-obstruction proof there remain two or three doubles, using both $\beta$ lines. We have $d_A\le n_A,d_B\le n_B$. The sum of the deficits $n_A-d_A,n_B-d_B$ is zero for three doubles and one for two.

Each side needs singles on all three axes. Indeed $q\le g$. At $A$ the first axis contributes one fixed matrix with left direction $a_0$, the two others one each with right directions $b_1,b_2$, while doubles have left direction $a_0$ and right directions $b_1,b_2$. If $g\le2$ the resulting support fits a two by three rectangle or its transpose, a contradiction. The transposed argument applies on $B$.

It follows that every first-side single and each center $a_0b_l^t$ lies in $W_A$, since any cross pair can be cancelled by second-side singles. There are $n_A+2$ such products. Whenever $A$ is split and $d_A=n_A$, eliminating one by the primitive relation gives excess at most one. Likewise for $B$. Thus three doubles are excluded when either side is split, and two doubles are excluded if the side with $d_i=n_i$ is split.

Finally suppose that the split side is $A$ with $d_A=n_A-1$, exchanging the sides and transposing if necessary. Here the $n_A+2$ mixed products modulo the pure span have rank exactly $d_A$, since together with the pure terms they span $W_A$. Their relation lattice has rank three. Apply [the two-relation elimination](Elimination.md) to these three groups of singles and two centers. It leaves at most $n_A$ mixed products, so the total cost is at most $p_A+n_A=r(A)+1$. This completes the case with only one split side required.
