# Joint traces of words of lengths through four

**Research draft.** Fix $k=\mathbb F_q$ of characteristic $p$ and $V=M_n(k)$. For $h\le2\sqrt n$ let $A_1,\dots,A_h$ be independent uniform in $V$. Consider the trace of each nonempty word in these matrices of length at most four. The traces are constant on cyclic rotations, and for a word $W$ of length at most $4/p$ one has
$$
                         \operatorname{tr}(W^p)=\operatorname{tr}(W)^p.
$$
Index by **free words** in the following sense. Keep one representative per cyclic orbit after omitting all $p$-th powers. Fill in the omitted entries by the displayed identities.

**Theorem.** The full joint law is within total variation $q^{-\Omega_q(n^2)}$ of taking the retained entries independently uniform and filling in the rest. This estimate still holds after conditioning all traces of words of length at most two to vanish. It also holds for a uniformly based trace radical $H$ of dimension $h$ in the normalized pencil through $I$, on the stratum $I\notin H$ in the joint probability sense specified in §3.

## 1. An exposure estimate

Expose the letters in order. At a fresh letter $X$, consider the new retained traces, meaning those involving $X$ and only earlier letters besides $X$. There are $O(h^3)$ such traces. For a nonzero coefficient vector let $P(X)$ be the corresponding linear combination, with the earlier letters understood as parameters. Fix a nontrivial additive character $\chi$ of $k$. We claim
$$
              \mathbb E_{\mathrm{earlier}}
                \left|\mathbb E_X \chi(P(X))\right|
                       \le q^{-\Omega(n^2)} .
              \tag{1}
$$
Take the highest number $d$ of occurrences of $X$ in a retained trace with nonzero coefficient. Apply $d-1$ successive additive differences in the $X$ variable with independent uniform increments $Z_1,\ldots,Z_{d-1}$. For fixed earlier letters repeated Cauchy–Schwarz bounds the $2^{d-1}$-st power of the absolute bias by the average over increments of the absolute bias of the differenced polynomial. This follows at each step by expressing the squared modulus as the average correlation over a uniform shift and using convexity for the next squaring.

The result after differencing is affine linear in $X$. Its linear part has the form $\operatorname{tr}(X Q)$, where $Q$ is a nonzero formal word combination of degree at most three in the earlier letters and the increments. To see nonvanishing, choose a supported cyclic word of top $X$-count, and mark one occurrence of $X$ as the surviving letter. Assign the distinct increments bijectively to the other occurrences. Rotate to put the surviving $X$ first and delete it. The resulting word of $Q$ can arise only from the same cyclic word, by restoring all increments to $X$. Its multiplicity is the number of cyclic rotations preserving the original word. Indeed once the position of the surviving $X$ is fixed, every increment position is prescribed. This multiplicity is the repetition number of the cyclic word and is prime to $p$, because a repetition number divisible by $p$ would give a $p$-th power. Thus there is no cancellation. The argument also covers $d=1$ with no increments.

For any nonzero formal combination $Q$ of words of bounded degree at most three on independent uniform letters, its probability of evaluating to the zero matrix is $q^{-\Omega(n^2)}$. We recall the argument for completeness. Constant nonzero combinations never vanish. Choose a monomial of highest degree $j$ and $j+1$ disjoint coordinate blocks of size $u=\lfloor n/(j+1)\rfloor$. Vary in the letter at position $i$ the block from $i$ to $i-1$ for each $1\le i\le j$. Even repeated letters use disjoint blocks. Condition on all remaining entries. In a product of $j$ finite sets a subset of density $\rho$ contains all $2^j$ corners from two independent choices per coordinate with probability at least $\rho^{2^j}$. This follows inductively by conditioning on the other coordinate pairs, squaring the conditional fraction in the last coordinate and using Cauchy–Schwarz. If all corners evaluate to zero, the mixed difference vanishes. Its block from $j$ to zero is the chosen monomial coefficient times the product of the $j$ independent uniform difference blocks. The chain forces the order and each increment must occur. Such a product vanishes with probability $q^{-\Omega(n^2)}$ since some factor must have corank at least $u/j$ and the uniform corank tail at level $a$ is at most $4q^{-a^2}$ by kernel counting. The corner inequality gives the claimed estimate.

As $X$ is uniform, a nonzero linear part has exactly zero character average by the nondegenerate trace pairing. Averaging the differencing bound and applying convexity proves (1).

## 2. Coupling the exposures

Conditional on the earlier matrices, the total variation distance for the new retained traces from independent uniform values is at most half the sum of absolute nonzero Fourier coefficients by inversion. Its expectation is therefore bounded by
$$
                          q^{O(h^3)}q^{-\Omega(n^2)}=q^{-\Omega(n^2)} .
