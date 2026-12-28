# A five-point trace criterion at unrestricted height

Let $\mathcal F$ be a finite union-closed family on its actual union $U$, with or without the empty set. Assume that its occurrence columns are distinct. Choose five points $X$ whose columns are maximal under inclusion among all columns. Put $R=|U\setminus X|$. The trace of a member is its intersection with $X$.

**Theorem.** Suppose $R\ge 4000$. Let $z,s$ count members of trace size zero and one respectively. From the ten pair fibres suppose one can discard a total of $e$ members leaving in each fibre a union-closed subfamily of height at most two, possibly empty. Height counts members in a strict chain. If
$$
                         3z+2s+e\le R/500 ,
$$
some point occurs in strictly more than half of $\mathcal F$.

In particular the five points need not be a transversal. With a transversal and singleton fibres of size at most one, taking $e=0$ works for $R\ge5000$. There is no height condition at all on the larger traces. The proof gives a contrapositive test at every choice of five maximal columns.

The residual incidence argument is inspired by [Tian, Section 7](https://arxiv.org/pdf/2608.25147#page=13). The extra step here uses stability of a quadratic bound and propagation between intersecting pairs. We do not require a Boolean family of tops or a critical join-cover. The global height-five case has separate proofs, as recorded in the [prior art notice here](https://aixiv.online/abs/2612.06463).

## 1. A quadratic deficit

Put $2t=|\mathcal F|$, allowing half-integral $t$. Suppose every frequency is at most $t$. For each outside point $u$ let $C_u$ be the union of members avoiding $u$. For each $x\in X$ there is a member containing $x$ and avoiding $u$, by maximality and distinctness of the columns. Thus the $C_u$ exist in the family and contain all of $X$. They are distinct since equality would imply identical avoidance columns. None is $U$.

Among outside points alone, the $C_u$ contribute at least $\binom R2$ incidences. Indeed for any two points at least one can occur without the other. Together with $U$ this reserves at least $R(R+1)/2$ incidences in full traces.

Let $P$ be the number of members with pair trace before discarding. Summing $3-|A\cap X|$ over all members gives at least $t$, whereas the $R+1$ reserved members each contribute $-2$. Hence
$$
                  P\ge t+2R+2-3z-2s.
$$
For each pair $i$ write $q_i$ for the retained size and $r_i=(q_i-1)_+$. Then
$$
                 \sum_i r_i\ge t+2R-8-3z-2s-e.
$$

For a nonempty retained fibre let $Y_i$ be its largest member with the five points removed, and $y_i=|Y_i|$. Put $y_i=0$ for empty fibres. Every two distinct nontop members have union the top by height and closure. Hence the $r_i$ nontop members omit disjoint nonempty pieces of $Y_i$, giving $y_i\ge r_i$. Each outside point of the top occurs at least $r_i$ times in this fibre.

Let $T$ be the number of outside incidences in all triple traces. By the outside frequency cap,
$$
 T+\sum_i r_i y_i+R(R+1)/2\le Rt .
$$
Completing the square and using the lower bound on $\sum r_i$ gives
$$
 T+\sum_i r_i(y_i-r_i)+\sum_i(r_i-R/2)^2
 \le R(7.5+3z+2s+e)\le R^2/250 .
$$
Here the ten terms in the last sum give the exact cancellation of the quadratic terms. In particular every retained fibre is nonempty and
$$
 .43R\le r_i\le .57R,\qquad y_i-r_i\le .01R,\qquad T\le R^2/250.
$$

## 2. Intersecting pairs force a common point

Let $i,j$ be distinct intersecting pairs. Join each nontop retained member at $i$ with the retained top at $j$. Whenever its omitted piece has a point outside $Y_j$, the resulting union still misses that point while every other such union contains it. These are distinct triple-trace members, each with at least $y_j\ge .43R$ outside points. Thus at most $.01R$ omitted pieces are of this kind.

Each remaining piece supplies a different point of $Y_i\cap Y_j$. Consequently
$$
                 |Y_i\setminus Y_j|\le y_i-r_i+.01R\le .02R.
$$
Any two disjoint pairs are joined by an intermediate pair meeting both. Hence the directed difference between any two tops is at most $.04R$. Starting at one top and removing the differences with the other nine leaves at least $(.43-9\cdot .04)R>0$ common points.

A common point has frequency at least $\sum r_i>t$ by the lower bound of Section 1. This is the desired contradiction.

## 3. The influence of the local hypothesis

For example start with a Boolean family on $X$, enlarging each trace of size at least four by allowing arbitrary outside subsets, and keeping smaller traces unchanged. This family is union-closed, the five columns are maximal and its height grows without bound. The theorem applies for sufficiently large $R$.

Requiring closure after the allowed deletions is important. Arbitrary antichains of outside sets can be large without having disjoint omitted pieces. The argument does not show that every putative counterexample admits a five-point choice meeting the bound.
