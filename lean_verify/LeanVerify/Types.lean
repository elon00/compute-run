-- Grounded in compute-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def compute_runUnitCostWei : Nat := 100000
def compute_runMaxCap : Nat := 10000
def compute_runDecimals : Nat := 18
inductive ComputeRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
