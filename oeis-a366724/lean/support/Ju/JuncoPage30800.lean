import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at30800 : job kept 30800 = true := by decide +kernel
theorem tested30800 : Done 30800 30801 := one at30800
theorem at30801p0 : part 30801 0 = true := by decide +kernel
theorem at30801p1 : part 30801 1 = true := by decide +kernel
theorem at30801p2 : part 30801 2 = true := by decide +kernel
theorem at30801p3 : part 30801 3 = true := by decide +kernel
theorem tested30801 : Done 30801 30802 := one (join at30801p0 at30801p1 at30801p2 at30801p3)
theorem at30802 : job kept 30802 = true := by decide +kernel
theorem tested30802 : Done 30802 30803 := one at30802
theorem at30803 : job kept 30803 = true := by decide +kernel
theorem tested30803 : Done 30803 30804 := one at30803
theorem at30804p0 : part 30804 0 = true := by decide +kernel
theorem at30804p1 : part 30804 1 = true := by decide +kernel
theorem at30804p2 : part 30804 2 = true := by decide +kernel
theorem at30804p3 : part 30804 3 = true := by decide +kernel
theorem tested30804 : Done 30804 30805 := one (join at30804p0 at30804p1 at30804p2 at30804p3)
theorem at30805 : job kept 30805 = true := by decide +kernel
theorem tested30805 : Done 30805 30806 := one at30805
theorem at30806 : batch kept 30806 2 = true := by decide +kernel
theorem tested30806 : Done 30806 30808 := lane at30806
theorem at30808p0 : part 30808 0 = true := by decide +kernel
theorem at30808p1 : part 30808 1 = true := by decide +kernel
theorem at30808p2 : part 30808 2 = true := by decide +kernel
theorem at30808p3 : part 30808 3 = true := by decide +kernel
theorem tested30808 : Done 30808 30809 := one (join at30808p0 at30808p1 at30808p2 at30808p3)
theorem at30809 : job kept 30809 = true := by decide +kernel
theorem tested30809 : Done 30809 30810 := one at30809
theorem at30810 : job kept 30810 = true := by decide +kernel
theorem tested30810 : Done 30810 30811 := one at30810
theorem at30811 : job kept 30811 = true := by decide +kernel
theorem tested30811 : Done 30811 30812 := one at30811
theorem at30812 : batch kept 30812 2 = true := by decide +kernel
theorem tested30812 : Done 30812 30814 := lane at30812
theorem at30814p0 : part 30814 0 = true := by decide +kernel
theorem at30814p1 : part 30814 1 = true := by decide +kernel
theorem at30814p2 : part 30814 2 = true := by decide +kernel
theorem at30814p3 : part 30814 3 = true := by decide +kernel
theorem tested30814 : Done 30814 30815 := one (join at30814p0 at30814p1 at30814p2 at30814p3)
theorem at30815 : job kept 30815 = true := by decide +kernel
theorem tested30815 : Done 30815 30816 := one at30815
theorem at30816p0 : part 30816 0 = true := by decide +kernel
theorem at30816p1 : part 30816 1 = true := by decide +kernel
theorem at30816p2 : part 30816 2 = true := by decide +kernel
theorem at30816p3 : part 30816 3 = true := by decide +kernel
theorem tested30816 : Done 30816 30817 := one (join at30816p0 at30816p1 at30816p2 at30816p3)
theorem at30817p0 : part 30817 0 = true := by decide +kernel
theorem at30817p1 : part 30817 1 = true := by decide +kernel
theorem at30817p2 : part 30817 2 = true := by decide +kernel
theorem at30817p3 : part 30817 3 = true := by decide +kernel
theorem tested30817 : Done 30817 30818 := one (join at30817p0 at30817p1 at30817p2 at30817p3)
theorem at30818 : batch kept 30818 2 = true := by decide +kernel
theorem tested30818 : Done 30818 30820 := lane at30818
theorem at30820p0 : part 30820 0 = true := by decide +kernel
theorem at30820p1 : part 30820 1 = true := by decide +kernel
theorem at30820p2 : part 30820 2 = true := by decide +kernel
theorem at30820p3 : part 30820 3 = true := by decide +kernel
theorem tested30820 : Done 30820 30821 := one (join at30820p0 at30820p1 at30820p2 at30820p3)
theorem at30821 : job kept 30821 = true := by decide +kernel
theorem tested30821 : Done 30821 30822 := one at30821
theorem at30822 : job kept 30822 = true := by decide +kernel
theorem tested30822 : Done 30822 30823 := one at30822
theorem at30823 : job kept 30823 = true := by decide +kernel
theorem tested30823 : Done 30823 30824 := one at30823
theorem at30824 : job kept 30824 = true := by decide +kernel
theorem tested30824 : Done 30824 30825 := one at30824
theorem at30825 : job kept 30825 = true := by decide +kernel
theorem tested30825 : Done 30825 30826 := one at30825
theorem at30826p0 : part 30826 0 = true := by decide +kernel
theorem at30826p1 : part 30826 1 = true := by decide +kernel
theorem at30826p2 : part 30826 2 = true := by decide +kernel
theorem at30826p3 : part 30826 3 = true := by decide +kernel
theorem tested30826 : Done 30826 30827 := one (join at30826p0 at30826p1 at30826p2 at30826p3)
theorem at30827 : job kept 30827 = true := by decide +kernel
theorem tested30827 : Done 30827 30828 := one at30827
theorem at30828 : job kept 30828 = true := by decide +kernel
theorem tested30828 : Done 30828 30829 := one at30828
theorem at30829 : job kept 30829 = true := by decide +kernel
theorem tested30829 : Done 30829 30830 := one at30829
theorem at30830 : job kept 30830 = true := by decide +kernel
theorem tested30830 : Done 30830 30831 := one at30830
theorem at30831 : job kept 30831 = true := by decide +kernel
theorem tested30831 : Done 30831 30832 := one at30831
theorem at30832 : job kept 30832 = true := by decide +kernel
theorem tested30832 : Done 30832 30833 := one at30832
theorem at30833 : job kept 30833 = true := by decide +kernel
theorem tested30833 : Done 30833 30834 := one at30833
theorem at30834 : job kept 30834 = true := by decide +kernel
theorem tested30834 : Done 30834 30835 := one at30834
theorem at30835 : job kept 30835 = true := by decide +kernel
theorem tested30835 : Done 30835 30836 := one at30835
theorem at30836 : job kept 30836 = true := by decide +kernel
theorem tested30836 : Done 30836 30837 := one at30836
theorem at30837 : job kept 30837 = true := by decide +kernel
theorem tested30837 : Done 30837 30838 := one at30837
theorem at30838 : job kept 30838 = true := by decide +kernel
theorem tested30838 : Done 30838 30839 := one at30838
theorem at30839 : job kept 30839 = true := by decide +kernel
theorem tested30839 : Done 30839 30840 := one at30839
theorem at30840 : job kept 30840 = true := by decide +kernel
theorem tested30840 : Done 30840 30841 := one at30840
theorem at30841p0 : part 30841 0 = true := by decide +kernel
theorem at30841p1 : part 30841 1 = true := by decide +kernel
theorem at30841p2 : part 30841 2 = true := by decide +kernel
theorem at30841p3 : part 30841 3 = true := by decide +kernel
theorem tested30841 : Done 30841 30842 := one (join at30841p0 at30841p1 at30841p2 at30841p3)
theorem at30842 : batch kept 30842 2 = true := by decide +kernel
theorem tested30842 : Done 30842 30844 := lane at30842
theorem at30844p0 : part 30844 0 = true := by decide +kernel
theorem at30844p1 : part 30844 1 = true := by decide +kernel
theorem at30844p2 : part 30844 2 = true := by decide +kernel
theorem at30844p3 : part 30844 3 = true := by decide +kernel
theorem tested30844 : Done 30844 30845 := one (join at30844p0 at30844p1 at30844p2 at30844p3)
theorem at30845 : job kept 30845 = true := by decide +kernel
theorem tested30845 : Done 30845 30846 := one at30845
theorem at30846 : job kept 30846 = true := by decide +kernel
theorem tested30846 : Done 30846 30847 := one at30846
theorem at30847 : job kept 30847 = true := by decide +kernel
theorem tested30847 : Done 30847 30848 := one at30847
theorem at30848 : job kept 30848 = true := by decide +kernel
theorem tested30848 : Done 30848 30849 := one at30848
theorem at30849p0 : part 30849 0 = true := by decide +kernel
theorem at30849p1 : part 30849 1 = true := by decide +kernel
theorem at30849p2 : part 30849 2 = true := by decide +kernel
theorem at30849p3 : part 30849 3 = true := by decide +kernel
theorem tested30849 : Done 30849 30850 := one (join at30849p0 at30849p1 at30849p2 at30849p3)
theorem at30850p0 : part 30850 0 = true := by decide +kernel
theorem at30850p1 : part 30850 1 = true := by decide +kernel
theorem at30850p2 : part 30850 2 = true := by decide +kernel
theorem at30850p3 : part 30850 3 = true := by decide +kernel
theorem tested30850 : Done 30850 30851 := one (join at30850p0 at30850p1 at30850p2 at30850p3)
theorem at30851 : job kept 30851 = true := by decide +kernel
theorem tested30851 : Done 30851 30852 := one at30851
theorem at30852 : job kept 30852 = true := by decide +kernel
theorem tested30852 : Done 30852 30853 := one at30852
theorem at30853 : batch kept 30853 2 = true := by decide +kernel
theorem tested30853 : Done 30853 30855 := lane at30853
theorem at30855 : job kept 30855 = true := by decide +kernel
theorem tested30855 : Done 30855 30856 := one at30855
theorem at30856p0 : part 30856 0 = true := by decide +kernel
theorem at30856p1 : part 30856 1 = true := by decide +kernel
theorem at30856p2 : part 30856 2 = true := by decide +kernel
theorem at30856p3 : part 30856 3 = true := by decide +kernel
theorem tested30856 : Done 30856 30857 := one (join at30856p0 at30856p1 at30856p2 at30856p3)
theorem at30857 : job kept 30857 = true := by decide +kernel
theorem tested30857 : Done 30857 30858 := one at30857
theorem at30858 : job kept 30858 = true := by decide +kernel
theorem tested30858 : Done 30858 30859 := one at30858
theorem at30859 : job kept 30859 = true := by decide +kernel
theorem tested30859 : Done 30859 30860 := one at30859
theorem at30860 : job kept 30860 = true := by decide +kernel
theorem tested30860 : Done 30860 30861 := one at30860
theorem at30861 : job kept 30861 = true := by decide +kernel
theorem tested30861 : Done 30861 30862 := one at30861
theorem at30862 : job kept 30862 = true := by decide +kernel
theorem tested30862 : Done 30862 30863 := one at30862
theorem at30863 : job kept 30863 = true := by decide +kernel
theorem tested30863 : Done 30863 30864 := one at30863
theorem at30864p0 : part 30864 0 = true := by decide +kernel
theorem at30864p1 : part 30864 1 = true := by decide +kernel
theorem at30864p2 : part 30864 2 = true := by decide +kernel
theorem at30864p3 : part 30864 3 = true := by decide +kernel
theorem tested30864 : Done 30864 30865 := one (join at30864p0 at30864p1 at30864p2 at30864p3)
theorem at30865p0 : part 30865 0 = true := by decide +kernel
theorem at30865p1 : part 30865 1 = true := by decide +kernel
theorem at30865p2 : part 30865 2 = true := by decide +kernel
theorem at30865p3 : part 30865 3 = true := by decide +kernel
theorem tested30865 : Done 30865 30866 := one (join at30865p0 at30865p1 at30865p2 at30865p3)
theorem at30866 : batch kept 30866 2 = true := by decide +kernel
theorem tested30866 : Done 30866 30868 := lane at30866
theorem at30868 : job kept 30868 = true := by decide +kernel
theorem tested30868 : Done 30868 30869 := one at30868
theorem at30869 : job kept 30869 = true := by decide +kernel
theorem tested30869 : Done 30869 30870 := one at30869
theorem at30870 : job kept 30870 = true := by decide +kernel
theorem tested30870 : Done 30870 30871 := one at30870
theorem at30871 : job kept 30871 = true := by decide +kernel
theorem tested30871 : Done 30871 30872 := one at30871
theorem at30872 : job kept 30872 = true := by decide +kernel
theorem tested30872 : Done 30872 30873 := one at30872
theorem at30873 : job kept 30873 = true := by decide +kernel
theorem tested30873 : Done 30873 30874 := one at30873
theorem at30874p0 : part 30874 0 = true := by decide +kernel
theorem at30874p1 : part 30874 1 = true := by decide +kernel
theorem at30874p2 : part 30874 2 = true := by decide +kernel
theorem at30874p3 : part 30874 3 = true := by decide +kernel
theorem tested30874 : Done 30874 30875 := one (join at30874p0 at30874p1 at30874p2 at30874p3)
theorem at30875 : job kept 30875 = true := by decide +kernel
theorem tested30875 : Done 30875 30876 := one at30875
theorem at30876p0 : part 30876 0 = true := by decide +kernel
theorem at30876p1 : part 30876 1 = true := by decide +kernel
theorem at30876p2 : part 30876 2 = true := by decide +kernel
theorem at30876p3 : part 30876 3 = true := by decide +kernel
theorem tested30876 : Done 30876 30877 := one (join at30876p0 at30876p1 at30876p2 at30876p3)
theorem at30877 : batch kept 30877 2 = true := by decide +kernel
theorem tested30877 : Done 30877 30879 := lane at30877
theorem at30879 : job kept 30879 = true := by decide +kernel
theorem tested30879 : Done 30879 30880 := one at30879
theorem at30880p0 : part 30880 0 = true := by decide +kernel
theorem at30880p1 : part 30880 1 = true := by decide +kernel
theorem at30880p2 : part 30880 2 = true := by decide +kernel
theorem at30880p3 : part 30880 3 = true := by decide +kernel
theorem tested30880 : Done 30880 30881 := one (join at30880p0 at30880p1 at30880p2 at30880p3)
theorem at30881 : job kept 30881 = true := by decide +kernel
theorem tested30881 : Done 30881 30882 := one at30881
theorem at30882 : job kept 30882 = true := by decide +kernel
theorem tested30882 : Done 30882 30883 := one at30882
theorem at30883 : job kept 30883 = true := by decide +kernel
theorem tested30883 : Done 30883 30884 := one at30883
theorem at30884 : job kept 30884 = true := by decide +kernel
theorem tested30884 : Done 30884 30885 := one at30884
theorem at30885 : job kept 30885 = true := by decide +kernel
theorem tested30885 : Done 30885 30886 := one at30885
theorem at30886p0 : part 30886 0 = true := by decide +kernel
theorem at30886p1 : part 30886 1 = true := by decide +kernel
theorem at30886p2 : part 30886 2 = true := by decide +kernel
theorem at30886p3 : part 30886 3 = true := by decide +kernel
theorem tested30886 : Done 30886 30887 := one (join at30886p0 at30886p1 at30886p2 at30886p3)
theorem at30887 : batch kept 30887 2 = true := by decide +kernel
theorem tested30887 : Done 30887 30889 := lane at30887
theorem at30889p0 : part 30889 0 = true := by decide +kernel
theorem at30889p1 : part 30889 1 = true := by decide +kernel
theorem at30889p2 : part 30889 2 = true := by decide +kernel
theorem at30889p3 : part 30889 3 = true := by decide +kernel
theorem tested30889 : Done 30889 30890 := one (join at30889p0 at30889p1 at30889p2 at30889p3)
theorem at30890 : job kept 30890 = true := by decide +kernel
theorem tested30890 : Done 30890 30891 := one at30890
theorem at30891 : job kept 30891 = true := by decide +kernel
theorem tested30891 : Done 30891 30892 := one at30891
theorem at30892p0 : part 30892 0 = true := by decide +kernel
theorem at30892p1 : part 30892 1 = true := by decide +kernel
theorem at30892p2 : part 30892 2 = true := by decide +kernel
theorem at30892p3 : part 30892 3 = true := by decide +kernel
theorem tested30892 : Done 30892 30893 := one (join at30892p0 at30892p1 at30892p2 at30892p3)
theorem at30893 : job kept 30893 = true := by decide +kernel
theorem tested30893 : Done 30893 30894 := one at30893
theorem at30894 : job kept 30894 = true := by decide +kernel
theorem tested30894 : Done 30894 30895 := one at30894
theorem at30895 : job kept 30895 = true := by decide +kernel
theorem tested30895 : Done 30895 30896 := one at30895
theorem at30896 : job kept 30896 = true := by decide +kernel
theorem tested30896 : Done 30896 30897 := one at30896
theorem at30897 : job kept 30897 = true := by decide +kernel
theorem tested30897 : Done 30897 30898 := one at30897
theorem at30898 : job kept 30898 = true := by decide +kernel
theorem tested30898 : Done 30898 30899 := one at30898
theorem at30899 : job kept 30899 = true := by decide +kernel
theorem tested30899 : Done 30899 30900 := one at30899
theorem at30900p0 : part 30900 0 = true := by decide +kernel
theorem at30900p1 : part 30900 1 = true := by decide +kernel
theorem at30900p2 : part 30900 2 = true := by decide +kernel
theorem at30900p3 : part 30900 3 = true := by decide +kernel
theorem tested30900 : Done 30900 30901 := one (join at30900p0 at30900p1 at30900p2 at30900p3)
theorem at30901 : job kept 30901 = true := by decide +kernel
theorem tested30901 : Done 30901 30902 := one at30901
theorem at30902 : batch kept 30902 2 = true := by decide +kernel
theorem tested30902 : Done 30902 30904 := lane at30902
theorem at30904p0 : part 30904 0 = true := by decide +kernel
theorem at30904p1 : part 30904 1 = true := by decide +kernel
theorem at30904p2 : part 30904 2 = true := by decide +kernel
theorem at30904p3 : part 30904 3 = true := by decide +kernel
theorem tested30904 : Done 30904 30905 := one (join at30904p0 at30904p1 at30904p2 at30904p3)
theorem at30905 : job kept 30905 = true := by decide +kernel
theorem tested30905 : Done 30905 30906 := one at30905
theorem at30906 : job kept 30906 = true := by decide +kernel
theorem tested30906 : Done 30906 30907 := one at30906
theorem at30907 : job kept 30907 = true := by decide +kernel
theorem tested30907 : Done 30907 30908 := one at30907
theorem at30908 : batch kept 30908 2 = true := by decide +kernel
theorem tested30908 : Done 30908 30910 := lane at30908
theorem at30910 : job kept 30910 = true := by decide +kernel
theorem tested30910 : Done 30910 30911 := one at30910
theorem at30911 : job kept 30911 = true := by decide +kernel
theorem tested30911 : Done 30911 30912 := one at30911
theorem at30912 : job kept 30912 = true := by decide +kernel
theorem tested30912 : Done 30912 30913 := one at30912
theorem at30913p0 : part 30913 0 = true := by decide +kernel
theorem at30913p1 : part 30913 1 = true := by decide +kernel
theorem at30913p2 : part 30913 2 = true := by decide +kernel
theorem at30913p3 : part 30913 3 = true := by decide +kernel
theorem tested30913 : Done 30913 30914 := one (join at30913p0 at30913p1 at30913p2 at30913p3)
theorem at30914 : job kept 30914 = true := by decide +kernel
theorem tested30914 : Done 30914 30915 := one at30914
theorem at30915 : job kept 30915 = true := by decide +kernel
theorem tested30915 : Done 30915 30916 := one at30915
theorem at30916p0 : part 30916 0 = true := by decide +kernel
theorem at30916p1 : part 30916 1 = true := by decide +kernel
theorem at30916p2 : part 30916 2 = true := by decide +kernel
theorem at30916p3 : part 30916 3 = true := by decide +kernel
theorem tested30916 : Done 30916 30917 := one (join at30916p0 at30916p1 at30916p2 at30916p3)
theorem at30917 : job kept 30917 = true := by decide +kernel
theorem tested30917 : Done 30917 30918 := one at30917
theorem at30918 : job kept 30918 = true := by decide +kernel
theorem tested30918 : Done 30918 30919 := one at30918
theorem at30919 : job kept 30919 = true := by decide +kernel
theorem tested30919 : Done 30919 30920 := one at30919
theorem at30920 : job kept 30920 = true := by decide +kernel
theorem tested30920 : Done 30920 30921 := one at30920
theorem at30921p0 : part 30921 0 = true := by decide +kernel
theorem at30921p1 : part 30921 1 = true := by decide +kernel
theorem at30921p2 : part 30921 2 = true := by decide +kernel
theorem at30921p3 : part 30921 3 = true := by decide +kernel
theorem tested30921 : Done 30921 30922 := one (join at30921p0 at30921p1 at30921p2 at30921p3)
theorem at30922 : job kept 30922 = true := by decide +kernel
theorem tested30922 : Done 30922 30923 := one at30922
theorem at30923 : job kept 30923 = true := by decide +kernel
theorem tested30923 : Done 30923 30924 := one at30923
theorem at30924 : job kept 30924 = true := by decide +kernel
theorem tested30924 : Done 30924 30925 := one at30924
theorem at30925 : job kept 30925 = true := by decide +kernel
theorem tested30925 : Done 30925 30926 := one at30925
theorem at30926 : batch kept 30926 2 = true := by decide +kernel
theorem tested30926 : Done 30926 30928 := lane at30926
theorem at30928p0 : part 30928 0 = true := by decide +kernel
theorem at30928p1 : part 30928 1 = true := by decide +kernel
theorem at30928p2 : part 30928 2 = true := by decide +kernel
theorem at30928p3 : part 30928 3 = true := by decide +kernel
theorem tested30928 : Done 30928 30929 := one (join at30928p0 at30928p1 at30928p2 at30928p3)
theorem at30929 : job kept 30929 = true := by decide +kernel
theorem tested30929 : Done 30929 30930 := one at30929
theorem at30930 : job kept 30930 = true := by decide +kernel
theorem tested30930 : Done 30930 30931 := one at30930
theorem at30931 : job kept 30931 = true := by decide +kernel
theorem tested30931 : Done 30931 30932 := one at30931
theorem at30932 : batch kept 30932 2 = true := by decide +kernel
theorem tested30932 : Done 30932 30934 := lane at30932
theorem at30934p0 : part 30934 0 = true := by decide +kernel
theorem at30934p1 : part 30934 1 = true := by decide +kernel
theorem at30934p2 : part 30934 2 = true := by decide +kernel
theorem at30934p3 : part 30934 3 = true := by decide +kernel
theorem tested30934 : Done 30934 30935 := one (join at30934p0 at30934p1 at30934p2 at30934p3)
theorem at30935 : job kept 30935 = true := by decide +kernel
theorem tested30935 : Done 30935 30936 := one at30935
theorem at30936 : job kept 30936 = true := by decide +kernel
theorem tested30936 : Done 30936 30937 := one at30936
theorem at30937p0 : part 30937 0 = true := by decide +kernel
theorem at30937p1 : part 30937 1 = true := by decide +kernel
theorem at30937p2 : part 30937 2 = true := by decide +kernel
theorem at30937p3 : part 30937 3 = true := by decide +kernel
theorem tested30937 : Done 30937 30938 := one (join at30937p0 at30937p1 at30937p2 at30937p3)
theorem at30938 : job kept 30938 = true := by decide +kernel
theorem tested30938 : Done 30938 30939 := one at30938
theorem at30939 : job kept 30939 = true := by decide +kernel
theorem tested30939 : Done 30939 30940 := one at30939
theorem at30940p0 : part 30940 0 = true := by decide +kernel
theorem at30940p1 : part 30940 1 = true := by decide +kernel
theorem at30940p2 : part 30940 2 = true := by decide +kernel
theorem at30940p3 : part 30940 3 = true := by decide +kernel
theorem tested30940 : Done 30940 30941 := one (join at30940p0 at30940p1 at30940p2 at30940p3)
theorem at30941 : job kept 30941 = true := by decide +kernel
theorem tested30941 : Done 30941 30942 := one at30941
theorem at30942 : job kept 30942 = true := by decide +kernel
theorem tested30942 : Done 30942 30943 := one at30942
theorem at30943 : job kept 30943 = true := by decide +kernel
theorem tested30943 : Done 30943 30944 := one at30943
theorem at30944 : job kept 30944 = true := by decide +kernel
theorem tested30944 : Done 30944 30945 := one at30944
theorem at30945 : job kept 30945 = true := by decide +kernel
theorem tested30945 : Done 30945 30946 := one at30945
theorem at30946p0 : part 30946 0 = true := by decide +kernel
theorem at30946p1 : part 30946 1 = true := by decide +kernel
theorem at30946p2 : part 30946 2 = true := by decide +kernel
theorem at30946p3 : part 30946 3 = true := by decide +kernel
theorem tested30946 : Done 30946 30947 := one (join at30946p0 at30946p1 at30946p2 at30946p3)
theorem at30947 : job kept 30947 = true := by decide +kernel
theorem tested30947 : Done 30947 30948 := one at30947
theorem at30948p0 : part 30948 0 = true := by decide +kernel
theorem at30948p1 : part 30948 1 = true := by decide +kernel
theorem at30948p2 : part 30948 2 = true := by decide +kernel
theorem at30948p3 : part 30948 3 = true := by decide +kernel
theorem tested30948 : Done 30948 30949 := one (join at30948p0 at30948p1 at30948p2 at30948p3)
theorem at30949 : job kept 30949 = true := by decide +kernel
theorem tested30949 : Done 30949 30950 := one at30949
theorem at30950 : batch kept 30950 2 = true := by decide +kernel
theorem tested30950 : Done 30950 30952 := lane at30950
theorem at30952 : job kept 30952 = true := by decide +kernel
theorem tested30952 : Done 30952 30953 := one at30952
theorem at30953 : job kept 30953 = true := by decide +kernel
theorem tested30953 : Done 30953 30954 := one at30953
theorem at30954 : job kept 30954 = true := by decide +kernel
theorem tested30954 : Done 30954 30955 := one at30954
theorem at30955 : job kept 30955 = true := by decide +kernel
theorem tested30955 : Done 30955 30956 := one at30955
theorem at30956 : job kept 30956 = true := by decide +kernel
theorem tested30956 : Done 30956 30957 := one at30956
theorem at30957 : job kept 30957 = true := by decide +kernel
theorem tested30957 : Done 30957 30958 := one at30957
theorem at30958 : job kept 30958 = true := by decide +kernel
theorem tested30958 : Done 30958 30959 := one at30958
theorem at30959 : job kept 30959 = true := by decide +kernel
theorem tested30959 : Done 30959 30960 := one at30959
theorem at30960p0 : part 30960 0 = true := by decide +kernel
theorem at30960p1 : part 30960 1 = true := by decide +kernel
theorem at30960p2 : part 30960 2 = true := by decide +kernel
theorem at30960p3 : part 30960 3 = true := by decide +kernel
theorem tested30960 : Done 30960 30961 := one (join at30960p0 at30960p1 at30960p2 at30960p3)
theorem at30961p0 : part 30961 0 = true := by decide +kernel
theorem at30961p1 : part 30961 1 = true := by decide +kernel
theorem at30961p2 : part 30961 2 = true := by decide +kernel
theorem at30961p3 : part 30961 3 = true := by decide +kernel
theorem tested30961 : Done 30961 30962 := one (join at30961p0 at30961p1 at30961p2 at30961p3)
theorem at30962 : batch kept 30962 2 = true := by decide +kernel
theorem tested30962 : Done 30962 30964 := lane at30962
theorem at30964p0 : part 30964 0 = true := by decide +kernel
theorem at30964p1 : part 30964 1 = true := by decide +kernel
theorem at30964p2 : part 30964 2 = true := by decide +kernel
theorem at30964p3 : part 30964 3 = true := by decide +kernel
theorem tested30964 : Done 30964 30965 := one (join at30964p0 at30964p1 at30964p2 at30964p3)
theorem at30965 : job kept 30965 = true := by decide +kernel
theorem tested30965 : Done 30965 30966 := one at30965
theorem at30966 : job kept 30966 = true := by decide +kernel
theorem tested30966 : Done 30966 30967 := one at30966
theorem at30967 : job kept 30967 = true := by decide +kernel
theorem tested30967 : Done 30967 30968 := one at30967
theorem at30968 : job kept 30968 = true := by decide +kernel
theorem tested30968 : Done 30968 30969 := one at30968
theorem at30969p0 : part 30969 0 = true := by decide +kernel
theorem at30969p1 : part 30969 1 = true := by decide +kernel
theorem at30969p2 : part 30969 2 = true := by decide +kernel
theorem at30969p3 : part 30969 3 = true := by decide +kernel
theorem tested30969 : Done 30969 30970 := one (join at30969p0 at30969p1 at30969p2 at30969p3)
theorem at30970p0 : part 30970 0 = true := by decide +kernel
theorem at30970p1 : part 30970 1 = true := by decide +kernel
theorem at30970p2 : part 30970 2 = true := by decide +kernel
theorem at30970p3 : part 30970 3 = true := by decide +kernel
theorem tested30970 : Done 30970 30971 := one (join at30970p0 at30970p1 at30970p2 at30970p3)
theorem at30971 : job kept 30971 = true := by decide +kernel
theorem tested30971 : Done 30971 30972 := one at30971
theorem at30972 : job kept 30972 = true := by decide +kernel
theorem tested30972 : Done 30972 30973 := one at30972
theorem at30973 : job kept 30973 = true := by decide +kernel
theorem tested30973 : Done 30973 30974 := one at30973
theorem at30974 : job kept 30974 = true := by decide +kernel
theorem tested30974 : Done 30974 30975 := one at30974
theorem at30975 : job kept 30975 = true := by decide +kernel
theorem tested30975 : Done 30975 30976 := one at30975
theorem at30976p0 : part 30976 0 = true := by decide +kernel
theorem at30976p1 : part 30976 1 = true := by decide +kernel
theorem at30976p2 : part 30976 2 = true := by decide +kernel
theorem at30976p3 : part 30976 3 = true := by decide +kernel
theorem tested30976 : Done 30976 30977 := one (join at30976p0 at30976p1 at30976p2 at30976p3)