$$
Conditioning on just the earlier retained values instead of the full matrices cannot increase this expected distance by convexity. The distance for the entire process is bounded by the sum over stages of these expected distances. This follows by replacing the conditional laws by independent uniforms starting at the last stage, leaving each earlier prefix under its original distribution until its turn. The polynomial number of stages does not change the bound.

The event of vanishing through degree two has probability at least $q^{-O(h^2)}$ in the model. Dividing the total variation bound by this probability and allowing a constant factor gives the conditional assertion.

## 3. Normalized pencils

In $S=\langle I,A_1,\ldots,A_{n-1}\rangle$ with independent uniform draws in $V$, let $H=S\cap S^\perp$ for the trace pairing. Suppose an event on based $h$-spaces is specified by the traces through degree four and invariant under changes of basis. Let $\beta_h$ be its probability in the free model conditioned on vanishing through degree two. Then
$$
       \Pr[\dim H=h,\ I\notin H,\ \text{event on }H]
              \ \le\ 4q^{-h(h-1)/2}\beta_h+q^{-\Omega(n^2)} .
$$
Indeed the original list is independent outside probability $q^{n-n^2}$. Choose a candidate coefficient space disjoint from the first coordinate line, at cost at most $4q^{h(n-h)}$. In coordinates adapted to this coefficient space, its $h$ generators followed by the remaining $n-1-h$ draws are independent uniform before constraints. Vanishing through degree two on the first $h$ costs at least $h+\binom h2$ free coordinates in the model. Use the joint trace estimate with its total variation error. The remaining independent draws must each annihilate the indicated $h$-space, costing $h(n-1-h)$ linear conditions in total. Summing gives the bound. The proof also bounds any event tested in a prescribed adapted basis for each candidate coefficient space.

## 4. Three forms from traces

In this section $X=k^h$ is the coefficient space of the letters, $V_2=\bigwedge^2 X$ and $m=\binom h2$. Use $a,b,c,d$ also for their associated matrices, and write $[a,b]=ab-ba$. The following two forms on $V_2$ and one on $X$ are intrinsic.
$$
 \begin{aligned}
      A(a\wedge b,c\wedge d)&=\operatorname{tr}(acbd-adbc),\\
      B(a\wedge b,c\wedge d)&=\operatorname{tr}([a,b][c,d]),\\
      \omega(a,b,c)&=\operatorname{tr}([a,b]c).
 \end{aligned}
$$
Cyclicity makes $A$ alternating, $B$ symmetric and $\omega$ an alternating three-form. In characteristic two the diagonal of $B$ vanishes as well. The statements below concern the free trace model given vanishing through degree two.

The three-form $\omega$ is uniform and independent of $A,B$. Each triple of distinct indices uses a separate difference of two free cyclic traces. The form $A$ is uniform alternating in every characteristic. Indeed its entries above the diagonal are differences of two distinct opposite cyclic words. Such a word with marked opposite pairs $a,b$ and $c,d$ determines the unordered pair of index pairs. There is no collision between entries and neither cyclic word is a proper power. This also works when the two different pairs have one letter in common.

In odd characteristic $A$ is independent of $B$. In each orbit of reversal on cyclic quartic words, the symmetric sums and antisymmetric differences are independent. The formula for $B$ uses only symmetric sums and reversal-fixed words. There are no forced quartic powers in odd characteristic. The law of $B$ is uniform on the symmetric forms subject to
$$
          B(a\wedge b,c\wedge d)
         -B(a\wedge c,b\wedge d)
         +B(a\wedge d,b\wedge c)=0.
                     \tag{2}
$$
This follows by expanding the commutators. For four distinct indices the three pairings are signed differences of the three independent sums on opposite cyclic words, giving precisely this relation. For an index repeated twice and two other indices there is one free pairing, with a nonzero coefficient on a cyclic trace. For two index pairs repeated there is again one free pairing, since $\operatorname{tr}([a,b]^2)=2\operatorname{tr}(abab-aabb)$. Different index multisets involve independent coordinates.

In characteristic two define the alternating four-form
$$
 \Omega(a,b,c,d)= A(a\wedge b,c\wedge d)
            +A(a\wedge c,b\wedge d)+A(a\wedge d,b\wedge c).
$$
View it also as an alternating pairing on $V_2$. Direct expansion gives $B=A+\Omega$. The displayed operation on alternating pairings is a projection onto four-forms, since applying it to a four-form multiplies by three, equal to one in this characteristic. Thus $B$ and $\Omega$ are independent and uniform on the kernel and image of the projection.
