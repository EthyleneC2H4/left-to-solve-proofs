import SieveTable
namespace A366724.Filters
section
set_option maxRecDepth 16000
set_option maxHeartbeats 50000000
theorem exact5 : board 5=table5 := by decide +kernel
theorem exact7 : board 7=table7 := by decide +kernel
theorem exact11 : board 11=table11 := by decide +kernel
theorem exact13 : board 13=table13 := by decide +kernel
theorem exact17 : board 17=table17 := by decide +kernel
theorem exact19 : board 19=table19 := by decide +kernel
theorem exact23 : board 23=table23 := by decide +kernel
theorem exact29 : board 29=table29 := by decide +kernel
theorem exact31 : board 31=table31 := by decide +kernel
theorem exact37 : board 37=table37 := by decide +kernel
theorem exact41 : board 41=table41 := by decide +kernel
theorem exact43 : board 43=table43 := by decide +kernel
theorem exact47 : board 47=table47 := by decide +kernel
theorem exact53 : board 53=table53 := by decide +kernel
theorem exact59 : board 59=table59 := by decide +kernel
theorem exact61 : board 61=table61 := by decide +kernel
theorem exact67 : board 67=table67 := by decide +kernel
theorem exact71 : board 71=table71 := by decide +kernel
theorem exact73 : board 73=table73 := by decide +kernel
theorem exact79 : board 79=table79 := by decide +kernel
theorem exact83 : board 83=table83 := by decide +kernel
theorem exact89 : board 89=table89 := by decide +kernel
theorem exact97 : board 97=table97 := by decide +kernel
theorem exact101 : board 101=table101 := by decide +kernel
theorem exact103 : board 103=table103 := by decide +kernel
theorem exact107 : board 107=table107 := by decide +kernel
theorem exact109 : board 109=table109 := by decide +kernel
theorem exact113 : board 113=table113 := by decide +kernel
theorem exact127 : board 127=table127 := by decide +kernel
theorem exact131 : board 131=table131 := by decide +kernel
theorem exact137 : board 137=table137 := by decide +kernel
theorem exact139 : board 139=table139 := by decide +kernel
theorem exact149 : board 149=table149 := by decide +kernel
theorem exact151 : board 151=table151 := by decide +kernel
theorem exact157 : board 157=table157 := by decide +kernel
theorem exact163 : board 163=table163 := by decide +kernel
theorem exact167 : board 167=table167 := by decide +kernel
theorem exact173 : board 173=table173 := by decide +kernel
theorem exact179 : board 179=table179 := by decide +kernel
theorem exact181 : board 181=table181 := by decide +kernel
theorem exact191 : board 191=table191 := by decide +kernel
theorem exact193 : board 193=table193 := by decide +kernel
theorem exact197 : board 197=table197 := by decide +kernel
theorem exact199 : board 199=table199 := by decide +kernel
theorem exact211 : board 211=table211 := by decide +kernel
theorem exact223 : board 223=table223 := by decide +kernel
theorem exact227 : board 227=table227 := by decide +kernel
theorem exact229 : board 229=table229 := by decide +kernel
theorem exact233 : board 233=table233 := by decide +kernel
theorem exact239 : board 239=table239 := by decide +kernel
theorem exact241 : board 241=table241 := by decide +kernel
theorem exact251 : board 251=table251 := by decide +kernel
theorem live : valid list := by
  unfold list
  refine ⟨by decide,exact5,?_⟩
  refine ⟨by decide,exact7,?_⟩
  refine ⟨by decide,exact11,?_⟩
  refine ⟨by decide,exact13,?_⟩
  refine ⟨by decide,exact17,?_⟩
  refine ⟨by decide,exact19,?_⟩
  refine ⟨by decide,exact23,?_⟩
  refine ⟨by decide,exact29,?_⟩
  refine ⟨by decide,exact31,?_⟩
  refine ⟨by decide,exact37,?_⟩
  refine ⟨by decide,exact41,?_⟩
  refine ⟨by decide,exact43,?_⟩
  refine ⟨by decide,exact47,?_⟩
  refine ⟨by decide,exact53,?_⟩
  refine ⟨by decide,exact59,?_⟩
  refine ⟨by decide,exact61,?_⟩
  refine ⟨by decide,exact67,?_⟩
  refine ⟨by decide,exact71,?_⟩
  refine ⟨by decide,exact73,?_⟩
  refine ⟨by decide,exact79,?_⟩
  refine ⟨by decide,exact83,?_⟩
  refine ⟨by decide,exact89,?_⟩
  refine ⟨by decide,exact97,?_⟩
  refine ⟨by decide,exact101,?_⟩
  refine ⟨by decide,exact103,?_⟩
  refine ⟨by decide,exact107,?_⟩
  refine ⟨by decide,exact109,?_⟩
  refine ⟨by decide,exact113,?_⟩
  refine ⟨by decide,exact127,?_⟩
  refine ⟨by decide,exact131,?_⟩
  refine ⟨by decide,exact137,?_⟩
  refine ⟨by decide,exact139,?_⟩
  refine ⟨by decide,exact149,?_⟩
  refine ⟨by decide,exact151,?_⟩
  refine ⟨by decide,exact157,?_⟩
  refine ⟨by decide,exact163,?_⟩
  refine ⟨by decide,exact167,?_⟩
  refine ⟨by decide,exact173,?_⟩
  refine ⟨by decide,exact179,?_⟩
  refine ⟨by decide,exact181,?_⟩
  refine ⟨by decide,exact191,?_⟩
  refine ⟨by decide,exact193,?_⟩
  refine ⟨by decide,exact197,?_⟩
  refine ⟨by decide,exact199,?_⟩
  refine ⟨by decide,exact211,?_⟩
  refine ⟨by decide,exact223,?_⟩
  refine ⟨by decide,exact227,?_⟩
  refine ⟨by decide,exact229,?_⟩
  refine ⟨by decide,exact233,?_⟩
  refine ⟨by decide,exact239,?_⟩
  refine ⟨by decide,exact241,?_⟩
  refine ⟨by decide,exact251,?_⟩
  exact True.intro
end
end A366724.Filters
#print axioms A366724.Filters.live
