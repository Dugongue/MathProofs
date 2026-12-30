# Exact sectors for continued fractions of expanding substitutions

**Theorem.** Let $\sigma$ be a nonerasing substitution of a finite alphabet, prolongable on a letter $c$ with $\sigma(c)$ starting in $c$ and of length at least two. Suppose $|\sigma^k(i)|\to\infty$ for each letter $i$. Let $t=\sigma^\infty(c)$ and let $\pi$ assign any positive integer to each letter. Set
$$
 \theta=[0;\pi(t_0),\pi(t_1),\dots].
$$
Then $b\le\theta a$ is exactly realizable with the common capacity, exponential approximation and connectivity of [the continued fraction construction](Cones33.md). In particular **no lower bound beyond positivity** is needed on the partial quotients. The result applies to the classical Thue–Morse continued fraction on 1 and 2 and also to nonconstant substitution lengths.

**Proof.** Pass first to a fixed power of the substitution making every image have length at least two. This leaves the infinite word unchanged. Retain this new substitution, denoted by $\rho$, for checking prefixes throughout the proof.

As in §1 of the cited construction, compare a word with an initial segment of its own image under $\rho$. Require its first letter to be $c$. Annotate successive letters by full image, possibly one nonempty proper prefix of an image, then empty images. Equality is equivalent to a genuine prefix with a correct cut. Indeed at every index $j>0$ the source letter of the image containing position $j$ has index at most $\lfloor j/2\rfloor<j$, so induction forces agreement with $t$. Use base one larger than the alphabet size and distinct nonzero digits. The same degree-two monomial construction gives matrices on annotated letters with final score the square of the difference of the two integer encodings.

Fix a bound $H\ge2$ on the maximum absolute row sums of these single-letter score matrices. Only now choose a large $k$. Each letter $i$ will emit the digit string $\pi(\rho^k(i))$, applying $\pi$ letter by letter. Choose $k$ such that every emitted string has length at least $2H+2$. The prefix check still uses $\rho$, so this choice does not enlarge $H$.

There is a parity issue for varying lengths. Merely grouping two successive images need not make their total length even. To handle this, use **single** annotated letters and a carry consisting of at most one continued fraction digit. Begin with empty carry. Prepend the incoming carry to the emitted string and retain the last digit as outgoing carry if the length is odd. Output the remaining even-length string. The carry state is part of the finite control and every outgoing carry is allowed at a terminal symbol. Thus $H$ still bounds the score matrices.

For each such symbol $s$ let $M_s$ be the product in order of the matrices
$$
                   B(d)=\begin{pmatrix}d&1\\1&0\end{pmatrix}
$$
over its output digits. Each $M_s$ is positive with determinant one and minimum column sum greater than $H$. Indeed each pair of factors dominates $B(1)^2$ entrywise and at least $H$ pairs occur. The concatenated output for the infinite word is exactly the prescribed continued fraction sequence since $\rho^k(t)=t$ and at most one digit is delayed. The annotations for the score do not affect this output.

Put $e=(1,0)^t$. Take integral seeds generating the lattice points between $e$ and $M_s e$ as in §2 there. The slopes of the partial products applied to $e$ form a strictly increasing subsequence of even convergents, starting with zero and tending to $\theta$. Every rational slope below $\theta$ in the nonnegative quadrant lies between consecutive terms. The inverse partial product is integral and maps the corresponding lattice vector into the next seed cone. For that next symbol use a prefix check including the symbol itself. Conversely every seed transported by a successfully checked prefix has slope below $\theta$, since output and carry through that prefix agree with the infinite word. No nonzero integer vector hits the irrational limiting ray.

Apply §§3–6 of the cited construction with symbols carrying the additional finite control and with $M_s$ in place of the two bit matrices. The score column at the terminal seed still includes that terminal symbol, while the color expansion uses only earlier matrices. For clarity, the only size comparison used in the packet splitting and in bounding the tail of the score is now
$$
 \|D_s\|_\infty\le H<\min_j {\bf1}^t M_s e_j .
$$
Here the matrix norm is maximum absolute row sum. The compressed frequency map is injective for every symbol by determinant one, so each normalized transport is unitary between the continuing space of the symbol and the later space marked with that preceding symbol. The same telescoping trace estimate exhausts the initial mass. The transition rules propagate the carry as well as the prefix check, eliminating every positive terminal contribution with an incorrect output. Conversely each seed expansion has sufficient space because each packet length exceeds two. This proves exact realization without changing the input length.

