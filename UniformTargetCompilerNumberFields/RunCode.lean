import Spec
import Lean.Data.Json.FromToJson
import Lean.Data.Json.Parser

open Lean
open UniformTarget

namespace UniformTarget.RunCode

private def natural (value : Json) : Except String Nat :=
  match value with
  | .str text =>
    match text.toNat? with
    | some n => .ok n
    | none => .error "expected a decimal natural-number string"
  | _ => value.getNat?

private def readField (data : Json) (key : String) : Except String Nat :=
  data.getObjVal? key >>= natural

private def readRows (data : Json) : Except String (List (List Nat)) := do
  let rows ← data.getArr?
  let decoded ← rows.mapM fun row => do
    let values ← row.getArr?
    return (← values.mapM natural).toList
  return decoded.toList

private def readInstance (data : Json) : Except String Instance := do
  let X ← data.getObjVal? "X" >>= readRows
  let A ← data.getObjVal? "A" >>= readRows
  let rows ← data.getObjVal? "f" >>= readRows
  let f ← rows.mapM fun row =>
    match row with
    | [source, target] => .ok (source, target)
    | _ => .error "f must list source-target vertex pairs"
  return (X, A, f)

private def instanceJson (problem : Instance) : Json :=
  let (X, A, f) := problem
  let pairs := f.toArray.map fun (source, target) => Json.arr #[toJson source, toJson target]
  Json.mkObj [("X", toJson X), ("A", toJson A), ("f", Json.arr pairs)]

private structure Request where
  mode : String
  code : Nat
  argument : Nat
  target : Complex
  fuel : Option Nat

private def parseRequest (data : Json) : Except String Request := do
  let mode ← data.getObjVal? "mode" >>= Json.getStr?
  let code ← readField data "code"
  let fuel ←
    match data.getObjVal? "fuel" with
    | .ok value => some <$> natural value
    | .error _ => pure none
  if mode == "eval" then
    let input ← readField data "input"
    return ⟨mode, code, input, [], fuel⟩
  if mode != "solve" && mode != "reduce" then
    throw "mode must be eval, solve, or reduce"
  let target ← data.getObjVal? "target" >>= readRows
  if !validComplexB target then
    throw "invalid target facet list"
  if mode == "reduce" then
    let input ← readField data "input"
    return ⟨mode, code, input, target, fuel⟩
  let problem ← data.getObjVal? "instance" >>= readInstance
  if !validInstanceB target problem then
    throw "invalid extension instance for the supplied target"
  return ⟨mode, code, Encodable.encode problem, target, fuel⟩

private partial def evalUnbounded (code : Nat.Partrec.Code) (argument fuel : Nat) : IO Nat := do
  match Nat.Partrec.Code.evaln fuel code argument with
  | some value => return value
  | none => evalUnbounded code argument (fuel * 2)

private def execute (request : Request) : IO (Except String Json) := do
  let code := Nat.Partrec.Code.ofNatCode request.code
  let value ←
    match request.fuel with
    | some fuel => pure (Nat.Partrec.Code.evaln fuel code request.argument)
    | none => some <$> evalUnbounded code request.argument (request.argument + 1)
  let fields : List (String × Json) :=
    [("mode", toJson request.mode), ("input", toJson (toString request.argument))]
  match value with
  | none => return .ok (Json.mkObj (("status", toJson "fuel_limit") :: fields))
  | some value =>
    let fields := ("status", toJson "ok") :: ("value", toJson (toString value)) :: fields
    if request.mode == "solve" then
      if value > 1 then
        return .error "the supplied solver code did not return 0 or 1"
      return .ok (Json.mkObj (("extends", toJson (value == 1)) :: fields))
    if request.mode == "reduce" then
      match decodeInstance value with
      | some problem =>
        if validInstanceB request.target problem then
          return .ok (Json.mkObj (("instance", instanceJson problem) :: fields))
        else
          return .error "the supplied reduction code returned an invalid extension instance"
      | none => return .error "the supplied reduction code did not return an encoded instance"
    return .ok (Json.mkObj fields)

private def run : IO (Except String Json) := do
  let stdin ← IO.getStdin
  let data ← stdin.readToEnd
  match Json.parse data >>= parseRequest with
  | .ok request => execute request
  | .error error => return .error error

def main : IO UInt32 := do
  let stdout ← IO.getStdout
  match ← run with
  | .ok response =>
    stdout.putStrLn response.compress
    return 0
  | .error error =>
    stdout.putStrLn (Json.mkObj [("status", toJson "error"), ("message", toJson error)]).compress
    return 1

end UniformTarget.RunCode

def main : IO UInt32 := UniformTarget.RunCode.main
