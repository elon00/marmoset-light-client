import LeanVerify.Invariants
namespace LeanVerify
theorem marmoset_light_client_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : marmoset_light_clientMint st amt val = none := by
  simp [marmoset_light_clientMint, hLock]

theorem marmoset_light_client_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * marmoset_light_clientUnitCostWei) : marmoset_light_clientMint st amt val = none := by
  unfold marmoset_light_clientMint
  simp [Nat.not_le_of_lt hUnder]

theorem marmoset_light_client_zero_owner_rejected (st : ContractState) :
    marmoset_light_clientAcceptOwner st 0 = none := by
  simp [marmoset_light_clientAcceptOwner]
end LeanVerify
