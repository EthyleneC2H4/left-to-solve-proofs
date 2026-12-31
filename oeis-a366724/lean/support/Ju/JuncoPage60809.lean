import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at60809 : job kept 60809 = true := by decide +kernel
theorem tested60809 : Done 60809 60810 := one at60809
theorem at60810 : job kept 60810 = true := by decide +kernel
theorem tested60810 : Done 60810 60811 := one at60810
theorem at60811 : job kept 60811 = true := by decide +kernel
theorem tested60811 : Done 60811 60812 := one at60811
theorem at60812 : batch kept 60812 2 = true := by decide +kernel
theorem tested60812 : Done 60812 60814 := lane at60812
theorem at60814 : job kept 60814 = true := by decide +kernel
theorem tested60814 : Done 60814 60815 := one at60814
theorem at60815 : job kept 60815 = true := by decide +kernel
theorem tested60815 : Done 60815 60816 := one at60815
theorem at60816 : job kept 60816 = true := by decide +kernel
theorem tested60816 : Done 60816 60817 := one at60816
theorem at60817p0 : part 60817 0 = true := by decide +kernel
theorem at60817p1 : part 60817 1 = true := by decide +kernel
theorem at60817p2 : part 60817 2 = true := by decide +kernel
theorem at60817p3 : part 60817 3 = true := by decide +kernel
theorem tested60817 : Done 60817 60818 := one (join at60817p0 at60817p1 at60817p2 at60817p3)
theorem at60818 : batch kept 60818 2 = true := by decide +kernel
theorem tested60818 : Done 60818 60820 := lane at60818
theorem at60820 : job kept 60820 = true := by decide +kernel
theorem tested60820 : Done 60820 60821 := one at60820
theorem at60821 : batch kept 60821 2 = true := by decide +kernel
theorem tested60821 : Done 60821 60823 := lane at60821
theorem at60823 : job kept 60823 = true := by decide +kernel
theorem tested60823 : Done 60823 60824 := one at60823
theorem at60824 : job kept 60824 = true := by decide +kernel
theorem tested60824 : Done 60824 60825 := one at60824
theorem at60825p0 : part 60825 0 = true := by decide +kernel
theorem at60825p1 : part 60825 1 = true := by decide +kernel
theorem at60825p2 : part 60825 2 = true := by decide +kernel
theorem at60825p3 : part 60825 3 = true := by decide +kernel
theorem tested60825 : Done 60825 60826 := one (join at60825p0 at60825p1 at60825p2 at60825p3)
theorem at60826 : job kept 60826 = true := by decide +kernel
theorem tested60826 : Done 60826 60827 := one at60826
theorem at60827 : batch kept 60827 2 = true := by decide +kernel
theorem tested60827 : Done 60827 60829 := lane at60827
theorem at60829 : job kept 60829 = true := by decide +kernel
theorem tested60829 : Done 60829 60830 := one at60829
theorem at60830 : batch kept 60830 2 = true := by decide +kernel
theorem tested60830 : Done 60830 60832 := lane at60830
theorem at60832 : job kept 60832 = true := by decide +kernel
theorem tested60832 : Done 60832 60833 := one at60832
theorem at60833 : job kept 60833 = true := by decide +kernel
theorem tested60833 : Done 60833 60834 := one at60833
theorem at60834 : job kept 60834 = true := by decide +kernel
theorem tested60834 : Done 60834 60835 := one at60834
theorem at60835 : job kept 60835 = true := by decide +kernel
theorem tested60835 : Done 60835 60836 := one at60835
theorem at60836 : job kept 60836 = true := by decide +kernel
theorem tested60836 : Done 60836 60837 := one at60836
theorem at60837 : job kept 60837 = true := by decide +kernel
theorem tested60837 : Done 60837 60838 := one at60837
theorem at60838 : job kept 60838 = true := by decide +kernel
theorem tested60838 : Done 60838 60839 := one at60838
theorem at60839 : job kept 60839 = true := by decide +kernel
theorem tested60839 : Done 60839 60840 := one at60839
theorem at60840 : job kept 60840 = true := by decide +kernel
theorem tested60840 : Done 60840 60841 := one at60840
theorem at60841p0 : part 60841 0 = true := by decide +kernel
theorem at60841p1 : part 60841 1 = true := by decide +kernel
theorem at60841p2 : part 60841 2 = true := by decide +kernel
theorem at60841p3 : part 60841 3 = true := by decide +kernel
theorem tested60841 : Done 60841 60842 := one (join at60841p0 at60841p1 at60841p2 at60841p3)
theorem at60842 : batch kept 60842 2 = true := by decide +kernel
theorem tested60842 : Done 60842 60844 := lane at60842
theorem at60844p0 : part 60844 0 = true := by decide +kernel
theorem at60844p1 : part 60844 1 = true := by decide +kernel
theorem at60844p2 : part 60844 2 = true := by decide +kernel
theorem at60844p3 : part 60844 3 = true := by decide +kernel
theorem tested60844 : Done 60844 60845 := one (join at60844p0 at60844p1 at60844p2 at60844p3)
theorem at60845 : job kept 60845 = true := by decide +kernel
theorem tested60845 : Done 60845 60846 := one at60845
theorem at60846 : job kept 60846 = true := by decide +kernel
theorem tested60846 : Done 60846 60847 := one at60846
theorem at60847 : batch kept 60847 2 = true := by decide +kernel
theorem tested60847 : Done 60847 60849 := lane at60847
theorem at60849 : job kept 60849 = true := by decide +kernel
theorem tested60849 : Done 60849 60850 := one at60849
theorem at60850 : job kept 60850 = true := by decide +kernel
theorem tested60850 : Done 60850 60851 := one at60850
theorem at60851 : job kept 60851 = true := by decide +kernel
theorem tested60851 : Done 60851 60852 := one at60851
theorem at60852 : job kept 60852 = true := by decide +kernel
theorem tested60852 : Done 60852 60853 := one at60852
theorem at60853 : batch kept 60853 2 = true := by decide +kernel
theorem tested60853 : Done 60853 60855 := lane at60853
theorem at60855 : job kept 60855 = true := by decide +kernel
theorem tested60855 : Done 60855 60856 := one at60855
theorem at60856p0 : part 60856 0 = true := by decide +kernel
theorem at60856p1 : part 60856 1 = true := by decide +kernel
theorem at60856p2 : part 60856 2 = true := by decide +kernel
theorem at60856p3 : part 60856 3 = true := by decide +kernel
theorem tested60856 : Done 60856 60857 := one (join at60856p0 at60856p1 at60856p2 at60856p3)
theorem at60857 : batch kept 60857 2 = true := by decide +kernel
theorem tested60857 : Done 60857 60859 := lane at60857
theorem at60859 : job kept 60859 = true := by decide +kernel
theorem tested60859 : Done 60859 60860 := one at60859
theorem at60860 : batch kept 60860 2 = true := by decide +kernel
theorem tested60860 : Done 60860 60862 := lane at60860
theorem at60862 : batch kept 60862 2 = true := by decide +kernel
theorem tested60862 : Done 60862 60864 := lane at60862
theorem at60864p0 : part 60864 0 = true := by decide +kernel
theorem at60864p1 : part 60864 1 = true := by decide +kernel
theorem at60864p2 : part 60864 2 = true := by decide +kernel
theorem at60864p3 : part 60864 3 = true := by decide +kernel
theorem tested60864 : Done 60864 60865 := one (join at60864p0 at60864p1 at60864p2 at60864p3)
theorem at60865p0 : part 60865 0 = true := by decide +kernel
theorem at60865p1 : part 60865 1 = true := by decide +kernel
theorem at60865p2 : part 60865 2 = true := by decide +kernel
theorem at60865p3 : part 60865 3 = true := by decide +kernel
theorem tested60865 : Done 60865 60866 := one (join at60865p0 at60865p1 at60865p2 at60865p3)
theorem at60866 : batch kept 60866 2 = true := by decide +kernel
theorem tested60866 : Done 60866 60868 := lane at60866
theorem at60868 : job kept 60868 = true := by decide +kernel
theorem tested60868 : Done 60868 60869 := one at60868
theorem at60869 : batch kept 60869 2 = true := by decide +kernel
theorem tested60869 : Done 60869 60871 := lane at60869
theorem at60871 : job kept 60871 = true := by decide +kernel
theorem tested60871 : Done 60871 60872 := one at60871
theorem at60872 : job kept 60872 = true := by decide +kernel
theorem tested60872 : Done 60872 60873 := one at60872
theorem at60873 : job kept 60873 = true := by decide +kernel
theorem tested60873 : Done 60873 60874 := one at60873
theorem at60874p0 : part 60874 0 = true := by decide +kernel
theorem at60874p1 : part 60874 1 = true := by decide +kernel
theorem at60874p2 : part 60874 2 = true := by decide +kernel
theorem at60874p3 : part 60874 3 = true := by decide +kernel
theorem tested60874 : Done 60874 60875 := one (join at60874p0 at60874p1 at60874p2 at60874p3)
theorem at60875 : job kept 60875 = true := by decide +kernel
theorem tested60875 : Done 60875 60876 := one at60875
theorem at60876 : job kept 60876 = true := by decide +kernel
theorem tested60876 : Done 60876 60877 := one at60876
theorem at60877 : batch kept 60877 2 = true := by decide +kernel
theorem tested60877 : Done 60877 60879 := lane at60877
theorem at60879 : job kept 60879 = true := by decide +kernel
theorem tested60879 : Done 60879 60880 := one at60879
theorem at60880p0 : part 60880 0 = true := by decide +kernel
theorem at60880p1 : part 60880 1 = true := by decide +kernel
theorem at60880p2 : part 60880 2 = true := by decide +kernel
theorem at60880p3 : part 60880 3 = true := by decide +kernel
theorem tested60880 : Done 60880 60881 := one (join at60880p0 at60880p1 at60880p2 at60880p3)
theorem at60881 : job kept 60881 = true := by decide +kernel
theorem tested60881 : Done 60881 60882 := one at60881
theorem at60882 : batch kept 60882 2 = true := by decide +kernel
theorem tested60882 : Done 60882 60884 := lane at60882
theorem at60884 : batch kept 60884 2 = true := by decide +kernel
theorem tested60884 : Done 60884 60886 := lane at60884
theorem at60886 : job kept 60886 = true := by decide +kernel
theorem tested60886 : Done 60886 60887 := one at60886
theorem at60887 : job kept 60887 = true := by decide +kernel
theorem tested60887 : Done 60887 60888 := one at60887
theorem at60888 : job kept 60888 = true := by decide +kernel
theorem tested60888 : Done 60888 60889 := one at60888
theorem at60889p0 : part 60889 0 = true := by decide +kernel
theorem at60889p1 : part 60889 1 = true := by decide +kernel
theorem at60889p2 : part 60889 2 = true := by decide +kernel
theorem at60889p3 : part 60889 3 = true := by decide +kernel
theorem tested60889 : Done 60889 60890 := one (join at60889p0 at60889p1 at60889p2 at60889p3)
theorem at60890 : batch kept 60890 2 = true := by decide +kernel
theorem tested60890 : Done 60890 60892 := lane at60890
theorem at60892 : job kept 60892 = true := by decide +kernel
theorem tested60892 : Done 60892 60893 := one at60892
theorem at60893 : job kept 60893 = true := by decide +kernel
theorem tested60893 : Done 60893 60894 := one at60893
theorem at60894 : job kept 60894 = true := by decide +kernel
theorem tested60894 : Done 60894 60895 := one at60894
theorem at60895 : job kept 60895 = true := by decide +kernel
theorem tested60895 : Done 60895 60896 := one at60895
theorem at60896 : job kept 60896 = true := by decide +kernel
theorem tested60896 : Done 60896 60897 := one at60896
theorem at60897 : job kept 60897 = true := by decide +kernel
theorem tested60897 : Done 60897 60898 := one at60897
theorem at60898 : job kept 60898 = true := by decide +kernel
theorem tested60898 : Done 60898 60899 := one at60898
theorem at60899 : job kept 60899 = true := by decide +kernel
theorem tested60899 : Done 60899 60900 := one at60899
theorem at60900 : job kept 60900 = true := by decide +kernel
theorem tested60900 : Done 60900 60901 := one at60900
theorem at60901 : job kept 60901 = true := by decide +kernel
theorem tested60901 : Done 60901 60902 := one at60901
theorem at60902 : batch kept 60902 2 = true := by decide +kernel
theorem tested60902 : Done 60902 60904 := lane at60902
theorem at60904p0 : part 60904 0 = true := by decide +kernel
theorem at60904p1 : part 60904 1 = true := by decide +kernel
theorem at60904p2 : part 60904 2 = true := by decide +kernel
theorem at60904p3 : part 60904 3 = true := by decide +kernel
theorem tested60904 : Done 60904 60905 := one (join at60904p0 at60904p1 at60904p2 at60904p3)
theorem at60905 : job kept 60905 = true := by decide +kernel
theorem tested60905 : Done 60905 60906 := one at60905
theorem at60906 : job kept 60906 = true := by decide +kernel
theorem tested60906 : Done 60906 60907 := one at60906
theorem at60907 : batch kept 60907 2 = true := by decide +kernel
theorem tested60907 : Done 60907 60909 := lane at60907
theorem at60909 : job kept 60909 = true := by decide +kernel
theorem tested60909 : Done 60909 60910 := one at60909
theorem at60910 : job kept 60910 = true := by decide +kernel
theorem tested60910 : Done 60910 60911 := one at60910
theorem at60911 : batch kept 60911 2 = true := by decide +kernel
theorem tested60911 : Done 60911 60913 := lane at60911
theorem at60913p0 : part 60913 0 = true := by decide +kernel
theorem at60913p1 : part 60913 1 = true := by decide +kernel
theorem at60913p2 : part 60913 2 = true := by decide +kernel
theorem at60913p3 : part 60913 3 = true := by decide +kernel
theorem tested60913 : Done 60913 60914 := one (join at60913p0 at60913p1 at60913p2 at60913p3)
theorem at60914 : batch kept 60914 2 = true := by decide +kernel
theorem tested60914 : Done 60914 60916 := lane at60914
theorem at60916p0 : part 60916 0 = true := by decide +kernel
theorem at60916p1 : part 60916 1 = true := by decide +kernel
theorem at60916p2 : part 60916 2 = true := by decide +kernel
theorem at60916p3 : part 60916 3 = true := by decide +kernel
theorem tested60916 : Done 60916 60917 := one (join at60916p0 at60916p1 at60916p2 at60916p3)
theorem at60917 : batch kept 60917 2 = true := by decide +kernel
theorem tested60917 : Done 60917 60919 := lane at60917
theorem at60919 : job kept 60919 = true := by decide +kernel
theorem tested60919 : Done 60919 60920 := one at60919
theorem at60920 : job kept 60920 = true := by decide +kernel
theorem tested60920 : Done 60920 60921 := one at60920
theorem at60921 : job kept 60921 = true := by decide +kernel
theorem tested60921 : Done 60921 60922 := one at60921
theorem at60922 : job kept 60922 = true := by decide +kernel
theorem tested60922 : Done 60922 60923 := one at60922
theorem at60923 : job kept 60923 = true := by decide +kernel
theorem tested60923 : Done 60923 60924 := one at60923
theorem at60924 : job kept 60924 = true := by decide +kernel
theorem tested60924 : Done 60924 60925 := one at60924
theorem at60925 : batch kept 60925 2 = true := by decide +kernel
theorem tested60925 : Done 60925 60927 := lane at60925
theorem at60927 : job kept 60927 = true := by decide +kernel
theorem tested60927 : Done 60927 60928 := one at60927
theorem at60928 : job kept 60928 = true := by decide +kernel
theorem tested60928 : Done 60928 60929 := one at60928
theorem at60929 : job kept 60929 = true := by decide +kernel
theorem tested60929 : Done 60929 60930 := one at60929
theorem at60930 : job kept 60930 = true := by decide +kernel
theorem tested60930 : Done 60930 60931 := one at60930
theorem at60931 : job kept 60931 = true := by decide +kernel
theorem tested60931 : Done 60931 60932 := one at60931
theorem at60932 : batch kept 60932 2 = true := by decide +kernel
theorem tested60932 : Done 60932 60934 := lane at60932
theorem at60934p0 : part 60934 0 = true := by decide +kernel
theorem at60934p1 : part 60934 1 = true := by decide +kernel
theorem at60934p2 : part 60934 2 = true := by decide +kernel
theorem at60934p3 : part 60934 3 = true := by decide +kernel
theorem tested60934 : Done 60934 60935 := one (join at60934p0 at60934p1 at60934p2 at60934p3)
theorem at60935 : job kept 60935 = true := by decide +kernel
theorem tested60935 : Done 60935 60936 := one at60935
theorem at60936p0 : part 60936 0 = true := by decide +kernel
theorem at60936p1 : part 60936 1 = true := by decide +kernel
theorem at60936p2 : part 60936 2 = true := by decide +kernel
theorem at60936p3 : part 60936 3 = true := by decide +kernel
theorem tested60936 : Done 60936 60937 := one (join at60936p0 at60936p1 at60936p2 at60936p3)
theorem at60937p0 : part 60937 0 = true := by decide +kernel
theorem at60937p1 : part 60937 1 = true := by decide +kernel
theorem at60937p2 : part 60937 2 = true := by decide +kernel
theorem at60937p3 : part 60937 3 = true := by decide +kernel
theorem tested60937 : Done 60937 60938 := one (join at60937p0 at60937p1 at60937p2 at60937p3)
theorem at60938 : batch kept 60938 2 = true := by decide +kernel
theorem tested60938 : Done 60938 60940 := lane at60938
theorem at60940 : job kept 60940 = true := by decide +kernel
theorem tested60940 : Done 60940 60941 := one at60940
theorem at60941 : batch kept 60941 2 = true := by decide +kernel
theorem tested60941 : Done 60941 60943 := lane at60941
theorem at60943 : job kept 60943 = true := by decide +kernel
theorem tested60943 : Done 60943 60944 := one at60943
theorem at60944 : job kept 60944 = true := by decide +kernel
theorem tested60944 : Done 60944 60945 := one at60944
theorem at60945 : job kept 60945 = true := by decide +kernel
theorem tested60945 : Done 60945 60946 := one at60945
theorem at60946 : job kept 60946 = true := by decide +kernel
theorem tested60946 : Done 60946 60947 := one at60946
theorem at60947 : job kept 60947 = true := by decide +kernel
theorem tested60947 : Done 60947 60948 := one at60947
theorem at60948 : job kept 60948 = true := by decide +kernel
theorem tested60948 : Done 60948 60949 := one at60948
theorem at60949 : job kept 60949 = true := by decide +kernel
theorem tested60949 : Done 60949 60950 := one at60949
theorem at60950 : batch kept 60950 2 = true := by decide +kernel
theorem tested60950 : Done 60950 60952 := lane at60950
theorem at60952 : job kept 60952 = true := by decide +kernel
theorem tested60952 : Done 60952 60953 := one at60952
theorem at60953 : job kept 60953 = true := by decide +kernel
theorem tested60953 : Done 60953 60954 := one at60953
theorem at60954 : job kept 60954 = true := by decide +kernel
theorem tested60954 : Done 60954 60955 := one at60954
theorem at60955 : job kept 60955 = true := by decide +kernel
theorem tested60955 : Done 60955 60956 := one at60955
theorem at60956 : batch kept 60956 2 = true := by decide +kernel
theorem tested60956 : Done 60956 60958 := lane at60956
theorem at60958 : job kept 60958 = true := by decide +kernel
theorem tested60958 : Done 60958 60959 := one at60958
theorem at60959 : job kept 60959 = true := by decide +kernel
theorem tested60959 : Done 60959 60960 := one at60959
theorem at60960 : job kept 60960 = true := by decide +kernel
theorem tested60960 : Done 60960 60961 := one at60960
theorem at60961p0 : part 60961 0 = true := by decide +kernel
theorem at60961p1 : part 60961 1 = true := by decide +kernel
theorem at60961p2 : part 60961 2 = true := by decide +kernel
theorem at60961p3 : part 60961 3 = true := by decide +kernel
theorem tested60961 : Done 60961 60962 := one (join at60961p0 at60961p1 at60961p2 at60961p3)
theorem at60962 : batch kept 60962 2 = true := by decide +kernel
theorem tested60962 : Done 60962 60964 := lane at60962
theorem at60964p0 : part 60964 0 = true := by decide +kernel
theorem at60964p1 : part 60964 1 = true := by decide +kernel
theorem at60964p2 : part 60964 2 = true := by decide +kernel
theorem at60964p3 : part 60964 3 = true := by decide +kernel
theorem tested60964 : Done 60964 60965 := one (join at60964p0 at60964p1 at60964p2 at60964p3)
theorem at60965 : batch kept 60965 2 = true := by decide +kernel
theorem tested60965 : Done 60965 60967 := lane at60965
theorem at60967 : batch kept 60967 2 = true := by decide +kernel
theorem tested60967 : Done 60967 60969 := lane at60967
theorem at60969p0 : part 60969 0 = true := by decide +kernel
theorem at60969p1 : part 60969 1 = true := by decide +kernel
theorem at60969p2 : part 60969 2 = true := by decide +kernel
theorem at60969p3 : part 60969 3 = true := by decide +kernel
theorem tested60969 : Done 60969 60970 := one (join at60969p0 at60969p1 at60969p2 at60969p3)
theorem at60970 : job kept 60970 = true := by decide +kernel
theorem tested60970 : Done 60970 60971 := one at60970
theorem at60971 : job kept 60971 = true := by decide +kernel
theorem tested60971 : Done 60971 60972 := one at60971
theorem at60972 : job kept 60972 = true := by decide +kernel
theorem tested60972 : Done 60972 60973 := one at60972
theorem at60973 : batch kept 60973 3 = true := by decide +kernel
theorem tested60973 : Done 60973 60976 := lane at60973
theorem at60976p0 : part 60976 0 = true := by decide +kernel
theorem at60976p1 : part 60976 1 = true := by decide +kernel
theorem at60976p2 : part 60976 2 = true := by decide +kernel
theorem at60976p3 : part 60976 3 = true := by decide +kernel
theorem tested60976 : Done 60976 60977 := one (join at60976p0 at60976p1 at60976p2 at60976p3)
theorem at60977 : batch kept 60977 2 = true := by decide +kernel
theorem tested60977 : Done 60977 60979 := lane at60977
theorem at60979 : job kept 60979 = true := by decide +kernel
theorem tested60979 : Done 60979 60980 := one at60979
theorem at60980 : batch kept 60980 2 = true := by decide +kernel
theorem tested60980 : Done 60980 60982 := lane at60980
theorem at60982 : batch kept 60982 2 = true := by decide +kernel
theorem tested60982 : Done 60982 60984 := lane at60982
theorem at60984 : job kept 60984 = true := by decide +kernel
theorem tested60984 : Done 60984 60985 := one at60984
theorem at60985p0 : part 60985 0 = true := by decide +kernel
theorem at60985p1 : part 60985 1 = true := by decide +kernel
theorem at60985p2 : part 60985 2 = true := by decide +kernel
theorem at60985p3 : part 60985 3 = true := by decide +kernel
theorem tested60985 : Done 60985 60986 := one (join at60985p0 at60985p1 at60985p2 at60985p3)
theorem at60986 : batch kept 60986 2 = true := by decide +kernel
theorem tested60986 : Done 60986 60988 := lane at60986
theorem at60988 : job kept 60988 = true := by decide +kernel
theorem tested60988 : Done 60988 60989 := one at60988
theorem at60989 : job kept 60989 = true := by decide +kernel
theorem tested60989 : Done 60989 60990 := one at60989
theorem at60990 : job kept 60990 = true := by decide +kernel
theorem tested60990 : Done 60990 60991 := one at60990
theorem at60991 : job kept 60991 = true := by decide +kernel
theorem tested60991 : Done 60991 60992 := one at60991
theorem at60992 : job kept 60992 = true := by decide +kernel
theorem tested60992 : Done 60992 60993 := one at60992
theorem at60993 : job kept 60993 = true := by decide +kernel
theorem tested60993 : Done 60993 60994 := one at60993
theorem at60994 : job kept 60994 = true := by decide +kernel
theorem tested60994 : Done 60994 60995 := one at60994
theorem at60995 : job kept 60995 = true := by decide +kernel
theorem tested60995 : Done 60995 60996 := one at60995
theorem at60996 : job kept 60996 = true := by decide +kernel
theorem tested60996 : Done 60996 60997 := one at60996
theorem at60997 : batch kept 60997 2 = true := by decide +kernel
theorem tested60997 : Done 60997 60999 := lane at60997
theorem at60999 : job kept 60999 = true := by decide +kernel
theorem tested60999 : Done 60999 61000 := one at60999
theorem at61000p0 : part 61000 0 = true := by decide +kernel
theorem at61000p1 : part 61000 1 = true := by decide +kernel
theorem at61000p2 : part 61000 2 = true := by decide +kernel
theorem at61000p3 : part 61000 3 = true := by decide +kernel
theorem tested61000 : Done 61000 61001 := one (join at61000p0 at61000p1 at61000p2 at61000p3)
theorem at61001 : batch kept 61001 2 = true := by decide +kernel
theorem tested61001 : Done 61001 61003 := lane at61001
theorem at61003 : job kept 61003 = true := by decide +kernel
theorem tested61003 : Done 61003 61004 := one at61003
theorem at61004 : batch kept 61004 2 = true := by decide +kernel
theorem tested61004 : Done 61004 61006 := lane at61004
theorem at61006p0 : part 61006 0 = true := by decide +kernel
theorem at61006p1 : part 61006 1 = true := by decide +kernel
theorem at61006p2 : part 61006 2 = true := by decide +kernel
theorem at61006p3 : part 61006 3 = true := by decide +kernel
theorem tested61006 : Done 61006 61007 := one (join at61006p0 at61006p1 at61006p2 at61006p3)
theorem at61007 : batch kept 61007 2 = true := by decide +kernel
theorem tested61007 : Done 61007 61009 := lane at61007
theorem at61009p0 : part 61009 0 = true := by decide +kernel
theorem at61009p1 : part 61009 1 = true := by decide +kernel
theorem at61009p2 : part 61009 2 = true := by decide +kernel
theorem at61009p3 : part 61009 3 = true := by decide +kernel
theorem tested61009 : Done 61009 61010 := one (join at61009p0 at61009p1 at61009p2 at61009p3)
theorem at61010 : batch kept 61010 2 = true := by decide +kernel
theorem tested61010 : Done 61010 61012 := lane at61010
theorem at61012 : job kept 61012 = true := by decide +kernel
theorem tested61012 : Done 61012 61013 := one at61012
theorem at61013 : job kept 61013 = true := by decide +kernel
theorem tested61013 : Done 61013 61014 := one at61013
theorem at61014 : job kept 61014 = true := by decide +kernel
theorem tested61014 : Done 61014 61015 := one at61014
theorem at61015 : batch kept 61015 2 = true := by decide +kernel
theorem tested61015 : Done 61015 61017 := lane at61015
theorem at61017 : job kept 61017 = true := by decide +kernel
theorem tested61017 : Done 61017 61018 := one at61017
theorem at61018 : job kept 61018 = true := by decide +kernel
theorem tested61018 : Done 61018 61019 := one at61018
theorem at61019 : job kept 61019 = true := by decide +kernel
theorem tested61019 : Done 61019 61020 := one at61019
theorem at61020 : job kept 61020 = true := by decide +kernel
theorem tested61020 : Done 61020 61021 := one at61020
theorem at61021 : job kept 61021 = true := by decide +kernel
theorem tested61021 : Done 61021 61022 := one at61021
theorem at61022 : batch kept 61022 2 = true := by decide +kernel
theorem tested61022 : Done 61022 61024 := lane at61022
theorem at61024p0 : part 61024 0 = true := by decide +kernel
theorem at61024p1 : part 61024 1 = true := by decide +kernel
theorem at61024p2 : part 61024 2 = true := by decide +kernel
theorem at61024p3 : part 61024 3 = true := by decide +kernel
theorem tested61024 : Done 61024 61025 := one (join at61024p0 at61024p1 at61024p2 at61024p3)
theorem at61025 : job kept 61025 = true := by decide +kernel
theorem tested61025 : Done 61025 61026 := one at61025
theorem at61026 : job kept 61026 = true := by decide +kernel
theorem tested61026 : Done 61026 61027 := one at61026
theorem at61027 : job kept 61027 = true := by decide +kernel
theorem tested61027 : Done 61027 61028 := one at61027
theorem at61028 : batch kept 61028 2 = true := by decide +kernel
theorem tested61028 : Done 61028 61030 := lane at61028
theorem at61030 : job kept 61030 = true := by decide +kernel
theorem tested61030 : Done 61030 61031 := one at61030
theorem at61031 : job kept 61031 = true := by decide +kernel
theorem tested61031 : Done 61031 61032 := one at61031
theorem at61032 : job kept 61032 = true := by decide +kernel
theorem tested61032 : Done 61032 61033 := one at61032
theorem at61033 : job kept 61033 = true := by decide +kernel
theorem tested61033 : Done 61033 61034 := one at61033
theorem at61034 : job kept 61034 = true := by decide +kernel
theorem tested61034 : Done 61034 61035 := one at61034
theorem at61035 : job kept 61035 = true := by decide +kernel
theorem tested61035 : Done 61035 61036 := one at61035
theorem at61036p0 : part 61036 0 = true := by decide +kernel
theorem at61036p1 : part 61036 1 = true := by decide +kernel
theorem at61036p2 : part 61036 2 = true := by decide +kernel
theorem at61036p3 : part 61036 3 = true := by decide +kernel
theorem tested61036 : Done 61036 61037 := one (join at61036p0 at61036p1 at61036p2 at61036p3)
theorem at61037 : batch kept 61037 2 = true := by decide +kernel
theorem tested61037 : Done 61037 61039 := lane at61037
theorem at61039 : job kept 61039 = true := by decide +kernel
theorem tested61039 : Done 61039 61040 := one at61039
theorem at61040 : job kept 61040 = true := by decide +kernel
theorem tested61040 : Done 61040 61041 := one at61040
theorem at61041p0 : part 61041 0 = true := by decide +kernel
theorem at61041p1 : part 61041 1 = true := by decide +kernel
theorem at61041p2 : part 61041 2 = true := by decide +kernel
theorem at61041p3 : part 61041 3 = true := by decide +kernel
theorem tested61041 : Done 61041 61042 := one (join at61041p0 at61041p1 at61041p2 at61041p3)
theorem at61042 : job kept 61042 = true := by decide +kernel
theorem tested61042 : Done 61042 61043 := one at61042
theorem at61043 : job kept 61043 = true := by decide +kernel
theorem tested61043 : Done 61043 61044 := one at61043
theorem at61044 : job kept 61044 = true := by decide +kernel
theorem tested61044 : Done 61044 61045 := one at61044
theorem at61045 : job kept 61045 = true := by decide +kernel
theorem tested61045 : Done 61045 61046 := one at61045
theorem at61046 : batch kept 61046 2 = true := by decide +kernel
theorem tested61046 : Done 61046 61048 := lane at61046
theorem at61048 : job kept 61048 = true := by decide +kernel
theorem tested61048 : Done 61048 61049 := one at61048
theorem at61049 : job kept 61049 = true := by decide +kernel
theorem tested61049 : Done 61049 61050 := one at61049
theorem at61050 : job kept 61050 = true := by decide +kernel
theorem tested61050 : Done 61050 61051 := one at61050
theorem at61051 : batch kept 61051 2 = true := by decide +kernel
theorem tested61051 : Done 61051 61053 := lane at61051
theorem at61053 : job kept 61053 = true := by decide +kernel
theorem tested61053 : Done 61053 61054 := one at61053
theorem at61054 : job kept 61054 = true := by decide +kernel
theorem tested61054 : Done 61054 61055 := one at61054
theorem at61055 : job kept 61055 = true := by decide +kernel
theorem tested61055 : Done 61055 61056 := one at61055
theorem at61056 : job kept 61056 = true := by decide +kernel
theorem tested61056 : Done 61056 61057 := one at61056
theorem at61057 : job kept 61057 = true := by decide +kernel
theorem tested61057 : Done 61057 61058 := one at61057
theorem at61058 : batch kept 61058 2 = true := by decide +kernel
theorem tested61058 : Done 61058 61060 := lane at61058
theorem at61060p0 : part 61060 0 = true := by decide +kernel
theorem at61060p1 : part 61060 1 = true := by decide +kernel
theorem at61060p2 : part 61060 2 = true := by decide +kernel
theorem at61060p3 : part 61060 3 = true := by decide +kernel
theorem tested61060 : Done 61060 61061 := one (join at61060p0 at61060p1 at61060p2 at61060p3)
theorem at61061 : job kept 61061 = true := by decide +kernel
theorem tested61061 : Done 61061 61062 := one at61061
theorem at61062 : job kept 61062 = true := by decide +kernel
theorem tested61062 : Done 61062 61063 := one at61062
theorem at61063 : job kept 61063 = true := by decide +kernel
theorem tested61063 : Done 61063 61064 := one at61063
theorem at61064 : job kept 61064 = true := by decide +kernel
theorem tested61064 : Done 61064 61065 := one at61064
theorem at61065 : job kept 61065 = true := by decide +kernel
theorem tested61065 : Done 61065 61066 := one at61065
theorem at61066 : job kept 61066 = true := by decide +kernel
theorem tested61066 : Done 61066 61067 := one at61066
theorem at61067 : batch kept 61067 2 = true := by decide +kernel
theorem tested61067 : Done 61067 61069 := lane at61067
theorem at61069 : job kept 61069 = true := by decide +kernel
theorem tested61069 : Done 61069 61070 := one at61069
theorem at61070 : batch kept 61070 2 = true := by decide +kernel
theorem tested61070 : Done 61070 61072 := lane at61070
theorem at61072 : job kept 61072 = true := by decide +kernel
theorem tested61072 : Done 61072 61073 := one at61072
theorem at61073 : job kept 61073 = true := by decide +kernel
theorem tested61073 : Done 61073 61074 := one at61073
theorem at61074 : job kept 61074 = true := by decide +kernel
theorem tested61074 : Done 61074 61075 := one at61074
theorem at61075 : job kept 61075 = true := by decide +kernel
theorem tested61075 : Done 61075 61076 := one at61075
theorem at61076 : job kept 61076 = true := by decide +kernel
theorem tested61076 : Done 61076 61077 := one at61076

