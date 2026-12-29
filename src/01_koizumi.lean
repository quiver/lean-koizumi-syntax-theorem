theorem koizumi (P : Prop) : P → P := by  -- 定理: PならばP
  intro h                                 -- Pを仮定し、その証明をhと呼ぶ
  exact h                                 -- hをそのまま証明として使う
