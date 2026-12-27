# Coupled Hermite games for the real Grothendieck constant

These results concern [Atlas problem 203](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The unrestricted optimizer and the exact value of the real Grothendieck constant $K$ remain open here. The papers use the graded Gaussian formulation of [Heilman, Jones and Malavolta](https://arxiv.org/pdf/2610.10477).

* [Coupled optimization at grades three and five](Coupled12.md) gives an exact characterization and attaining signs for a restricted problem with endpoint agreement. The interval $(0.561869,0.561872)$ encloses its optimal first coefficient. It gives no such enclosure of $1/K$. For an unrestricted exact mixture, Theorem 2 quantifies how much variation between pairs or additional third- and fifth-grade mass is necessary if $1/K\ge0.56189$. This hypothesis follows from [Uyar, Theorem 1.1](https://www.aliuyar.dev/papers/math/real-grothendieck-constant-bounds.pdf?v=9a17403f), whose external certificate was not rerun here.
* [Resonant grades in periodic profiles](Mesh12.md) shows that if a minimizing profile is periodic with nonzero mean, each sign of almost every exact pair must depend on an odd resonant input. This excludes every nonzero-mean profile of power-of-two period, even with countably many odd and even inputs.
* [Local cubic stability](Mixed12.md) estimates the strict loss when a small positive amount of cubic mass uses the linear axis in a separate two-coefficient objective.
* [Single-coordinate winding](Dual12.md) bounds the probability of certain changes under a perturbation of one Gaussian input for periodic profiles of nonzero mean.

## Checking the calculation

Run the [rational checker](coupled12.py) from this directory with standard Python 3.10 or newer and assertions enabled.

```text
python coupled12.py
```

The checker covers the numerical inequalities in the coupled optimization paper. The analytic proofs are written arguments and have not been formalized.
