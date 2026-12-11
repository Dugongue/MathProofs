# A phantom catalogue for deadlocked problems

**Status: informal, not independently audited.**

The ghost hierarchy ranks a problem by its *ghosts*: normalised linear functionals on an observer's filtered observables, non-negative on a sound cone. A *phantom* is a ghost at every level of a problem with no witness. The hierarchy claims that deadlocked problems are *phantom-locked*: in the frame of the available methods there is an explicit phantom, and a proof needs an observable that takes a forbidden value on it. This package tests that claim on the seven famous problems whose counterexamples are face-value $\Sigma^1_1$ with no known collapse (from the package ArithmeticalCensusOfFamousOpenProblems) and on four classic deadlocks. For each it names a frame and writes down the phantom with proof, or says that we have none.

## Repair and general results

The original soundness condition is vacuous on unsolvable instances: with no witnesses, every cone is sound and the rank is $0$. We use **cousin frames**. The cone is $K=M+\mathrm{cone}(\Gamma)$, where the *method cone* $M$ must be non-negative on a *cousin class* $\widetilde W\supseteq W$ fixed in advance, and $\Gamma$ cuts out the counterexamples.

* **Lemma 0.1 (cousin lemma).** A cousin satisfying the constraints is a ghost at every level of every frame of the method; with no witnesses it is a phantom.
* **Lemma 0.2 (converse).** In the strongest frame of a method (finite-dimensional levels), every phantom is a limit of mixtures of cousins that violate the claim *on average*. So "barrier = cousin model" is a theorem (bipolar duality), not an analogy.
* **Lemma 0.3 (degeneration phantoms).** For a counterexample statement of the form $\exists x\ \forall j\ \varphi_j(x)$ observed at finite resolution, if every finite stage is satisfiable then an ultralimit phantom exists. It is genuine iff the degeneration has a limit in the space. This is the ghost form of the census's observation that "the collapse obstruction is the proof obstruction".

## The catalogue

| # | Problem | Frame (cousin class) | Phantom | Status |
|---|---|---|---|---|
| 1 | RH, degree one | functional equation + exact Euler factors at $p\le y$ | quartic Davenport–Heilbronn combination with zeros in $\sigma>1$; impossible for periodic phantoms above $n(q)\ll q^{0.152}$ | **new**, proved (package EulerTruncatedDavenportHeilbronnPhantoms); also known: Davenport–Heilbronn (f.e. only), Diamond–Montgomery–Vorhauer (Euler product only) |
| 2 | Twin primes | sieve axioms of level $\theta<1/2$ | $a_n=1+\lambda(n)$ (Selberg parity) | known; proved modulo Bombieri–Vinogradov for $\lambda$ (not opened) |
| 3 | Collatz, cycles | positive rationals with odd denominator ($2$-adic + archimedean methods) | $x_v=c_v/(2^k-3^m)$, e.g. the 5-cycle through $5/23$ | proved; objects classical (Böhm–Sontacchi, Lagarias), frame reading ours |
| 3′ | Collatz, divergence | finitely many steps at a time | ultralimit of $2^j-1$ (the 2-adic integer $-1$) | folklore, proved |
| 4 | Invariant subspace (Hilbert) | operators on separable Banach spaces | Read's operator on $\ell^1$ | known (cited, not opened) |
| 5 | Navier–Stokes $\mathbb R^3$ | averaged nonlinearities with cancellation | Tao's blow-up for averaged NS | proved modulo Tao, arXiv 1402.0290, Thm 1.5 (opened) |
| 6 | Euler $\mathbb R^3$ | methods valid at $C^{1,\alpha}$ | Elgindi's $C^{1,\alpha}$ blow-up | proved modulo Elgindi, arXiv 1904.04795, Thm 1 (opened); for the existence reading these are ghosts and the question is realization |
| 7 | Kakeya (Hausdorff, $n\ge4$) | — | none written; $n=3$ complex/Heisenberg barrier cited | **open-rank** |
| 8 | Square peg | scale-normalised $C^0$ | thin stadium curves; ultralimit = doubly traced segment | proved (elementary); open-rank once a modulus of injectivity is observed |
| 9 | Furstenberg ×2,×3 | entropy | none agreeing with non-lacunarity | **open-rank** |
| 10 | Whitehead asphericity | cohomological observables | Bestvina–Brady group: phantom for Whitehead *or* Eilenberg–Ganea | reported, not opened |
| 11 | Hilbert–Smith | dimension theory of compacta | Raymond–Williams $\mathbb Z_p$-actions on compacta | reported, not opened |

