# Additional actions and tables with moving rows

Write $F_k(J)$ for the $k$-th term of the upper Fitting series of $J$, with $F_0(J)=1$. Use $\mathcal C_h(t)$ and $F_h(t,L)$ for the group class and cost bound of [String](String.md). All logarithms are binary.

**Lemma 1.** If $J\trianglelefteq G$, $J\in\widehat\Gamma_t$, $G/J\in\mathcal C_h(t)$ and $\log[J:F_k(J)]\le b$, then
$$
                  G\in\mathcal C_{h+k+2}(\lceil 4(t+b)^2\rceil).
$$

Apply [Automorphisms, Section 3](Automorphisms.md) in $G/F_k(J)$ with normal subgroup $J/F_k(J)$ of order at most $2^b$, using the last case there. Prepend the first $k$ Fitting layers. $\square$

**Theorem 2.** Under the hypotheses of [Cells, Theorem 1](Cells.md) the bound $F_h(t,L)$ applies to strings and tables with arbitrary coset records on **every** additional explicit action. In particular the kernel orbits on the rows can be arbitrarily large.

**Proof.** Write $W$ for the row domain and $\Lambda$ for an orbit of $K$ there. Let $D=U_\Lambda$, $J=K^\Lambda$ and $d=|\Lambda|$. Then $J$ is a transitive section of a product of copies of $S_t$, since $K$ acts faithfully on the original domain with orbits of size at most $t$. By [Index, Theorem 1](Index.md),
$$
            \log[J:F(J)]\le
            b=(\log(t!))\lfloor\log d\rfloor(\lfloor\log d\rfloor+1)/2 .
$$
Since $D^\Lambda/J$ is a section of $U/K$, Lemma 1 puts $D^\Lambda$ in $\mathcal C_{h+3}(w)$ with $w=\lceil4(t+b)^2\rceil$.

Use one outer row per $\Lambda$ with content the entire restricted table together with the name of the orbit. Compare any two named restrictions by first moving the orbit to its required image. For strings use $S_{h+3}$ on the induced action. For tables let $P=K_{(\Lambda)}$. Then
$$
              D/P\hookrightarrow U/K\times D^\Lambda .
$$
This places $D/P$ in $\mathcal C_{h+3}(w)$. The original faithful domain supplies a faithful action for $D$, with $P$-orbits of size at most $t$. Moreover $P$ fixes all rows of the restricted table. Its pairwise transporters in $D$ are available since matching a row of the restriction already matches its containing orbit. One uses right multiplication by representatives to pull back a target as in [Tables, Section 2](Tables.md). Thus [Cells, part 3](Cells.md) with $D,P$ gives complete comparison of the two restrictions.

Encode the outer rows by all these pairwise transporters. Now $K$ fixes the outer names, so apply Cells, part 3 again with $U,K$. This imposes one common map on the restrictions. All group descriptions remain on the original cover. The size estimate follows since $\log^2(w+2)=O(\log^2(t+2)+\log(2d))$. $\square$

This theorem needs no construction of a small faithful representation on the additional orbit. A transitive image can have very large order. It is the bound above the Fitting subgroup that is used here.

