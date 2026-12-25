# Individualizing generalized polygons with $O(\log\log n)$ points

Status: written proof, audited once; not peer-reviewed.

## Summary

Colour refinement (the one-dimensional Weisfeiler–Leman algorithm) splits every vertex of a graph into its own class once enough vertices have been given unique colours; the least number needed is the individualization number $\iota$. We prove that for the collinearity graph of any finite thick generalized quadrangle, hexagon or octagon of order $(s,t)$, $\iota=O(\log\log(st))$. Explicitly $\iota\le 5+\lfloor\log_{4/3}\log_4(st)\rfloor$ for quadrangles, $\iota\le 6+\lfloor\log_{9/8}\log_4(st)\rfloor$ for hexagons, and $\iota\le 7+\lfloor\log_{10/9}\log_4(st)\rfloor$ for octagons. As a consequence these graphs, which include many strongly regular graphs (quadrangles) and distance-regular graphs (hexagons, octagons), have canonical forms computable in time $n^{O(\log\log n)}$, and their automorphism groups have order $n^{O(\log\log n)}$.

The proof has three ingredients: the singleton classes of colour refinement are closed under geodesics and projections onto lines; a closed set containing a small seed spans a thick sub-polygon; and a proper thick sub-polygon of order $(s',t')$ satisfies $st\ge (s't')^{\alpha}$ with $\alpha>1$ depending only on the polygon type. The growth bound is proved by a direct counting argument combined with the inequalities of Higman and of Haemers–Roos.

## Results

| Result | Statement | Where proved |
|---|---|---|
| Lemma 2.1 | The singleton cells of any stable colouring obtained by individualizing points form a closed set. | [Proof](Proof.md), §3 |
| Lemma 2.3 | A closed set containing an explicit seed of $m+3$ points spans a thick sub-$2m$-gon. | [Proof](Proof.md), §3 |
| Lemma 3.1 | If $\mathcal S'$ of order $(s',t')$ is a proper sub-$2m$-gon of $\mathcal S$ of order $(s,t)$ and $s'<s$, then $s'^{m-1}t'^{m}\le (st)^{m-1}$ (dually for $t'<t$); hence $st\ge(s't')^{\alpha_m}$ with $\alpha_2=4/3$, $\alpha_3=9/8$, $\alpha_4=10/9$. | [Proof](Proof.md), §4 |
| Theorem 4.1 | $\iota\le m+3+\lfloor\log_{\alpha_m}\log_4(st)\rfloor$ for thick generalized $2m$-gons, $m=2,3,4$. | [Proof](Proof.md), §5 |
| Corollary 4.2 | Canonical forms in time $n^{O(\log\log n)}$; $\lvert\mathrm{Aut}\rvert\le n^{O(\log\log n)}$. | [Proof](Proof.md), §5 |
| Proposition 5.1 | The symplectic graphs on $\mathbb F_2^{2m}\setminus\{0\}$ need exactly $\log_2(n+1)$ individualized vertices for every invariant refinement. | [Proof](Proof.md), §6 |

## What is new and what is known

* Theorem 4.1 for generalized quadrangles, and its extension to hexagons and octagons, are new as far as we know; we found no earlier statement of an $O(\log\log n)$ or $O(1)$ individualization bound for generalized quadrangles, generalized polygons or polar spaces. The strategy follows Miller's $n^{O(\log\log n)}$ argument for projective planes [Mi], with subquadrangle growth in place of subplane growth.
* The growth lemma (Lemma 3.1) for quadrangles gives the same conclusion as the subquadrangle theorem of Payne and Thas [PT, 2.2.1] combined with Higman's inequality; our counting proof treats all three polygon types uniformly. For octagons we did not find a comparable sub-octagon bound in the literature.
* The inequalities $s\le t^{2}$ (quadrangles and octagons, Higman) and $s\le t^{3}$ (hexagons, Haemers–Roos) are cited, not reproved.
* Proposition 5.1 is elementary and essentially known; it is included to show where the method stops.
* For comparison: strongly regular graphs in general have canonical forms in time $\exp(\tilde O(n^{1/5}))$ by Babai, Chen, Sun, Teng and Wilmes [BCSTW], and graph isomorphism is in quasipolynomial time by Babai [Ba].

## Open questions

* Is $\iota$ bounded by an absolute constant for all finite thick generalized quadrangles (and hexagons, octagons)? The argument above loses its $\log\log$ term only along chains of nested sub-polygons such as subfield chains.
* For classical polar spaces of rank $r$ over $\mathbb F_q$, is $\iota=\Theta(r)$, independently of $q$? A pointwise-stabilizer argument as in Proposition 5.1 gives a lower bound linear in the rank.
* Can the projection-closure method be adapted to partial geometries with $\alpha\ge 2$ (for example nets), where a point off a line is collinear with several points of it? Latin square graphs of groups show that some new idea would be needed there.

## References

* [Ba] L. Babai, Graph isomorphism in quasipolynomial time, STOC 2016; arXiv:1512.03547.
* [BCSTW] L. Babai, X. Chen, X. Sun, S.-H. Teng, J. Wilmes, Faster canonical forms for strongly regular graphs, FOCS 2013, 157–166.
* [FH] W. Feit, G. Higman, The nonexistence of certain generalized polygons, J. Algebra 1 (1964) 114–131.
* [HR] W. Haemers, C. Roos, An inequality for generalized hexagons, Geom. Dedicata 10 (1981) 219–222.
* [Hi] D. G. Higman, Invariant relations, coherent configurations and generalized polygons, in: Combinatorics, Mathematical Centre Tracts 57, Amsterdam 1974, 27–43.
* [Mi] G. L. Miller, On the $n^{\log n}$ isomorphism technique: a preliminary report, Proc. 10th ACM STOC (1978) 51–58.
* [PT] S. E. Payne, J. A. Thas, Finite Generalized Quadrangles, Pitman 1984; 2nd ed., EMS 2009.
* [VM] H. Van Maldeghem, Generalized Polygons, Birkhäuser 1998.
