# Large-cardinal Busy Beaver rows drop to 276 and 181 under stronger consistency hypotheses

**Status: written proof, not independently audited.** The machine-level inputs are E. Glazer's paper conclusions in the busy-beaver repository (commit 77450d8, 11 December 2026), used as black boxes.

## Summary

The "Results by Theory" table of the bbchallenge wiki (revision 12676) is not monotone in the large-cardinal rows. ZFC + I3 has a 276-state machine, while six strictly weaker ZFC extensions have larger ones: huge 411, Woodin 450, 0# 339, subtle 315, weakly compact 354, Mahlo 352. The 181-state machine for ZFC + {n-Mahlo}ₙ sits below the Mahlo row's 352. None of these rows has a conditional entry.

ZFC + I3 proves outright that each of those six cardinals exists (its critical point is huge and measurable, and the hugeness embedding gives a Woodin cardinal). An arithmetic-preserving containment T ⊆ T′ transfers E. Glazer's conclusion EFA + Con(T′) ⊢ ∀b ¬Prov_{T′}(BB(k) = b) to T verbatim, so each of these rows gets a conditional entry of the same kind as the wiki's existing "132 assuming Con(NF)".

## Main theorem

In EFA, for every b, no T-proof of BB(k) = b exists, for the following T, k and hypotheses:

| Row | unconditional (Glazer / wiki) | new | assuming |
|---|---:|---:|---|
| ZFC + huge cardinal | 411 | **276** | Con(ZFC + I3) |
| ZFC + Woodin cardinal | 450 | **411** | Con(ZFC + huge) |
| ZFC + Woodin cardinal | 450 | **276** | Con(ZFC + I3) |
| ZFC + weakly compact cardinal | 354 | **276** | Con(ZFC + I3) |
| ZFC + Mahlo cardinal | 352 | **181** | Con(ZFC + n-Mahlo scheme) |
| ZFC + 0# | 339 | **276** | Con(ZFC + I3) |
| ZFC + subtle cardinal | 315 | **276** | Con(ZFC + I3) |

**Barrier.** In every pair above, the stronger theory proves the consistency of the weaker one, for example through V_{j²(κ)} ⊨ ZFC + "κ is huge". By the single-machine barrier of our earlier package BusyBeaverRowsForWeakArithmeticsDropTo141AssumingOnlyConPA, none of these entries can be made unconditional using only the cited machine. The extra hypothesis is essential to the method.

**Not transferred.** ZFC + 0# does not prove that a weakly compact or Mahlo cardinal exists, so the 339-state machine gives the weakly compact and Mahlo rows nothing by containment. The choiceless pairs (Berkeley 451 ⊆ limit club Berkeley 516; Reinhardt 287 ⊆ DC + Reinhardt 336) have the larger machine on the stronger side.

## Open questions

1. Does ZFC + ∃ subtle prove that a weakly compact cardinal exists? If so, the weakly compact row also gets 315 assuming Con(ZFC + subtle). Does ZFC + n-Mahlo prove that a subtle cardinal exists? If so, the subtle row gets 181.
2. The I0 row at 469: ZF(j) + DC + Reinhardt proves Con(ZFC + I0), as noted on the wiki. If that proof goes through a definable inner model of ZFC + I0, the I0 row gets 336 assuming Con(ZF(j) + DC + Reinhardt).
3. A consistency-only transfer (T′ ⊢ Con(T) without containment) would need T itself to prove the source comparison ¬Con(T′) → halt. For which of the published machines is that comparison provable in plain ZFC?
4. Any unconditional improvement in these rows needs a new machine.

## Credits

- E. Glazer, github.com/elliotglazer/busy-beaver: the ordinary-bound index for the 23 rows from EFA upward, the two-proof-transformation lemma, and the NF132, ZF159 and PA141 audits.
- J. Chang (I3 at 276, I0 at 469, Berkeley at 451), maxilism (Reinhardt 287 and 336, 0# at 339), and the December 2 NF package (NF + AxCount at 170, NF + CS / n-Mahlo at 181), as archived and cited there.
- The bbchallenge wiki, page "Logical independence", revision 12676.
- Large-cardinal facts: A. Kanamori, *The Higher Infinite* (huge, supercompact, Woodin, measurable ⇒ 0#, ineffable ⇒ subtle).
