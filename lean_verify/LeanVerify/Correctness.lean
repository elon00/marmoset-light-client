import LeanVerify.Security
namespace LeanVerify
theorem marmoset_light_client_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : marmoset_light_clientMint st amt val = some st') :
    st'.totalSupply <= marmoset_light_clientMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold marmoset_light_clientMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem marmoset_light_client_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : marmoset_light_clientMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold marmoset_light_clientMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
