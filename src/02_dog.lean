theorem dog (P Q : Prop) : P → Q := by  -- 定理: PならばQ
  intro h                               -- Pを仮定し、その証明をhと呼ぶ
  exact h                               -- hをそのまま証明として使う
