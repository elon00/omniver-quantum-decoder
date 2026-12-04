import LeanVerify.Security
namespace LeanVerify
theorem omniver_quantum_decoder_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : omniver_quantum_decoderMint st amt val = some st') :
    st'.totalSupply <= omniver_quantum_decoderMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold omniver_quantum_decoderMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem omniver_quantum_decoder_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : omniver_quantum_decoderMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold omniver_quantum_decoderMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
