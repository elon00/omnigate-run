-- Grounded in omnigate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def omnigate_runUnitCostWei : Nat := 100000
def omnigate_runMaxCap : Nat := 10000
def omnigate_runDecimals : Nat := 18
inductive OmnigateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
