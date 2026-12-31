import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at31886 : job kept 31886 = true := by decide +kernel
theorem tested31886 : Done 31886 31887 := one at31886
theorem at31887 : job kept 31887 = true := by decide +kernel
theorem tested31887 : Done 31887 31888 := one at31887
theorem at31888 : job kept 31888 = true := by decide +kernel
theorem tested31888 : Done 31888 31889 := one at31888
theorem at31889 : job kept 31889 = true := by decide +kernel
theorem tested31889 : Done 31889 31890 := one at31889
theorem at31890 : job kept 31890 = true := by decide +kernel
theorem tested31890 : Done 31890 31891 := one at31890
theorem at31891 : job kept 31891 = true := by decide +kernel
theorem tested31891 : Done 31891 31892 := one at31891
theorem at31892 : batch kept 31892 2 = true := by decide +kernel
theorem tested31892 : Done 31892 31894 := lane at31892
theorem at31894p0 : part 31894 0 = true := by decide +kernel
theorem at31894p1 : part 31894 1 = true := by decide +kernel
theorem at31894p2 : part 31894 2 = true := by decide +kernel
theorem at31894p3 : part 31894 3 = true := by decide +kernel
theorem tested31894 : Done 31894 31895 := one (join at31894p0 at31894p1 at31894p2 at31894p3)
theorem at31895 : job kept 31895 = true := by decide +kernel
theorem tested31895 : Done 31895 31896 := one at31895
theorem at31896 : job kept 31896 = true := by decide +kernel
theorem tested31896 : Done 31896 31897 := one at31896
theorem at31897p0 : part 31897 0 = true := by decide +kernel
theorem at31897p1 : part 31897 1 = true := by decide +kernel
theorem at31897p2 : part 31897 2 = true := by decide +kernel
theorem at31897p3 : part 31897 3 = true := by decide +kernel
theorem tested31897 : Done 31897 31898 := one (join at31897p0 at31897p1 at31897p2 at31897p3)
theorem at31898 : batch kept 31898 2 = true := by decide +kernel
theorem tested31898 : Done 31898 31900 := lane at31898
theorem at31900p0 : part 31900 0 = true := by decide +kernel
theorem at31900p1 : part 31900 1 = true := by decide +kernel
theorem at31900p2 : part 31900 2 = true := by decide +kernel
theorem at31900p3 : part 31900 3 = true := by decide +kernel
theorem tested31900 : Done 31900 31901 := one (join at31900p0 at31900p1 at31900p2 at31900p3)
theorem at31901 : job kept 31901 = true := by decide +kernel
theorem tested31901 : Done 31901 31902 := one at31901
theorem at31902 : job kept 31902 = true := by decide +kernel
theorem tested31902 : Done 31902 31903 := one at31902
theorem at31903 : job kept 31903 = true := by decide +kernel
theorem tested31903 : Done 31903 31904 := one at31903
theorem at31904 : job kept 31904 = true := by decide +kernel
theorem tested31904 : Done 31904 31905 := one at31904
theorem at31905p0 : part 31905 0 = true := by decide +kernel
theorem at31905p1 : part 31905 1 = true := by decide +kernel
theorem at31905p2 : part 31905 2 = true := by decide +kernel
theorem at31905p3 : part 31905 3 = true := by decide +kernel
theorem tested31905 : Done 31905 31906 := one (join at31905p0 at31905p1 at31905p2 at31905p3)
theorem at31906p0 : part 31906 0 = true := by decide +kernel
theorem at31906p1 : part 31906 1 = true := by decide +kernel
theorem at31906p2 : part 31906 2 = true := by decide +kernel
theorem at31906p3 : part 31906 3 = true := by decide +kernel
theorem tested31906 : Done 31906 31907 := one (join at31906p0 at31906p1 at31906p2 at31906p3)
theorem at31907 : job kept 31907 = true := by decide +kernel
theorem tested31907 : Done 31907 31908 := one at31907
theorem at31908 : job kept 31908 = true := by decide +kernel
theorem tested31908 : Done 31908 31909 := one at31908
theorem at31909 : job kept 31909 = true := by decide +kernel
theorem tested31909 : Done 31909 31910 := one at31909
theorem at31910 : job kept 31910 = true := by decide +kernel
theorem tested31910 : Done 31910 31911 := one at31910
theorem at31911 : job kept 31911 = true := by decide +kernel
theorem tested31911 : Done 31911 31912 := one at31911
theorem at31912p0 : part 31912 0 = true := by decide +kernel
theorem at31912p1 : part 31912 1 = true := by decide +kernel
theorem at31912p2 : part 31912 2 = true := by decide +kernel
theorem at31912p3 : part 31912 3 = true := by decide +kernel
theorem tested31912 : Done 31912 31913 := one (join at31912p0 at31912p1 at31912p2 at31912p3)
theorem at31913 : job kept 31913 = true := by decide +kernel
theorem tested31913 : Done 31913 31914 := one at31913
theorem at31914 : job kept 31914 = true := by decide +kernel
theorem tested31914 : Done 31914 31915 := one at31914
theorem at31915 : job kept 31915 = true := by decide +kernel
theorem tested31915 : Done 31915 31916 := one at31915
theorem at31916 : batch kept 31916 2 = true := by decide +kernel
theorem tested31916 : Done 31916 31918 := lane at31916
theorem at31918 : job kept 31918 = true := by decide +kernel
theorem tested31918 : Done 31918 31919 := one at31918
theorem at31919 : job kept 31919 = true := by decide +kernel
theorem tested31919 : Done 31919 31920 := one at31919
theorem at31920 : job kept 31920 = true := by decide +kernel
theorem tested31920 : Done 31920 31921 := one at31920
theorem at31921p0 : part 31921 0 = true := by decide +kernel
theorem at31921p1 : part 31921 1 = true := by decide +kernel
theorem at31921p2 : part 31921 2 = true := by decide +kernel
theorem at31921p3 : part 31921 3 = true := by decide +kernel
theorem tested31921 : Done 31921 31922 := one (join at31921p0 at31921p1 at31921p2 at31921p3)
theorem at31922 : batch kept 31922 2 = true := by decide +kernel
theorem tested31922 : Done 31922 31924 := lane at31922
theorem at31924p0 : part 31924 0 = true := by decide +kernel
theorem at31924p1 : part 31924 1 = true := by decide +kernel
theorem at31924p2 : part 31924 2 = true := by decide +kernel
theorem at31924p3 : part 31924 3 = true := by decide +kernel
theorem tested31924 : Done 31924 31925 := one (join at31924p0 at31924p1 at31924p2 at31924p3)
theorem at31925 : job kept 31925 = true := by decide +kernel
theorem tested31925 : Done 31925 31926 := one at31925
theorem at31926 : job kept 31926 = true := by decide +kernel
theorem tested31926 : Done 31926 31927 := one at31926
theorem at31927 : job kept 31927 = true := by decide +kernel
theorem tested31927 : Done 31927 31928 := one at31927
theorem at31928 : job kept 31928 = true := by decide +kernel
theorem tested31928 : Done 31928 31929 := one at31928
theorem at31929p0 : part 31929 0 = true := by decide +kernel
theorem at31929p1 : part 31929 1 = true := by decide +kernel
theorem at31929p2 : part 31929 2 = true := by decide +kernel
theorem at31929p3 : part 31929 3 = true := by decide +kernel
theorem tested31929 : Done 31929 31930 := one (join at31929p0 at31929p1 at31929p2 at31929p3)
theorem at31930 : job kept 31930 = true := by decide +kernel
theorem tested31930 : Done 31930 31931 := one at31930
theorem at31931 : job kept 31931 = true := by decide +kernel
theorem tested31931 : Done 31931 31932 := one at31931
theorem at31932 : job kept 31932 = true := by decide +kernel
theorem tested31932 : Done 31932 31933 := one at31932
theorem at31933 : job kept 31933 = true := by decide +kernel
theorem tested31933 : Done 31933 31934 := one at31933
theorem at31934 : job kept 31934 = true := by decide +kernel
theorem tested31934 : Done 31934 31935 := one at31934
theorem at31935 : job kept 31935 = true := by decide +kernel
theorem tested31935 : Done 31935 31936 := one at31935
theorem at31936p0 : part 31936 0 = true := by decide +kernel
theorem at31936p1 : part 31936 1 = true := by decide +kernel
theorem at31936p2 : part 31936 2 = true := by decide +kernel
theorem at31936p3 : part 31936 3 = true := by decide +kernel
theorem tested31936 : Done 31936 31937 := one (join at31936p0 at31936p1 at31936p2 at31936p3)
theorem at31937 : job kept 31937 = true := by decide +kernel
theorem tested31937 : Done 31937 31938 := one at31937
theorem at31938 : job kept 31938 = true := by decide +kernel
theorem tested31938 : Done 31938 31939 := one at31938
theorem at31939 : job kept 31939 = true := by decide +kernel
theorem tested31939 : Done 31939 31940 := one at31939
theorem at31940 : job kept 31940 = true := by decide +kernel
theorem tested31940 : Done 31940 31941 := one at31940
theorem at31941 : job kept 31941 = true := by decide +kernel
theorem tested31941 : Done 31941 31942 := one at31941
theorem at31942 : job kept 31942 = true := by decide +kernel
theorem tested31942 : Done 31942 31943 := one at31942
theorem at31943 : job kept 31943 = true := by decide +kernel
theorem tested31943 : Done 31943 31944 := one at31943
theorem at31944 : job kept 31944 = true := by decide +kernel
theorem tested31944 : Done 31944 31945 := one at31944
theorem at31945p0 : part 31945 0 = true := by decide +kernel
theorem at31945p1 : part 31945 1 = true := by decide +kernel
theorem at31945p2 : part 31945 2 = true := by decide +kernel
theorem at31945p3 : part 31945 3 = true := by decide +kernel
theorem tested31945 : Done 31945 31946 := one (join at31945p0 at31945p1 at31945p2 at31945p3)
theorem at31946 : job kept 31946 = true := by decide +kernel
theorem tested31946 : Done 31946 31947 := one at31946
theorem at31947 : job kept 31947 = true := by decide +kernel
theorem tested31947 : Done 31947 31948 := one at31947
theorem at31948 : job kept 31948 = true := by decide +kernel
theorem tested31948 : Done 31948 31949 := one at31948
theorem at31949 : job kept 31949 = true := by decide +kernel
theorem tested31949 : Done 31949 31950 := one at31949
theorem at31950 : job kept 31950 = true := by decide +kernel
theorem tested31950 : Done 31950 31951 := one at31950
theorem at31951 : job kept 31951 = true := by decide +kernel
theorem tested31951 : Done 31951 31952 := one at31951
theorem at31952 : job kept 31952 = true := by decide +kernel
theorem tested31952 : Done 31952 31953 := one at31952
theorem at31953 : job kept 31953 = true := by decide +kernel
theorem tested31953 : Done 31953 31954 := one at31953
theorem at31954p0 : part 31954 0 = true := by decide +kernel
theorem at31954p1 : part 31954 1 = true := by decide +kernel
theorem at31954p2 : part 31954 2 = true := by decide +kernel
theorem at31954p3 : part 31954 3 = true := by decide +kernel
theorem tested31954 : Done 31954 31955 := one (join at31954p0 at31954p1 at31954p2 at31954p3)
theorem at31955 : job kept 31955 = true := by decide +kernel
theorem tested31955 : Done 31955 31956 := one at31955
theorem at31956p0 : part 31956 0 = true := by decide +kernel
theorem at31956p1 : part 31956 1 = true := by decide +kernel
theorem at31956p2 : part 31956 2 = true := by decide +kernel
theorem at31956p3 : part 31956 3 = true := by decide +kernel
theorem tested31956 : Done 31956 31957 := one (join at31956p0 at31956p1 at31956p2 at31956p3)
theorem at31957 : job kept 31957 = true := by decide +kernel
theorem tested31957 : Done 31957 31958 := one at31957
theorem at31958 : batch kept 31958 2 = true := by decide +kernel
theorem tested31958 : Done 31958 31960 := lane at31958
theorem at31960p0 : part 31960 0 = true := by decide +kernel
theorem at31960p1 : part 31960 1 = true := by decide +kernel
theorem at31960p2 : part 31960 2 = true := by decide +kernel
theorem at31960p3 : part 31960 3 = true := by decide +kernel
theorem tested31960 : Done 31960 31961 := one (join at31960p0 at31960p1 at31960p2 at31960p3)
theorem at31961 : job kept 31961 = true := by decide +kernel
theorem tested31961 : Done 31961 31962 := one at31961
theorem at31962 : job kept 31962 = true := by decide +kernel
theorem tested31962 : Done 31962 31963 := one at31962
theorem at31963 : job kept 31963 = true := by decide +kernel
theorem tested31963 : Done 31963 31964 := one at31963
theorem at31964 : job kept 31964 = true := by decide +kernel
theorem tested31964 : Done 31964 31965 := one at31964
theorem at31965 : job kept 31965 = true := by decide +kernel
theorem tested31965 : Done 31965 31966 := one at31965
theorem at31966p0 : part 31966 0 = true := by decide +kernel
theorem at31966p1 : part 31966 1 = true := by decide +kernel
theorem at31966p2 : part 31966 2 = true := by decide +kernel
theorem at31966p3 : part 31966 3 = true := by decide +kernel
theorem tested31966 : Done 31966 31967 := one (join at31966p0 at31966p1 at31966p2 at31966p3)
theorem at31967 : job kept 31967 = true := by decide +kernel
theorem tested31967 : Done 31967 31968 := one at31967
theorem at31968 : job kept 31968 = true := by decide +kernel
theorem tested31968 : Done 31968 31969 := one at31968
theorem at31969p0 : part 31969 0 = true := by decide +kernel
theorem at31969p1 : part 31969 1 = true := by decide +kernel
theorem at31969p2 : part 31969 2 = true := by decide +kernel
theorem at31969p3 : part 31969 3 = true := by decide +kernel
theorem tested31969 : Done 31969 31970 := one (join at31969p0 at31969p1 at31969p2 at31969p3)
theorem at31970 : job kept 31970 = true := by decide +kernel
theorem tested31970 : Done 31970 31971 := one at31970
theorem at31971 : job kept 31971 = true := by decide +kernel
theorem tested31971 : Done 31971 31972 := one at31971
theorem at31972 : job kept 31972 = true := by decide +kernel
theorem tested31972 : Done 31972 31973 := one at31972
theorem at31973 : job kept 31973 = true := by decide +kernel
theorem tested31973 : Done 31973 31974 := one at31973
theorem at31974 : job kept 31974 = true := by decide +kernel
theorem tested31974 : Done 31974 31975 := one at31974
theorem at31975 : job kept 31975 = true := by decide +kernel
theorem tested31975 : Done 31975 31976 := one at31975
theorem at31976 : job kept 31976 = true := by decide +kernel
theorem tested31976 : Done 31976 31977 := one at31976
theorem at31977 : job kept 31977 = true := by decide +kernel
theorem tested31977 : Done 31977 31978 := one at31977
theorem at31978 : job kept 31978 = true := by decide +kernel
theorem tested31978 : Done 31978 31979 := one at31978
theorem at31979 : job kept 31979 = true := by decide +kernel
theorem tested31979 : Done 31979 31980 := one at31979
theorem at31980 : job kept 31980 = true := by decide +kernel
theorem tested31980 : Done 31980 31981 := one at31980
theorem at31981 : job kept 31981 = true := by decide +kernel
theorem tested31981 : Done 31981 31982 := one at31981
theorem at31982 : batch kept 31982 2 = true := by decide +kernel
theorem tested31982 : Done 31982 31984 := lane at31982
theorem at31984p0 : part 31984 0 = true := by decide +kernel
theorem at31984p1 : part 31984 1 = true := by decide +kernel
theorem at31984p2 : part 31984 2 = true := by decide +kernel
theorem at31984p3 : part 31984 3 = true := by decide +kernel
theorem tested31984 : Done 31984 31985 := one (join at31984p0 at31984p1 at31984p2 at31984p3)
theorem at31985 : job kept 31985 = true := by decide +kernel
theorem tested31985 : Done 31985 31986 := one at31985
theorem at31986 : job kept 31986 = true := by decide +kernel
theorem tested31986 : Done 31986 31987 := one at31986
theorem at31987 : batch kept 31987 2 = true := by decide +kernel
theorem tested31987 : Done 31987 31989 := lane at31987
theorem at31989 : job kept 31989 = true := by decide +kernel
theorem tested31989 : Done 31989 31990 := one at31989
theorem at31990 : job kept 31990 = true := by decide +kernel
theorem tested31990 : Done 31990 31991 := one at31990
theorem at31991 : job kept 31991 = true := by decide +kernel
theorem tested31991 : Done 31991 31992 := one at31991
theorem at31992 : job kept 31992 = true := by decide +kernel
theorem tested31992 : Done 31992 31993 := one at31992
theorem at31993p0 : part 31993 0 = true := by decide +kernel
theorem at31993p1 : part 31993 1 = true := by decide +kernel
theorem at31993p2 : part 31993 2 = true := by decide +kernel
theorem at31993p3 : part 31993 3 = true := by decide +kernel
theorem tested31993 : Done 31993 31994 := one (join at31993p0 at31993p1 at31993p2 at31993p3)
theorem at31994 : batch kept 31994 2 = true := by decide +kernel
theorem tested31994 : Done 31994 31996 := lane at31994
theorem at31996p0 : part 31996 0 = true := by decide +kernel
theorem at31996p1 : part 31996 1 = true := by decide +kernel
theorem at31996p2 : part 31996 2 = true := by decide +kernel
theorem at31996p3 : part 31996 3 = true := by decide +kernel
theorem tested31996 : Done 31996 31997 := one (join at31996p0 at31996p1 at31996p2 at31996p3)
theorem at31997 : job kept 31997 = true := by decide +kernel
theorem tested31997 : Done 31997 31998 := one at31997
theorem at31998 : job kept 31998 = true := by decide +kernel
theorem tested31998 : Done 31998 31999 := one at31998
theorem at31999 : job kept 31999 = true := by decide +kernel
theorem tested31999 : Done 31999 32000 := one at31999
theorem at32000 : job kept 32000 = true := by decide +kernel
theorem tested32000 : Done 32000 32001 := one at32000
theorem at32001p0 : part 32001 0 = true := by decide +kernel
theorem at32001p1 : part 32001 1 = true := by decide +kernel
theorem at32001p2 : part 32001 2 = true := by decide +kernel
theorem at32001p3 : part 32001 3 = true := by decide +kernel
theorem tested32001 : Done 32001 32002 := one (join at32001p0 at32001p1 at32001p2 at32001p3)
theorem at32002 : job kept 32002 = true := by decide +kernel
theorem tested32002 : Done 32002 32003 := one at32002
theorem at32003 : job kept 32003 = true := by decide +kernel
theorem tested32003 : Done 32003 32004 := one at32003
theorem at32004 : job kept 32004 = true := by decide +kernel
theorem tested32004 : Done 32004 32005 := one at32004
theorem at32005 : job kept 32005 = true := by decide +kernel
theorem tested32005 : Done 32005 32006 := one at32005
theorem at32006 : batch kept 32006 2 = true := by decide +kernel
theorem tested32006 : Done 32006 32008 := lane at32006
theorem at32008 : job kept 32008 = true := by decide +kernel
theorem tested32008 : Done 32008 32009 := one at32008
theorem at32009 : job kept 32009 = true := by decide +kernel
theorem tested32009 : Done 32009 32010 := one at32009
theorem at32010 : job kept 32010 = true := by decide +kernel
theorem tested32010 : Done 32010 32011 := one at32010
theorem at32011 : job kept 32011 = true := by decide +kernel
theorem tested32011 : Done 32011 32012 := one at32011
theorem at32012 : batch kept 32012 2 = true := by decide +kernel
theorem tested32012 : Done 32012 32014 := lane at32012
theorem at32014p0 : part 32014 0 = true := by decide +kernel
theorem at32014p1 : part 32014 1 = true := by decide +kernel
theorem at32014p2 : part 32014 2 = true := by decide +kernel
theorem at32014p3 : part 32014 3 = true := by decide +kernel
theorem tested32014 : Done 32014 32015 := one (join at32014p0 at32014p1 at32014p2 at32014p3)
theorem at32015 : job kept 32015 = true := by decide +kernel
theorem tested32015 : Done 32015 32016 := one at32015
theorem at32016 : job kept 32016 = true := by decide +kernel
theorem tested32016 : Done 32016 32017 := one at32016
theorem at32017p0 : part 32017 0 = true := by decide +kernel
theorem at32017p1 : part 32017 1 = true := by decide +kernel
theorem at32017p2 : part 32017 2 = true := by decide +kernel
theorem at32017p3 : part 32017 3 = true := by decide +kernel
theorem tested32017 : Done 32017 32018 := one (join at32017p0 at32017p1 at32017p2 at32017p3)
theorem at32018 : job kept 32018 = true := by decide +kernel
theorem tested32018 : Done 32018 32019 := one at32018
theorem at32019 : job kept 32019 = true := by decide +kernel
theorem tested32019 : Done 32019 32020 := one at32019
theorem at32020p0 : part 32020 0 = true := by decide +kernel
theorem at32020p1 : part 32020 1 = true := by decide +kernel
theorem at32020p2 : part 32020 2 = true := by decide +kernel
theorem at32020p3 : part 32020 3 = true := by decide +kernel
theorem tested32020 : Done 32020 32021 := one (join at32020p0 at32020p1 at32020p2 at32020p3)
theorem at32021 : batch kept 32021 2 = true := by decide +kernel
theorem tested32021 : Done 32021 32023 := lane at32021
theorem at32023 : job kept 32023 = true := by decide +kernel
theorem tested32023 : Done 32023 32024 := one at32023
theorem at32024 : job kept 32024 = true := by decide +kernel
theorem tested32024 : Done 32024 32025 := one at32024
theorem at32025 : job kept 32025 = true := by decide +kernel
theorem tested32025 : Done 32025 32026 := one at32025
theorem at32026p0 : part 32026 0 = true := by decide +kernel
theorem at32026p1 : part 32026 1 = true := by decide +kernel
theorem at32026p2 : part 32026 2 = true := by decide +kernel
theorem at32026p3 : part 32026 3 = true := by decide +kernel
theorem tested32026 : Done 32026 32027 := one (join at32026p0 at32026p1 at32026p2 at32026p3)
theorem at32027 : job kept 32027 = true := by decide +kernel
theorem tested32027 : Done 32027 32028 := one at32027
theorem at32028 : job kept 32028 = true := by decide +kernel
theorem tested32028 : Done 32028 32029 := one at32028
theorem at32029 : job kept 32029 = true := by decide +kernel
theorem tested32029 : Done 32029 32030 := one at32029
theorem at32030 : job kept 32030 = true := by decide +kernel
theorem tested32030 : Done 32030 32031 := one at32030
theorem at32031 : job kept 32031 = true := by decide +kernel
theorem tested32031 : Done 32031 32032 := one at32031
theorem at32032 : job kept 32032 = true := by decide +kernel
theorem tested32032 : Done 32032 32033 := one at32032
theorem at32033 : job kept 32033 = true := by decide +kernel
theorem tested32033 : Done 32033 32034 := one at32033
theorem at32034 : job kept 32034 = true := by decide +kernel
theorem tested32034 : Done 32034 32035 := one at32034
theorem at32035 : job kept 32035 = true := by decide +kernel
theorem tested32035 : Done 32035 32036 := one at32035
theorem at32036 : job kept 32036 = true := by decide +kernel
theorem tested32036 : Done 32036 32037 := one at32036
theorem at32037 : job kept 32037 = true := by decide +kernel
theorem tested32037 : Done 32037 32038 := one at32037
theorem at32038 : job kept 32038 = true := by decide +kernel
theorem tested32038 : Done 32038 32039 := one at32038
theorem at32039 : job kept 32039 = true := by decide +kernel
theorem tested32039 : Done 32039 32040 := one at32039
theorem at32040p0 : part 32040 0 = true := by decide +kernel
theorem at32040p1 : part 32040 1 = true := by decide +kernel
theorem at32040p2 : part 32040 2 = true := by decide +kernel
theorem at32040p3 : part 32040 3 = true := by decide +kernel
theorem tested32040 : Done 32040 32041 := one (join at32040p0 at32040p1 at32040p2 at32040p3)
theorem at32041p0 : part 32041 0 = true := by decide +kernel
theorem at32041p1 : part 32041 1 = true := by decide +kernel
theorem at32041p2 : part 32041 2 = true := by decide +kernel
theorem at32041p3 : part 32041 3 = true := by decide +kernel
theorem tested32041 : Done 32041 32042 := one (join at32041p0 at32041p1 at32041p2 at32041p3)
theorem at32042 : batch kept 32042 2 = true := by decide +kernel
theorem tested32042 : Done 32042 32044 := lane at32042
theorem at32044p0 : part 32044 0 = true := by decide +kernel
theorem at32044p1 : part 32044 1 = true := by decide +kernel
theorem at32044p2 : part 32044 2 = true := by decide +kernel
theorem at32044p3 : part 32044 3 = true := by decide +kernel
theorem tested32044 : Done 32044 32045 := one (join at32044p0 at32044p1 at32044p2 at32044p3)
theorem at32045 : job kept 32045 = true := by decide +kernel
theorem tested32045 : Done 32045 32046 := one at32045
theorem at32046 : job kept 32046 = true := by decide +kernel
theorem tested32046 : Done 32046 32047 := one at32046
theorem at32047 : job kept 32047 = true := by decide +kernel
theorem tested32047 : Done 32047 32048 := one at32047
theorem at32048 : job kept 32048 = true := by decide +kernel
theorem tested32048 : Done 32048 32049 := one at32048
theorem at32049p0 : part 32049 0 = true := by decide +kernel
theorem at32049p1 : part 32049 1 = true := by decide +kernel
theorem at32049p2 : part 32049 2 = true := by decide +kernel
theorem at32049p3 : part 32049 3 = true := by decide +kernel
theorem tested32049 : Done 32049 32050 := one (join at32049p0 at32049p1 at32049p2 at32049p3)
theorem at32050 : job kept 32050 = true := by decide +kernel
theorem tested32050 : Done 32050 32051 := one at32050
theorem at32051 : job kept 32051 = true := by decide +kernel
theorem tested32051 : Done 32051 32052 := one at32051
theorem at32052 : job kept 32052 = true := by decide +kernel
theorem tested32052 : Done 32052 32053 := one at32052
theorem at32053 : job kept 32053 = true := by decide +kernel
theorem tested32053 : Done 32053 32054 := one at32053
theorem at32054 : job kept 32054 = true := by decide +kernel
theorem tested32054 : Done 32054 32055 := one at32054
theorem at32055 : job kept 32055 = true := by decide +kernel
theorem tested32055 : Done 32055 32056 := one at32055
theorem at32056p0 : part 32056 0 = true := by decide +kernel
theorem at32056p1 : part 32056 1 = true := by decide +kernel
theorem at32056p2 : part 32056 2 = true := by decide +kernel
theorem at32056p3 : part 32056 3 = true := by decide +kernel
theorem tested32056 : Done 32056 32057 := one (join at32056p0 at32056p1 at32056p2 at32056p3)
theorem at32057 : batch kept 32057 2 = true := by decide +kernel
theorem tested32057 : Done 32057 32059 := lane at32057
theorem at32059 : job kept 32059 = true := by decide +kernel
theorem tested32059 : Done 32059 32060 := one at32059
theorem at32060 : job kept 32060 = true := by decide +kernel
theorem tested32060 : Done 32060 32061 := one at32060
theorem at32061 : job kept 32061 = true := by decide +kernel
theorem tested32061 : Done 32061 32062 := one at32061
theorem at32062 : job kept 32062 = true := by decide +kernel
theorem tested32062 : Done 32062 32063 := one at32062
theorem at32063 : job kept 32063 = true := by decide +kernel
theorem tested32063 : Done 32063 32064 := one at32063
theorem at32064p0 : part 32064 0 = true := by decide +kernel
theorem at32064p1 : part 32064 1 = true := by decide +kernel
theorem at32064p2 : part 32064 2 = true := by decide +kernel
theorem at32064p3 : part 32064 3 = true := by decide +kernel
theorem tested32064 : Done 32064 32065 := one (join at32064p0 at32064p1 at32064p2 at32064p3)
theorem at32065p0 : part 32065 0 = true := by decide +kernel
theorem at32065p1 : part 32065 1 = true := by decide +kernel
theorem at32065p2 : part 32065 2 = true := by decide +kernel
theorem at32065p3 : part 32065 3 = true := by decide +kernel
theorem tested32065 : Done 32065 32066 := one (join at32065p0 at32065p1 at32065p2 at32065p3)
theorem at32066 : batch kept 32066 2 = true := by decide +kernel
theorem tested32066 : Done 32066 32068 := lane at32066
theorem at32068p0 : part 32068 0 = true := by decide +kernel
theorem at32068p1 : part 32068 1 = true := by decide +kernel
theorem at32068p2 : part 32068 2 = true := by decide +kernel
theorem at32068p3 : part 32068 3 = true := by decide +kernel
theorem tested32068 : Done 32068 32069 := one (join at32068p0 at32068p1 at32068p2 at32068p3)

