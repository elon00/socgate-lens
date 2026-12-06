-- Grounded in socgate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def socgate_lensUnitCostWei : Nat := 100000
def socgate_lensMaxCap : Nat := 10000
def socgate_lensDecimals : Nat := 18
inductive SocgateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
