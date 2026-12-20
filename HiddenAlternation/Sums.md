# From a single integer equality to containment of sumsets

For a finite list $w$ of binary-encoded integers write
$$
 S(w)=\{\sum_i w_i b_i:b_i\in\{0,1\}\}.
$$
This is a description of a set, with no instruction to enumerate it. For sets of integers use addition and the residual
$$
 T\ominus U=\{z:z+U\subseteq T\}.
$$
The defining equivalence $V+U\subseteq T\iff V\subseteq T\ominus U$ follows by expanding quantifiers. Addition, tested at a target, is existential choice of a summand. The residual is universal testing of every shift.

## A static division between levels

**Theorem.** Membership of a specified integer in a subset sumset is NP-complete. Containment
$$
 b+S(u)\subseteq S(v)
$$
is $\Pi_2^P$-complete. Both hold for nonnegative list entries and nonnegative target or shift. There is only one scalar coordinate. The containment input consists solely of two lists and a number.

Membership upper bounds follow by naming subsets. For containment choose all bits for the left side universally and all bits for the right side existentially. Different descriptions of the same sum make no difference.

For hardness encode the accepting computation of a Boolean verifier by width-three clauses using final existential gate bits. For each clause let $l_j$ count its true literals, with repetitions allowed. Its satisfaction is equivalent to
$$
 l_j-1-a_j-2b_j=0
$$
for some two fresh bits. The residual is between $-4$ and $2$. Weight the equations by $8^j$ and add. In a zero sum the least nonzero residual would be divisible by eight, impossible. This yields a single affine equality with polynomial-length coefficients. Move universal terms to the left and existential terms to the right, with a constant shift on the left. Complement individual bits with negative coefficients and adjust the shift. These are bijections on the independent blocks. If the resulting shift is negative, the empty left subset gives immediate failure, so output a fixed false instance. For a single existential block the same proof gives ordinary subset sum. This proves both reductions.

## A generator with unbounded reuse

Consider chain expressions starting at $\{0\}$, ending with the membership test for $t$. Use the two typed constructors
$$
 A_w(T)=T+S(w),\qquad
 B_{u,v}(T)=(T+S(v))\ominus S(u).
$$
A accepts either sort and returns a set available for further use. B accepts only an available set and returns a test set. This is the [two-instruction architecture](Interfaces.md) realized by integer set operations. At the ground level B alone is exactly the containment problem. A alone combines lists. Neither leaves equality to zero. With both the classification is PSPACE-complete.

Indeed expanding membership in an A node changes the target by subtracting a chosen subset sum. B changes it by adding a universally selected sum then subtracting an existentially selected one. All intermediates have polynomial bit length along one path. Conversely take the same packed clause equality with any alternating prefix ending existentially. Complement signs within their own blocks to implement the prescribed addition or subtraction direction, adjusting the signed final target. Assign each universal block and its following existential block to B. Return between B nodes by A with a zero weight. A leading existential block uses A. The resulting predicate is exactly membership in the expression. This also supplies all positive fixed-depth lower bounds from the interface theorem. Without a return restriction, repeated B alone already suffices.

## A second independent removal

Let $W$ be the sum of the absolute values of every list entry in the expression, counting occurrences. A backward table of reachable partial targets in $[t-W,t+W]$ costs polynomial time in the expression size and $1+W$. Process each bit by taking OR or AND of the two successor entries. Start at the singleton test and work backwards, keeping only partial targets reachable under the preceding absolute budget, so all looked-up rows are present. Equivalently fill all rows and ignore entries whose values can never be reached. Thus unary magnitudes make the entire unrestricted algebra tractable. Dividing out a common factor of all weights first is valid if the target is divisible, with immediate rejection otherwise. If all lists are zero, test the target directly.

The same existential and universal shifts survive the magnitude restriction. What disappears is the capacity to distinguish exponentially many intermediate totals. This is a concrete reason why detecting only the two polarities cannot predict hardness.
