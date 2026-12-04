-- Grounded in drivez (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def drivezUnitCostWei : Nat := 1
def drivezMaxCap : Nat := 10000
def drivezDecimals : Nat := 9
inductive DrivezErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
