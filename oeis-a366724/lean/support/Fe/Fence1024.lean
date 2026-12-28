import FenceUse
namespace A366724.Fence
set_option maxRecDepth 20000
set_option maxHeartbeats 30000000
theorem r810 : row 810 7 = true := by decide +kernel
theorem r817 : row 817 7 = true := by decide +kernel
theorem r824 : row 824 7 = true := by decide +kernel
theorem r831 : row 831 7 = true := by decide +kernel
theorem r838 : row 838 7 = true := by decide +kernel
theorem r845 : row 845 7 = true := by decide +kernel
theorem r852 : row 852 7 = true := by decide +kernel
theorem r859 : row 859 7 = true := by decide +kernel
theorem r866 : row 866 7 = true := by decide +kernel
theorem r873 : row 873 7 = true := by decide +kernel
theorem r880 : row 880 7 = true := by decide +kernel
theorem r887 : row 887 7 = true := by decide +kernel
theorem r894 : row 894 7 = true := by decide +kernel
theorem r901 : row 901 7 = true := by decide +kernel
theorem r908 : row 908 7 = true := by decide +kernel
theorem r915 : row 915 7 = true := by decide +kernel
theorem r922 : row 922 7 = true := by decide +kernel
theorem r929 : row 929 7 = true := by decide +kernel
theorem r936 : row 936 7 = true := by decide +kernel
theorem r943 : row 943 7 = true := by decide +kernel
theorem r950 : row 950 7 = true := by decide +kernel
theorem r957 : row 957 7 = true := by decide +kernel
theorem r964 : row 964 7 = true := by decide +kernel
theorem r971 : row 971 7 = true := by decide +kernel
theorem r978 : row 978 7 = true := by decide +kernel
theorem r985 : row 985 7 = true := by decide +kernel
theorem r992 : row 992 7 = true := by decide +kernel
theorem r999 : row 999 7 = true := by decide +kernel
theorem r1006 : row 1006 7 = true := by decide +kernel
theorem r1013 : row 1013 7 = true := by decide +kernel
theorem r1020 : row 1020 4 = true := by decide +kernel
theorem through1024 : Safe 810 1024 :=
  (chain (chain (chain (chain (bridge r810) (chain (bridge r817) (bridge r824))) (chain (chain (bridge r831) (bridge r838)) (chain (bridge r845) (bridge r852)))) (chain (chain (chain (bridge r859) (bridge r866)) (chain (bridge r873) (bridge r880))) (chain (chain (bridge r887) (bridge r894)) (chain (bridge r901) (bridge r908))))) (chain (chain (chain (chain (bridge r915) (bridge r922)) (chain (bridge r929) (bridge r936))) (chain (chain (bridge r943) (bridge r950)) (chain (bridge r957) (bridge r964)))) (chain (chain (chain (bridge r971) (bridge r978)) (chain (bridge r985) (bridge r992))) (chain (chain (bridge r999) (bridge r1006)) (chain (bridge r1013) (bridge r1020))))))
end A366724.Fence
#print axioms A366724.Fence.through1024
