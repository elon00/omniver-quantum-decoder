import LeanVerify.Invariants
namespace LeanVerify
theorem omniver_quantum_decoder_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : omniver_quantum_decoderMint st amt val = none := by
  simp [omniver_quantum_decoderMint, hLock]

theorem omniver_quantum_decoder_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * omniver_quantum_decoderUnitCostWei) : omniver_quantum_decoderMint st amt val = none := by
  unfold omniver_quantum_decoderMint
  simp [Nat.not_le_of_lt hUnder]

theorem omniver_quantum_decoder_zero_owner_rejected (st : ContractState) :
    omniver_quantum_decoderAcceptOwner st 0 = none := by
  simp [omniver_quantum_decoderAcceptOwner]
end LeanVerify
