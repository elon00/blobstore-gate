import LeanVerify.Invariants
namespace LeanVerify
theorem blobstore_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blobstore_gateMint st amt val = none := by
  simp [blobstore_gateMint, hLock]

theorem blobstore_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blobstore_gateUnitCostWei) : blobstore_gateMint st amt val = none := by
  unfold blobstore_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem blobstore_gate_zero_owner_rejected (st : ContractState) :
    blobstore_gateAcceptOwner st 0 = none := by
  simp [blobstore_gateAcceptOwner]
end LeanVerify