theorem page31886 : Done 31886 32069 :=
  (pair (pair (pair (pair (pair (pair (pair tested31886 tested31887) (pair tested31888 (pair tested31889 tested31890))) (pair (pair tested31891 tested31892) (pair tested31894 (pair tested31895 tested31896)))) (pair (pair (pair tested31897 tested31898) (pair tested31900 (pair tested31901 tested31902))) (pair (pair tested31903 (pair tested31904 tested31905)) (pair tested31906 (pair tested31907 tested31908))))) (pair (pair (pair (pair tested31909 tested31910) (pair tested31911 (pair tested31912 tested31913))) (pair (pair tested31914 tested31915) (pair tested31916 (pair tested31918 tested31919)))) (pair (pair (pair tested31920 tested31921) (pair tested31922 (pair tested31924 tested31925))) (pair (pair tested31926 (pair tested31927 tested31928)) (pair tested31929 (pair tested31930 tested31931)))))) (pair (pair (pair (pair (pair tested31932 tested31933) (pair tested31934 (pair tested31935 tested31936))) (pair (pair tested31937 tested31938) (pair tested31939 (pair tested31940 tested31941)))) (pair (pair (pair tested31942 tested31943) (pair tested31944 (pair tested31945 tested31946))) (pair (pair tested31947 (pair tested31948 tested31949)) (pair tested31950 (pair tested31951 tested31952))))) (pair (pair (pair (pair tested31953 tested31954) (pair tested31955 (pair tested31956 tested31957))) (pair (pair tested31958 tested31960) (pair tested31961 (pair tested31962 tested31963)))) (pair (pair (pair tested31964 tested31965) (pair tested31966 (pair tested31967 tested31968))) (pair (pair tested31969 (pair tested31970 tested31971)) (pair tested31972 (pair tested31973 tested31974))))))) (pair (pair (pair (pair (pair (pair tested31975 tested31976) (pair tested31977 (pair tested31978 tested31979))) (pair (pair tested31980 tested31981) (pair tested31982 (pair tested31984 tested31985)))) (pair (pair (pair tested31986 tested31987) (pair tested31989 (pair tested31990 tested31991))) (pair (pair tested31992 (pair tested31993 tested31994)) (pair tested31996 (pair tested31997 tested31998))))) (pair (pair (pair (pair tested31999 tested32000) (pair tested32001 (pair tested32002 tested32003))) (pair (pair tested32004 tested32005) (pair tested32006 (pair tested32008 tested32009)))) (pair (pair (pair tested32010 tested32011) (pair tested32012 (pair tested32014 tested32015))) (pair (pair tested32016 (pair tested32017 tested32018)) (pair tested32019 (pair tested32020 tested32021)))))) (pair (pair (pair (pair (pair tested32023 tested32024) (pair tested32025 (pair tested32026 tested32027))) (pair (pair tested32028 tested32029) (pair tested32030 (pair tested32031 tested32032)))) (pair (pair (pair tested32033 tested32034) (pair tested32035 (pair tested32036 tested32037))) (pair (pair tested32038 (pair tested32039 tested32040)) (pair tested32041 (pair tested32042 tested32044))))) (pair (pair (pair (pair tested32045 tested32046) (pair tested32047 (pair tested32048 tested32049))) (pair (pair tested32050 (pair tested32051 tested32052)) (pair tested32053 (pair tested32054 tested32055)))) (pair (pair (pair tested32056 tested32057) (pair tested32059 (pair tested32060 tested32061))) (pair (pair tested32062 (pair tested32063 tested32064)) (pair tested32065 (pair tested32066 tested32068))))))))

end A366724.Junco
#print axioms A366724.Junco.page31886