Score on the seven survivors: 2 opened phantoms (NS, Euler), 1 proved elementary phantom (square peg), 2 reported (Whitehead, Hilbert–Smith), 2 open-rank (Kakeya, Furstenberg).

## Theorems proved here

1. Lemmas 0.1–0.3 (above).
2. **Proposition 3.1.** For every parity word $v$ of length $k$ with $m\ge1$ ones and $2^k>3^m$, the rational $x_v=c_v/(2^k-3^m)$ has odd denominator, is positive, and is $T$-periodic with parity vector $v^\infty$. So every method that uses only $2$-adic congruences, order and the map itself is phantom-locked on the cycle half of Collatz; the only killing observable is integrality at odd primes dividing $2^k-3^m$, which is what the Steiner and Simons–de Weger cycle bounds use.
3. **Proposition 8.1.** For every $j$ there is a Jordan curve of diameter $1$ with no inscribed square of side $\ge2^{-j}$; the ultralimit is a phantom for the square peg in the scale-normalised $C^0$ frame, and its datum is a doubly traced segment.
4. Twin primes: the parity ghost written as a cousin of the level-θ sieve (Selberg's argument in this language).

## Relation to the ghost hierarchy

**Partly confirms, partly repairs.**
* Confirms that "phantom-locked" is a checkable, precise notion once frames are cousin frames, and that the known barriers (parity, Davenport–Heilbronn, Tao's averaged equation, Read, Elgindi) are all instances of Lemma 0.1.
* Repairs D2 (soundness must be over a cousin class; otherwise ρ is vacuous) and D6 (phantom-locked must name the cousin class, not just "the frame in use").
* New content: the RH row (phantoms with both structures up to the least-non-residue scale), and the explicit Collatz and square-peg rows.
* Does not confirm the hierarchy's table for all deadlocks. Kakeya and Furstenberg have no phantom known to us, and two rows rest on papers we did not open. Most phantoms are *pre-existing* barrier objects relabelled. The hierarchy organises them; except in the RH row, it does not produce them.

## Prior art

Selberg, Bombieri, Friedlander–Iwaniec (parity); Davenport–Heilbronn; Diamond–Montgomery–Vorhauer; Tao (averaged Navier–Stokes); Elgindi; Read, Enflo; Böhm–Sontacchi, Lagarias, Steiner, Simons–de Weger, Terras, Conway, Kurtz–Simon (Collatz); Katz–Łaba–Tao, Katz–Zahl (Kakeya); Rudolph, Johnson, Furstenberg; Bestvina–Brady; Yang, Raymond–Williams; Toeplitz and later work on inscribed squares. Ghost-frame definitions from GhostFramesFoundations; the census from ArithmeticalCensusOfFamousOpenProblems.

## Open questions

1. A phantom for Kakeya (Hausdorff, $n\ge4$) in a frame that captures current multiscale and polynomial-partitioning methods, or a proof that such methods are exact.
2. A cousin for ×2,×3 that agrees with it on non-lacunarity and entropy theory.
3. Square peg: a phantom in the $C^0$ frame with a uniform modulus of injectivity, or a proof that this frame is exact (that would prove the conjecture for such curves).
4. Open the Bestvina–Brady and Raymond–Williams papers and write rows 10–11 out with proofs.

## Credits

All authors named above (cited). Definitions from GhostFramesFoundations; census from ArithmeticalCensusOfFamousOpenProblems. Project context: D. Ganz, Hexagon 2612.00734.

Files: [Proof.md](Proof.md).
