import LeanVerify.Invariants
namespace LeanVerify
theorem safex_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : safex_gateMint st amt val = none := by
  simp [safex_gateMint, hLock]

theorem safex_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * safex_gateUnitCostWei) : safex_gateMint st amt val = none := by
  unfold safex_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem safex_gate_zero_owner_rejected (st : ContractState) :
    safex_gateAcceptOwner st 0 = none := by
  simp [safex_gateAcceptOwner]
end LeanVerify