theorem page60809 : Done 60809 61077 :=
  (pair (pair (pair (pair (pair (pair (pair tested60809 (pair tested60810 tested60811)) (pair tested60812 (pair tested60814 tested60815))) (pair (pair tested60816 (pair tested60817 tested60818)) (pair (pair tested60820 tested60821) (pair tested60823 tested60824)))) (pair (pair (pair tested60825 (pair tested60826 tested60827)) (pair (pair tested60829 tested60830) (pair tested60832 tested60833))) (pair (pair tested60834 (pair tested60835 tested60836)) (pair (pair tested60837 tested60838) (pair tested60839 tested60840))))) (pair (pair (pair (pair tested60841 (pair tested60842 tested60844)) (pair tested60845 (pair tested60846 tested60847))) (pair (pair tested60849 (pair tested60850 tested60851)) (pair (pair tested60852 tested60853) (pair tested60855 tested60856)))) (pair (pair (pair tested60857 (pair tested60859 tested60860)) (pair (pair tested60862 tested60864) (pair tested60865 tested60866))) (pair (pair tested60868 (pair tested60869 tested60871)) (pair (pair tested60872 tested60873) (pair tested60874 tested60875)))))) (pair (pair (pair (pair (pair tested60876 (pair tested60877 tested60879)) (pair tested60880 (pair tested60881 tested60882))) (pair (pair tested60884 (pair tested60886 tested60887)) (pair (pair tested60888 tested60889) (pair tested60890 tested60892)))) (pair (pair (pair tested60893 (pair tested60894 tested60895)) (pair (pair tested60896 tested60897) (pair tested60898 tested60899))) (pair (pair tested60900 (pair tested60901 tested60902)) (pair (pair tested60904 tested60905) (pair tested60906 tested60907))))) (pair (pair (pair (pair tested60909 (pair tested60910 tested60911)) (pair tested60913 (pair tested60914 tested60916))) (pair (pair tested60917 (pair tested60919 tested60920)) (pair (pair tested60921 tested60922) (pair tested60923 tested60924)))) (pair (pair (pair tested60925 (pair tested60927 tested60928)) (pair (pair tested60929 tested60930) (pair tested60931 tested60932))) (pair (pair tested60934 (pair tested60935 tested60936)) (pair (pair tested60937 tested60938) (pair tested60940 tested60941))))))) (pair (pair (pair (pair (pair (pair tested60943 (pair tested60944 tested60945)) (pair tested60946 (pair tested60947 tested60948))) (pair (pair tested60949 (pair tested60950 tested60952)) (pair (pair tested60953 tested60954) (pair tested60955 tested60956)))) (pair (pair (pair tested60958 (pair tested60959 tested60960)) (pair (pair tested60961 tested60962) (pair tested60964 tested60965))) (pair (pair tested60967 (pair tested60969 tested60970)) (pair (pair tested60971 tested60972) (pair tested60973 tested60976))))) (pair (pair (pair (pair tested60977 (pair tested60979 tested60980)) (pair tested60982 (pair tested60984 tested60985))) (pair (pair tested60986 (pair tested60988 tested60989)) (pair (pair tested60990 tested60991) (pair tested60992 tested60993)))) (pair (pair (pair tested60994 (pair tested60995 tested60996)) (pair (pair tested60997 tested60999) (pair tested61000 tested61001))) (pair (pair tested61003 (pair tested61004 tested61006)) (pair (pair tested61007 tested61009) (pair tested61010 tested61012)))))) (pair (pair (pair (pair (pair tested61013 (pair tested61014 tested61015)) (pair tested61017 (pair tested61018 tested61019))) (pair (pair tested61020 (pair tested61021 tested61022)) (pair (pair tested61024 tested61025) (pair tested61026 tested61027)))) (pair (pair (pair tested61028 (pair tested61030 tested61031)) (pair (pair tested61032 tested61033) (pair tested61034 tested61035))) (pair (pair tested61036 (pair tested61037 tested61039)) (pair (pair tested61040 tested61041) (pair tested61042 tested61043))))) (pair (pair (pair (pair tested61044 (pair tested61045 tested61046)) (pair (pair tested61048 tested61049) (pair tested61050 tested61051))) (pair (pair tested61053 (pair tested61054 tested61055)) (pair (pair tested61056 tested61057) (pair tested61058 tested61060)))) (pair (pair (pair tested61061 (pair tested61062 tested61063)) (pair (pair tested61064 tested61065) (pair tested61066 tested61067))) (pair (pair tested61069 (pair tested61070 tested61072)) (pair (pair tested61073 tested61074) (pair tested61075 tested61076))))))))

end A366724.Junco
#print axioms A366724.Junco.page60809
