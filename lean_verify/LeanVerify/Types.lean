-- Grounded in marmoset-light-client (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def marmoset_light_clientUnitCostWei : Nat := 100000
def marmoset_light_clientMaxCap : Nat := 10000
def marmoset_light_clientDecimals : Nat := 18
inductive MarmosetLightClientErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
