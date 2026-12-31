import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at105587 : batch kept 105587 14 = true := by decide +kernel
theorem tested105587 : Done 105587 105601 := lane at105587
theorem at105601 : batch kept 105601 3 = true := by decide +kernel
theorem tested105601 : Done 105601 105604 := lane at105601
theorem at105604 : batch kept 105604 8 = true := by decide +kernel
theorem tested105604 : Done 105604 105612 := lane at105604
theorem at105612 : batch kept 105612 12 = true := by decide +kernel
theorem tested105612 : Done 105612 105624 := lane at105612
theorem at105624 : batch kept 105624 8 = true := by decide +kernel
theorem tested105624 : Done 105624 105632 := lane at105624
theorem at105632 : batch kept 105632 12 = true := by decide +kernel
theorem tested105632 : Done 105632 105644 := lane at105632
theorem at105644 : batch kept 105644 8 = true := by decide +kernel
theorem tested105644 : Done 105644 105652 := lane at105644
theorem at105652 : batch kept 105652 12 = true := by decide +kernel
theorem tested105652 : Done 105652 105664 := lane at105652
theorem at105664 : batch kept 105664 9 = true := by decide +kernel
theorem tested105664 : Done 105664 105673 := lane at105664
theorem at105673 : batch kept 105673 8 = true := by decide +kernel
theorem tested105673 : Done 105673 105681 := lane at105673
theorem at105681 : batch kept 105681 10 = true := by decide +kernel
theorem tested105681 : Done 105681 105691 := lane at105681
theorem at105691 : batch kept 105691 11 = true := by decide +kernel
theorem tested105691 : Done 105691 105702 := lane at105691
theorem at105702 : batch kept 105702 12 = true := by decide +kernel
theorem tested105702 : Done 105702 105714 := lane at105702
theorem at105714 : batch kept 105714 10 = true := by decide +kernel
theorem tested105714 : Done 105714 105724 := lane at105714
theorem at105724 : batch kept 105724 8 = true := by decide +kernel
theorem tested105724 : Done 105724 105732 := lane at105724
theorem at105732 : batch kept 105732 12 = true := by decide +kernel
theorem tested105732 : Done 105732 105744 := lane at105732
theorem at105744 : batch kept 105744 9 = true := by decide +kernel
theorem tested105744 : Done 105744 105753 := lane at105744
theorem at105753 : batch kept 105753 13 = true := by decide +kernel
theorem tested105753 : Done 105753 105766 := lane at105753
theorem at105766 : batch kept 105766 6 = true := by decide +kernel
theorem tested105766 : Done 105766 105772 := lane at105766
theorem at105772 : batch kept 105772 12 = true := by decide +kernel
theorem tested105772 : Done 105772 105784 := lane at105772
theorem at105784 : batch kept 105784 9 = true := by decide +kernel
theorem tested105784 : Done 105784 105793 := lane at105784
theorem at105793 : batch kept 105793 9 = true := by decide +kernel
theorem tested105793 : Done 105793 105802 := lane at105793
theorem at105802 : batch kept 105802 12 = true := by decide +kernel
theorem tested105802 : Done 105802 105814 := lane at105802
theorem at105814 : batch kept 105814 11 = true := by decide +kernel
theorem tested105814 : Done 105814 105825 := lane at105814
theorem at105825 : batch kept 105825 10 = true := by decide +kernel
theorem tested105825 : Done 105825 105835 := lane at105825
theorem at105835 : batch kept 105835 9 = true := by decide +kernel
theorem tested105835 : Done 105835 105844 := lane at105835
theorem at105844 : batch kept 105844 10 = true := by decide +kernel
theorem tested105844 : Done 105844 105854 := lane at105844
theorem at105854 : batch kept 105854 11 = true := by decide +kernel
theorem tested105854 : Done 105854 105865 := lane at105854
theorem at105865 : batch kept 105865 11 = true := by decide +kernel
theorem tested105865 : Done 105865 105876 := lane at105865
theorem at105876 : batch kept 105876 12 = true := by decide +kernel
theorem tested105876 : Done 105876 105888 := lane at105876
theorem at105888 : batch kept 105888 10 = true := by decide +kernel
theorem tested105888 : Done 105888 105898 := lane at105888
theorem at105898 : batch kept 105898 12 = true := by decide +kernel
theorem tested105898 : Done 105898 105910 := lane at105898
theorem at105910 : batch kept 105910 10 = true := by decide +kernel
theorem tested105910 : Done 105910 105920 := lane at105910
theorem at105920 : batch kept 105920 14 = true := by decide +kernel
theorem tested105920 : Done 105920 105934 := lane at105920
theorem at105934 : batch kept 105934 9 = true := by decide +kernel
theorem tested105934 : Done 105934 105943 := lane at105934
theorem at105943 : batch kept 105943 11 = true := by decide +kernel
theorem tested105943 : Done 105943 105954 := lane at105943
theorem at105954 : batch kept 105954 7 = true := by decide +kernel
theorem tested105954 : Done 105954 105961 := lane at105954
theorem at105961 : batch kept 105961 8 = true := by decide +kernel
theorem tested105961 : Done 105961 105969 := lane at105961
theorem at105969 : batch kept 105969 12 = true := by decide +kernel
theorem tested105969 : Done 105969 105981 := lane at105969
theorem at105981 : batch kept 105981 12 = true := by decide +kernel
theorem tested105981 : Done 105981 105993 := lane at105981
theorem at105993 : batch kept 105993 11 = true := by decide +kernel
theorem tested105993 : Done 105993 106004 := lane at105993
theorem at106004 : batch kept 106004 10 = true := by decide +kernel
theorem tested106004 : Done 106004 106014 := lane at106004
theorem at106014 : batch kept 106014 10 = true := by decide +kernel
theorem tested106014 : Done 106014 106024 := lane at106014
theorem at106024 : batch kept 106024 11 = true := by decide +kernel
theorem tested106024 : Done 106024 106035 := lane at106024
theorem at106035 : batch kept 106035 10 = true := by decide +kernel
theorem tested106035 : Done 106035 106045 := lane at106035
theorem at106045 : batch kept 106045 12 = true := by decide +kernel
theorem tested106045 : Done 106045 106057 := lane at106045
theorem at106057 : batch kept 106057 10 = true := by decide +kernel
theorem tested106057 : Done 106057 106067 := lane at106057

theorem page105587 : Done 105587 106067 :=
  (pair (pair (pair (pair (pair tested105587 tested105601) (pair tested105604 (pair tested105612 tested105624))) (pair (pair tested105632 (pair tested105644 tested105652)) (pair tested105664 (pair tested105673 tested105681)))) (pair (pair (pair tested105691 (pair tested105702 tested105714)) (pair tested105724 (pair tested105732 tested105744))) (pair (pair tested105753 (pair tested105766 tested105772)) (pair tested105784 (pair tested105793 tested105802))))) (pair (pair (pair (pair tested105814 (pair tested105825 tested105835)) (pair tested105844 (pair tested105854 tested105865))) (pair (pair tested105876 (pair tested105888 tested105898)) (pair tested105910 (pair tested105920 tested105934)))) (pair (pair (pair tested105943 (pair tested105954 tested105961)) (pair tested105969 (pair tested105981 tested105993))) (pair (pair tested106004 (pair tested106014 tested106024)) (pair tested106035 (pair tested106045 tested106057))))))

end A366724.Junco
#print axioms A366724.Junco.page105587