theorem page30800 : Done 30800 30977 :=
  (pair (pair (pair (pair (pair (pair (pair tested30800 tested30801) (pair tested30802 (pair tested30803 tested30804))) (pair (pair tested30805 tested30806) (pair tested30808 (pair tested30809 tested30810)))) (pair (pair (pair tested30811 tested30812) (pair tested30814 (pair tested30815 tested30816))) (pair (pair tested30817 tested30818) (pair tested30820 (pair tested30821 tested30822))))) (pair (pair (pair (pair tested30823 tested30824) (pair tested30825 (pair tested30826 tested30827))) (pair (pair tested30828 tested30829) (pair tested30830 (pair tested30831 tested30832)))) (pair (pair (pair tested30833 tested30834) (pair tested30835 (pair tested30836 tested30837))) (pair (pair tested30838 tested30839) (pair tested30840 (pair tested30841 tested30842)))))) (pair (pair (pair (pair (pair tested30844 tested30845) (pair tested30846 (pair tested30847 tested30848))) (pair (pair tested30849 tested30850) (pair tested30851 (pair tested30852 tested30853)))) (pair (pair (pair tested30855 tested30856) (pair tested30857 (pair tested30858 tested30859))) (pair (pair tested30860 tested30861) (pair tested30862 (pair tested30863 tested30864))))) (pair (pair (pair (pair tested30865 tested30866) (pair tested30868 (pair tested30869 tested30870))) (pair (pair tested30871 tested30872) (pair tested30873 (pair tested30874 tested30875)))) (pair (pair (pair tested30876 tested30877) (pair tested30879 (pair tested30880 tested30881))) (pair (pair tested30882 (pair tested30883 tested30884)) (pair tested30885 (pair tested30886 tested30887))))))) (pair (pair (pair (pair (pair (pair tested30889 tested30890) (pair tested30891 (pair tested30892 tested30893))) (pair (pair tested30894 tested30895) (pair tested30896 (pair tested30897 tested30898)))) (pair (pair (pair tested30899 tested30900) (pair tested30901 (pair tested30902 tested30904))) (pair (pair tested30905 tested30906) (pair tested30907 (pair tested30908 tested30910))))) (pair (pair (pair (pair tested30911 tested30912) (pair tested30913 (pair tested30914 tested30915))) (pair (pair tested30916 tested30917) (pair tested30918 (pair tested30919 tested30920)))) (pair (pair (pair tested30921 tested30922) (pair tested30923 (pair tested30924 tested30925))) (pair (pair tested30926 (pair tested30928 tested30929)) (pair tested30930 (pair tested30931 tested30932)))))) (pair (pair (pair (pair (pair tested30934 tested30935) (pair tested30936 (pair tested30937 tested30938))) (pair (pair tested30939 tested30940) (pair tested30941 (pair tested30942 tested30943)))) (pair (pair (pair tested30944 tested30945) (pair tested30946 (pair tested30947 tested30948))) (pair (pair tested30949 tested30950) (pair tested30952 (pair tested30953 tested30954))))) (pair (pair (pair (pair tested30955 tested30956) (pair tested30957 (pair tested30958 tested30959))) (pair (pair tested30960 tested30961) (pair tested30962 (pair tested30964 tested30965)))) (pair (pair (pair tested30966 tested30967) (pair tested30968 (pair tested30969 tested30970))) (pair (pair tested30971 (pair tested30972 tested30973)) (pair tested30974 (pair tested30975 tested30976))))))))

end A366724.Junco
#print axioms A366724.Junco.page30800
