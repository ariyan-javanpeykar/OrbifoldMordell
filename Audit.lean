import OrbifoldMordell
import Lean.Util.CollectAxioms

/-!
Run `lake env lean Audit.lean` after `lake build`.
The reports below show the dependencies of individual results. The final
check covers all safe declarations in the imported project modules,
including private theorems.
-/

namespace OrbifoldMordell

-- Lemma 2.1
#print axioms componentRealization
#print axioms degreeSum_of_regular
#print axioms localIndex_regular
#print axioms localIndex
#print axioms localIndex_of_model

-- Proposition 2.2(ii)
#print axioms localSpectrum
#print axioms diagonalFamily_localSpectrum

-- Remark 2.3
#print axioms prime_components_regular
#print axioms primeFibres_of_field
#print axioms primeFibres

end OrbifoldMordell

open Lean in
run_cmd do
  let env ← getEnv
  let mut names : Array Name := #[]
  let mut modules := 0
  for mod in env.header.moduleNames, data in env.header.moduleData do
    if (`OrbifoldMordell).isPrefixOf mod then
      -- Exclude unsafe compiler output, such as specialized executables.
      -- Such constants cannot occur in the kernel proofs checked here.
      for info in data.constants do
        unless info.isUnsafe do
          names := names.push info.name
      modules := modules + 1
  if names.isEmpty then
    throwError "No project declarations found"
  -- Use the same traversal as #print axioms, sharing the visited set.
  let (_, state) := ((names.forM CollectAxioms.collect).run env).run {}
  for ax in state.axioms do
    unless #[``propext, ``Classical.choice, ``Quot.sound].contains ax do
      throwError "Unexpected axiom {ax} in the project or its dependencies"
  logInfo m!"Checked {names.size} safe declarations in {modules} project modules. Axioms: {state.axioms}"
