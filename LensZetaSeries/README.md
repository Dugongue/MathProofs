# One multiple-zeta period for a framed tensor

**Conditional written theorem.** A single number of one fixed weight distinguishes all reachable, observable framed systems of dimension at most $n$ over the algebraic numbers. Its integral has a polynomial-size matrix description. For rational matrices, comparison and recovery of a marked isomorphism take deterministic polynomial bit time from the two systems. The number itself need never be approximated.

We use the linear independence assertion in [OpenAI, *Algebraic independence of odd zeta values*, Theorem 1.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/paper.pdf#page=1). The fixed-weight result only needs independence within that weight. A second, binary version below is equivalent, over all dimensions, to the full mixed-weight independence assertion. The arguments here are informal. We take the cited assertion as a hypothesis.

## The Lens observation problem

Fix a labelled alphabet $A$ of size $s\ge 1$. A tensor with its first mode framed gives slices $F_0,F_a:V\to W$ for $a\in A$, with $F_0$ invertible. Mark a vector $v\in V$ and a covector $\lambda\in V^*$. Put $B_a=F_0^{-1}F_a$. Reading letters from left to right, define

$$
 B_{a_1\cdots a_k}=B_{a_k}\cdots B_{a_1},\qquad
 B_\emptyset=I,\qquad f(w)=\lambda B_wv.
$$

Require the $B_wv$ to span $V$ and the $\lambda B_w$ to span $V^*$. The first condition is reachability and the second is observability. A marked isomorphism consists of invertible $S:V\to V'$ and $R:W\to W'$ with $Sv=v'$, $\lambda'S=\lambda$ and $RF_i=F'_iS$ for every slice, including zero.

The depth bound comes from the classical [linear representation method for weighted automata](https://arxiv.org/abs/2009.01217). We give the argument to specify precisely what the period recovers.

## The fixed-weight invariant

Take $1\le\dim V\le n$ and put $L=2n-1$. Assign a distinct word $c(a)$ on $2,3$ to each letter and to one padding symbol $\#$. Each codeword has the same weight $h$, the sum of its digits. For instance, write distinct binary strings of length $b=\lceil\log_2(s+1)\rceil$ and replace the two bits by $23$ and $32$ respectively. This gives $h=5b$. Extend $c$ by concatenation. Use the convention

$$
 \zeta(d_1,\ldots,d_r)=
 \sum_{0<m_1<\cdots<m_r}\prod_{i=1}^r m_i^{-d_i},
 \qquad \zeta(\emptyset)=1.
$$

The invariant of a system $X$ is

$$
 P_n(X)=\sum_{|w|\le L} f_X(w)\,
 \zeta\big(c(w\#^{L-|w|})\big).
$$

**Theorem.** Under the stated fixed-weight independence hypothesis, $P_n(X)=P_n(Y)$ exactly when $X,Y$ are marked isomorphic. The word cutoff $L$ is sharp even for one letter.

Every index has weight $hL$. Cutting where the cumulative weight reaches each multiple of $h$ recovers the letter blocks, hence the padded word. Thus equality of the numbers gives equality of every coefficient through depth $L$.

To see why these coefficients suffice, form the paired seed $(v,v')$ and transitions $B_a\oplus B'_a$. In total dimension $D=\dim V+\dim V'$, the subspaces spanned by pairs reached through depth $j$ start at dimension one. Equality of two successive subspaces makes the earlier one transition invariant. Hence by depth $D-1\le L$ the span $H$ contains all reachable pairs. On $H$ the functional $(x,y)\mapsto\lambda x-\lambda'y$ vanishes. If $(0,y)\in H$, applying every transition word gives $\lambda'B'_w y=0$, whence $y=0$. The other projection has trivial kernel by the same argument. Both are surjective by reachability.

Consequently $H$ is the graph of a unique isomorphism $S$ carrying the seed and intertwining the transitions. It respects the covectors, and $R=F'_0SF_0^{-1}$ gives the required map of outputs. Conversely such an isomorphism preserves every coefficient and the period.

For sharpness use the basis $e_0,\ldots,e_{n-1}$, seed $e_0$, output $e_{n-1}^*$ and transition $e_i\mapsto e_{i+1}$ up to the last vector, which maps to $te_0$. Take the zero-index slice to be the identity. For $t=1,2$ the first $n$ reachable vectors and corresponding covectors are bases. Before depth $2n-1$ both series are zero except for a one at $n-1$. At depth $2n-1$ they give the distinct values $t$. Thus even the entire shorter coefficient list can fail.

## A single simplex integral

Here is a compact expression for $P_n$. For each digit $d$, write a block consisting of a $1$ followed by $d-1$ zeroes. Read each $1$ as the form $dt/(1-t)$ and each $0$ as $dt/t$, on increasing variables $0<t_1<\cdots<t_{hL}<1$. These forms in the order of the blocks integrate to the specified zeta value. Indeed, with upper endpoint $x<1$, appending a $1$ integrates the earlier series against $dt/(1-t)$ and introduces a strictly larger positive exponent via the geometric series. Each subsequent $0$ divides by this exponent. The resulting series has terms $x^{m_r}\prod_i m_i^{-d_i}$. Monotone convergence gives the identity at one.

Construct a labelled directed acyclic graph with $L$ stages. At stage boundaries there are two copies of $V$, active and padded. From active to active allow each letter with map $B_a$. From active to padded and from padded to padded allow only $\#$ with the identity. Replace each allowed transition by its own chain of $h$ edges labelled by the binary block expansion of its codeword. Put the map on the first edge and identities on the rest. The seed $u$ is $v$ in the initial active space, and the final row $p$ applies $\lambda$ on either final space. Extend both by zero over all other vertices.

Let $M_j$ be the block adjacency matrix for label $j$, with columns at sources and rows at targets. Set $K(t)=M_1/(1-t)+M_0/t$. Then

$$
 P_n(X)=\int_{0<t_1<\cdots<t_{hL}<1}
 pK(t_{hL})\cdots K(t_1)u\,dt_1\cdots dt_{hL}.
$$

Expanding paths gives each padded word exactly once. Absolute integrability follows from the finite sum of convergent positive integrals weighted by coefficient magnitudes. The matrices have dimension $O(L(s+2)hn)$. The formula does not require listing exponentially many words.

For rational input, build a basis of $H$ by extending each retained independent pair by all letters and retaining a candidate only if it increases rank. At most $1+sD$ candidates arise and each comes from a word of length at most $D$. Checking the difference functional on that basis suffices, and solving for its graph recovers $S$ on success. The same span procedure tests both hypotheses, using transposes for observability. Inverting $F_0$ has polynomial bit cost by minor bounds. Clearing a common denominator for the normalized input gives length-$k$ products with bit size polynomial in $k$ and input size by bounding the number and size of summands. Exact rank and graph solves therefore have polynomial bit cost. This compares the specified integral presentations. It gives no extraction algorithm from a decimal approximation.

## The converse for a binary frame

Use the two transition labels $2,3$ themselves. Dispense with padding and put

$$
 Q_n(X)=\sum_{|w|\le 2n-1}f_X(w)\zeta(w).
$$

**Equivalence.** Separation by $Q_n$ on all such minimal marked systems for every $n$ is equivalent to linear independence of the full numerical Hoffman family over $\overline{\mathbb Q}$. Here minimal means reachable and observable.

Independence implies separation by the preceding paired-span argument. Conversely suppose there is a nonzero finite relation $\sum_w a_w\zeta(w)=0$. Let $m$ bound its word lengths and extend the coefficients by zero. Take the vector space with basis the words of length at most $m$, seed the empty word, and let each transition append its letter, giving the zero vector on overflow. Use output $e_w\mapsto a_w$. Divide by the common kernel of all rows $\lambda B_w$. This subspace is invariant because precomposing a row by a letter gives another row. The quotient is reachable and observable, still has series $a_w$, and has positive dimension. Use identity slice $F_0$.

Choose $n$ at least this dimension with $2n-1\ge m$. Doubling the output preserves minimality and changes some coefficient. These two systems are inequivalent yet both periods vanish. This proves the converse, including relations involving the empty word. It also explains why a result on the ordinary odd zeta values alone would be insufficient for this argument.
