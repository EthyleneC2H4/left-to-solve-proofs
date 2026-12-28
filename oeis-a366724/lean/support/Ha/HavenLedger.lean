import HavenRow23
namespace A366724.Haven
open Chart Cairn

theorem complete : All := by
  intro d hd k hk
  simp only [keys,units,List.mem_cons,List.not_mem_nil,or_false] at hd hk
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rcases hk with rfl|rfl|rfl|rfl
  · exact a1k1
  · exact a1k2
  · exact a1k3
  · exact a1k6
  · exact a5k1
  · exact a5k2
  · exact a5k3
  · exact a5k6
  · exact a7k1
  · exact a7k2
  · exact a7k3
  · exact a7k6
  · exact a11k1
  · exact a11k2
  · exact a11k3
  · exact a11k6
  · exact a13k1
  · exact a13k2
  · exact a13k3
  · exact a13k6
  · exact a17k1
  · exact a17k2
  · exact a17k3
  · exact a17k6
  · exact a19k1
  · exact a19k2
  · exact a19k3
  · exact a19k6
  · exact a23k1
  · exact a23k2
  · exact a23k3
  · exact a23k6
end A366724.Haven
#print axioms A366724.Haven.complete

