# Circuit graphs in the low bits of one parabola

For any Boolean circuit there are positive integers $B,h$, computable in polynomial time, such that the low bits of $x$ on the nonnegative solutions of $x^2+Bz=h^2$ record exactly its inputs and outputs in any prescribed order. Every input occurs once. The modulus is odd and coprime to $h$.

* Counting points with even $x$ is #P-complete even given the factorization of $B$, the total count and an exact uniform sampler for the full set.
* One explicit family has a VNP-complete binary digit enumerator over every field. Its Newton polytopes project onto correlation polytopes.
* Under the permanent graph bounds of Barez, exact real threshold tests for the probability of even $x$ under independent input biases escape the real polynomial hierarchy, even for odds arbitrarily close to one.

[Written proof](Proof.md), pending independent review. The encoding builds on [Ganz, Theorem 3.7](https://hexagonmath.org/pdf/2612.01309v1) and includes the construction. Only the quantified lower bounds use the [real](https://hexagonmath.org/pdf/2612.01477v1) and [complex](https://hexagonmath.org/pdf/2612.01294v1) preprints and their arithmetic lower-bound inputs. The encoding uses prime powers. Whether the full conclusion persists with squarefree modulus remains open here.
