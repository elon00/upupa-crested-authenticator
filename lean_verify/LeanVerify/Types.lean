-- Grounded in upupa-crested-authenticator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def upupa_crested_authenticatorUnitCostWei : Nat := 100000
def upupa_crested_authenticatorMaxCap : Nat := 10000
def upupa_crested_authenticatorDecimals : Nat := 18
inductive UpupaCrestedAuthenticatorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
