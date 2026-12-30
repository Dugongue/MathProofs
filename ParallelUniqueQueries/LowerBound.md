# A matching bound for witness tables

This is an oracle result. It concerns uniform procedures and nonuniform polynomial-size procedures with access to arbitrary hidden witness tables. In particular it does not rule out an improvement using explicit graph structure.

## Model and distribution

Give each input $x$ of length $n$ its own oracle row. A row has an unknown bit $b$ and a nonempty set $W$ of labels from $[M]$, with $M=2^{n^2}$. A membership probe with tag $a$ and label $z$ returns one exactly if $a=b$ and $z\in W$. Encode row identifiers and probe fields uniquely. All remaining oracle strings return zero.

The outer deterministic procedure has $t\ge1$ parallel batches of verifier questions. Each question is answered by existence of an accepting proof. A run is bad if the final bit is wrong or if any issued verifier has more than one accepting proof. Verifiers can make adaptive membership probes on individual proofs. Allow also adaptive direct probes by the outer procedure between batches. Clock all branches. Let $q\ge1$ bound the total number of questions and direct probes, and $r\ge1$ bound probes on one proof. These bounds are polynomial in $n$. We will allow probes of other rows.

Take $m=n$ and $t\le n$. Independently per row choose a fair bit and a uniformly random size from $m$ through $m+t$, then a uniformly random set of that size. First fix all outside information so that only a single row varies. Put

$$
D=8mq(4q)^t,\qquad M/D\ge 4(3r+qr+1).
$$

The inequality holds at all large lengths for the parameters we use. We show that the probability of a bad run on this row is at least

$$
p=\frac{(4D)^{-(t+1)}}{16m(t+1)}.
$$

## Finding a question changed by one extra label

Simulate the empty row using existential answers even on ambiguous questions. Choose the bit opposite the final answer. Discard from the label universe all labels probed directly by the outer procedure on this fixed branch. There are at most $q$. Conditional on avoiding these labels, the row is uniform at a given size on the remaining universe of size $M'\ge M-q$. Avoidance has probability at least $1/2$ at every relevant size for large $n$. On this restricted universe direct probes on the empty branch cannot cause a first change. Throughout, the value of a fixed branch question on any row means its existential answer.

For a uniform $m$-set $S$ choose a uniform $y\in S$ and put $B=S\setminus\{y\}$. Equivalently $B$ is uniform of size $m-1$ and $y$ uniform outside $B$. If $S$ is bad with probability at least $1/4$, the stated lower bound already follows. Otherwise, except with probability at most $qrm/M'$, fixed accepting proofs of all empty-branch yes answers avoid probing labels in $S$. Then those proofs persist on both $S$ and $B$.

On a good $S$ with this persistence some first batch must change, because the output changes. A fixed choice of changed question $i$ in that batch changes from no to yes. Its unique accepting proof on $S$ must probe some member of $S$, since it fails on the empty row. With probability at least $1/m$ the removed label $y$ is one it probes. This choice of question and proof depends on $S$ alone.

