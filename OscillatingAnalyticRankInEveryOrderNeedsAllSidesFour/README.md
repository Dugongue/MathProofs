# Oscillating analytic rank in every order needs all sides at least four

Status: written proof, audited once; not peer-reviewed.

## Summary

The analytic rank of a tensor $T$ over $\mathbb F_q$ can be measured over every extension field $\mathbb F_{q^m}$, and the resulting sequence need not converge as $m\to\infty$. How small can a tensor with this oscillating behaviour be? In order three it was known that oscillation requires geometric rank at least $3$ and all sides at least $4$, and that a $4\times4\times4$ example exists. We prove that exactly the same picture holds in every order $d\ge3$.

- If the geometric rank is at most $2$, the zero variety has a top-dimensional component that is defined over $\mathbb F_q$, so the analytic rank converges to the geometric rank. The proof is a short valuation argument (a matrix of rank one modulo an irreducible $h$ has all $3\times3$ minors divisible by $h^2$), which works in every order.
- Hence an oscillating tensor of any order has geometric rank at least $3$ and every side, the output side included, at least $4$.
- Multiplying the order-three example by auxiliary vectors inside the field $\mathbb F_{q^4}$, instead of by a tensor product, gives an oscillating $d$-tensor with all $d$ sides equal to $4$. Its analytic rank has exactly the two limit points $3$ and $4$, along odd and even $m$.

All point counts are done by hand.

## Results

| Result | Statement | Where |
|---|---|---|
| Theorem A | $\mathrm{GR}(T)\le2$ implies a rational top component, hence $\mathrm{AR}_{\mathbb F_{q^m}}(T)\to\mathrm{GR}(T)$, in every order | [Proof](Proof.md), §2 |
| Corollary A′ | An oscillating $d$-tensor has $3\le\mathrm{GR}\le n_i-1$ for every input side, for every choice of output slot; all sides are $\ge4$ | [Proof](Proof.md), §3 |
| Proposition 4.1 | Exact point counts of the order-three building block over every $\mathbb F_{q^m}$ | [Proof](Proof.md), §4 |
| Theorem B | For every $q$ and $d\ge3$ an explicit $d$-tensor with all sides $4$ oscillates; it has $\mathrm{GR}=3$ and limit points exactly $\{3,4\}$ | [Proof](Proof.md), §5 |
| Corollary C | The minimal format of an oscillating $d$-tensor over $\mathbb F_q$ is $4\times\cdots\times4$, and every oscillating tensor of that format has $\mathrm{GR}=3$ | [Proof](Proof.md), §6 |

## What is new and what is known

- **Known (order three).** For $d=3$, Theorem A, Corollary A′ and the $4\times4\times4$ example with its point counts are in *Analytic rank of bilinear maps along finite-field extensions: oscillation in order three, asymptotic periodicity, and the constant $C_3$* (Hexagon 2612.04006). That work also gives oscillating examples in higher order, with input sides $4$ but output side $4^{d-2}$. Oscillation in order at least four was also exhibited by T. Tanaka (Hexagon 2612.03043), with much larger sides.
- **New here.** Theorem A and Corollary A′ for $d\ge4$; the tensors $\mathcal T_d$ with all sides $4$; Theorem B and Corollary C. The valuation proof of the hypersurface case (Lemmas 2.3 and 2.4) is also a new and shorter proof for $d=3$.
- **Background.** Analytic rank is due to Gowers and Wolf and was developed by Lovett (*The analytic rank of tensors and its applications*); geometric rank is due to Kopparty, Moshkovitz and Zuiddam (*Geometric rank of tensors and subrank of matrix multiplication*). Neither work treats the behaviour along the tower $\mathbb F_{q^m}$ studied here.

## Open questions

- For an arbitrary oscillating tensor of format $4\times\cdots\times4$, are the limit points of its analytic rank always exactly $3$ and $4$? We prove this only for $\mathcal T_d$; in general we only know that all limit points lie in $[3,4]$.
- Is every oscillating $d$-tensor of geometric rank $3$ built from the order-three building block in some precise sense?

## References

- W. T. Gowers and J. Wolf, *Linear forms and higher-degree uniformity for functions on $\mathbb F_p^n$*, Geom. Funct. Anal. 21 (2011), 36–69.
- S. Kopparty, G. Moshkovitz and J. Zuiddam, *Geometric rank of tensors and subrank of matrix multiplication*, Discrete Analysis 2023:1; arXiv:2002.09472.
- G. Lachaud and R. Rolland, *On the number of points of algebraic sets over finite fields*, J. Pure Appl. Algebra 219 (2015); arXiv:1405.3027.
- S. Lang and A. Weil, *Number of points of varieties in finite fields*, Amer. J. Math. 76 (1954), 819–827.
- S. Lovett, *The analytic rank of tensors and its applications*, Discrete Analysis 2019:7.
- *Analytic rank of bilinear maps along finite-field extensions: oscillation in order three, asymptotic periodicity, and the constant $C_3$*, Hexagon 2612.04006.
- T. Tanaka, preprint, Hexagon 2612.03043.
