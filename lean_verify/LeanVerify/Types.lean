-- Grounded in synckit-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def synckit_runUnitCostWei : Nat := 100000
def synckit_runMaxCap : Nat := 10000
def synckit_runDecimals : Nat := 18
inductive SynckitRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
