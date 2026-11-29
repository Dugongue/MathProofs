import Lean

open Lean

namespace FairSearch

structure Config where
  hints : Array Name := #[]
  maxStage? : Option Nat := none
  initialHeartbeats : Nat := 15000
  initialRecDepth : Nat := 128
  cancelTk? : Option IO.CancelToken := none

structure Result where
  code : Nat
  proof : Expr
  axioms : Array Name
  stage : Nat
  fromHint : Bool

/-- Cantor unpairing. Each component is at most the original index. -/
private def split (n : Nat) : Nat × Nat :=
  let diagonal := ((8 * n + 1).sqrt - 1) / 2
  let second := n - diagonal * (diagonal + 1) / 2
  (diagonal - second, second)

private partial def levelAt (n : Nat) : Level :=
  let index := n / 4
  let (left, right) := split index
  match n % 4 with
  | 0 => .zero
  | 1 => .succ (levelAt index)
  | 2 => .max (levelAt left) (levelAt right)
  | _ => .imax (levelAt left) (levelAt right)

private def levelsAt : Nat → Nat → List Level
  | 0, _ => []
  | arity + 1, index =>
    let (head, tail) := split index
    levelAt head :: levelsAt arity tail

private partial def charsAt (n : Nat) : List Char :=
  if n == 0 then []
  else
    let (head, tail) := split (n - 1)
    Char.ofNat head :: charsAt tail

private def binderAt (n : Nat) : BinderInfo :=
  match n % 4 with
  | 0 => .default
  | 1 => .implicit
  | 2 => .strictImplicit
  | _ => .instImplicit

private structure Catalogue where
  preferred : Array (Name × Nat)
  all : Thunk (Array (Name × Nat))

