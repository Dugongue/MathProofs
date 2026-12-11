# No frame-independent ghost rank

**Status: informal, not independently audited.**

The ghost hierarchy ranks a problem by its *obstruction rank* $\rho$: the first level at which an observer's sound cone leaves no ghost (normalised positive functional). Ranks depend on the frame. Its fourth open question asks whether some frame-independent invariant exists, for example the least complexity of a cone that makes a frame exact. An outside review raised the sharper objection: the frame $A=\mathbb R^W$, $K=\{f: f|_C\ge0\}$ is exact at level $0$ for every problem, so ranks mean nothing until frames are restricted. This package tests the three proposed restrictions (effectivity, complexity of $K$, closure under ghost morphisms) and proves that none yields a new frame-independent invariant. One restriction keeps the ghost hierarchy's own test case (3-XOR versus 2-SAT, its T3) alive, and for it the invariant is sum-of-squares degree, with the degree of the allowed translations as the exchange rate.

Definitions are those of GhostFramesFoundations. A frame *scheme* assigns a frame to each instance of a problem; it is *exact at level $\ell$* if ghosts exist at level $\ell$ exactly on solvable instances.

## Theorems

**Theorem 1 (trivial frames).** (a) For an unsolvable instance every cone is sound, so $\rho=0$ in the frame $K_0=A_0=\mathbb R\mathbf 1$. (b) The frame $A=\mathbb R^W$, $K=\{a:a|_C\ge0\}$ is exact at level $0$ on every problem, with ghost set equal to the probability vectors on $C$. (c) Requiring the method part of the cone to be sound on a cousin class fixed in advance removes (a) but not (b).

**Theorem 2 (effectivity).** For finite instances with decidable witnesses the trivial frame is uniformly computable. For infinite instances with c.e. unsolvability, an effective scheme with one-dimensional observables is exact at the top level and its finite-level rank is an enumeration time. So effectivity excludes nothing, or turns rank into running time; by Blum's speed-up theorem (not opened) a least such rank need not exist.

**Theorem 3 (complexity of $K$).** A problem has a polynomially certified scheme (cone membership of $-\mathbf 1$ checkable by a polynomial-time verifier on polynomial-size certificates, order unit at each level) exact at polynomial level iff its unsolvable instances form an NP set. The witnessing scheme observes nothing ($A=\mathbb R\mathbf 1$). So "least cone complexity" is Cook–Reckhow proof complexity of unsolvability, and 3-XOR and 2-SAT get the same value. Measured by lift size instead, it is extension complexity, where sum-of-squares is optimal for max-CSPs (Lee–Raghavendra–Steurer, Theorem 1.6, opened).

**Theorem 4 (closure under ghost morphisms collapses ranks).** Let $\mathcal R$ be any class of schemes closed under pullback along polynomial-time witness-preserving maps $f_I$ ($C_I=f_I^{-1}(C'_{I'})$). If $\mathcal R$ contains one scheme exact at a fixed level $d_0$ on a single solvable instance (with a non-witness) and a single unsolvable instance, as sum-of-squares is with $d_0=2$, then every polynomial-time decidable problem has a scheme in $\mathcal R$ exact at level $d_0$. If $\mathcal R$ also contains degree-$2n$ sum-of-squares on 3-SAT, every NP problem has a scheme in $\mathcal R$ exact at polynomial level.

**Theorem 5 (exchange rate).** Let $F$ be a $(c,k)$-map between polynomial systems on cubes: coordinates of degree $\le c$, witness-preserving, with each target constraint pulling back to an ideal combination of source constraints of degree $\le k$. Then pseudo-expectations push forward from degree $cd+k$ to degree $d$, so
$$\rho_{F^*\mathrm{SoS}}(I)\ \ge\ \frac{\rho_{\mathrm{SoS}}(I)-k}{c}.$$
For random 3-XOR ($\rho_{\mathrm{SoS}}=\Omega(n)$, Grigoriev; Schoenebeck; not opened) any pullback frame refuting at level $d$ needs $cd+k=\Omega(n)$. The Gaussian-elimination frame is exactly such a pullback, with $c=n$, $k=3$, refuting at level $4$ (proved).

