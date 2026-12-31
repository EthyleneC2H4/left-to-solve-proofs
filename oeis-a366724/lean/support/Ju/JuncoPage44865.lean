import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at44865p0 : part 44865 0 = true := by decide +kernel
theorem at44865p1 : part 44865 1 = true := by decide +kernel
theorem at44865p2 : part 44865 2 = true := by decide +kernel
theorem at44865p3 : part 44865 3 = true := by decide +kernel
theorem tested44865 : Done 44865 44866 := one (join at44865p0 at44865p1 at44865p2 at44865p3)
theorem at44866 : job kept 44866 = true := by decide +kernel
theorem tested44866 : Done 44866 44867 := one at44866
theorem at44867 : batch kept 44867 2 = true := by decide +kernel
theorem tested44867 : Done 44867 44869 := lane at44867
theorem at44869 : job kept 44869 = true := by decide +kernel
theorem tested44869 : Done 44869 44870 := one at44869
theorem at44870 : job kept 44870 = true := by decide +kernel
theorem tested44870 : Done 44870 44871 := one at44870
theorem at44871 : job kept 44871 = true := by decide +kernel
theorem tested44871 : Done 44871 44872 := one at44871
theorem at44872p0 : part 44872 0 = true := by decide +kernel
theorem at44872p1 : part 44872 1 = true := by decide +kernel
theorem at44872p2 : part 44872 2 = true := by decide +kernel
theorem at44872p3 : part 44872 3 = true := by decide +kernel
theorem tested44872 : Done 44872 44873 := one (join at44872p0 at44872p1 at44872p2 at44872p3)
theorem at44873 : job kept 44873 = true := by decide +kernel
theorem tested44873 : Done 44873 44874 := one at44873
theorem at44874 : job kept 44874 = true := by decide +kernel
theorem tested44874 : Done 44874 44875 := one at44874
theorem at44875 : job kept 44875 = true := by decide +kernel
theorem tested44875 : Done 44875 44876 := one at44875
theorem at44876 : job kept 44876 = true := by decide +kernel
theorem tested44876 : Done 44876 44877 := one at44876
theorem at44877 : job kept 44877 = true := by decide +kernel
theorem tested44877 : Done 44877 44878 := one at44877
theorem at44878 : job kept 44878 = true := by decide +kernel
theorem tested44878 : Done 44878 44879 := one at44878
theorem at44879 : job kept 44879 = true := by decide +kernel
theorem tested44879 : Done 44879 44880 := one at44879
theorem at44880 : job kept 44880 = true := by decide +kernel
theorem tested44880 : Done 44880 44881 := one at44880
theorem at44881p0 : part 44881 0 = true := by decide +kernel
theorem at44881p1 : part 44881 1 = true := by decide +kernel
theorem at44881p2 : part 44881 2 = true := by decide +kernel
theorem at44881p3 : part 44881 3 = true := by decide +kernel
theorem tested44881 : Done 44881 44882 := one (join at44881p0 at44881p1 at44881p2 at44881p3)
theorem at44882 : batch kept 44882 2 = true := by decide +kernel
theorem tested44882 : Done 44882 44884 := lane at44882
theorem at44884p0 : part 44884 0 = true := by decide +kernel
theorem at44884p1 : part 44884 1 = true := by decide +kernel
theorem at44884p2 : part 44884 2 = true := by decide +kernel
theorem at44884p3 : part 44884 3 = true := by decide +kernel
theorem tested44884 : Done 44884 44885 := one (join at44884p0 at44884p1 at44884p2 at44884p3)
theorem at44885 : job kept 44885 = true := by decide +kernel
theorem tested44885 : Done 44885 44886 := one at44885
theorem at44886 : job kept 44886 = true := by decide +kernel
theorem tested44886 : Done 44886 44887 := one at44886
theorem at44887 : batch kept 44887 2 = true := by decide +kernel
theorem tested44887 : Done 44887 44889 := lane at44887
theorem at44889p0 : part 44889 0 = true := by decide +kernel
theorem at44889p1 : part 44889 1 = true := by decide +kernel
theorem at44889p2 : part 44889 2 = true := by decide +kernel
theorem at44889p3 : part 44889 3 = true := by decide +kernel
theorem tested44889 : Done 44889 44890 := one (join at44889p0 at44889p1 at44889p2 at44889p3)
theorem at44890p0 : part 44890 0 = true := by decide +kernel
theorem at44890p1 : part 44890 1 = true := by decide +kernel
theorem at44890p2 : part 44890 2 = true := by decide +kernel
theorem at44890p3 : part 44890 3 = true := by decide +kernel
theorem tested44890 : Done 44890 44891 := one (join at44890p0 at44890p1 at44890p2 at44890p3)
theorem at44891 : job kept 44891 = true := by decide +kernel
theorem tested44891 : Done 44891 44892 := one at44891
theorem at44892 : job kept 44892 = true := by decide +kernel
theorem tested44892 : Done 44892 44893 := one at44892
theorem at44893 : job kept 44893 = true := by decide +kernel
theorem tested44893 : Done 44893 44894 := one at44893
theorem at44894 : batch kept 44894 2 = true := by decide +kernel
theorem tested44894 : Done 44894 44896 := lane at44894
theorem at44896p0 : part 44896 0 = true := by decide +kernel
theorem at44896p1 : part 44896 1 = true := by decide +kernel
theorem at44896p2 : part 44896 2 = true := by decide +kernel
theorem at44896p3 : part 44896 3 = true := by decide +kernel
theorem tested44896 : Done 44896 44897 := one (join at44896p0 at44896p1 at44896p2 at44896p3)
theorem at44897 : job kept 44897 = true := by decide +kernel
theorem tested44897 : Done 44897 44898 := one at44897
theorem at44898 : job kept 44898 = true := by decide +kernel
theorem tested44898 : Done 44898 44899 := one at44898
theorem at44899 : job kept 44899 = true := by decide +kernel
theorem tested44899 : Done 44899 44900 := one at44899
theorem at44900 : job kept 44900 = true := by decide +kernel
theorem tested44900 : Done 44900 44901 := one at44900
theorem at44901 : job kept 44901 = true := by decide +kernel
theorem tested44901 : Done 44901 44902 := one at44901
theorem at44902 : job kept 44902 = true := by decide +kernel
theorem tested44902 : Done 44902 44903 := one at44902
theorem at44903 : job kept 44903 = true := by decide +kernel
theorem tested44903 : Done 44903 44904 := one at44903
theorem at44904p0 : part 44904 0 = true := by decide +kernel
theorem at44904p1 : part 44904 1 = true := by decide +kernel
theorem at44904p2 : part 44904 2 = true := by decide +kernel
theorem at44904p3 : part 44904 3 = true := by decide +kernel
theorem tested44904 : Done 44904 44905 := one (join at44904p0 at44904p1 at44904p2 at44904p3)
theorem at44905p0 : part 44905 0 = true := by decide +kernel
theorem at44905p1 : part 44905 1 = true := by decide +kernel
theorem at44905p2 : part 44905 2 = true := by decide +kernel
theorem at44905p3 : part 44905 3 = true := by decide +kernel
theorem tested44905 : Done 44905 44906 := one (join at44905p0 at44905p1 at44905p2 at44905p3)
theorem at44906 : job kept 44906 = true := by decide +kernel
theorem tested44906 : Done 44906 44907 := one at44906
theorem at44907 : job kept 44907 = true := by decide +kernel
theorem tested44907 : Done 44907 44908 := one at44907
theorem at44908 : job kept 44908 = true := by decide +kernel
theorem tested44908 : Done 44908 44909 := one at44908
theorem at44909 : batch kept 44909 2 = true := by decide +kernel
theorem tested44909 : Done 44909 44911 := lane at44909
theorem at44911 : job kept 44911 = true := by decide +kernel
theorem tested44911 : Done 44911 44912 := one at44911
theorem at44912 : job kept 44912 = true := by decide +kernel
theorem tested44912 : Done 44912 44913 := one at44912
theorem at44913 : job kept 44913 = true := by decide +kernel
theorem tested44913 : Done 44913 44914 := one at44913
theorem at44914p0 : part 44914 0 = true := by decide +kernel
theorem at44914p1 : part 44914 1 = true := by decide +kernel
theorem at44914p2 : part 44914 2 = true := by decide +kernel
theorem at44914p3 : part 44914 3 = true := by decide +kernel
theorem tested44914 : Done 44914 44915 := one (join at44914p0 at44914p1 at44914p2 at44914p3)
theorem at44915 : job kept 44915 = true := by decide +kernel
theorem tested44915 : Done 44915 44916 := one at44915
theorem at44916p0 : part 44916 0 = true := by decide +kernel
theorem at44916p1 : part 44916 1 = true := by decide +kernel
theorem at44916p2 : part 44916 2 = true := by decide +kernel
theorem at44916p3 : part 44916 3 = true := by decide +kernel
theorem tested44916 : Done 44916 44917 := one (join at44916p0 at44916p1 at44916p2 at44916p3)
theorem at44917 : batch kept 44917 2 = true := by decide +kernel
theorem tested44917 : Done 44917 44919 := lane at44917
theorem at44919 : job kept 44919 = true := by decide +kernel
theorem tested44919 : Done 44919 44920 := one at44919
theorem at44920p0 : part 44920 0 = true := by decide +kernel
theorem at44920p1 : part 44920 1 = true := by decide +kernel
theorem at44920p2 : part 44920 2 = true := by decide +kernel
theorem at44920p3 : part 44920 3 = true := by decide +kernel
theorem tested44920 : Done 44920 44921 := one (join at44920p0 at44920p1 at44920p2 at44920p3)
theorem at44921 : job kept 44921 = true := by decide +kernel
theorem tested44921 : Done 44921 44922 := one at44921
theorem at44922 : batch kept 44922 2 = true := by decide +kernel
theorem tested44922 : Done 44922 44924 := lane at44922
theorem at44924 : job kept 44924 = true := by decide +kernel
theorem tested44924 : Done 44924 44925 := one at44924
theorem at44925 : job kept 44925 = true := by decide +kernel
theorem tested44925 : Done 44925 44926 := one at44925
theorem at44926 : job kept 44926 = true := by decide +kernel
theorem tested44926 : Done 44926 44927 := one at44926
theorem at44927 : job kept 44927 = true := by decide +kernel
theorem tested44927 : Done 44927 44928 := one at44927
theorem at44928 : job kept 44928 = true := by decide +kernel
theorem tested44928 : Done 44928 44929 := one at44928
theorem at44929p0 : part 44929 0 = true := by decide +kernel
theorem at44929p1 : part 44929 1 = true := by decide +kernel
theorem at44929p2 : part 44929 2 = true := by decide +kernel
theorem at44929p3 : part 44929 3 = true := by decide +kernel
theorem tested44929 : Done 44929 44930 := one (join at44929p0 at44929p1 at44929p2 at44929p3)
theorem at44930 : batch kept 44930 2 = true := by decide +kernel
theorem tested44930 : Done 44930 44932 := lane at44930
theorem at44932p0 : part 44932 0 = true := by decide +kernel
theorem at44932p1 : part 44932 1 = true := by decide +kernel
theorem at44932p2 : part 44932 2 = true := by decide +kernel
theorem at44932p3 : part 44932 3 = true := by decide +kernel
theorem tested44932 : Done 44932 44933 := one (join at44932p0 at44932p1 at44932p2 at44932p3)
theorem at44933 : job kept 44933 = true := by decide +kernel
theorem tested44933 : Done 44933 44934 := one at44933
theorem at44934p0 : part 44934 0 = true := by decide +kernel
theorem at44934p1 : part 44934 1 = true := by decide +kernel
theorem at44934p2 : part 44934 2 = true := by decide +kernel
theorem at44934p3 : part 44934 3 = true := by decide +kernel
theorem tested44934 : Done 44934 44935 := one (join at44934p0 at44934p1 at44934p2 at44934p3)
theorem at44935 : job kept 44935 = true := by decide +kernel
theorem tested44935 : Done 44935 44936 := one at44935
theorem at44936 : job kept 44936 = true := by decide +kernel
theorem tested44936 : Done 44936 44937 := one at44936
theorem at44937 : job kept 44937 = true := by decide +kernel
theorem tested44937 : Done 44937 44938 := one at44937
theorem at44938 : job kept 44938 = true := by decide +kernel
theorem tested44938 : Done 44938 44939 := one at44938
theorem at44939 : job kept 44939 = true := by decide +kernel
theorem tested44939 : Done 44939 44940 := one at44939
theorem at44940 : job kept 44940 = true := by decide +kernel
theorem tested44940 : Done 44940 44941 := one at44940
theorem at44941 : job kept 44941 = true := by decide +kernel
theorem tested44941 : Done 44941 44942 := one at44941
theorem at44942 : batch kept 44942 2 = true := by decide +kernel
theorem tested44942 : Done 44942 44944 := lane at44942
theorem at44944p0 : part 44944 0 = true := by decide +kernel
theorem at44944p1 : part 44944 1 = true := by decide +kernel
theorem at44944p2 : part 44944 2 = true := by decide +kernel
theorem at44944p3 : part 44944 3 = true := by decide +kernel
theorem tested44944 : Done 44944 44945 := one (join at44944p0 at44944p1 at44944p2 at44944p3)
theorem at44945 : job kept 44945 = true := by decide +kernel
theorem tested44945 : Done 44945 44946 := one at44945
theorem at44946 : job kept 44946 = true := by decide +kernel
theorem tested44946 : Done 44946 44947 := one at44946
theorem at44947 : batch kept 44947 2 = true := by decide +kernel
theorem tested44947 : Done 44947 44949 := lane at44947
theorem at44949 : job kept 44949 = true := by decide +kernel
theorem tested44949 : Done 44949 44950 := one at44949
theorem at44950 : job kept 44950 = true := by decide +kernel
theorem tested44950 : Done 44950 44951 := one at44950
theorem at44951 : job kept 44951 = true := by decide +kernel
theorem tested44951 : Done 44951 44952 := one at44951
theorem at44952 : job kept 44952 = true := by decide +kernel
theorem tested44952 : Done 44952 44953 := one at44952
theorem at44953p0 : part 44953 0 = true := by decide +kernel
theorem at44953p1 : part 44953 1 = true := by decide +kernel
theorem at44953p2 : part 44953 2 = true := by decide +kernel
theorem at44953p3 : part 44953 3 = true := by decide +kernel
theorem tested44953 : Done 44953 44954 := one (join at44953p0 at44953p1 at44953p2 at44953p3)
theorem at44954 : batch kept 44954 2 = true := by decide +kernel
theorem tested44954 : Done 44954 44956 := lane at44954
theorem at44956p0 : part 44956 0 = true := by decide +kernel
theorem at44956p1 : part 44956 1 = true := by decide +kernel
theorem at44956p2 : part 44956 2 = true := by decide +kernel
theorem at44956p3 : part 44956 3 = true := by decide +kernel
theorem tested44956 : Done 44956 44957 := one (join at44956p0 at44956p1 at44956p2 at44956p3)
theorem at44957 : batch kept 44957 2 = true := by decide +kernel
theorem tested44957 : Done 44957 44959 := lane at44957
theorem at44959 : job kept 44959 = true := by decide +kernel
theorem tested44959 : Done 44959 44960 := one at44959
theorem at44960 : job kept 44960 = true := by decide +kernel
theorem tested44960 : Done 44960 44961 := one at44960
theorem at44961p0 : part 44961 0 = true := by decide +kernel
theorem at44961p1 : part 44961 1 = true := by decide +kernel
theorem at44961p2 : part 44961 2 = true := by decide +kernel
theorem at44961p3 : part 44961 3 = true := by decide +kernel
theorem tested44961 : Done 44961 44962 := one (join at44961p0 at44961p1 at44961p2 at44961p3)
theorem at44962 : job kept 44962 = true := by decide +kernel
theorem tested44962 : Done 44962 44963 := one at44962
theorem at44963 : job kept 44963 = true := by decide +kernel
theorem tested44963 : Done 44963 44964 := one at44963
theorem at44964 : job kept 44964 = true := by decide +kernel
theorem tested44964 : Done 44964 44965 := one at44964
theorem at44965 : job kept 44965 = true := by decide +kernel
theorem tested44965 : Done 44965 44966 := one at44965
theorem at44966 : batch kept 44966 2 = true := by decide +kernel
theorem tested44966 : Done 44966 44968 := lane at44966
theorem at44968 : job kept 44968 = true := by decide +kernel
theorem tested44968 : Done 44968 44969 := one at44968
theorem at44969 : job kept 44969 = true := by decide +kernel
theorem tested44969 : Done 44969 44970 := one at44969
theorem at44970 : job kept 44970 = true := by decide +kernel
theorem tested44970 : Done 44970 44971 := one at44970
theorem at44971 : job kept 44971 = true := by decide +kernel
theorem tested44971 : Done 44971 44972 := one at44971
theorem at44972 : batch kept 44972 2 = true := by decide +kernel
theorem tested44972 : Done 44972 44974 := lane at44972
theorem at44974p0 : part 44974 0 = true := by decide +kernel
theorem at44974p1 : part 44974 1 = true := by decide +kernel
theorem at44974p2 : part 44974 2 = true := by decide +kernel
theorem at44974p3 : part 44974 3 = true := by decide +kernel
theorem tested44974 : Done 44974 44975 := one (join at44974p0 at44974p1 at44974p2 at44974p3)
theorem at44975 : job kept 44975 = true := by decide +kernel
theorem tested44975 : Done 44975 44976 := one at44975
theorem at44976p0 : part 44976 0 = true := by decide +kernel
theorem at44976p1 : part 44976 1 = true := by decide +kernel
theorem at44976p2 : part 44976 2 = true := by decide +kernel
theorem at44976p3 : part 44976 3 = true := by decide +kernel
theorem tested44976 : Done 44976 44977 := one (join at44976p0 at44976p1 at44976p2 at44976p3)
theorem at44977p0 : part 44977 0 = true := by decide +kernel
theorem at44977p1 : part 44977 1 = true := by decide +kernel
theorem at44977p2 : part 44977 2 = true := by decide +kernel
theorem at44977p3 : part 44977 3 = true := by decide +kernel
theorem tested44977 : Done 44977 44978 := one (join at44977p0 at44977p1 at44977p2 at44977p3)
theorem at44978 : batch kept 44978 2 = true := by decide +kernel
theorem tested44978 : Done 44978 44980 := lane at44978
theorem at44980p0 : part 44980 0 = true := by decide +kernel
theorem at44980p1 : part 44980 1 = true := by decide +kernel
theorem at44980p2 : part 44980 2 = true := by decide +kernel
theorem at44980p3 : part 44980 3 = true := by decide +kernel
theorem tested44980 : Done 44980 44981 := one (join at44980p0 at44980p1 at44980p2 at44980p3)
theorem at44981 : batch kept 44981 2 = true := by decide +kernel
theorem tested44981 : Done 44981 44983 := lane at44981
theorem at44983 : job kept 44983 = true := by decide +kernel
theorem tested44983 : Done 44983 44984 := one at44983
theorem at44984 : job kept 44984 = true := by decide +kernel
theorem tested44984 : Done 44984 44985 := one at44984
theorem at44985 : job kept 44985 = true := by decide +kernel
theorem tested44985 : Done 44985 44986 := one at44985
theorem at44986 : job kept 44986 = true := by decide +kernel
theorem tested44986 : Done 44986 44987 := one at44986
theorem at44987 : job kept 44987 = true := by decide +kernel
theorem tested44987 : Done 44987 44988 := one at44987
theorem at44988 : job kept 44988 = true := by decide +kernel
theorem tested44988 : Done 44988 44989 := one at44988
theorem at44989 : job kept 44989 = true := by decide +kernel
theorem tested44989 : Done 44989 44990 := one at44989
theorem at44990 : job kept 44990 = true := by decide +kernel
theorem tested44990 : Done 44990 44991 := one at44990
theorem at44991 : job kept 44991 = true := by decide +kernel
theorem tested44991 : Done 44991 44992 := one at44991
theorem at44992 : job kept 44992 = true := by decide +kernel
theorem tested44992 : Done 44992 44993 := one at44992
theorem at44993 : job kept 44993 = true := by decide +kernel
theorem tested44993 : Done 44993 44994 := one at44993
theorem at44994 : job kept 44994 = true := by decide +kernel
theorem tested44994 : Done 44994 44995 := one at44994
theorem at44995 : job kept 44995 = true := by decide +kernel
theorem tested44995 : Done 44995 44996 := one at44995
theorem at44996 : job kept 44996 = true := by decide +kernel
theorem tested44996 : Done 44996 44997 := one at44996
theorem at44997 : job kept 44997 = true := by decide +kernel
theorem tested44997 : Done 44997 44998 := one at44997
theorem at44998 : job kept 44998 = true := by decide +kernel
theorem tested44998 : Done 44998 44999 := one at44998
theorem at44999 : job kept 44999 = true := by decide +kernel
theorem tested44999 : Done 44999 45000 := one at44999
theorem at45000 : job kept 45000 = true := by decide +kernel
theorem tested45000 : Done 45000 45001 := one at45000
theorem at45001p0 : part 45001 0 = true := by decide +kernel
theorem at45001p1 : part 45001 1 = true := by decide +kernel
theorem at45001p2 : part 45001 2 = true := by decide +kernel
theorem at45001p3 : part 45001 3 = true := by decide +kernel
theorem tested45001 : Done 45001 45002 := one (join at45001p0 at45001p1 at45001p2 at45001p3)
theorem at45002 : batch kept 45002 2 = true := by decide +kernel
theorem tested45002 : Done 45002 45004 := lane at45002
theorem at45004p0 : part 45004 0 = true := by decide +kernel
theorem at45004p1 : part 45004 1 = true := by decide +kernel
theorem at45004p2 : part 45004 2 = true := by decide +kernel
theorem at45004p3 : part 45004 3 = true := by decide +kernel
theorem tested45004 : Done 45004 45005 := one (join at45004p0 at45004p1 at45004p2 at45004p3)
theorem at45005 : job kept 45005 = true := by decide +kernel
theorem tested45005 : Done 45005 45006 := one at45005
theorem at45006 : job kept 45006 = true := by decide +kernel
theorem tested45006 : Done 45006 45007 := one at45006
theorem at45007 : batch kept 45007 2 = true := by decide +kernel
theorem tested45007 : Done 45007 45009 := lane at45007
theorem at45009p0 : part 45009 0 = true := by decide +kernel
theorem at45009p1 : part 45009 1 = true := by decide +kernel
theorem at45009p2 : part 45009 2 = true := by decide +kernel
theorem at45009p3 : part 45009 3 = true := by decide +kernel
theorem tested45009 : Done 45009 45010 := one (join at45009p0 at45009p1 at45009p2 at45009p3)
theorem at45010 : job kept 45010 = true := by decide +kernel
theorem tested45010 : Done 45010 45011 := one at45010
theorem at45011 : job kept 45011 = true := by decide +kernel
theorem tested45011 : Done 45011 45012 := one at45011
theorem at45012 : job kept 45012 = true := by decide +kernel
theorem tested45012 : Done 45012 45013 := one at45012
theorem at45013 : batch kept 45013 2 = true := by decide +kernel
theorem tested45013 : Done 45013 45015 := lane at45013
theorem at45015 : job kept 45015 = true := by decide +kernel
theorem tested45015 : Done 45015 45016 := one at45015
theorem at45016p0 : part 45016 0 = true := by decide +kernel
theorem at45016p1 : part 45016 1 = true := by decide +kernel
theorem at45016p2 : part 45016 2 = true := by decide +kernel
theorem at45016p3 : part 45016 3 = true := by decide +kernel
theorem tested45016 : Done 45016 45017 := one (join at45016p0 at45016p1 at45016p2 at45016p3)
theorem at45017 : job kept 45017 = true := by decide +kernel
theorem tested45017 : Done 45017 45018 := one at45017
theorem at45018 : job kept 45018 = true := by decide +kernel
theorem tested45018 : Done 45018 45019 := one at45018
theorem at45019 : job kept 45019 = true := by decide +kernel
theorem tested45019 : Done 45019 45020 := one at45019
theorem at45020 : batch kept 45020 2 = true := by decide +kernel
theorem tested45020 : Done 45020 45022 := lane at45020
theorem at45022 : job kept 45022 = true := by decide +kernel
theorem tested45022 : Done 45022 45023 := one at45022
theorem at45023 : job kept 45023 = true := by decide +kernel
theorem tested45023 : Done 45023 45024 := one at45023
theorem at45024 : job kept 45024 = true := by decide +kernel
theorem tested45024 : Done 45024 45025 := one at45024
theorem at45025p0 : part 45025 0 = true := by decide +kernel
theorem at45025p1 : part 45025 1 = true := by decide +kernel
theorem at45025p2 : part 45025 2 = true := by decide +kernel
theorem at45025p3 : part 45025 3 = true := by decide +kernel
theorem tested45025 : Done 45025 45026 := one (join at45025p0 at45025p1 at45025p2 at45025p3)
theorem at45026 : batch kept 45026 2 = true := by decide +kernel
theorem tested45026 : Done 45026 45028 := lane at45026
theorem at45028 : job kept 45028 = true := by decide +kernel
theorem tested45028 : Done 45028 45029 := one at45028
theorem at45029 : job kept 45029 = true := by decide +kernel
theorem tested45029 : Done 45029 45030 := one at45029
theorem at45030 : job kept 45030 = true := by decide +kernel
theorem tested45030 : Done 45030 45031 := one at45030
theorem at45031 : job kept 45031 = true := by decide +kernel
theorem tested45031 : Done 45031 45032 := one at45031
theorem at45032 : job kept 45032 = true := by decide +kernel
theorem tested45032 : Done 45032 45033 := one at45032
theorem at45033p0 : part 45033 0 = true := by decide +kernel
theorem at45033p1 : part 45033 1 = true := by decide +kernel
theorem at45033p2 : part 45033 2 = true := by decide +kernel
theorem at45033p3 : part 45033 3 = true := by decide +kernel
theorem tested45033 : Done 45033 45034 := one (join at45033p0 at45033p1 at45033p2 at45033p3)
theorem at45034 : job kept 45034 = true := by decide +kernel
theorem tested45034 : Done 45034 45035 := one at45034
theorem at45035 : job kept 45035 = true := by decide +kernel
theorem tested45035 : Done 45035 45036 := one at45035
theorem at45036 : job kept 45036 = true := by decide +kernel
theorem tested45036 : Done 45036 45037 := one at45036
theorem at45037 : batch kept 45037 2 = true := by decide +kernel
theorem tested45037 : Done 45037 45039 := lane at45037
theorem at45039 : job kept 45039 = true := by decide +kernel
theorem tested45039 : Done 45039 45040 := one at45039
theorem at45040p0 : part 45040 0 = true := by decide +kernel
theorem at45040p1 : part 45040 1 = true := by decide +kernel
theorem at45040p2 : part 45040 2 = true := by decide +kernel
theorem at45040p3 : part 45040 3 = true := by decide +kernel
theorem tested45040 : Done 45040 45041 := one (join at45040p0 at45040p1 at45040p2 at45040p3)
theorem at45041 : job kept 45041 = true := by decide +kernel
theorem tested45041 : Done 45041 45042 := one at45041
theorem at45042 : job kept 45042 = true := by decide +kernel
theorem tested45042 : Done 45042 45043 := one at45042
theorem at45043 : job kept 45043 = true := by decide +kernel
theorem tested45043 : Done 45043 45044 := one at45043
theorem at45044 : job kept 45044 = true := by decide +kernel
theorem tested45044 : Done 45044 45045 := one at45044
theorem at45045 : job kept 45045 = true := by decide +kernel
theorem tested45045 : Done 45045 45046 := one at45045
theorem at45046p0 : part 45046 0 = true := by decide +kernel
theorem at45046p1 : part 45046 1 = true := by decide +kernel
theorem at45046p2 : part 45046 2 = true := by decide +kernel
theorem at45046p3 : part 45046 3 = true := by decide +kernel
theorem tested45046 : Done 45046 45047 := one (join at45046p0 at45046p1 at45046p2 at45046p3)
theorem at45047 : batch kept 45047 2 = true := by decide +kernel
theorem tested45047 : Done 45047 45049 := lane at45047
theorem at45049p0 : part 45049 0 = true := by decide +kernel
theorem at45049p1 : part 45049 1 = true := by decide +kernel
theorem at45049p2 : part 45049 2 = true := by decide +kernel
theorem at45049p3 : part 45049 3 = true := by decide +kernel
theorem tested45049 : Done 45049 45050 := one (join at45049p0 at45049p1 at45049p2 at45049p3)
theorem at45050 : job kept 45050 = true := by decide +kernel
theorem tested45050 : Done 45050 45051 := one at45050
theorem at45051 : job kept 45051 = true := by decide +kernel
theorem tested45051 : Done 45051 45052 := one at45051
theorem at45052 : job kept 45052 = true := by decide +kernel
theorem tested45052 : Done 45052 45053 := one at45052
theorem at45053 : job kept 45053 = true := by decide +kernel
theorem tested45053 : Done 45053 45054 := one at45053
theorem at45054 : job kept 45054 = true := by decide +kernel
theorem tested45054 : Done 45054 45055 := one at45054
theorem at45055 : job kept 45055 = true := by decide +kernel
theorem tested45055 : Done 45055 45056 := one at45055
theorem at45056 : job kept 45056 = true := by decide +kernel
theorem tested45056 : Done 45056 45057 := one at45056
theorem at45057 : job kept 45057 = true := by decide +kernel
theorem tested45057 : Done 45057 45058 := one at45057
theorem at45058 : job kept 45058 = true := by decide +kernel
theorem tested45058 : Done 45058 45059 := one at45058
theorem at45059 : job kept 45059 = true := by decide +kernel
theorem tested45059 : Done 45059 45060 := one at45059
theorem at45060p0 : part 45060 0 = true := by decide +kernel
theorem at45060p1 : part 45060 1 = true := by decide +kernel
theorem at45060p2 : part 45060 2 = true := by decide +kernel
theorem at45060p3 : part 45060 3 = true := by decide +kernel
theorem tested45060 : Done 45060 45061 := one (join at45060p0 at45060p1 at45060p2 at45060p3)
theorem at45061 : job kept 45061 = true := by decide +kernel
theorem tested45061 : Done 45061 45062 := one at45061
theorem at45062 : batch kept 45062 2 = true := by decide +kernel
theorem tested45062 : Done 45062 45064 := lane at45062
theorem at45064p0 : part 45064 0 = true := by decide +kernel
theorem at45064p1 : part 45064 1 = true := by decide +kernel
theorem at45064p2 : part 45064 2 = true := by decide +kernel
theorem at45064p3 : part 45064 3 = true := by decide +kernel
theorem tested45064 : Done 45064 45065 := one (join at45064p0 at45064p1 at45064p2 at45064p3)
theorem at45065 : job kept 45065 = true := by decide +kernel
theorem tested45065 : Done 45065 45066 := one at45065
theorem at45066 : job kept 45066 = true := by decide +kernel
theorem tested45066 : Done 45066 45067 := one at45066
theorem at45067 : job kept 45067 = true := by decide +kernel
theorem tested45067 : Done 45067 45068 := one at45067
theorem at45068 : job kept 45068 = true := by decide +kernel
theorem tested45068 : Done 45068 45069 := one at45068
theorem at45069 : job kept 45069 = true := by decide +kernel
theorem tested45069 : Done 45069 45070 := one at45069
theorem at45070 : job kept 45070 = true := by decide +kernel
theorem tested45070 : Done 45070 45071 := one at45070
theorem at45071 : job kept 45071 = true := by decide +kernel
theorem tested45071 : Done 45071 45072 := one at45071
theorem at45072 : job kept 45072 = true := by decide +kernel
theorem tested45072 : Done 45072 45073 := one at45072
theorem at45073p0 : part 45073 0 = true := by decide +kernel
theorem at45073p1 : part 45073 1 = true := by decide +kernel
theorem at45073p2 : part 45073 2 = true := by decide +kernel
theorem at45073p3 : part 45073 3 = true := by decide +kernel
theorem tested45073 : Done 45073 45074 := one (join at45073p0 at45073p1 at45073p2 at45073p3)

