import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at63780 : job kept 63780 = true := by decide +kernel
theorem tested63780 : Done 63780 63781 := one at63780
theorem at63781 : batch kept 63781 2 = true := by decide +kernel
theorem tested63781 : Done 63781 63783 := lane at63781
theorem at63783 : job kept 63783 = true := by decide +kernel
theorem tested63783 : Done 63783 63784 := one at63783
theorem at63784p0 : part 63784 0 = true := by decide +kernel
theorem at63784p1 : part 63784 1 = true := by decide +kernel
theorem at63784p2 : part 63784 2 = true := by decide +kernel
theorem at63784p3 : part 63784 3 = true := by decide +kernel
theorem tested63784 : Done 63784 63785 := one (join at63784p0 at63784p1 at63784p2 at63784p3)
theorem at63785 : job kept 63785 = true := by decide +kernel
theorem tested63785 : Done 63785 63786 := one at63785
theorem at63786 : job kept 63786 = true := by decide +kernel
theorem tested63786 : Done 63786 63787 := one at63786
theorem at63787 : batch kept 63787 2 = true := by decide +kernel
theorem tested63787 : Done 63787 63789 := lane at63787
theorem at63789 : job kept 63789 = true := by decide +kernel
theorem tested63789 : Done 63789 63790 := one at63789
theorem at63790 : job kept 63790 = true := by decide +kernel
theorem tested63790 : Done 63790 63791 := one at63790
theorem at63791 : job kept 63791 = true := by decide +kernel
theorem tested63791 : Done 63791 63792 := one at63791
theorem at63792 : job kept 63792 = true := by decide +kernel
theorem tested63792 : Done 63792 63793 := one at63792
theorem at63793p0 : part 63793 0 = true := by decide +kernel
theorem at63793p1 : part 63793 1 = true := by decide +kernel
theorem at63793p2 : part 63793 2 = true := by decide +kernel
theorem at63793p3 : part 63793 3 = true := by decide +kernel
theorem tested63793 : Done 63793 63794 := one (join at63793p0 at63793p1 at63793p2 at63793p3)
theorem at63794 : batch kept 63794 2 = true := by decide +kernel
theorem tested63794 : Done 63794 63796 := lane at63794
theorem at63796p0 : part 63796 0 = true := by decide +kernel
theorem at63796p1 : part 63796 1 = true := by decide +kernel
theorem at63796p2 : part 63796 2 = true := by decide +kernel
theorem at63796p3 : part 63796 3 = true := by decide +kernel
theorem tested63796 : Done 63796 63797 := one (join at63796p0 at63796p1 at63796p2 at63796p3)
theorem at63797 : batch kept 63797 2 = true := by decide +kernel
theorem tested63797 : Done 63797 63799 := lane at63797
theorem at63799 : job kept 63799 = true := by decide +kernel
theorem tested63799 : Done 63799 63800 := one at63799
theorem at63800 : job kept 63800 = true := by decide +kernel
theorem tested63800 : Done 63800 63801 := one at63800
theorem at63801 : job kept 63801 = true := by decide +kernel
theorem tested63801 : Done 63801 63802 := one at63801
theorem at63802 : batch kept 63802 2 = true := by decide +kernel
theorem tested63802 : Done 63802 63804 := lane at63802
theorem at63804 : job kept 63804 = true := by decide +kernel
theorem tested63804 : Done 63804 63805 := one at63804
theorem at63805 : batch kept 63805 2 = true := by decide +kernel
theorem tested63805 : Done 63805 63807 := lane at63805
theorem at63807 : job kept 63807 = true := by decide +kernel
theorem tested63807 : Done 63807 63808 := one at63807
theorem at63808 : job kept 63808 = true := by decide +kernel
theorem tested63808 : Done 63808 63809 := one at63808
theorem at63809 : job kept 63809 = true := by decide +kernel
theorem tested63809 : Done 63809 63810 := one at63809
theorem at63810 : job kept 63810 = true := by decide +kernel
theorem tested63810 : Done 63810 63811 := one at63810
theorem at63811 : job kept 63811 = true := by decide +kernel
theorem tested63811 : Done 63811 63812 := one at63811
theorem at63812 : batch kept 63812 2 = true := by decide +kernel
theorem tested63812 : Done 63812 63814 := lane at63812
theorem at63814p0 : part 63814 0 = true := by decide +kernel
theorem at63814p1 : part 63814 1 = true := by decide +kernel
theorem at63814p2 : part 63814 2 = true := by decide +kernel
theorem at63814p3 : part 63814 3 = true := by decide +kernel
theorem tested63814 : Done 63814 63815 := one (join at63814p0 at63814p1 at63814p2 at63814p3)
theorem at63815 : job kept 63815 = true := by decide +kernel
theorem tested63815 : Done 63815 63816 := one at63815
theorem at63816 : job kept 63816 = true := by decide +kernel
theorem tested63816 : Done 63816 63817 := one at63816
theorem at63817 : job kept 63817 = true := by decide +kernel
theorem tested63817 : Done 63817 63818 := one at63817
theorem at63818 : batch kept 63818 2 = true := by decide +kernel
theorem tested63818 : Done 63818 63820 := lane at63818
theorem at63820p0 : part 63820 0 = true := by decide +kernel
theorem at63820p1 : part 63820 1 = true := by decide +kernel
theorem at63820p2 : part 63820 2 = true := by decide +kernel
theorem at63820p3 : part 63820 3 = true := by decide +kernel
theorem tested63820 : Done 63820 63821 := one (join at63820p0 at63820p1 at63820p2 at63820p3)
theorem at63821 : batch kept 63821 3 = true := by decide +kernel
theorem tested63821 : Done 63821 63824 := lane at63821
theorem at63824 : job kept 63824 = true := by decide +kernel
theorem tested63824 : Done 63824 63825 := one at63824
theorem at63825p0 : part 63825 0 = true := by decide +kernel
theorem at63825p1 : part 63825 1 = true := by decide +kernel
theorem at63825p2 : part 63825 2 = true := by decide +kernel
theorem at63825p3 : part 63825 3 = true := by decide +kernel
theorem tested63825 : Done 63825 63826 := one (join at63825p0 at63825p1 at63825p2 at63825p3)
theorem at63826 : job kept 63826 = true := by decide +kernel
theorem tested63826 : Done 63826 63827 := one at63826
theorem at63827 : job kept 63827 = true := by decide +kernel
theorem tested63827 : Done 63827 63828 := one at63827
theorem at63828 : job kept 63828 = true := by decide +kernel
theorem tested63828 : Done 63828 63829 := one at63828
theorem at63829 : batch kept 63829 2 = true := by decide +kernel
theorem tested63829 : Done 63829 63831 := lane at63829
theorem at63831 : job kept 63831 = true := by decide +kernel
theorem tested63831 : Done 63831 63832 := one at63831
theorem at63832 : job kept 63832 = true := by decide +kernel
theorem tested63832 : Done 63832 63833 := one at63832
theorem at63833 : job kept 63833 = true := by decide +kernel
theorem tested63833 : Done 63833 63834 := one at63833
theorem at63834 : job kept 63834 = true := by decide +kernel
theorem tested63834 : Done 63834 63835 := one at63834
theorem at63835 : job kept 63835 = true := by decide +kernel
theorem tested63835 : Done 63835 63836 := one at63835
theorem at63836 : batch kept 63836 2 = true := by decide +kernel
theorem tested63836 : Done 63836 63838 := lane at63836
theorem at63838 : batch kept 63838 2 = true := by decide +kernel
theorem tested63838 : Done 63838 63840 := lane at63838
theorem at63840 : job kept 63840 = true := by decide +kernel
theorem tested63840 : Done 63840 63841 := one at63840
theorem at63841p0 : part 63841 0 = true := by decide +kernel
theorem at63841p1 : part 63841 1 = true := by decide +kernel
theorem at63841p2 : part 63841 2 = true := by decide +kernel
theorem at63841p3 : part 63841 3 = true := by decide +kernel
theorem tested63841 : Done 63841 63842 := one (join at63841p0 at63841p1 at63841p2 at63841p3)
theorem at63842 : batch kept 63842 2 = true := by decide +kernel
theorem tested63842 : Done 63842 63844 := lane at63842
theorem at63844p0 : part 63844 0 = true := by decide +kernel
theorem at63844p1 : part 63844 1 = true := by decide +kernel
theorem at63844p2 : part 63844 2 = true := by decide +kernel
theorem at63844p3 : part 63844 3 = true := by decide +kernel
theorem tested63844 : Done 63844 63845 := one (join at63844p0 at63844p1 at63844p2 at63844p3)
theorem at63845 : job kept 63845 = true := by decide +kernel
theorem tested63845 : Done 63845 63846 := one at63845
theorem at63846 : job kept 63846 = true := by decide +kernel
theorem tested63846 : Done 63846 63847 := one at63846
theorem at63847 : batch kept 63847 2 = true := by decide +kernel
theorem tested63847 : Done 63847 63849 := lane at63847
theorem at63849p0 : part 63849 0 = true := by decide +kernel
theorem at63849p1 : part 63849 1 = true := by decide +kernel
theorem at63849p2 : part 63849 2 = true := by decide +kernel
theorem at63849p3 : part 63849 3 = true := by decide +kernel
theorem tested63849 : Done 63849 63850 := one (join at63849p0 at63849p1 at63849p2 at63849p3)
theorem at63850 : job kept 63850 = true := by decide +kernel
theorem tested63850 : Done 63850 63851 := one at63850
theorem at63851 : batch kept 63851 2 = true := by decide +kernel
theorem tested63851 : Done 63851 63853 := lane at63851
theorem at63853 : batch kept 63853 2 = true := by decide +kernel
theorem tested63853 : Done 63853 63855 := lane at63853
theorem at63855 : job kept 63855 = true := by decide +kernel
theorem tested63855 : Done 63855 63856 := one at63855
theorem at63856p0 : part 63856 0 = true := by decide +kernel
theorem at63856p1 : part 63856 1 = true := by decide +kernel
theorem at63856p2 : part 63856 2 = true := by decide +kernel
theorem at63856p3 : part 63856 3 = true := by decide +kernel
theorem tested63856 : Done 63856 63857 := one (join at63856p0 at63856p1 at63856p2 at63856p3)
theorem at63857 : batch kept 63857 2 = true := by decide +kernel
theorem tested63857 : Done 63857 63859 := lane at63857
theorem at63859 : job kept 63859 = true := by decide +kernel
theorem tested63859 : Done 63859 63860 := one at63859
theorem at63860 : job kept 63860 = true := by decide +kernel
theorem tested63860 : Done 63860 63861 := one at63860
theorem at63861 : job kept 63861 = true := by decide +kernel
theorem tested63861 : Done 63861 63862 := one at63861
theorem at63862 : job kept 63862 = true := by decide +kernel
theorem tested63862 : Done 63862 63863 := one at63862
theorem at63863 : job kept 63863 = true := by decide +kernel
theorem tested63863 : Done 63863 63864 := one at63863
theorem at63864 : job kept 63864 = true := by decide +kernel
theorem tested63864 : Done 63864 63865 := one at63864
theorem at63865p0 : part 63865 0 = true := by decide +kernel
theorem at63865p1 : part 63865 1 = true := by decide +kernel
theorem at63865p2 : part 63865 2 = true := by decide +kernel
theorem at63865p3 : part 63865 3 = true := by decide +kernel
theorem tested63865 : Done 63865 63866 := one (join at63865p0 at63865p1 at63865p2 at63865p3)
theorem at63866 : batch kept 63866 2 = true := by decide +kernel
theorem tested63866 : Done 63866 63868 := lane at63866
theorem at63868 : job kept 63868 = true := by decide +kernel
theorem tested63868 : Done 63868 63869 := one at63868
theorem at63869 : job kept 63869 = true := by decide +kernel
theorem tested63869 : Done 63869 63870 := one at63869
theorem at63870 : job kept 63870 = true := by decide +kernel
theorem tested63870 : Done 63870 63871 := one at63870
theorem at63871 : batch kept 63871 2 = true := by decide +kernel
theorem tested63871 : Done 63871 63873 := lane at63871
theorem at63873 : job kept 63873 = true := by decide +kernel
theorem tested63873 : Done 63873 63874 := one at63873
theorem at63874p0 : part 63874 0 = true := by decide +kernel
theorem at63874p1 : part 63874 1 = true := by decide +kernel
theorem at63874p2 : part 63874 2 = true := by decide +kernel
theorem at63874p3 : part 63874 3 = true := by decide +kernel
theorem tested63874 : Done 63874 63875 := one (join at63874p0 at63874p1 at63874p2 at63874p3)
theorem at63875 : job kept 63875 = true := by decide +kernel
theorem tested63875 : Done 63875 63876 := one at63875
theorem at63876p0 : part 63876 0 = true := by decide +kernel
theorem at63876p1 : part 63876 1 = true := by decide +kernel
theorem at63876p2 : part 63876 2 = true := by decide +kernel
theorem at63876p3 : part 63876 3 = true := by decide +kernel
theorem tested63876 : Done 63876 63877 := one (join at63876p0 at63876p1 at63876p2 at63876p3)
theorem at63877 : batch kept 63877 2 = true := by decide +kernel
theorem tested63877 : Done 63877 63879 := lane at63877
theorem at63879 : job kept 63879 = true := by decide +kernel
theorem tested63879 : Done 63879 63880 := one at63879
theorem at63880 : job kept 63880 = true := by decide +kernel
theorem tested63880 : Done 63880 63881 := one at63880
theorem at63881 : job kept 63881 = true := by decide +kernel
theorem tested63881 : Done 63881 63882 := one at63881
theorem at63882 : batch kept 63882 2 = true := by decide +kernel
theorem tested63882 : Done 63882 63884 := lane at63882
theorem at63884 : batch kept 63884 2 = true := by decide +kernel
theorem tested63884 : Done 63884 63886 := lane at63884
theorem at63886 : job kept 63886 = true := by decide +kernel
theorem tested63886 : Done 63886 63887 := one at63886
theorem at63887 : job kept 63887 = true := by decide +kernel
theorem tested63887 : Done 63887 63888 := one at63887
theorem at63888 : job kept 63888 = true := by decide +kernel
theorem tested63888 : Done 63888 63889 := one at63888
theorem at63889p0 : part 63889 0 = true := by decide +kernel
theorem at63889p1 : part 63889 1 = true := by decide +kernel
theorem at63889p2 : part 63889 2 = true := by decide +kernel
theorem at63889p3 : part 63889 3 = true := by decide +kernel
theorem tested63889 : Done 63889 63890 := one (join at63889p0 at63889p1 at63889p2 at63889p3)
theorem at63890 : batch kept 63890 2 = true := by decide +kernel
theorem tested63890 : Done 63890 63892 := lane at63890
theorem at63892 : job kept 63892 = true := by decide +kernel
theorem tested63892 : Done 63892 63893 := one at63892
theorem at63893 : batch kept 63893 2 = true := by decide +kernel
theorem tested63893 : Done 63893 63895 := lane at63893
theorem at63895 : job kept 63895 = true := by decide +kernel
theorem tested63895 : Done 63895 63896 := one at63895
theorem at63896 : job kept 63896 = true := by decide +kernel
theorem tested63896 : Done 63896 63897 := one at63896
theorem at63897 : job kept 63897 = true := by decide +kernel
theorem tested63897 : Done 63897 63898 := one at63897
theorem at63898 : job kept 63898 = true := by decide +kernel
theorem tested63898 : Done 63898 63899 := one at63898
theorem at63899 : batch kept 63899 2 = true := by decide +kernel
theorem tested63899 : Done 63899 63901 := lane at63899
theorem at63901 : batch kept 63901 2 = true := by decide +kernel
theorem tested63901 : Done 63901 63903 := lane at63901
theorem at63903 : job kept 63903 = true := by decide +kernel
theorem tested63903 : Done 63903 63904 := one at63903
theorem at63904p0 : part 63904 0 = true := by decide +kernel
theorem at63904p1 : part 63904 1 = true := by decide +kernel
theorem at63904p2 : part 63904 2 = true := by decide +kernel
theorem at63904p3 : part 63904 3 = true := by decide +kernel
theorem tested63904 : Done 63904 63905 := one (join at63904p0 at63904p1 at63904p2 at63904p3)
theorem at63905 : job kept 63905 = true := by decide +kernel
theorem tested63905 : Done 63905 63906 := one at63905
theorem at63906 : job kept 63906 = true := by decide +kernel
theorem tested63906 : Done 63906 63907 := one at63906
theorem at63907 : batch kept 63907 2 = true := by decide +kernel
theorem tested63907 : Done 63907 63909 := lane at63907
theorem at63909 : job kept 63909 = true := by decide +kernel
theorem tested63909 : Done 63909 63910 := one at63909
theorem at63910 : job kept 63910 = true := by decide +kernel
theorem tested63910 : Done 63910 63911 := one at63910
theorem at63911 : job kept 63911 = true := by decide +kernel
theorem tested63911 : Done 63911 63912 := one at63911
theorem at63912 : job kept 63912 = true := by decide +kernel
theorem tested63912 : Done 63912 63913 := one at63912
theorem at63913 : job kept 63913 = true := by decide +kernel
theorem tested63913 : Done 63913 63914 := one at63913
theorem at63914 : batch kept 63914 2 = true := by decide +kernel
theorem tested63914 : Done 63914 63916 := lane at63914
theorem at63916p0 : part 63916 0 = true := by decide +kernel
theorem at63916p1 : part 63916 1 = true := by decide +kernel
theorem at63916p2 : part 63916 2 = true := by decide +kernel
theorem at63916p3 : part 63916 3 = true := by decide +kernel
theorem tested63916 : Done 63916 63917 := one (join at63916p0 at63916p1 at63916p2 at63916p3)
theorem at63917 : batch kept 63917 2 = true := by decide +kernel
theorem tested63917 : Done 63917 63919 := lane at63917
theorem at63919 : job kept 63919 = true := by decide +kernel
theorem tested63919 : Done 63919 63920 := one at63919
theorem at63920 : job kept 63920 = true := by decide +kernel
theorem tested63920 : Done 63920 63921 := one at63920
theorem at63921 : job kept 63921 = true := by decide +kernel
theorem tested63921 : Done 63921 63922 := one at63921
theorem at63922 : batch kept 63922 2 = true := by decide +kernel
theorem tested63922 : Done 63922 63924 := lane at63922
theorem at63924 : job kept 63924 = true := by decide +kernel
theorem tested63924 : Done 63924 63925 := one at63924
theorem at63925 : job kept 63925 = true := by decide +kernel
theorem tested63925 : Done 63925 63926 := one at63925
theorem at63926 : batch kept 63926 2 = true := by decide +kernel
theorem tested63926 : Done 63926 63928 := lane at63926
theorem at63928 : job kept 63928 = true := by decide +kernel
theorem tested63928 : Done 63928 63929 := one at63928
theorem at63929 : job kept 63929 = true := by decide +kernel
theorem tested63929 : Done 63929 63930 := one at63929
theorem at63930 : job kept 63930 = true := by decide +kernel
theorem tested63930 : Done 63930 63931 := one at63930
theorem at63931 : job kept 63931 = true := by decide +kernel
theorem tested63931 : Done 63931 63932 := one at63931
theorem at63932 : batch kept 63932 2 = true := by decide +kernel
theorem tested63932 : Done 63932 63934 := lane at63932
theorem at63934 : job kept 63934 = true := by decide +kernel
theorem tested63934 : Done 63934 63935 := one at63934
theorem at63935 : job kept 63935 = true := by decide +kernel
theorem tested63935 : Done 63935 63936 := one at63935
theorem at63936 : job kept 63936 = true := by decide +kernel
theorem tested63936 : Done 63936 63937 := one at63936
theorem at63937p0 : part 63937 0 = true := by decide +kernel
theorem at63937p1 : part 63937 1 = true := by decide +kernel
theorem at63937p2 : part 63937 2 = true := by decide +kernel
theorem at63937p3 : part 63937 3 = true := by decide +kernel
theorem tested63937 : Done 63937 63938 := one (join at63937p0 at63937p1 at63937p2 at63937p3)
theorem at63938 : batch kept 63938 2 = true := by decide +kernel
theorem tested63938 : Done 63938 63940 := lane at63938
theorem at63940p0 : part 63940 0 = true := by decide +kernel
theorem at63940p1 : part 63940 1 = true := by decide +kernel
theorem at63940p2 : part 63940 2 = true := by decide +kernel
theorem at63940p3 : part 63940 3 = true := by decide +kernel
theorem tested63940 : Done 63940 63941 := one (join at63940p0 at63940p1 at63940p2 at63940p3)
theorem at63941 : batch kept 63941 3 = true := by decide +kernel
theorem tested63941 : Done 63941 63944 := lane at63941
theorem at63944 : job kept 63944 = true := by decide +kernel
theorem tested63944 : Done 63944 63945 := one at63944
theorem at63945 : job kept 63945 = true := by decide +kernel
theorem tested63945 : Done 63945 63946 := one at63945
theorem at63946p0 : part 63946 0 = true := by decide +kernel
theorem at63946p1 : part 63946 1 = true := by decide +kernel
theorem at63946p2 : part 63946 2 = true := by decide +kernel
theorem at63946p3 : part 63946 3 = true := by decide +kernel
theorem tested63946 : Done 63946 63947 := one (join at63946p0 at63946p1 at63946p2 at63946p3)
theorem at63947 : batch kept 63947 2 = true := by decide +kernel
theorem tested63947 : Done 63947 63949 := lane at63947
theorem at63949 : batch kept 63949 2 = true := by decide +kernel
theorem tested63949 : Done 63949 63951 := lane at63949
theorem at63951 : job kept 63951 = true := by decide +kernel
theorem tested63951 : Done 63951 63952 := one at63951
theorem at63952 : job kept 63952 = true := by decide +kernel
theorem tested63952 : Done 63952 63953 := one at63952
theorem at63953 : job kept 63953 = true := by decide +kernel
theorem tested63953 : Done 63953 63954 := one at63953
theorem at63954 : job kept 63954 = true := by decide +kernel
theorem tested63954 : Done 63954 63955 := one at63954
theorem at63955 : batch kept 63955 2 = true := by decide +kernel
theorem tested63955 : Done 63955 63957 := lane at63955
theorem at63957 : job kept 63957 = true := by decide +kernel
theorem tested63957 : Done 63957 63958 := one at63957
theorem at63958 : job kept 63958 = true := by decide +kernel
theorem tested63958 : Done 63958 63959 := one at63958
theorem at63959 : job kept 63959 = true := by decide +kernel
theorem tested63959 : Done 63959 63960 := one at63959
theorem at63960 : job kept 63960 = true := by decide +kernel
theorem tested63960 : Done 63960 63961 := one at63960
theorem at63961p0 : part 63961 0 = true := by decide +kernel
theorem at63961p1 : part 63961 1 = true := by decide +kernel
theorem at63961p2 : part 63961 2 = true := by decide +kernel
theorem at63961p3 : part 63961 3 = true := by decide +kernel
theorem tested63961 : Done 63961 63962 := one (join at63961p0 at63961p1 at63961p2 at63961p3)
theorem at63962 : batch kept 63962 2 = true := by decide +kernel
theorem tested63962 : Done 63962 63964 := lane at63962
theorem at63964p0 : part 63964 0 = true := by decide +kernel
theorem at63964p1 : part 63964 1 = true := by decide +kernel
theorem at63964p2 : part 63964 2 = true := by decide +kernel
theorem at63964p3 : part 63964 3 = true := by decide +kernel
theorem tested63964 : Done 63964 63965 := one (join at63964p0 at63964p1 at63964p2 at63964p3)
theorem at63965 : batch kept 63965 2 = true := by decide +kernel
theorem tested63965 : Done 63965 63967 := lane at63965
theorem at63967 : batch kept 63967 2 = true := by decide +kernel
theorem tested63967 : Done 63967 63969 := lane at63967
theorem at63969p0 : part 63969 0 = true := by decide +kernel
theorem at63969p1 : part 63969 1 = true := by decide +kernel
theorem at63969p2 : part 63969 2 = true := by decide +kernel
theorem at63969p3 : part 63969 3 = true := by decide +kernel
theorem tested63969 : Done 63969 63970 := one (join at63969p0 at63969p1 at63969p2 at63969p3)
theorem at63970 : job kept 63970 = true := by decide +kernel
theorem tested63970 : Done 63970 63971 := one at63970
theorem at63971 : job kept 63971 = true := by decide +kernel
theorem tested63971 : Done 63971 63972 := one at63971
theorem at63972 : job kept 63972 = true := by decide +kernel
theorem tested63972 : Done 63972 63973 := one at63972
theorem at63973 : batch kept 63973 2 = true := by decide +kernel
theorem tested63973 : Done 63973 63975 := lane at63973
theorem at63975 : job kept 63975 = true := by decide +kernel
theorem tested63975 : Done 63975 63976 := one at63975
theorem at63976p0 : part 63976 0 = true := by decide +kernel
theorem at63976p1 : part 63976 1 = true := by decide +kernel
theorem at63976p2 : part 63976 2 = true := by decide +kernel
theorem at63976p3 : part 63976 3 = true := by decide +kernel
theorem tested63976 : Done 63976 63977 := one (join at63976p0 at63976p1 at63976p2 at63976p3)
theorem at63977 : batch kept 63977 2 = true := by decide +kernel
theorem tested63977 : Done 63977 63979 := lane at63977
theorem at63979 : job kept 63979 = true := by decide +kernel
theorem tested63979 : Done 63979 63980 := one at63979
theorem at63980 : batch kept 63980 2 = true := by decide +kernel
theorem tested63980 : Done 63980 63982 := lane at63980
theorem at63982 : job kept 63982 = true := by decide +kernel
theorem tested63982 : Done 63982 63983 := one at63982
theorem at63983 : job kept 63983 = true := by decide +kernel
theorem tested63983 : Done 63983 63984 := one at63983
theorem at63984 : job kept 63984 = true := by decide +kernel
theorem tested63984 : Done 63984 63985 := one at63984
theorem at63985p0 : part 63985 0 = true := by decide +kernel
theorem at63985p1 : part 63985 1 = true := by decide +kernel
theorem at63985p2 : part 63985 2 = true := by decide +kernel
theorem at63985p3 : part 63985 3 = true := by decide +kernel
theorem tested63985 : Done 63985 63986 := one (join at63985p0 at63985p1 at63985p2 at63985p3)
theorem at63986 : batch kept 63986 2 = true := by decide +kernel
theorem tested63986 : Done 63986 63988 := lane at63986
theorem at63988p0 : part 63988 0 = true := by decide +kernel
theorem at63988p1 : part 63988 1 = true := by decide +kernel
theorem at63988p2 : part 63988 2 = true := by decide +kernel
theorem at63988p3 : part 63988 3 = true := by decide +kernel
theorem tested63988 : Done 63988 63989 := one (join at63988p0 at63988p1 at63988p2 at63988p3)
theorem at63989 : batch kept 63989 2 = true := by decide +kernel
theorem tested63989 : Done 63989 63991 := lane at63989
theorem at63991 : batch kept 63991 2 = true := by decide +kernel
theorem tested63991 : Done 63991 63993 := lane at63991
theorem at63993 : job kept 63993 = true := by decide +kernel
theorem tested63993 : Done 63993 63994 := one at63993
theorem at63994 : job kept 63994 = true := by decide +kernel
theorem tested63994 : Done 63994 63995 := one at63994
theorem at63995 : job kept 63995 = true := by decide +kernel
theorem tested63995 : Done 63995 63996 := one at63995
theorem at63996p0 : part 63996 0 = true := by decide +kernel
theorem at63996p1 : part 63996 1 = true := by decide +kernel
theorem at63996p2 : part 63996 2 = true := by decide +kernel
theorem at63996p3 : part 63996 3 = true := by decide +kernel
theorem tested63996 : Done 63996 63997 := one (join at63996p0 at63996p1 at63996p2 at63996p3)
theorem at63997 : batch kept 63997 3 = true := by decide +kernel
theorem tested63997 : Done 63997 64000 := lane at63997
theorem at64000p0 : part 64000 0 = true := by decide +kernel
theorem at64000p1 : part 64000 1 = true := by decide +kernel
theorem at64000p2 : part 64000 2 = true := by decide +kernel
theorem at64000p3 : part 64000 3 = true := by decide +kernel
theorem tested64000 : Done 64000 64001 := one (join at64000p0 at64000p1 at64000p2 at64000p3)
theorem at64001 : job kept 64001 = true := by decide +kernel
theorem tested64001 : Done 64001 64002 := one at64001
theorem at64002 : job kept 64002 = true := by decide +kernel
theorem tested64002 : Done 64002 64003 := one at64002
theorem at64003 : job kept 64003 = true := by decide +kernel
theorem tested64003 : Done 64003 64004 := one at64003
theorem at64004 : batch kept 64004 2 = true := by decide +kernel
theorem tested64004 : Done 64004 64006 := lane at64004
theorem at64006 : job kept 64006 = true := by decide +kernel
theorem tested64006 : Done 64006 64007 := one at64006
theorem at64007 : batch kept 64007 2 = true := by decide +kernel
theorem tested64007 : Done 64007 64009 := lane at64007
theorem at64009p0 : part 64009 0 = true := by decide +kernel
theorem at64009p1 : part 64009 1 = true := by decide +kernel
theorem at64009p2 : part 64009 2 = true := by decide +kernel
theorem at64009p3 : part 64009 3 = true := by decide +kernel
theorem tested64009 : Done 64009 64010 := one (join at64009p0 at64009p1 at64009p2 at64009p3)
theorem at64010 : batch kept 64010 2 = true := by decide +kernel
theorem tested64010 : Done 64010 64012 := lane at64010
theorem at64012 : job kept 64012 = true := by decide +kernel
theorem tested64012 : Done 64012 64013 := one at64012
theorem at64013 : job kept 64013 = true := by decide +kernel
theorem tested64013 : Done 64013 64014 := one at64013
theorem at64014 : job kept 64014 = true := by decide +kernel
theorem tested64014 : Done 64014 64015 := one at64014
theorem at64015 : job kept 64015 = true := by decide +kernel
theorem tested64015 : Done 64015 64016 := one at64015
theorem at64016 : job kept 64016 = true := by decide +kernel
theorem tested64016 : Done 64016 64017 := one at64016
theorem at64017 : job kept 64017 = true := by decide +kernel
theorem tested64017 : Done 64017 64018 := one at64017
theorem at64018 : batch kept 64018 2 = true := by decide +kernel
theorem tested64018 : Done 64018 64020 := lane at64018
theorem at64020 : job kept 64020 = true := by decide +kernel
theorem tested64020 : Done 64020 64021 := one at64020
theorem at64021 : job kept 64021 = true := by decide +kernel
theorem tested64021 : Done 64021 64022 := one at64021
theorem at64022 : batch kept 64022 2 = true := by decide +kernel
theorem tested64022 : Done 64022 64024 := lane at64022
theorem at64024p0 : part 64024 0 = true := by decide +kernel
theorem at64024p1 : part 64024 1 = true := by decide +kernel
theorem at64024p2 : part 64024 2 = true := by decide +kernel
theorem at64024p3 : part 64024 3 = true := by decide +kernel
theorem tested64024 : Done 64024 64025 := one (join at64024p0 at64024p1 at64024p2 at64024p3)
theorem at64025 : job kept 64025 = true := by decide +kernel
theorem tested64025 : Done 64025 64026 := one at64025
theorem at64026 : job kept 64026 = true := by decide +kernel
theorem tested64026 : Done 64026 64027 := one at64026
theorem at64027 : batch kept 64027 2 = true := by decide +kernel
theorem tested64027 : Done 64027 64029 := lane at64027
theorem at64029 : job kept 64029 = true := by decide +kernel
theorem tested64029 : Done 64029 64030 := one at64029
theorem at64030 : job kept 64030 = true := by decide +kernel
theorem tested64030 : Done 64030 64031 := one at64030
theorem at64031 : batch kept 64031 2 = true := by decide +kernel
theorem tested64031 : Done 64031 64033 := lane at64031
theorem at64033 : job kept 64033 = true := by decide +kernel
theorem tested64033 : Done 64033 64034 := one at64033
theorem at64034 : batch kept 64034 2 = true := by decide +kernel
theorem tested64034 : Done 64034 64036 := lane at64034
theorem at64036p0 : part 64036 0 = true := by decide +kernel
theorem at64036p1 : part 64036 1 = true := by decide +kernel
theorem at64036p2 : part 64036 2 = true := by decide +kernel
theorem at64036p3 : part 64036 3 = true := by decide +kernel
theorem tested64036 : Done 64036 64037 := one (join at64036p0 at64036p1 at64036p2 at64036p3)
theorem at64037 : batch kept 64037 2 = true := by decide +kernel
theorem tested64037 : Done 64037 64039 := lane at64037
theorem at64039 : job kept 64039 = true := by decide +kernel
theorem tested64039 : Done 64039 64040 := one at64039
theorem at64040 : job kept 64040 = true := by decide +kernel
theorem tested64040 : Done 64040 64041 := one at64040
theorem at64041p0 : part 64041 0 = true := by decide +kernel
theorem at64041p1 : part 64041 1 = true := by decide +kernel
theorem at64041p2 : part 64041 2 = true := by decide +kernel
theorem at64041p3 : part 64041 3 = true := by decide +kernel
theorem tested64041 : Done 64041 64042 := one (join at64041p0 at64041p1 at64041p2 at64041p3)
theorem at64042 : job kept 64042 = true := by decide +kernel
theorem tested64042 : Done 64042 64043 := one at64042
theorem at64043 : job kept 64043 = true := by decide +kernel
theorem tested64043 : Done 64043 64044 := one at64043
theorem at64044 : job kept 64044 = true := by decide +kernel
theorem tested64044 : Done 64044 64045 := one at64044
theorem at64045 : job kept 64045 = true := by decide +kernel
theorem tested64045 : Done 64045 64046 := one at64045
theorem at64046 : batch kept 64046 2 = true := by decide +kernel
theorem tested64046 : Done 64046 64048 := lane at64046
theorem at64048 : job kept 64048 = true := by decide +kernel
theorem tested64048 : Done 64048 64049 := one at64048
theorem at64049 : job kept 64049 = true := by decide +kernel
theorem tested64049 : Done 64049 64050 := one at64049
theorem at64050 : job kept 64050 = true := by decide +kernel
theorem tested64050 : Done 64050 64051 := one at64050
theorem at64051 : job kept 64051 = true := by decide +kernel
theorem tested64051 : Done 64051 64052 := one at64051
theorem at64052 : batch kept 64052 2 = true := by decide +kernel
theorem tested64052 : Done 64052 64054 := lane at64052
theorem at64054 : job kept 64054 = true := by decide +kernel
theorem tested64054 : Done 64054 64055 := one at64054
theorem at64055 : job kept 64055 = true := by decide +kernel
theorem tested64055 : Done 64055 64056 := one at64055
theorem at64056 : job kept 64056 = true := by decide +kernel
theorem tested64056 : Done 64056 64057 := one at64056
theorem at64057 : job kept 64057 = true := by decide +kernel
theorem tested64057 : Done 64057 64058 := one at64057

