-- Grounded in pingx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pingxUnitCostWei : Nat := 1
def pingxMaxCap : Nat := 10000
def pingxDecimals : Nat := 9
inductive PingxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
