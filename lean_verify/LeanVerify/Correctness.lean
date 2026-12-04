import LeanVerify.Security
namespace LeanVerify
theorem debrog_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : debrogMint st amt val = some st') :
    st'.totalSupply <= debrogMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold debrogMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem debrog_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : debrogMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold debrogMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
