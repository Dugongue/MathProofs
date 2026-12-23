import Lake
open Lake DSL

/- Build with Lean 4.33.0 from this directory.
   git clone --no-checkout https://github.com/liuchliuch/countinglib.git countinglib
   git -C countinglib checkout --detach ca1db2cbcb3119cdfe7f50ff5aa7cc073cb34680
   lake +leanprover/lean4:v4.33.0 update
   lake +leanprover/lean4:v4.33.0 exe cache get
   lake +leanprover/lean4:v4.33.0 build

   The four libraries below select the required upstream modules directly.
   CountingLib's own Lake project targets a different Lean release.
-/

package fortnowGrochow

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.33.0"

lean_lib Foundations where
  srcDir := "countinglib/projects/foundations"
  roots := #[
    `PlanarHom.MachineComposition
  ]

lean_lib HolantCore where
  srcDir := "countinglib/projects/holant-core"
  roots := #[
    `Holant.Complexity.ConstantMachine,
    `Holant.Complexity.Encoding
  ]

lean_lib PartitionSemantics where
  srcDir := "countinglib/projects/partition-semantics"
  roots := #[
    `Counting.Upstream.PlanarHom
  ]

lean_lib PlanarHomomorphisms where
  srcDir := "countinglib/projects/planar-homomorphisms"
  roots := #[
    `PlanarHom.Basic,
    `PlanarHom.Complexity,
    `PlanarHom.ConstantMachines,
    `PlanarHom.MachinePairing,
    `PlanarHom.OracleAccounting,
    `PlanarHom.OracleReductionComposition,
    `PlanarHom.OracleRunAccounting,
    `PlanarHom.OracleSubstitution,
    `PlanarHom.PairProjectionMachines,
    `PlanarHom.RelationalStackTransfer,
    `PlanarHom.StackTransfer
  ]


@[default_target]
lean_lib FortnowGrochow where
  roots := #[`Mathproof.FortnowGrochow]
  globs := #[.submodules `Mathproof.FortnowGrochow]