theorem page63780 : Done 63780 64058 :=
  (pair (pair (pair (pair (pair (pair (pair tested63780 (pair tested63781 tested63783)) (pair tested63784 (pair tested63785 tested63786))) (pair (pair tested63787 (pair tested63789 tested63790)) (pair (pair tested63791 tested63792) (pair tested63793 tested63794)))) (pair (pair (pair tested63796 (pair tested63797 tested63799)) (pair (pair tested63800 tested63801) (pair tested63802 tested63804))) (pair (pair tested63805 (pair tested63807 tested63808)) (pair (pair tested63809 tested63810) (pair tested63811 tested63812))))) (pair (pair (pair (pair tested63814 (pair tested63815 tested63816)) (pair tested63817 (pair tested63818 tested63820))) (pair (pair tested63821 (pair tested63824 tested63825)) (pair (pair tested63826 tested63827) (pair tested63828 tested63829)))) (pair (pair (pair tested63831 (pair tested63832 tested63833)) (pair (pair tested63834 tested63835) (pair tested63836 tested63838))) (pair (pair tested63840 (pair tested63841 tested63842)) (pair (pair tested63844 tested63845) (pair tested63846 tested63847)))))) (pair (pair (pair (pair (pair tested63849 (pair tested63850 tested63851)) (pair tested63853 (pair tested63855 tested63856))) (pair (pair tested63857 (pair tested63859 tested63860)) (pair (pair tested63861 tested63862) (pair tested63863 tested63864)))) (pair (pair (pair tested63865 (pair tested63866 tested63868)) (pair (pair tested63869 tested63870) (pair tested63871 tested63873))) (pair (pair tested63874 (pair tested63875 tested63876)) (pair (pair tested63877 tested63879) (pair tested63880 tested63881))))) (pair (pair (pair (pair tested63882 (pair tested63884 tested63886)) (pair tested63887 (pair tested63888 tested63889))) (pair (pair tested63890 (pair tested63892 tested63893)) (pair (pair tested63895 tested63896) (pair tested63897 tested63898)))) (pair (pair (pair tested63899 (pair tested63901 tested63903)) (pair (pair tested63904 tested63905) (pair tested63906 tested63907))) (pair (pair tested63909 (pair tested63910 tested63911)) (pair (pair tested63912 tested63913) (pair tested63914 tested63916))))))) (pair (pair (pair (pair (pair (pair tested63917 (pair tested63919 tested63920)) (pair tested63921 (pair tested63922 tested63924))) (pair (pair tested63925 (pair tested63926 tested63928)) (pair (pair tested63929 tested63930) (pair tested63931 tested63932)))) (pair (pair (pair tested63934 (pair tested63935 tested63936)) (pair (pair tested63937 tested63938) (pair tested63940 tested63941))) (pair (pair tested63944 (pair tested63945 tested63946)) (pair (pair tested63947 tested63949) (pair tested63951 tested63952))))) (pair (pair (pair (pair tested63953 (pair tested63954 tested63955)) (pair tested63957 (pair tested63958 tested63959))) (pair (pair tested63960 (pair tested63961 tested63962)) (pair (pair tested63964 tested63965) (pair tested63967 tested63969)))) (pair (pair (pair tested63970 (pair tested63971 tested63972)) (pair (pair tested63973 tested63975) (pair tested63976 tested63977))) (pair (pair tested63979 (pair tested63980 tested63982)) (pair (pair tested63983 tested63984) (pair tested63985 tested63986)))))) (pair (pair (pair (pair (pair tested63988 (pair tested63989 tested63991)) (pair tested63993 (pair tested63994 tested63995))) (pair (pair tested63996 (pair tested63997 tested64000)) (pair (pair tested64001 tested64002) (pair tested64003 tested64004)))) (pair (pair (pair tested64006 (pair tested64007 tested64009)) (pair (pair tested64010 tested64012) (pair tested64013 tested64014))) (pair (pair tested64015 (pair tested64016 tested64017)) (pair (pair tested64018 tested64020) (pair tested64021 tested64022))))) (pair (pair (pair (pair tested64024 (pair tested64025 tested64026)) (pair (pair tested64027 tested64029) (pair tested64030 tested64031))) (pair (pair tested64033 (pair tested64034 tested64036)) (pair (pair tested64037 tested64039) (pair tested64040 tested64041)))) (pair (pair (pair tested64042 (pair tested64043 tested64044)) (pair (pair tested64045 tested64046) (pair tested64048 tested64049))) (pair (pair tested64050 (pair tested64051 tested64052)) (pair (pair tested64054 tested64055) (pair tested64056 tested64057))))))))

end A366724.Junco
#print axioms A366724.Junco.page63780