theorem page44865 : Done 44865 45074 :=
  (pair (pair (pair (pair (pair (pair (pair tested44865 tested44866) (pair tested44867 (pair tested44869 tested44870))) (pair (pair tested44871 (pair tested44872 tested44873)) (pair tested44874 (pair tested44875 tested44876)))) (pair (pair (pair tested44877 (pair tested44878 tested44879)) (pair tested44880 (pair tested44881 tested44882))) (pair (pair tested44884 (pair tested44885 tested44886)) (pair tested44887 (pair tested44889 tested44890))))) (pair (pair (pair (pair tested44891 tested44892) (pair tested44893 (pair tested44894 tested44896))) (pair (pair tested44897 (pair tested44898 tested44899)) (pair tested44900 (pair tested44901 tested44902)))) (pair (pair (pair tested44903 (pair tested44904 tested44905)) (pair tested44906 (pair tested44907 tested44908))) (pair (pair tested44909 (pair tested44911 tested44912)) (pair tested44913 (pair tested44914 tested44915)))))) (pair (pair (pair (pair (pair tested44916 tested44917) (pair tested44919 (pair tested44920 tested44921))) (pair (pair tested44922 (pair tested44924 tested44925)) (pair tested44926 (pair tested44927 tested44928)))) (pair (pair (pair tested44929 (pair tested44930 tested44932)) (pair tested44933 (pair tested44934 tested44935))) (pair (pair tested44936 (pair tested44937 tested44938)) (pair tested44939 (pair tested44940 tested44941))))) (pair (pair (pair (pair tested44942 tested44944) (pair tested44945 (pair tested44946 tested44947))) (pair (pair tested44949 (pair tested44950 tested44951)) (pair tested44952 (pair tested44953 tested44954)))) (pair (pair (pair tested44956 (pair tested44957 tested44959)) (pair tested44960 (pair tested44961 tested44962))) (pair (pair tested44963 (pair tested44964 tested44965)) (pair tested44966 (pair tested44968 tested44969))))))) (pair (pair (pair (pair (pair (pair tested44970 tested44971) (pair tested44972 (pair tested44974 tested44975))) (pair (pair tested44976 (pair tested44977 tested44978)) (pair tested44980 (pair tested44981 tested44983)))) (pair (pair (pair tested44984 (pair tested44985 tested44986)) (pair tested44987 (pair tested44988 tested44989))) (pair (pair tested44990 (pair tested44991 tested44992)) (pair tested44993 (pair tested44994 tested44995))))) (pair (pair (pair (pair tested44996 tested44997) (pair tested44998 (pair tested44999 tested45000))) (pair (pair tested45001 (pair tested45002 tested45004)) (pair tested45005 (pair tested45006 tested45007)))) (pair (pair (pair tested45009 (pair tested45010 tested45011)) (pair tested45012 (pair tested45013 tested45015))) (pair (pair tested45016 (pair tested45017 tested45018)) (pair tested45019 (pair tested45020 tested45022)))))) (pair (pair (pair (pair (pair tested45023 tested45024) (pair tested45025 (pair tested45026 tested45028))) (pair (pair tested45029 (pair tested45030 tested45031)) (pair tested45032 (pair tested45033 tested45034)))) (pair (pair (pair tested45035 (pair tested45036 tested45037)) (pair tested45039 (pair tested45040 tested45041))) (pair (pair tested45042 (pair tested45043 tested45044)) (pair tested45045 (pair tested45046 tested45047))))) (pair (pair (pair (pair tested45049 (pair tested45050 tested45051)) (pair tested45052 (pair tested45053 tested45054))) (pair (pair tested45055 (pair tested45056 tested45057)) (pair tested45058 (pair tested45059 tested45060)))) (pair (pair (pair tested45061 (pair tested45062 tested45064)) (pair tested45065 (pair tested45066 tested45067))) (pair (pair tested45068 (pair tested45069 tested45070)) (pair tested45071 (pair tested45072 tested45073))))))))

end A366724.Junco
#print axioms A366724.Junco.page44865