For each empty-branch question that is yes on $B$ fix an accepting proof on $B$. Conditional on $B$, the chance any of these probes $y$ is at most $qr/(M'-m+1)$. Outside this exception they persist on $S$ without probing $y$. Thus all earlier answers on $B$ agree with the empty branch, and $i$ must be no on $B$. Otherwise two distinct proofs would accept on $S$, since one probes $y$ and the other does not.

The probability of obtaining such an opening is at least

$$
(3/4-qrm/M')/m-qr/(M'-m+1)\ge1/(2m)
$$

for large $n$. Hence for at least a $1/(4m)$ fraction of bases $B$ there is a fixed question $i$ and a set $A$ of at least $M/(8mq)$ labels $z$ outside $B$ such that

* all earlier batches on $B$ and on every $B\cup\{z\}$ agree in value with the empty branch,
* $i$ is no on the empty branch and on $B$, and yes on every $B\cup\{z\}$ for $z\in A$.

Indeed at least that fraction of bases have conditional opening probability at least $1/(4m)$, and there are at most $q$ choices for the question. Neither the empty row nor the initial base must satisfy the size promise.

## Forcing an earlier batch

Start with any state $(B,i,A)$ satisfying the two properties. Let $a=|A|$. For each $z\in A$ fix a proof $P_z$ accepting question $i$ on $B\cup\{z\}$. It must probe $z$. Draw a uniform next label $y$ outside $B$. With probability at least $a/(2M)$ it belongs to $A$ and at most $2r$ other selected paths $P_z$ probe $y$. This follows by counting at most $ar$ directed incidences.

For such a pivot remove from $A$ the pivot itself, labels probed by $P_y$, labels $z$ whose $P_z$ probes $y$, and labels probed by one fixed accepting proof per earlier yes question on $B\cup\{y\}$. At most $1+3r+qr$ labels are removed. As long as $a\ge M/D$ at least $a/2$ remain. For each remaining $w$ both $P_y$ and $P_w$ survive on $B\cup\{y,w\}$. They are distinct since just one probes $y$. Earlier yes answers still have proofs.

Thus either the enlarged row is bad or some strictly earlier batch first changes from the empty branch, opening a no question. If at least $a/4$ choices are bad, another uniform next label gives a bad prefix with probability at least $a/(4M)$. Otherwise at least $a/(4q)$ choices share an earlier opening question $i'$. With those choices as $A'$ and $B'=B\cup\{y\}$ we have another state of the same type. The batch number strictly decreases. If $i$ was in the first batch only the bad alternative is possible.

At most $t$ pivot draws and one final draw are needed. The lower bound $M/D$ on the active set holds by the initial size and the shrink factor $4q$. Conditional on a good starting base, a uniform random permutation of the remaining labels gives a bad prefix of size in $[m,m+t]$ with probability at least $(4D)^{-(t+1)}$. Choosing a uniform prefix length in this interval costs at most a factor $t+1$. The starting base costs $4m$. The bit and avoidance conditions together cost a factor at most four. Multiplying gives the claimed bound.

## Probes of other rows and nonuniformity

Freeze all other lengths. For a fixed circuit procedure on the $2^n$ rows suppose the whole table succeeds. For each row take the actual direct probes and all probes of a selected accepting path per yes answer. Draw arrows to the other length-$n$ rows touched by them. Outdegree is at most $q+qr$. A uniform set $U$ of $u=\lfloor 2^{n/3}\rfloor$ rows has no internal arrows with probability at least $1/2$ for large $n$, by the expected number of such arrows.

For fixed $U$, modify each procedure on $x\in U$ to reject any verifier path probing another row in $U$ and to abort with failure if the outer procedure tries such a direct probe. For purposes of the one-row argument an abort may be given an arbitrary output bit, which can only reduce the assigned failure probability. With no internal arrows all actual positive paths persist, no new paths are added, and the original successful computation persists on each selected row.

Now freeze the rows outside $U$. The modified procedures depend separately on independent rows, so simultaneous success on $U$ has probability at most $(1-p)^u$. Averaging over $U$ bounds the original whole-table success probability by $2(1-p)^u$.

For $q,r$ bounded by a fixed polynomial, $\log_2(1/p)=O((t+1)^2\log n)$. Thus for $t=o(\sqrt{n/\log n})$ we have $p=2^{-o(n)}$ and the upper bound defeats a union bound over $2^{\operatorname{poly}(n)}$ circuit descriptions including advice.

To obtain **one** oracle for all polynomial size bounds, use a common size distribution uniform from $n$ through $2n$, independently for every row and length. Restricting to the interval above costs a further factor at most $n+1$ in the one-row probability. For each fixed size exponent use $t=\lfloor c\sqrt{n/\log n}\rfloor$ with $c>0$ sufficiently small for that exponent that the adjusted $p$ is at least $2^{-n/6}$ eventually. Pad shorter procedures. The probabilities that any such circuit succeeds on the entire length are summable. Almost surely only finitely many such lengths occur, simultaneously for the countably many size exponents. The language of row bits is in FewP and coFewP relative to this oracle by guessing a label and testing it with the required bit.

Together with [recovery](Recovery.md) this gives the claimed worst-case batch order. The argument relies on the freedom to choose arbitrary rows.
