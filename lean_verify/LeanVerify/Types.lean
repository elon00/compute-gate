-- Grounded in compute-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def compute_gateUnitCostWei : Nat := 100000
def compute_gateMaxCap : Nat := 10000
def compute_gateDecimals : Nat := 18
inductive ComputeGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