**Theorem 6 (verdict on open question 4).** Effectivity, complexity of $K$, and closure under polynomial-time ghost morphisms each either readmit the trivial frame up to complexity or reduce the minimised rank to an existing complexity or proof-complexity measure. Degree-bounded closure gives a frame-independent number, which is sum-of-squares degree up to the factor $c$. None of the three restrictions gives a new invariant.

## Results

| Statement | Status |
|---|---|
| Theorem 1 | proved |
| Theorem 2 | proved (the speed-up clause is modulo Blum's theorem, not opened) |
| Theorem 3 | proved; extension-complexity clause cites Lee–Raghavendra–Steurer Thm 1.6 (opened) |
| Theorem 4 | proved |
| Theorem 5, inequality and Gaussian frame at level 4 | proved |
| Theorem 5, 3-XOR consequence | proved modulo Grigoriev/Schoenebeck lower bound (not opened) |
| Theorem 6 | proved for the three restrictions listed; not a claim about all conceivable restrictions |

## Relation to the ghost hierarchy

**Reduces to known theory, with one repair.** Open question 4 is answered negatively for the proposed restrictions. In particular, closure under ghost morphisms, which looks like the natural way to make ranks canonical, is the worst choice: pulling back along polynomial-time maps makes every polynomial-time problem rank-constant. T3 must be restated relative to the class of allowed translations: random 3-XOR has rank $\Omega(n/c)$ in every frame family closed under degree-$c$ maps, and the same constant rank as 2-SAT under polynomial-time maps. T5 (productive reformulations are ghost morphisms into a low-rank frame) survives, but now has a price tag: the degree of the morphism. The repair "method cone sound on a cousin class fixed in advance" is needed anyway, because the original soundness condition is vacuous on unsolvable instances (Theorem 1(a)).

## Prior art

Cook–Reckhow (proof systems as NP certificates); Yannakakis, Fiorini–Massar–Pokutta–Tiwary–de Wolf, Gouveia–Parrilo–Thomas, Lee–Raghavendra–Steurer (extension complexity, psd rank, optimality of sum-of-squares); Grigoriev and Schoenebeck (3-XOR lower bounds); Tulsiani (gadget reductions for Lasserre); Blum (speed-up). Companion packages written in parallel overlap substantially. NoveltyAuditOfTheGhostHierarchy reaches the same conclusion for the extension-complexity reading. LocalReductionsAreGhostMorphisms (Theorem B) proves the general transport for (k, m)-local maps into Sherali–Adams and sum-of-squares frames; our Theorem 5 is the sum-of-squares case with the constraint-degree parameter k made explicit. GhostTransportEqualsProvableSoundness proves the degree barrier (N2), the 3-XOR to Gauss–Jordan shift bound (N3) and that complexity imposes nothing on many-one reductions (N4). Our Theorem 4 is the frame-class version of N4: there the collapsing reduction is shown *not* to be a ghost morphism out of the natural frame; here we show that a frame class *closed under* pulling back along it contains the collapsed frames, which is the form the outside review's question needs. Theorem 3 and the level-4 Gaussian computation are, as far as we know, not stated elsewhere, though both are elementary.

## Open questions

1. Is there a restriction not of the three kinds above, for example invariance under a group of symmetries of the instance class (in the spirit of symmetric extended formulations), that yields an invariant not already known?
2. Degree is the exchange rate on the cube. What is the analogue for frames over $\mathbb Z$ or over local fields (descent frames), where "degree of a morphism" is replaced by the degree of a map of varieties?
3. A lower bound of the form $\rho_{\mathrm{pull}}\ge\Omega(\rho_{\mathrm{SoS}}/c)$ for maps that are only approximately witness-preserving (gap reductions).

## Credits

Cook, Reckhow, Yannakakis, Fiorini, Massar, Pokutta, Tiwary, de Wolf, Gouveia, Parrilo, Thomas, Lee, Raghavendra, Steurer, Grigoriev, Schoenebeck, Tulsiani, Blum (cited). The trivial-frame objection is from an outside review of the ghost hierarchy. Definitions from GhostFramesFoundations. Project context: D. Ganz, Hexagon 2612.00734.

Files: [Proof.md](Proof.md).
