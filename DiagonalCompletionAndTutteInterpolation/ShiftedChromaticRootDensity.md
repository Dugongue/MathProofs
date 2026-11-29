# Every fixed level of the chromatic polynomial is attained densely

For every \(c\in\mathbb C\), the set of complex numbers \(z\) at which some
finite simple graph \(G\) has \(P_G(z)=c\) is dense in \(\mathbb C\). The graph
can be required to be connected.

Let \(U\) be a nonempty open disk. Choose a smaller disk in \(U\) avoiding the
nonnegative integers. Sokal's density theorem gives a chromatic root
\(\alpha\) of some graph \(G\) in that disk. The chromatic polynomial is the
product over the connected components, so one component also has
\(\alpha\) as a root. Use that component as \(G\).

Write \(R_t(z)=(z-1)\cdots(z-t+1)\). Since \(\alpha\) is not a nonnegative
integer, none of these factors vanishes and \(|R_t(\alpha)|\to\infty\).
Fix \(t\) with \(|R_t(\alpha)|>1\). Choose a closed disk centered at
\(\alpha\), inside \(U\), on which \(|R_t|>1\) and on whose boundary \(P_G\)
has no zeros. On that boundary the functions \(c/R_t(z)^m\) tend
uniformly to zero as \(m\to\infty\). By Rouché's theorem,
\(P_G(z)-c/R_t(z)^m\) has a zero inside the disk for all sufficiently
large \(m\). Equivalently \(P_G(z)R_t(z)^m=c\) there.

Attach \(m\) copies of \(K_t\) by identifying one vertex of each copy with
one fixed vertex of \(G\). The result is finite, simple and connected.
For every positive integer number of colors, the number of extensions
over each attached clique, given the color of the fixed vertex, is
\(R_t\) evaluated at that number. Polynomial identity therefore gives
the chromatic polynomial \(P_G R_t^m\). Thus every open disk contains
the desired level point.

The proof uses Sokal's published chromatic-root density theorem. The new
step is the amplification at an existing root by attaching cliques.

- [MathOverflow question 167928](https://mathoverflow.net/questions/167928)
- [Alan D. Sokal, Chromatic Roots Are Dense in the Whole Complex Plane, Corollary 1.3](https://arxiv.org/abs/cond-mat/0012369)
