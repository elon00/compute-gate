import LeanVerify.Invariants
namespace LeanVerify
theorem compute_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : compute_gateMint st amt val = none := by
  simp [compute_gateMint, hLock]

theorem compute_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * compute_gateUnitCostWei) : compute_gateMint st amt val = none := by
  unfold compute_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem compute_gate_zero_owner_rejected (st : ContractState) :
    compute_gateAcceptOwner st 0 = none := by
  simp [compute_gateAcceptOwner]
end LeanVerify
