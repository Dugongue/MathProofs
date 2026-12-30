# Unambiguous games on automorphism subgroups

AI-assisted informal proofs. We give a direct game for both GI and graph nonisomorphism. Each move has a polynomial-size description. At **every** position, including positions reached by mistakes, if the player to move can win there is exactly one winning move. The cost is alternation. The proof does not give a one-message verifier.

GI membership in unambiguous alternating polynomial time is known from [Crâsmaru et al.](https://cse.buffalo.edu/~regan/papers/pdf/CGRS04.pdf). Here the number of moves is controlled directly by the subgroup chain length of the source graph. A [signed count](Cancellation.md) makes the associated cancellation explicit. A [separate criterion](Translation.md) allows the alternating checks to be replaced by a single proof under an additional hypothesis over any field.

## Statement

Put $G=\operatorname{Aut}(X)$ for the source graph and let $\ell(G)$ be the maximum number of strict inclusions in a chain from the identity subgroup to $G$. There are uniform polynomial-time unambiguous alternating games for the following tasks.

* Decide $X\cong Y$ with at most $\ell(G)+1$ moves.
* Decide $X\not\cong Y$ with at most $\ell(G)+2$ moves.
* Evaluate any fixed deterministic polynomial-time Boolean test of the input and the exact source group, with at most $\ell(G)+1$ moves.

Here a move is one block of choices by the same player. Invalid strings immediately lose for that player. One may omit a final challenge when no larger subgroup is possible by the a priori bound below. Equivalently count only legal moves, treating an unsuccessful attempt at another challenge as a terminal check. We specify the convention for ordinary alternating machines below.

For $n\ge1$ source vertices, [Cameron, Solomon and Turull, Theorem 1](https://doi.org/10.1016/0021-8693%2889%2990256-1) give

$$
\ell(G)\le\ell(S_n)=\lfloor(3n-1)/2\rfloor-b(n),
$$

where $b(n)$ counts ones in the binary expansion. Also $\ell(G)\le\Omega(|G|)$, counting prime factors with multiplicities, by multiplying successive indices. The empty graph is immediate.

## The challenge rule

Represent each subgroup by the unique stabilizer table in the [transcript construction](../OrbitHitTranscripts/Transcripts.md). Its entries are the least permutations realizing the possible images in each successive stabilizer, with specified blanks elsewhere. Check the generated subgroup, its containment in $G$ by testing generators on $X$, and exact agreement with its recomputed table. Containment and strict inclusion of two such subgroups are polynomial-time tests by [permutation group algorithms](https://hdl.handle.net/1813/6282).

After a claim that $H\le G$ is full, the other player may name **any** $K$ with $H<K\le G$. This is itself a claim of fullness, open to exactly the same challenge. Whoever has no legal move loses. At $H=G$ no challenge exists. At $H<G$ the move to $G$ wins, and each move to a proper $K$ loses to the reply $G$. Induction on remaining height proves global uniqueness. The verifier never decides fullness when checking the legality of a move.

## Initial claims

For a Boolean test of the full group the first player names $H\le G$ satisfying the test in its canonical encoding. Only $G$ can win. For a negative decision replace the test by its complement.

For GI the first player names $H\le G$ and an isomorphism $f:X\to Y$ least in $fH$. Verify isomorphism directly. Check the least map by minimizing the next image over the orbit under the stabilizer of preceding points. Play the challenge rule on $H$. All proper groups lose regardless of the map. For the full group all maps constitute a single coset if any exist.

For graph nonisomorphism the first player simply names $H\le G$. The opponent has two kinds of challenge.

1. Name a strict overgroup as above.
2. Provide an isomorphism $f$ least in $fH$, retaining the claim that $H$ is full. The other player can now challenge that fullness by the ordinary strict-overgroup rule only.

If $H<G$, every second-kind challenge loses to $G$, even if there were many cosets. The only winning challenge is the first kind naming $G$. If $H=G$, only the second kind is possible, with exactly one choice when the graphs are isomorphic. Thus at the initial position only the true full group can win, precisely in the nonisomorphic case. A play has at most one map challenge and at most $\ell(G)$ strict enlargements.

## Machine interpretation

The stated bounds count legal moves. On an alternating machine a terminal attempt to make an illegal move can add one block to the instance-dependent count, since the machine need not know $\ell(G)$. For a worst-case bound in $n$, stop after $\ell(S_n)$ strict inclusions, when fullness is forced. Thus one initial block and $\ell(S_n)$ challenge blocks suffice for GI and group predicates, with one more allowed for nonisomorphism. For nonisomorphism the special map challenge is still allowed at the cutoff if unused. Binary implementation within a block preserves unambiguity since at most one entire string wins. With the first player existential, this is exactly one accepting successor at each accepting existential position and one rejecting successor at each rejecting universal position.

One positive and one negative game can be run with either choice of the source graph. No promise on generators, rigidity or order is used.
