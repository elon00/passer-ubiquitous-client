import LeanVerify.Invariants
namespace LeanVerify
theorem passer_ubiquitous_client_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : passer_ubiquitous_clientMint st amt val = none := by
  simp [passer_ubiquitous_clientMint, hLock]

theorem passer_ubiquitous_client_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * passer_ubiquitous_clientUnitCostWei) : passer_ubiquitous_clientMint st amt val = none := by
  unfold passer_ubiquitous_clientMint
  simp [Nat.not_le_of_lt hUnder]

theorem passer_ubiquitous_client_zero_owner_rejected (st : ContractState) :
    passer_ubiquitous_clientAcceptOwner st 0 = none := by
  simp [passer_ubiquitous_clientAcceptOwner]
end LeanVerify
