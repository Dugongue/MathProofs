# Bilinear equations and a uniform three-body clock

Research drafts for review. The main results are informal. A Lean proof of the elementary error bound appears in the clock proof. The dynamics, computability and classification theorems have no formal verification here.

## Results

1. [A trichotomy for quantified bilinear equations](Pairings.md). For a fixed pairing of finitely generated abelian groups, its image determines the complexity of quantified conjunctions. Zero image gives direct constant checks. Finite nonzero image gives the polynomial hierarchy and PSPACE. Infinite image gives the arithmetical hierarchy and true arithmetic. A final universal block drops out. The key is a surjective integer reading of a single vector that every permissible change of frame preserves.
2. [An equally spaced clock for three positive masses](Clock.md). In a bounded spatial Newtonian system, one can prescribe the entire binary sequence of near and far readings at **integer physical times**. All three masses are fixed positive rationals. For words computable in time polynomial in the index magnitude the initial state is polynomial-time computable. The timing proof uses two finite words to correct cumulative drift without looking ahead.
3. [What one time lag can express](Lags.md). For one such orbit let $C_d$ be the integer times when the distance is high both now and $d$ units later. Nonemptiness is $\Sigma^0_1$-complete. Containing all distinct pair sums of arbitrarily large finite sets is $\Pi^0_2$-complete. Containing all distinct pair sums of one infinite set is $\Sigma^1_1$-complete. The same orbit supports every finite level of the arithmetical and analytical hierarchies under specified quantified queries.

Every computably enumerable subset of the naturals can be tested on this same orbit by one existential time variable and two distance readings at linear times.

The proofs connect in both directions. A system of unbounded existential Manin equations can be encoded by one lag. Conversely, for every infinite-image pairing, a fixed existential conjunction with a single parameter vector defines graphs whose infinite-clique problem is analytically complete.

The physical result uses computable real initial conditions for the complexity examples. It leaves open rational initial conditions, planar motion with the same properties, an increasing approximation factor and equal masses. No priority claim is made.
