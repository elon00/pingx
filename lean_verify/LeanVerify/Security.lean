import LeanVerify.Invariants
namespace LeanVerify
theorem pingx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pingxMint st amt val = none := by
  simp [pingxMint, hLock]

theorem pingx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pingxUnitCostWei) : pingxMint st amt val = none := by
  unfold pingxMint
  simp [Nat.not_le_of_lt hUnder]

theorem pingx_zero_owner_rejected (st : ContractState) :
    pingxAcceptOwner st 0 = none := by
  simp [pingxAcceptOwner]
end LeanVerify
