-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Combinatorics.Graph.Domination.KochNarayanRefutation

private theorem kochNarayan_dominationNumber_eq {V : Type} [Fintype V]
    (G : SimpleGraph V) :
    KochNarayan.dominationNumber G = G.dominationNumber := by
  classical
  unfold KochNarayan.dominationNumber
  apply Nat.le_antisymm
  · obtain ⟨D, hD⟩ := G.exists_isNDominatingSet_dominationNumber
    exact Nat.sInf_le ⟨D, hD.isDominating, hD.card_eq⟩
  · have hne : {n : ℕ | ∃ D : Finset V,
        KochNarayan.isDominating G (D : Set V) ∧ D.card = n}.Nonempty := by
      refine ⟨(Finset.univ : Finset V).card, Finset.univ, ?_, rfl⟩
      intro v
      exact Or.inl (Finset.mem_univ v)
    obtain ⟨D, hD, hc⟩ := Nat.sInf_mem hne
    exact (G.dominationNumber_le_of_isDominating D hD).trans_eq hc

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  apply D5.S3.Combinatorics.Graph.Domination.KochNarayanRefutation.result
  unfold D5.S3.Combinatorics.Graph.Domination.KochNarayanRefutation.claim
  intro V inst G
  have hG := @h V inst G
  rw [kochNarayan_dominationNumber_eq G] at hG
  exact hG
