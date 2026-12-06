import LeanVerify.Security
namespace LeanVerify
theorem passer_ubiquitous_client_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : passer_ubiquitous_clientMint st amt val = some st') :
    st'.totalSupply <= passer_ubiquitous_clientMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold passer_ubiquitous_clientMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem passer_ubiquitous_client_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : passer_ubiquitous_clientMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold passer_ubiquitous_clientMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
