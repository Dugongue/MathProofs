# Preserving ordinary parity while collapsing relativized classes

Let $\mathrm{REC}$ be the recursive languages. We strengthen the simultaneous oracle collapses of [Beigel, Buhrman and Fortnow, Theorem 1.4 and Section 6](https://lance.fortnow.com/papers/files/newiso.pdf) by controlling exactly which ordinary recursive languages enter deterministic polynomial time.

**Theorem.** There is an oracle $O\le_T 0'$ satisfying

$$
\mathsf P^O=\oplus\mathsf P^O,\qquad
\mathsf{NP}^O=\mathsf{EXP}^O,\qquad
\mathsf P^O\cap\mathrm{REC}=\oplus\mathsf P.
$$

Consequently the [lattice parity assertion](Pairing.md) holds exactly when there is an oracle satisfying the first two equalities and

$$
\mathsf{UP}^O\cap\mathsf{EXP}=\mathsf{UP}.
$$

Indeed $\mathsf{UP}^O=\mathsf P^O$ under the first equality. In the constructed world its intersection with ordinary $\mathsf{EXP}$ is precisely $\oplus\mathsf P$, which lies in ordinary $\mathsf{EXP}$. Conversely every oracle satisfying the displayed preservation condition and first equality puts ordinary parity in ordinary $\mathsf{UP}$, by ignoring the oracle and then using preservation.

## Free blocks and parity bits

Let $U^O(w)$ simulate a specified nondeterministic machine for a unary clock bound $t\le |w|$. It preserves accepting path counts. Let $D^O(s)$ simulate a specified deterministic machine for $2^t$ steps with a unary exponent $t\le |s|$. Reject malformed descriptions. Count queries and their lengths on the simulated machines, allowing polynomial overhead for universal simulation. The parity of $U^O$ is complete for $\oplus\mathsf P^O$ and the language of $D^O$ is complete for $\mathsf{EXP}^O$ under polynomial-time many-one reductions. For the latter encode the polynomial exponent of the desired time bound in unary.

Use Boolean variables grouped in blocks $Y_s$, one block per binary string. The oracle $O(Y)$ is determined as follows.

* The words $1sv$ with $|v|=(|s|+10)^2$ form block $Y_s$, of size $N_s=2^{(|s|+10)^2}$.
* A word beginning with 0 followed by $w$ of length $m$ and canonical zero padding to total length $(m+2)^2$ stores the accepting parity of $U^{O(Y)}(w)$.
* Other answers are zero.

Both formats determine their index lengths uniquely. Parity-code queries go only to shorter words, so these rules are well founded. Write $r_s(Y)=D^{O(Y)}(s)$. We want all equations

$$
\operatorname{OR}(Y_s)=r_s(Y).
$$

Their satisfaction gives the second collapse by guessing a positive block bit, since the index within a block has polynomial length. The reverse containment follows by deterministic enumeration of nondeterministic paths. The first collapse is automatic from the parity codes.

The answer to every oracle query $z$ is a polynomial over $\mathbb F_2$ in the free variables of degree at most $|z|$. For a parity code sum over accepting paths with guessed query answers, multiplying the consistency indicators $1+a+O(Y)(q)$ for each claimed answer $a$ on query $q$. By induction at most $m$ factors each have degree at most $m$. This works for adaptive queries. For deterministic machines the same transcript polynomial gives the exact output bit. In particular

$$
\deg r_s\le 2^{2|s|},\qquad
\deg d_x\le p(|x|)^2
$$

where $d_x$ is the output of a deterministic polynomial-clocked machine $M^{O(Y)}(x)$ of clock $p\ge1$. Only free variables at lengths up to the respective query bounds can occur.

## An odd number of extensions

A condition freezes whole blocks in a finite initial segment $F$ ordered first by index length and then lexicographically. Call it good when all its equations hold with later variables zero. With the old variables fixed, let $b_s$ denote the old OR values and set

$$
J(Y)=\prod_{s\in F}(1+r_s(Y)+b_s).
$$

We have $J(0)=1$. If the next index has length $m$, then

$$
\deg J\le\sum_{j=0}^m 2^{3j}<2^{3m+1}<N_{\rm next}/4.
$$

Let $J'$ be any polynomial with $J'(0)=1$ and degree below $N_{\rm next}/2$. For any finite consecutive run $G$ of next blocks, keep later variables zero. The number of assignments on $G$ satisfying $J'=1$ and all the new equations is odd.

To see this, sum the following indicator over the new Boolean cube modulo two.

$$
J'(Y)\prod_{s\in G}\left(r_s(Y)+\prod_{y\in Y_s}(1+y)\right).
$$

The term selecting every zero-block indicator contributes $J'(0)=1$. For any nonempty set $S$ of indices for which $r_s$ is chosen, the other blocks are forced to zero. The remaining polynomial has degree at most

$$
\deg J'+\sum_{s\in S}2^{2|s|}<\sum_{s\in S}N_s.
$$

Each monomial misses a variable and hence sums to zero. This proves the assertion, also valid for the empty run. Taking $J'=J$ gives good extensions through every finite cutoff.

## A parity simulation at a fixed condition

Fix a good condition $F$ and a machine $M$ as above. For input $x$ put $B=8(p(|x|)+1)^2$ and let $G_x$ be the remaining blocks of size at most $B$. This is an initial run after $F$, with at most $2^{1+\sqrt{\log_2 B}}$ blocks, each having at most $B$ variables.

Define $a_F(x)$ to be the parity of assignments on $G_x$ making the enlarged condition good and making $M$ accept under the zero-tail completion. Then $a_F$ belongs to ordinary $\oplus\mathsf P$.

Indeed guess the polynomially many new variables. Evaluating each old $r_s$ has bounded cost depending on $F$, and each new $r_s$ uses at most $2^{|s|}\le B$ simulated steps. For a parity query recursively guess an accepting transcript and certify its query answers by parity. Complement a child test by adding one accepting branch. Products use sequential nondeterministic choices and sums use disjoint choices. At a word of length $L$ there are at most $\sqrt L$ child calls of lengths at most $\sqrt L$, with polynomial local work. The number of recursive nodes and branch time are polynomial, by induction using a sufficiently large fixed exponent. Access to the guessed assignment costs at most a further polynomial factor in the original input size. This evaluates the polynomially many equation indicators and the acceptance indicator by products, then sums over assignments as required.

The total number of good assignments at this cutoff is odd by the extension lemma. Therefore **some** good assignment gives output $a_F(x)$. If it is zero, the number of rejecting good assignments is odd.

## Protecting the output

Suppose $a_F(x)$ differs from a desired target bit. Freeze a good assignment giving that output $a$. Every remaining block now has size greater than $8(p(|x|)+1)^2$. Recompute $J$ at the enlarged prefix and use

$$
J'=J(1+d_x+a).
$$

Its value at zero is 1 and its degree is below $N_{\rm next}/4+N_{\rm next}/8$. The extension lemma permits freezing all further blocks of word length at most $p(|x|)$ while preserving goodness and the output. No future changes can affect this computation, including any nested parity queries.

## Meeting all requirements

Enumerate pairs of a polynomial-clocked deterministic oracle machine $M$ and an ordinary partial computable Boolean machine $T$. Starting with the empty good condition, ask for each pair whether there exist an input $x$ and a finite good extension through all blocks of word length at most $p(|x|)$ on which $T(x)$ halts and disagrees with $M$ under the zero-tail completion. This is a computably enumerable existence question. The halting oracle decides it. Freeze a witness if one exists, and in either case extend by at least one further whole block while preserving goodness.

The limit oracle is computable from $0'$. Every coding equation holds since each depends on only finitely many variables and is enforced at every sufficiently late stage. If $M^O$ decides an ordinary recursive language with total decider $T$, the corresponding stage could not have frozen a discrepancy. At its starting condition $F$, the function $a_F$ must therefore agree with $T$ on every input, by the output protection argument. This proves the desired upper bound on the intersection. Conversely every ordinary parity language belongs to $\mathsf P^O$ by the parity codes. This proves the theorem.
