import Supply
set_option autoImplicit false
set_option maxHeartbeats 2400000
namespace Oct.Four
def Has (B D c : Nat) : Prop := Smooth c ∧ c%2=1 ∧ B ≤ c*D ∧ 156250*(c*D) ≤ 177147*B
def Opp (B D : Nat) : Prop := ∃ u v, Has B D u ∧ Has B D v ∧ u%4=1 ∧ v%4=3
def Ok (B D : Nat) : Prop := (∃ c, Has B D c) ∧ (Opp B D ∨ Opp (2*B) D)
theorem small (B D : Nat) (_hd : 0 < D) (lo : 30517578125*D ≤ B) (hi : B ≤ 91552734375*D) : Ok B D := by
  by_cases e0 : 1*B ≤ 31381059609*D
  · exact ⟨⟨31381059609, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨31381059609, 32958984375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e1 : 2*B ≤ 64072265625*D
  · exact ⟨⟨32958984375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨64072265625, 69198046875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e2 : 1*B ≤ 32958984375*D
  · exact ⟨⟨32958984375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨35595703125, 32958984375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e3 : 2*B ≤ 69198046875*D
  · exact ⟨⟨35595703125, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨74733890625, 69198046875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e4 : 1*B ≤ 35595703125*D
  · exact ⟨⟨35595703125, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨35595703125, 38443359375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e5 : 2*B ≤ 74733890625*D
  · exact ⟨⟨38443359375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨74733890625, 80712601875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e6 : 1*B ≤ 38443359375*D
  · exact ⟨⟨38443359375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨41518828125, 38443359375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e7 : 2*B ≤ 80712601875*D
  · exact ⟨⟨41518828125, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨87169610025, 80712601875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e8 : 1*B ≤ 41518828125*D
  · exact ⟨⟨41518828125, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨41518828125, 44840334375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e9 : 2*B ≤ 87169610025*D
  · exact ⟨⟨44840334375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨87169610025, 91552734375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e10 : 1*B ≤ 44840334375*D
  · exact ⟨⟨44840334375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨48427561125, 44840334375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e11 : 2*B ≤ 91552734375*D
  · exact ⟨⟨48427561125, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨98876953125, 91552734375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e12 : 2*B ≤ 94143178827*D
  · exact ⟨⟨48427561125, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨98876953125, 94143178827, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e13 : 1*B ≤ 48427561125*D
  · exact ⟨⟨48427561125, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨48427561125, 52301766015, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e14 : 2*B ≤ 98876953125*D
  · exact ⟨⟨52301766015, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨98876953125, 106787109375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e15 : 1*B ≤ 52301766015*D
  · exact ⟨⟨52301766015, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨54931640625, 52301766015, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e16 : 2*B ≤ 106787109375*D
  · exact ⟨⟨54931640625, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨115330078125, 106787109375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e17 : 1*B ≤ 54931640625*D
  · exact ⟨⟨54931640625, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨54931640625, 59326171875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e18 : 2*B ≤ 115330078125*D
  · exact ⟨⟨59326171875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨115330078125, 124556484375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e19 : 1*B ≤ 59326171875*D
  · exact ⟨⟨59326171875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨64072265625, 59326171875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e20 : 2*B ≤ 124556484375*D
  · exact ⟨⟨64072265625, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨134521003125, 124556484375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e21 : 1*B ≤ 64072265625*D
  · exact ⟨⟨64072265625, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨64072265625, 69198046875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e22 : 2*B ≤ 134521003125*D
  · exact ⟨⟨69198046875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨134521003125, 145282683375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e23 : 1*B ≤ 69198046875*D
  · exact ⟨⟨69198046875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨74733890625, 69198046875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e24 : 2*B ≤ 145282683375*D
  · exact ⟨⟨74733890625, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨152587890625, 145282683375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e25 : 1*B ≤ 74733890625*D
  · exact ⟨⟨74733890625, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨74733890625, 80712601875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e26 : 2*B ≤ 152587890625*D
  · exact ⟨⟨80712601875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨152587890625, 164794921875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e27 : 2*B ≤ 156905298045*D
  · exact ⟨⟨80712601875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨156905298045, 164794921875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e28 : 1*B ≤ 80712601875*D
  · exact ⟨⟨80712601875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨87169610025, 80712601875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e29 : 2*B ≤ 164794921875*D
  · exact ⟨⟨87169610025, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨177978515625, 164794921875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e30 : 1*B ≤ 87169610025*D
  · exact ⟨⟨87169610025, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨87169610025, 91552734375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e31 : 2*B ≤ 177978515625*D
  · exact ⟨⟨91552734375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inr ⟨177978515625, 192216796875, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  by_cases e32 : 1*B ≤ 91552734375*D
  · exact ⟨⟨91552734375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩⟩, Or.inl ⟨98876953125, 91552734375, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, ⟨marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩, by decide, by decide⟩⟩
  omega
#print axioms small
end Oct.Four
