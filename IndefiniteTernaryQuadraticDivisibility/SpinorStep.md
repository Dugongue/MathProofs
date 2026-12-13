# Choosing the rational reference point in the spinor argument

This supplies an intermediate step in Section 4 of the divisibility proof. It also specifies a convention for the algorithmic input.

The rotation constructed by the reduced norm theorem produces a reference vector $x_0$ in the required local spin orbits. To use the identity at almost all places in the subsequent approximation argument, first ensure $x_0\notin Y_d$. The norm condition alone need not ensure this.

Indeed $G=\mathrm{Spin}(q)$ is the reduced norm-one quadric in the four-dimensional even Clifford algebra. Its rational points are Zariski dense. The projective closure of this affine quadric is smooth and has the rational point given by the identity, so projection from that point is birational to projective space. The orbit map $G\to X_d$ based at $x_0$ is geometrically surjective. Hence the inverse image of $Y_d$ is proper, and some $\gamma\in G(\mathbb Q)$ has $\gamma x_0\notin Y_d$. Replace $x_0$ by this vector. This preserves every local spin orbit, and its coordinates are integral with reduction outside $Y_d$ at all but finitely many primes. The identity now belongs to the desired integral open at all such good primes. The finitely many other places are treated individually as in the proof.

As usual in the decision statement, the optional local conditions are given by finite first-order formulas with rational constants, interpreted in the respective valued fields. No oracle for arbitrary local constants is needed. The unrestricted divisibility input and the application to the generic rank locus are unchanged.
