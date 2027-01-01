# Changing the target while keeping the moves compact

Fix the **same** compact set $V$, state update $R$ and initial encodings as in [One contracting game](SmoothGame.md). Now every point of $V$ is a legal move for either player.

**Theorem.** For open targets every winning state has a finite winning horizon. For one fixed closed target, the winning problem on a computable sequence of initial states has exactly the degree $W$ of [open games on Baire space](Games.md). The closed target is the zero set of a nonnegative computably smooth function of every Gevrey order greater than one. One fixed initial-state map of the lower power gives a winning event of raw probability $d p_W$.

The open-target assertion is the compactness argument at the end of [SmoothGame](SmoothGame.md). Here is a proof of the closed-target assertion, including its upper bound.

## From noncompact moves to closed tests of finite histories

A move in $V$ is now any binary tape. A tape encodes an original Baire move if it contains infinitely many zeros, separating finite runs of ones. We first give a rule by a computable list of closed conditions on finite histories. Satisfying one condition at any time wins for the first player. All successful conditions persist as facts about earlier rounds.

The first player proposes an original move as a tape $p$. The second responds in one of two ways.

* A leading zero continues the simulation with the remaining tape $q$ as the response. If $q$ is eventually all ones, the first player wins. The original open winning cylinders are tested only on completed simulation rounds that received this continuation response.
* A leading one ends the simulation and challenges the most recent $p$. Read the remaining response up to its first zero, interpreting the initial run of ones as $N$. The first player wins if no zero occurs in this challenge code, or if $p$ has a zero at some position at least $N$. After a challenge there are no new simulation rounds.

Every rule is a countable union of effective closed conditions on finite histories. Eventual ones is a union over tail starting points. A failed termination of a challenge code is closed. Existence of a zero beyond a specified position and success in an original open cylinder are unions of finite digit cylinders. The finitely many continuation flags required before a round are clopen. Test the empty original winning prefix separately when applicable.

If the first player had a winning strategy originally, legal proposals following it win. Every challenge to a legal proposal succeeds for the first player, and an invalid continuation response also wins. Conversely a defending strategy in the original game uses legal continuation responses against legal proposals. At the first invalid proposal choose $N$ beyond all its zeros. This challenge prevents that round from establishing a simulated win. Strategies may inspect a whole move. The fixed point argument in [Games](Games.md) supplies a defending strategy whenever the first player cannot force a win. Thus the winners agree.

## Combining countably many closed conditions into one closed target

After $k$ rounds the state stores the entire history with a recognizable finite depth, as in [SmoothGame](SmoothGame.md). For each depth $k$ check just the first $k$ conditions of the list whose required history is available, counting a condition on an earlier prefix whenever that prefix has occurred. Equivalently take list indices at most $k$ and required lengths at most $k$. An earlier success is eventually tested even if its index is large. After a challenge players keep making arbitrary dummy moves to advance this clock.

The set of tapes at any given finite depth is clopen. To see this, follow just the chain of leading history flags in the successive decoded states until the first zero. It uses only finitely many specified digits. On that piece the successful states at the current step form an effectively closed subset. Indeed the projections to earlier tapes are continuous and the conditions are finite in number. Use the fixed universal list in which parsing the game index and any finite input information needed for a successful test is included in the finite cylinder data. This avoids requiring that an arbitrary initial tape contain a terminating program index.

Include also every tape with no finite depth. The resulting target $D$ is effectively closed in $V$ since its complement is the union over finite depths of the relatively open failure sets. The extra infinite histories are unreachable from the prescribed finite initial encodings. The update preserves $V$. Consequently visiting $D$ is exactly the simulation above.

Since $V$ is effectively compact, $D$ is effectively closed in the whole interval. For an explicit smooth zero set, enumerate rational open intervals covering its complement, also using intervals beyond the endpoints where appropriate. Use the weighted rescaled bumps from [SmoothGame](SmoothGame.md) on these intervals. The same derivative estimates show that the sum is nonnegative, computably smooth and Gevrey of every order greater than one. It vanishes precisely on $D$.

## The reverse simulation

For any effectively closed target in this compact tape game, the first player can claim a hit at a particular completed round. The second player then chooses an integer bound on the search for a certificate of nonmembership in the target. The first player wins if no failure is detected by that bound. A false claim can be refuted by a sufficiently large bound. To avoid any issue with real names, use the enumeration of complementary cylinders on the current tape and inspect only boundedly many finite prefixes. The state is effectively obtained from the earlier tapes. A correct claim wins for every bound.

This is an open game with Baire moves. Original binary moves are supplied by coordinatewise parity. On each first turn allow a claim before another original round, so a win at time zero is covered as well. An infinite play without a claim loses. Thus for computable initial tapes the winning predicate reduces uniformly to $W$. Conversely the constructed fixed target takes the universal game index as part of its initial tape. Taking no extra input gives the lower bound on computable states. Taking the fixed index for the probability test in [Games](Games.md) and supplying the tape of the power gives the asserted raw probability.

The dichotomy uses different target sets. It does not infer a discontinuity in the state update or a finite-precision implementation of exact zero testing.
