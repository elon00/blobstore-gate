-- Grounded in blobstore-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def blobstore_gateUnitCostWei : Nat := 100000
def blobstore_gateMaxCap : Nat := 10000
def blobstore_gateDecimals : Nat := 18
inductive BlobstoreGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
