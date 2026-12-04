import LeanVerify.Correctness
namespace LeanVerify
def omniver_quantum_decoderInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (omniver_quantum_decoderMint omniver_quantum_decoderInit 2 (2 * omniver_quantum_decoderUnitCostWei)).isSome = true := by decide
example : omniver_quantum_decoderMint { omniver_quantum_decoderInit with locked := 2 } 1 omniver_quantum_decoderUnitCostWei = none := by decide
example : omniver_quantum_decoderAcceptOwner omniver_quantum_decoderInit 0 = none := by decide
end LeanVerify
