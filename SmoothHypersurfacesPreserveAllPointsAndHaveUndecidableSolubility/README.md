# Smooth hypersurfaces with exactly the prescribed points

Fix a finitely generated field $F$ of characteristic zero. Every projective scheme over $\mathbb Q$ can be placed inside a smooth hypersurface over $\mathbb Q$ **without adding a single $F$-point**. The inclusion here concerns the reduced support. After fixing the original ambient dimension and a degree bound for its equations, the new ambient dimension and the degree threshold are uniform in the coefficients.

Consequently, deciding whether **one smooth homogeneous equation** has a projective point is computably enumerable complete even with the number of variables and the degree both fixed. For each $F$ the same reduction works over every intermediate field from $\mathbb Q$ to $F$, and the hypersurfaces can have ample canonical bundle.

[Full proof](Proof.md) · Written argument using preprint results as inputs, without formal verification or independent audit.

The construction extends the geometry of [Ganz's work on lines](https://hexagonmath.org/2612.00619v1). A many-term radical inequality bounds the heights of unwanted number-field points with a coefficient that shrinks as the degree grows. A count of excluded coefficient choices then removes all such points. A Wronskian estimate excludes nonconstant function-field points outside the prescribed set.

The height input is [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem B](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). Undecidability additionally uses [Jaswal–Ryan, Theorem A](https://hexagonmath.org/pdf/2612.01489v1) and [Poonen, Theorem 1.3](https://arxiv.org/abs/0712.1782). All conclusions depend on the stated inputs. The proof gives existence of a computable reduction for fixed data. It does not compute the numerical degree threshold.
