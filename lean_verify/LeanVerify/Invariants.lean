import LeanVerify.Transitions
namespace LeanVerify
def liberia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= liberia_sovereign_aiQuotaCap
end LeanVerify
