-- Grounded in omniver-quantum-decoder (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, program/src/lib.rs)
namespace LeanVerify
def omniver_quantum_decoderUnitCostWei : Nat := 100000
def omniver_quantum_decoderMaxCap : Nat := 10000
def omniver_quantum_decoderDecimals : Nat := 9
inductive OmniverQuantumDecoderErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