private def catalogue (env : Environment) : Catalogue :=
  let preferred := #[``True.intro, ``Nat, ``True, ``Eq, ``Eq.refl]
  { preferred := preferred.filterMap fun name =>
      (env.find? name).map fun info => (name, info.levelParams.length)
    all := Thunk.mk fun _ =>
      env.constants.fold (init := #[]) fun names name info =>
        names.push (name, info.levelParams.length) }

private def nameAt (names : Catalogue) (index : Nat) : Option (Name × Nat × Nat) := do
  if let some (name, arity) := names.preferred[index]? then
    return (name, arity, 0)
  let all := names.all.get
  let index := index - names.preferred.size
  let (name, arity) ← all[index % all.size]?
  return (name, arity, index / all.size)

/-- Enumerate monomorphic kernel expressions, modulo binder naming and metadata. -/
private partial def exprAt (names : Catalogue) (depth n : Nat) : Option Expr := do
  let index := n / 10
  let (left, right) := split index
  match n % 10 with
  | 0 =>
    let (name, arity, universes) ← nameAt names index
    return .const name (levelsAt arity universes)
  | 1 => return .sort (levelAt index)
  | 2 => if index < depth then some (.bvar index) else none
  | 3 => return .lit (.natVal index)
  | 4 => return .lit (.strVal (String.ofList (charsAt index)))
  | 5 => return .app (← exprAt names depth left) (← exprAt names depth right)
  | 6 =>
    let (domain, body) := split (index / 4)
    return .lam .anonymous (← exprAt names depth domain)
      (← exprAt names (depth + 1) body) (binderAt index)
  | 7 =>
    let (domain, body) := split (index / 4)
    return .forallE .anonymous (← exprAt names depth domain)
      (← exprAt names (depth + 1) body) (binderAt index)
  | 8 =>
    let (type, rest) := split (index / 2)
    let (value, body) := split rest
    return .letE .anonymous (← exprAt names depth type) (← exprAt names depth value)
      (← exprAt names (depth + 1) body) (index % 2 == 1)
  | _ =>
    let (name, _, projection) ← nameAt names index
    let (field, argument) := split projection
    return .proj name field (← exprAt names depth argument)

private def closed (expr : Expr) : Bool :=
  !(expr.hasLooseBVars || expr.hasFVar || expr.hasMVar || expr.hasLevelParam)

private abbrev AuditM := StateM Environment
private instance : MonadEnv AuditM where
  getEnv := get
  modifyEnv := modify

private def allowedAxiom (name : Name) : Bool :=
  name == `propext || name == `Classical.choice || name == `Quot.sound

private partial def freshName (env : Environment) (index : Nat := 0) : Name :=
  let name := .num `_uniformKernelSearch index
  if env.contains name then freshName env (index + 1) else name

private def nativeBudget (base stage : Nat) : USize :=
  (min (USize.size - 1) (max 1 base * (stage + 1))).toUSize

private def check (env : Environment) (name : Name) (goal : Expr) (cfg : Config)
    (stage code : Nat) (proof : Expr) (fromHint : Bool) : Option Result :=
  if closed proof then do
    let type := mkApp goal (mkNatLit code)
    let declaration := Declaration.thmDecl { name, levelParams := [], type, value := proof }
    let checked ← (env.addDeclCore (nativeBudget cfg.initialHeartbeats stage)
      (nativeBudget cfg.initialRecDepth stage) declaration cfg.cancelTk?).toOption
    let axioms := ((collectAxioms name : AuditM (Array Name)).run checked).1
    if axioms.all allowedAxiom then
      some { code, proof, axioms, stage, fromHint }
    else
      none
  else
    none

private def checkCandidate (env : Environment) (name : Name) (goal : Expr) (cfg : Config)
    (stage code : Nat) (proof : Expr) (fromHint : Bool) : IO (Option Result) := do
  let previous ← IO.getNumHeartbeats
  IO.setNumHeartbeats 0
  try
    match check env name goal cfg stage code proof fromHint with
    | some result => return some result
    | none => return none
  finally
    IO.setNumHeartbeats previous

/-- A numeral at the end of a named proof's type is a cheap code candidate. -/
private def hintCode? (env : Environment) (hint : Name) : Option Nat := do
  let info ← env.find? hint
  let .app _ argument := info.type | none
  match argument with
  | .lit (.natVal code) => some code
  | _ =>
    if !argument.isAppOfArity ``OfNat.ofNat 3 then none
    else
      match (argument.getAppArgs[1]? : Option Expr) with
      | some (Expr.lit (Literal.natVal code)) => some code
      | _ => none

/--
Search for a kernel proof of the supplied closed Nat-to-Prop predicate at a concrete numeral.
Every expression/code pair is retried with growing heartbeat and recursion budgets, up to
the native API limits. This schedule does not impose a byte limit on process memory.
A supplied bound limits the stage index, inclusive. A named proof's final numeral, if present,
is tried first in each stage. Every successful candidate is independently
checked in an extension of the input environment and audited before that extension is discarded.
-/
def findCode (env : Environment) (goal : Expr) (cfg : Config := {}) : IO (Option Result) := do
  if !(closed goal) then
    throw (IO.userError "expected a closed Nat-to-Prop kernel expression")
  let env := env.unlockAsync
  let name := freshName env
  let names := catalogue env
  let mut stage := 0
  repeat
    if let some cancel := cfg.cancelTk? then
      if ← cancel.isSet then
        throw (IO.userError "kernel search cancelled")
    if let some limit := cfg.maxStage? then
      if stage > limit then
        return none
    for hint in cfg.hints do
      if let some code := hintCode? env hint then
        if let some result ← checkCandidate env name goal cfg stage code (mkConst hint) true then
          return some result
    for code in [:stage + 1] do
      for hint in cfg.hints do
        if let some result ← checkCandidate env name goal cfg stage code (mkConst hint) true then
          return some result
    for seed in [:stage + 1] do
      if let some proof := exprAt names 0 seed then
        for code in [:stage - seed + 1] do
          if let some result ← checkCandidate env name goal cfg stage code proof false then
            return some result
    stage := stage + 1
  return none

open Elab Command in
private def runCommand (predicate : Syntax) (hints : Array Syntax) (stage? : Option Nat) :
    CommandElabM Unit := do
  let hintNames ← liftTermElabM do
    hints.mapM fun hint => resolveGlobalConstNoOverload hint
  let goal ← liftTermElabM do
    let expected := Expr.forallE .anonymous (mkConst ``Nat) (mkSort .zero) .default
    let goal ← Term.elabTermEnsuringType predicate expected
    Term.synthesizeSyntheticMVarsNoPostponing
    instantiateMVars goal
  let env ← getEnv
  let config : Config := { hints := hintNames, maxStage? := stage?, cancelTk? := (← read).cancelTk? }
  match ← findCode env goal config with
  | some result => IO.println s!"UNIFORM_CODE {result.code}"
  | none => IO.println "UNIFORM_NONE"

elab "#find_kernel_code " "(" predicate:term ")" : command =>
  runCommand predicate #[] none

elab "#find_kernel_code " "(" predicate:term ")" " for " stages:num : command =>
  runCommand predicate #[] (some stages.getNat)

elab "#find_kernel_code " "(" predicate:term ")" " using " "[" hints:ident,* "]" : command =>
  runCommand predicate (hints.getElems.map (·.raw)) none

elab "#find_kernel_code " "(" predicate:term ")" " using " "[" hints:ident,* "]" " for "
    stages:num : command =>
  runCommand predicate (hints.getElems.map (·.raw)) (some stages.getNat)

end FairSearch
