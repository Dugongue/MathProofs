# Geodesic multiplicity and ordinary zero-error rates

For a finite connected graph $`G`$, write $`b_n`$ for the largest subset of the ordinary strong power $`G^{\boxtimes n}`$ on which every distinct pair has the same number of shortest paths. The multiplicity is unspecified. Neither independence nor a prescribed distance is required.

[Uniform geodesic multiplicity](Walks.md) constructs a single finite simple graph of diameter three for which

```math
\deg_T\left(\lim_n b_n^{1/n}\right)=\mathbf 0'.
```

The proof uses [Goel's fixed game](https://hexagonmath.org/pdf/2612.03670v1#page=9) for the external undecidability input. The graph realization itself applies to arbitrary finite lists of integral pair weights. It codes them in three-step walks, then bounds the loss from allowing different distances by a polynomial in the word length.

Requiring independence as well gives the same limit. Requiring all pair distances to be three as well still gives the same limit. In contrast, for this graph the independence number alone and the maximum at distance three alone are exact integer powers at every length. The construction therefore leaves the question of a fixed graph with ordinary Shannon capacity of halting degree open.

## Results for ordinary Shannon capacity

* [Response dictionaries](Dictionaries.md) give a sufficient entropy inequality for replacing several simultaneous constraints on whole strings by one finite graph. The proof controls unrestricted codes in the replacement graph.
* [Triangle-free factors](Palette.md) approximate all graph polynomials on a finite list with one common triangle-free factor at any fixed accuracy, with error in log capacity at most the accuracy times the degree. Each replaced generator has independence number at most two.
* [Incremental rates](Windows.md) characterize the Turing degree of ordinary capacity using only cutoffs for finding one large increment per scale. The threshold is sharp on abstract superadditive profiles. The ordinary graph realizations of finite windows may depend on the window.

These are mathematical proofs with their external inputs indicated. No priority claim is made.
