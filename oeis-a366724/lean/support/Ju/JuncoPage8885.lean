import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at8885 : job kept 8885 = true := by decide +kernel
theorem tested8885 : Done 8885 8886 := one at8885
theorem at8886 : job kept 8886 = true := by decide +kernel
theorem tested8886 : Done 8886 8887 := one at8886
theorem at8887 : batch kept 8887 2 = true := by decide +kernel
theorem tested8887 : Done 8887 8889 := lane at8887
theorem at8889p0 : part 8889 0 = true := by decide +kernel
theorem at8889p1 : part 8889 1 = true := by decide +kernel
theorem at8889p2 : part 8889 2 = true := by decide +kernel
theorem at8889p3 : part 8889 3 = true := by decide +kernel
theorem tested8889 : Done 8889 8890 := one (join at8889p0 at8889p1 at8889p2 at8889p3)
theorem at8890 : job kept 8890 = true := by decide +kernel
theorem tested8890 : Done 8890 8891 := one at8890
theorem at8891 : job kept 8891 = true := by decide +kernel
theorem tested8891 : Done 8891 8892 := one at8891
theorem at8892 : job kept 8892 = true := by decide +kernel
theorem tested8892 : Done 8892 8893 := one at8892
theorem at8893 : batch kept 8893 2 = true := by decide +kernel
theorem tested8893 : Done 8893 8895 := lane at8893
theorem at8895 : job kept 8895 = true := by decide +kernel
theorem tested8895 : Done 8895 8896 := one at8895
theorem at8896p0 : part 8896 0 = true := by decide +kernel
theorem at8896p1 : part 8896 1 = true := by decide +kernel
theorem at8896p2 : part 8896 2 = true := by decide +kernel
theorem at8896p3 : part 8896 3 = true := by decide +kernel
theorem tested8896 : Done 8896 8897 := one (join at8896p0 at8896p1 at8896p2 at8896p3)
theorem at8897 : job kept 8897 = true := by decide +kernel
theorem tested8897 : Done 8897 8898 := one at8897
theorem at8898 : job kept 8898 = true := by decide +kernel
theorem tested8898 : Done 8898 8899 := one at8898
theorem at8899 : job kept 8899 = true := by decide +kernel
theorem tested8899 : Done 8899 8900 := one at8899
theorem at8900 : job kept 8900 = true := by decide +kernel
theorem tested8900 : Done 8900 8901 := one at8900
theorem at8901 : job kept 8901 = true := by decide +kernel
theorem tested8901 : Done 8901 8902 := one at8901
theorem at8902 : job kept 8902 = true := by decide +kernel
theorem tested8902 : Done 8902 8903 := one at8902
theorem at8903 : job kept 8903 = true := by decide +kernel
theorem tested8903 : Done 8903 8904 := one at8903
theorem at8904 : job kept 8904 = true := by decide +kernel
theorem tested8904 : Done 8904 8905 := one at8904
theorem at8905p0 : part 8905 0 = true := by decide +kernel
theorem at8905p1 : part 8905 1 = true := by decide +kernel
theorem at8905p2 : part 8905 2 = true := by decide +kernel
theorem at8905p3 : part 8905 3 = true := by decide +kernel
theorem tested8905 : Done 8905 8906 := one (join at8905p0 at8905p1 at8905p2 at8905p3)
theorem at8906 : job kept 8906 = true := by decide +kernel
theorem tested8906 : Done 8906 8907 := one at8906
theorem at8907 : job kept 8907 = true := by decide +kernel
theorem tested8907 : Done 8907 8908 := one at8907
theorem at8908 : job kept 8908 = true := by decide +kernel
theorem tested8908 : Done 8908 8909 := one at8908
theorem at8909 : job kept 8909 = true := by decide +kernel
theorem tested8909 : Done 8909 8910 := one at8909
theorem at8910 : job kept 8910 = true := by decide +kernel
theorem tested8910 : Done 8910 8911 := one at8910
theorem at8911 : job kept 8911 = true := by decide +kernel
theorem tested8911 : Done 8911 8912 := one at8911
theorem at8912 : job kept 8912 = true := by decide +kernel
theorem tested8912 : Done 8912 8913 := one at8912
theorem at8913 : job kept 8913 = true := by decide +kernel
theorem tested8913 : Done 8913 8914 := one at8913
theorem at8914p0 : part 8914 0 = true := by decide +kernel
theorem at8914p1 : part 8914 1 = true := by decide +kernel
theorem at8914p2 : part 8914 2 = true := by decide +kernel
theorem at8914p3 : part 8914 3 = true := by decide +kernel
theorem tested8914 : Done 8914 8915 := one (join at8914p0 at8914p1 at8914p2 at8914p3)
theorem at8915 : job kept 8915 = true := by decide +kernel
theorem tested8915 : Done 8915 8916 := one at8915
theorem at8916p0 : part 8916 0 = true := by decide +kernel
theorem at8916p1 : part 8916 1 = true := by decide +kernel
theorem at8916p2 : part 8916 2 = true := by decide +kernel
theorem at8916p3 : part 8916 3 = true := by decide +kernel
theorem tested8916 : Done 8916 8917 := one (join at8916p0 at8916p1 at8916p2 at8916p3)
theorem at8917 : job kept 8917 = true := by decide +kernel
theorem tested8917 : Done 8917 8918 := one at8917
theorem at8918 : job kept 8918 = true := by decide +kernel
theorem tested8918 : Done 8918 8919 := one at8918
theorem at8919 : job kept 8919 = true := by decide +kernel
theorem tested8919 : Done 8919 8920 := one at8919
theorem at8920p0 : part 8920 0 = true := by decide +kernel
theorem at8920p1 : part 8920 1 = true := by decide +kernel
theorem at8920p2 : part 8920 2 = true := by decide +kernel
theorem at8920p3 : part 8920 3 = true := by decide +kernel
theorem tested8920 : Done 8920 8921 := one (join at8920p0 at8920p1 at8920p2 at8920p3)
theorem at8921 : job kept 8921 = true := by decide +kernel
theorem tested8921 : Done 8921 8922 := one at8921
theorem at8922 : job kept 8922 = true := by decide +kernel
theorem tested8922 : Done 8922 8923 := one at8922
theorem at8923 : job kept 8923 = true := by decide +kernel
theorem tested8923 : Done 8923 8924 := one at8923
theorem at8924 : job kept 8924 = true := by decide +kernel
theorem tested8924 : Done 8924 8925 := one at8924
theorem at8925 : job kept 8925 = true := by decide +kernel
theorem tested8925 : Done 8925 8926 := one at8925
theorem at8926p0 : part 8926 0 = true := by decide +kernel
theorem at8926p1 : part 8926 1 = true := by decide +kernel
theorem at8926p2 : part 8926 2 = true := by decide +kernel
theorem at8926p3 : part 8926 3 = true := by decide +kernel
theorem tested8926 : Done 8926 8927 := one (join at8926p0 at8926p1 at8926p2 at8926p3)
theorem at8927 : job kept 8927 = true := by decide +kernel
theorem tested8927 : Done 8927 8928 := one at8927
theorem at8928 : job kept 8928 = true := by decide +kernel
theorem tested8928 : Done 8928 8929 := one at8928
theorem at8929p0 : part 8929 0 = true := by decide +kernel
theorem at8929p1 : part 8929 1 = true := by decide +kernel
theorem at8929p2 : part 8929 2 = true := by decide +kernel
theorem at8929p3 : part 8929 3 = true := by decide +kernel
theorem tested8929 : Done 8929 8930 := one (join at8929p0 at8929p1 at8929p2 at8929p3)
theorem at8930 : job kept 8930 = true := by decide +kernel
theorem tested8930 : Done 8930 8931 := one at8930
theorem at8931 : job kept 8931 = true := by decide +kernel
theorem tested8931 : Done 8931 8932 := one at8931
theorem at8932 : job kept 8932 = true := by decide +kernel
theorem tested8932 : Done 8932 8933 := one at8932
theorem at8933 : job kept 8933 = true := by decide +kernel
theorem tested8933 : Done 8933 8934 := one at8933
theorem at8934p0 : part 8934 0 = true := by decide +kernel
theorem at8934p1 : part 8934 1 = true := by decide +kernel
theorem at8934p2 : part 8934 2 = true := by decide +kernel
theorem at8934p3 : part 8934 3 = true := by decide +kernel
theorem tested8934 : Done 8934 8935 := one (join at8934p0 at8934p1 at8934p2 at8934p3)
theorem at8935 : job kept 8935 = true := by decide +kernel
theorem tested8935 : Done 8935 8936 := one at8935
theorem at8936 : job kept 8936 = true := by decide +kernel
theorem tested8936 : Done 8936 8937 := one at8936
theorem at8937 : job kept 8937 = true := by decide +kernel
theorem tested8937 : Done 8937 8938 := one at8937
theorem at8938 : job kept 8938 = true := by decide +kernel
theorem tested8938 : Done 8938 8939 := one at8938
theorem at8939 : job kept 8939 = true := by decide +kernel
theorem tested8939 : Done 8939 8940 := one at8939
theorem at8940p0 : part 8940 0 = true := by decide +kernel
theorem at8940p1 : part 8940 1 = true := by decide +kernel
theorem at8940p2 : part 8940 2 = true := by decide +kernel
theorem at8940p3 : part 8940 3 = true := by decide +kernel
theorem tested8940 : Done 8940 8941 := one (join at8940p0 at8940p1 at8940p2 at8940p3)
theorem at8941 : job kept 8941 = true := by decide +kernel
theorem tested8941 : Done 8941 8942 := one at8941
theorem at8942 : batch kept 8942 2 = true := by decide +kernel
theorem tested8942 : Done 8942 8944 := lane at8942
theorem at8944p0 : part 8944 0 = true := by decide +kernel
theorem at8944p1 : part 8944 1 = true := by decide +kernel
theorem at8944p2 : part 8944 2 = true := by decide +kernel
theorem at8944p3 : part 8944 3 = true := by decide +kernel
theorem tested8944 : Done 8944 8945 := one (join at8944p0 at8944p1 at8944p2 at8944p3)
theorem at8945 : job kept 8945 = true := by decide +kernel
theorem tested8945 : Done 8945 8946 := one at8945
theorem at8946 : job kept 8946 = true := by decide +kernel
theorem tested8946 : Done 8946 8947 := one at8946
theorem at8947 : job kept 8947 = true := by decide +kernel
theorem tested8947 : Done 8947 8948 := one at8947
theorem at8948 : job kept 8948 = true := by decide +kernel
theorem tested8948 : Done 8948 8949 := one at8948
theorem at8949 : job kept 8949 = true := by decide +kernel
theorem tested8949 : Done 8949 8950 := one at8949
theorem at8950 : job kept 8950 = true := by decide +kernel
theorem tested8950 : Done 8950 8951 := one at8950
theorem at8951 : job kept 8951 = true := by decide +kernel
theorem tested8951 : Done 8951 8952 := one at8951
theorem at8952 : job kept 8952 = true := by decide +kernel
theorem tested8952 : Done 8952 8953 := one at8952
theorem at8953p0 : part 8953 0 = true := by decide +kernel
theorem at8953p1 : part 8953 1 = true := by decide +kernel
theorem at8953p2 : part 8953 2 = true := by decide +kernel
theorem at8953p3 : part 8953 3 = true := by decide +kernel
theorem tested8953 : Done 8953 8954 := one (join at8953p0 at8953p1 at8953p2 at8953p3)
theorem at8954 : job kept 8954 = true := by decide +kernel
theorem tested8954 : Done 8954 8955 := one at8954
theorem at8955 : job kept 8955 = true := by decide +kernel
theorem tested8955 : Done 8955 8956 := one at8955
theorem at8956p0 : part 8956 0 = true := by decide +kernel
theorem at8956p1 : part 8956 1 = true := by decide +kernel
theorem at8956p2 : part 8956 2 = true := by decide +kernel
theorem at8956p3 : part 8956 3 = true := by decide +kernel
theorem tested8956 : Done 8956 8957 := one (join at8956p0 at8956p1 at8956p2 at8956p3)
theorem at8957 : batch kept 8957 2 = true := by decide +kernel
theorem tested8957 : Done 8957 8959 := lane at8957
theorem at8959 : job kept 8959 = true := by decide +kernel
theorem tested8959 : Done 8959 8960 := one at8959
theorem at8960 : job kept 8960 = true := by decide +kernel
theorem tested8960 : Done 8960 8961 := one at8960
theorem at8961p0 : part 8961 0 = true := by decide +kernel
theorem at8961p1 : part 8961 1 = true := by decide +kernel
theorem at8961p2 : part 8961 2 = true := by decide +kernel
theorem at8961p3 : part 8961 3 = true := by decide +kernel
theorem tested8961 : Done 8961 8962 := one (join at8961p0 at8961p1 at8961p2 at8961p3)
theorem at8962 : job kept 8962 = true := by decide +kernel
theorem tested8962 : Done 8962 8963 := one at8962
theorem at8963 : job kept 8963 = true := by decide +kernel
theorem tested8963 : Done 8963 8964 := one at8963
theorem at8964 : job kept 8964 = true := by decide +kernel
theorem tested8964 : Done 8964 8965 := one at8964
theorem at8965 : job kept 8965 = true := by decide +kernel
theorem tested8965 : Done 8965 8966 := one at8965
theorem at8966 : batch kept 8966 2 = true := by decide +kernel
theorem tested8966 : Done 8966 8968 := lane at8966
theorem at8968p0 : part 8968 0 = true := by decide +kernel
theorem at8968p1 : part 8968 1 = true := by decide +kernel
theorem at8968p2 : part 8968 2 = true := by decide +kernel
theorem at8968p3 : part 8968 3 = true := by decide +kernel
theorem tested8968 : Done 8968 8969 := one (join at8968p0 at8968p1 at8968p2 at8968p3)
theorem at8969 : job kept 8969 = true := by decide +kernel
theorem tested8969 : Done 8969 8970 := one at8969
theorem at8970 : job kept 8970 = true := by decide +kernel
theorem tested8970 : Done 8970 8971 := one at8970
theorem at8971 : job kept 8971 = true := by decide +kernel
theorem tested8971 : Done 8971 8972 := one at8971
theorem at8972 : batch kept 8972 2 = true := by decide +kernel
theorem tested8972 : Done 8972 8974 := lane at8972
theorem at8974p0 : part 8974 0 = true := by decide +kernel
theorem at8974p1 : part 8974 1 = true := by decide +kernel
theorem at8974p2 : part 8974 2 = true := by decide +kernel
theorem at8974p3 : part 8974 3 = true := by decide +kernel
theorem tested8974 : Done 8974 8975 := one (join at8974p0 at8974p1 at8974p2 at8974p3)
theorem at8975 : job kept 8975 = true := by decide +kernel
theorem tested8975 : Done 8975 8976 := one at8975
theorem at8976p0 : part 8976 0 = true := by decide +kernel
theorem at8976p1 : part 8976 1 = true := by decide +kernel
theorem at8976p2 : part 8976 2 = true := by decide +kernel
theorem at8976p3 : part 8976 3 = true := by decide +kernel
theorem tested8976 : Done 8976 8977 := one (join at8976p0 at8976p1 at8976p2 at8976p3)
theorem at8977p0 : part 8977 0 = true := by decide +kernel
theorem at8977p1 : part 8977 1 = true := by decide +kernel
theorem at8977p2 : part 8977 2 = true := by decide +kernel
theorem at8977p3 : part 8977 3 = true := by decide +kernel
theorem tested8977 : Done 8977 8978 := one (join at8977p0 at8977p1 at8977p2 at8977p3)
theorem at8978 : batch kept 8978 2 = true := by decide +kernel
theorem tested8978 : Done 8978 8980 := lane at8978
theorem at8980p0 : part 8980 0 = true := by decide +kernel
theorem at8980p1 : part 8980 1 = true := by decide +kernel
theorem at8980p2 : part 8980 2 = true := by decide +kernel
theorem at8980p3 : part 8980 3 = true := by decide +kernel
theorem tested8980 : Done 8980 8981 := one (join at8980p0 at8980p1 at8980p2 at8980p3)
theorem at8981 : job kept 8981 = true := by decide +kernel
theorem tested8981 : Done 8981 8982 := one at8981
theorem at8982 : job kept 8982 = true := by decide +kernel
theorem tested8982 : Done 8982 8983 := one at8982
theorem at8983 : job kept 8983 = true := by decide +kernel
theorem tested8983 : Done 8983 8984 := one at8983
theorem at8984 : job kept 8984 = true := by decide +kernel
theorem tested8984 : Done 8984 8985 := one at8984
theorem at8985 : job kept 8985 = true := by decide +kernel
theorem tested8985 : Done 8985 8986 := one at8985
theorem at8986p0 : part 8986 0 = true := by decide +kernel
theorem at8986p1 : part 8986 1 = true := by decide +kernel
theorem at8986p2 : part 8986 2 = true := by decide +kernel
theorem at8986p3 : part 8986 3 = true := by decide +kernel
theorem tested8986 : Done 8986 8987 := one (join at8986p0 at8986p1 at8986p2 at8986p3)
theorem at8987 : job kept 8987 = true := by decide +kernel
theorem tested8987 : Done 8987 8988 := one at8987
theorem at8988 : job kept 8988 = true := by decide +kernel
theorem tested8988 : Done 8988 8989 := one at8988
theorem at8989 : job kept 8989 = true := by decide +kernel
theorem tested8989 : Done 8989 8990 := one at8989
theorem at8990 : job kept 8990 = true := by decide +kernel
theorem tested8990 : Done 8990 8991 := one at8990
theorem at8991 : job kept 8991 = true := by decide +kernel
theorem tested8991 : Done 8991 8992 := one at8991
theorem at8992 : job kept 8992 = true := by decide +kernel
theorem tested8992 : Done 8992 8993 := one at8992
theorem at8993 : job kept 8993 = true := by decide +kernel
theorem tested8993 : Done 8993 8994 := one at8993
theorem at8994 : job kept 8994 = true := by decide +kernel
theorem tested8994 : Done 8994 8995 := one at8994
theorem at8995 : job kept 8995 = true := by decide +kernel
theorem tested8995 : Done 8995 8996 := one at8995
theorem at8996 : job kept 8996 = true := by decide +kernel
theorem tested8996 : Done 8996 8997 := one at8996
theorem at8997 : job kept 8997 = true := by decide +kernel
theorem tested8997 : Done 8997 8998 := one at8997
theorem at8998 : job kept 8998 = true := by decide +kernel
theorem tested8998 : Done 8998 8999 := one at8998
theorem at8999 : job kept 8999 = true := by decide +kernel
theorem tested8999 : Done 8999 9000 := one at8999
theorem at9000 : job kept 9000 = true := by decide +kernel
theorem tested9000 : Done 9000 9001 := one at9000
theorem at9001p0 : part 9001 0 = true := by decide +kernel
theorem at9001p1 : part 9001 1 = true := by decide +kernel
theorem at9001p2 : part 9001 2 = true := by decide +kernel
theorem at9001p3 : part 9001 3 = true := by decide +kernel
theorem tested9001 : Done 9001 9002 := one (join at9001p0 at9001p1 at9001p2 at9001p3)
theorem at9002 : batch kept 9002 2 = true := by decide +kernel
theorem tested9002 : Done 9002 9004 := lane at9002
theorem at9004p0 : part 9004 0 = true := by decide +kernel
theorem at9004p1 : part 9004 1 = true := by decide +kernel
theorem at9004p2 : part 9004 2 = true := by decide +kernel
theorem at9004p3 : part 9004 3 = true := by decide +kernel
theorem tested9004 : Done 9004 9005 := one (join at9004p0 at9004p1 at9004p2 at9004p3)
theorem at9005 : job kept 9005 = true := by decide +kernel
theorem tested9005 : Done 9005 9006 := one at9005
theorem at9006 : job kept 9006 = true := by decide +kernel
theorem tested9006 : Done 9006 9007 := one at9006
theorem at9007 : job kept 9007 = true := by decide +kernel
theorem tested9007 : Done 9007 9008 := one at9007
theorem at9008 : job kept 9008 = true := by decide +kernel
theorem tested9008 : Done 9008 9009 := one at9008
theorem at9009p0 : part 9009 0 = true := by decide +kernel
theorem at9009p1 : part 9009 1 = true := by decide +kernel
theorem at9009p2 : part 9009 2 = true := by decide +kernel
theorem at9009p3 : part 9009 3 = true := by decide +kernel
theorem tested9009 : Done 9009 9010 := one (join at9009p0 at9009p1 at9009p2 at9009p3)
theorem at9010p0 : part 9010 0 = true := by decide +kernel
theorem at9010p1 : part 9010 1 = true := by decide +kernel
theorem at9010p2 : part 9010 2 = true := by decide +kernel
theorem at9010p3 : part 9010 3 = true := by decide +kernel
theorem tested9010 : Done 9010 9011 := one (join at9010p0 at9010p1 at9010p2 at9010p3)
theorem at9011 : job kept 9011 = true := by decide +kernel
theorem tested9011 : Done 9011 9012 := one at9011
theorem at9012 : job kept 9012 = true := by decide +kernel
theorem tested9012 : Done 9012 9013 := one at9012
theorem at9013 : batch kept 9013 2 = true := by decide +kernel
theorem tested9013 : Done 9013 9015 := lane at9013
theorem at9015 : job kept 9015 = true := by decide +kernel
theorem tested9015 : Done 9015 9016 := one at9015
theorem at9016p0 : part 9016 0 = true := by decide +kernel
theorem at9016p1 : part 9016 1 = true := by decide +kernel
theorem at9016p2 : part 9016 2 = true := by decide +kernel
theorem at9016p3 : part 9016 3 = true := by decide +kernel
theorem tested9016 : Done 9016 9017 := one (join at9016p0 at9016p1 at9016p2 at9016p3)
theorem at9017 : job kept 9017 = true := by decide +kernel
theorem tested9017 : Done 9017 9018 := one at9017
theorem at9018 : job kept 9018 = true := by decide +kernel
theorem tested9018 : Done 9018 9019 := one at9018
theorem at9019 : job kept 9019 = true := by decide +kernel
theorem tested9019 : Done 9019 9020 := one at9019
theorem at9020 : job kept 9020 = true := by decide +kernel
theorem tested9020 : Done 9020 9021 := one at9020
theorem at9021 : job kept 9021 = true := by decide +kernel
theorem tested9021 : Done 9021 9022 := one at9021
theorem at9022 : job kept 9022 = true := by decide +kernel
theorem tested9022 : Done 9022 9023 := one at9022
theorem at9023 : job kept 9023 = true := by decide +kernel
theorem tested9023 : Done 9023 9024 := one at9023
theorem at9024p0 : part 9024 0 = true := by decide +kernel
theorem at9024p1 : part 9024 1 = true := by decide +kernel
theorem at9024p2 : part 9024 2 = true := by decide +kernel
theorem at9024p3 : part 9024 3 = true := by decide +kernel
theorem tested9024 : Done 9024 9025 := one (join at9024p0 at9024p1 at9024p2 at9024p3)
theorem at9025p0 : part 9025 0 = true := by decide +kernel
theorem at9025p1 : part 9025 1 = true := by decide +kernel
theorem at9025p2 : part 9025 2 = true := by decide +kernel
theorem at9025p3 : part 9025 3 = true := by decide +kernel
theorem tested9025 : Done 9025 9026 := one (join at9025p0 at9025p1 at9025p2 at9025p3)
theorem at9026 : batch kept 9026 2 = true := by decide +kernel
theorem tested9026 : Done 9026 9028 := lane at9026
theorem at9028 : job kept 9028 = true := by decide +kernel
theorem tested9028 : Done 9028 9029 := one at9028
theorem at9029 : job kept 9029 = true := by decide +kernel
theorem tested9029 : Done 9029 9030 := one at9029
theorem at9030 : job kept 9030 = true := by decide +kernel
theorem tested9030 : Done 9030 9031 := one at9030
theorem at9031 : job kept 9031 = true := by decide +kernel
theorem tested9031 : Done 9031 9032 := one at9031
theorem at9032 : job kept 9032 = true := by decide +kernel
theorem tested9032 : Done 9032 9033 := one at9032
theorem at9033 : job kept 9033 = true := by decide +kernel
theorem tested9033 : Done 9033 9034 := one at9033
theorem at9034p0 : part 9034 0 = true := by decide +kernel
theorem at9034p1 : part 9034 1 = true := by decide +kernel
theorem at9034p2 : part 9034 2 = true := by decide +kernel
theorem at9034p3 : part 9034 3 = true := by decide +kernel
theorem tested9034 : Done 9034 9035 := one (join at9034p0 at9034p1 at9034p2 at9034p3)
theorem at9035 : job kept 9035 = true := by decide +kernel
theorem tested9035 : Done 9035 9036 := one at9035
theorem at9036p0 : part 9036 0 = true := by decide +kernel
theorem at9036p1 : part 9036 1 = true := by decide +kernel
theorem at9036p2 : part 9036 2 = true := by decide +kernel
theorem at9036p3 : part 9036 3 = true := by decide +kernel
theorem tested9036 : Done 9036 9037 := one (join at9036p0 at9036p1 at9036p2 at9036p3)
theorem at9037 : batch kept 9037 2 = true := by decide +kernel
theorem tested9037 : Done 9037 9039 := lane at9037
theorem at9039 : job kept 9039 = true := by decide +kernel
theorem tested9039 : Done 9039 9040 := one at9039
theorem at9040p0 : part 9040 0 = true := by decide +kernel
theorem at9040p1 : part 9040 1 = true := by decide +kernel
theorem at9040p2 : part 9040 2 = true := by decide +kernel
theorem at9040p3 : part 9040 3 = true := by decide +kernel
theorem tested9040 : Done 9040 9041 := one (join at9040p0 at9040p1 at9040p2 at9040p3)
theorem at9041 : job kept 9041 = true := by decide +kernel
theorem tested9041 : Done 9041 9042 := one at9041
theorem at9042 : job kept 9042 = true := by decide +kernel
theorem tested9042 : Done 9042 9043 := one at9042
theorem at9043 : job kept 9043 = true := by decide +kernel
theorem tested9043 : Done 9043 9044 := one at9043
theorem at9044 : job kept 9044 = true := by decide +kernel
theorem tested9044 : Done 9044 9045 := one at9044
theorem at9045 : job kept 9045 = true := by decide +kernel
theorem tested9045 : Done 9045 9046 := one at9045
theorem at9046p0 : part 9046 0 = true := by decide +kernel
theorem at9046p1 : part 9046 1 = true := by decide +kernel
theorem at9046p2 : part 9046 2 = true := by decide +kernel
theorem at9046p3 : part 9046 3 = true := by decide +kernel
theorem tested9046 : Done 9046 9047 := one (join at9046p0 at9046p1 at9046p2 at9046p3)
theorem at9047 : batch kept 9047 2 = true := by decide +kernel
theorem tested9047 : Done 9047 9049 := lane at9047
theorem at9049p0 : part 9049 0 = true := by decide +kernel
theorem at9049p1 : part 9049 1 = true := by decide +kernel
theorem at9049p2 : part 9049 2 = true := by decide +kernel
theorem at9049p3 : part 9049 3 = true := by decide +kernel
theorem tested9049 : Done 9049 9050 := one (join at9049p0 at9049p1 at9049p2 at9049p3)
theorem at9050 : job kept 9050 = true := by decide +kernel
theorem tested9050 : Done 9050 9051 := one at9050
theorem at9051 : job kept 9051 = true := by decide +kernel
theorem tested9051 : Done 9051 9052 := one at9051
theorem at9052p0 : part 9052 0 = true := by decide +kernel
theorem at9052p1 : part 9052 1 = true := by decide +kernel
theorem at9052p2 : part 9052 2 = true := by decide +kernel
theorem at9052p3 : part 9052 3 = true := by decide +kernel
theorem tested9052 : Done 9052 9053 := one (join at9052p0 at9052p1 at9052p2 at9052p3)
theorem at9053 : job kept 9053 = true := by decide +kernel
theorem tested9053 : Done 9053 9054 := one at9053
theorem at9054 : job kept 9054 = true := by decide +kernel
theorem tested9054 : Done 9054 9055 := one at9054
theorem at9055 : job kept 9055 = true := by decide +kernel
theorem tested9055 : Done 9055 9056 := one at9055
theorem at9056 : job kept 9056 = true := by decide +kernel
theorem tested9056 : Done 9056 9057 := one at9056
theorem at9057p0 : part 9057 0 = true := by decide +kernel
theorem at9057p1 : part 9057 1 = true := by decide +kernel
theorem at9057p2 : part 9057 2 = true := by decide +kernel
theorem at9057p3 : part 9057 3 = true := by decide +kernel
theorem tested9057 : Done 9057 9058 := one (join at9057p0 at9057p1 at9057p2 at9057p3)
theorem at9058 : job kept 9058 = true := by decide +kernel
theorem tested9058 : Done 9058 9059 := one at9058
theorem at9059 : job kept 9059 = true := by decide +kernel
theorem tested9059 : Done 9059 9060 := one at9059
theorem at9060p0 : part 9060 0 = true := by decide +kernel
theorem at9060p1 : part 9060 1 = true := by decide +kernel
theorem at9060p2 : part 9060 2 = true := by decide +kernel
theorem at9060p3 : part 9060 3 = true := by decide +kernel
theorem tested9060 : Done 9060 9061 := one (join at9060p0 at9060p1 at9060p2 at9060p3)

theorem page8885 : Done 8885 9061 :=
  (pair (pair (pair (pair (pair (pair (pair tested8885 tested8886) (pair tested8887 (pair tested8889 tested8890))) (pair (pair tested8891 tested8892) (pair tested8893 (pair tested8895 tested8896)))) (pair (pair (pair tested8897 tested8898) (pair tested8899 (pair tested8900 tested8901))) (pair (pair tested8902 tested8903) (pair tested8904 (pair tested8905 tested8906))))) (pair (pair (pair (pair tested8907 tested8908) (pair tested8909 (pair tested8910 tested8911))) (pair (pair tested8912 tested8913) (pair tested8914 (pair tested8915 tested8916)))) (pair (pair (pair tested8917 tested8918) (pair tested8919 (pair tested8920 tested8921))) (pair (pair tested8922 (pair tested8923 tested8924)) (pair tested8925 (pair tested8926 tested8927)))))) (pair (pair (pair (pair (pair tested8928 tested8929) (pair tested8930 (pair tested8931 tested8932))) (pair (pair tested8933 tested8934) (pair tested8935 (pair tested8936 tested8937)))) (pair (pair (pair tested8938 tested8939) (pair tested8940 (pair tested8941 tested8942))) (pair (pair tested8944 tested8945) (pair tested8946 (pair tested8947 tested8948))))) (pair (pair (pair (pair tested8949 tested8950) (pair tested8951 (pair tested8952 tested8953))) (pair (pair tested8954 tested8955) (pair tested8956 (pair tested8957 tested8959)))) (pair (pair (pair tested8960 tested8961) (pair tested8962 (pair tested8963 tested8964))) (pair (pair tested8965 (pair tested8966 tested8968)) (pair tested8969 (pair tested8970 tested8971))))))) (pair (pair (pair (pair (pair (pair tested8972 tested8974) (pair tested8975 (pair tested8976 tested8977))) (pair (pair tested8978 tested8980) (pair tested8981 (pair tested8982 tested8983)))) (pair (pair (pair tested8984 tested8985) (pair tested8986 (pair tested8987 tested8988))) (pair (pair tested8989 tested8990) (pair tested8991 (pair tested8992 tested8993))))) (pair (pair (pair (pair tested8994 tested8995) (pair tested8996 (pair tested8997 tested8998))) (pair (pair tested8999 tested9000) (pair tested9001 (pair tested9002 tested9004)))) (pair (pair (pair tested9005 tested9006) (pair tested9007 (pair tested9008 tested9009))) (pair (pair tested9010 (pair tested9011 tested9012)) (pair tested9013 (pair tested9015 tested9016)))))) (pair (pair (pair (pair (pair tested9017 tested9018) (pair tested9019 (pair tested9020 tested9021))) (pair (pair tested9022 tested9023) (pair tested9024 (pair tested9025 tested9026)))) (pair (pair (pair tested9028 tested9029) (pair tested9030 (pair tested9031 tested9032))) (pair (pair tested9033 tested9034) (pair tested9035 (pair tested9036 tested9037))))) (pair (pair (pair (pair tested9039 tested9040) (pair tested9041 (pair tested9042 tested9043))) (pair (pair tested9044 tested9045) (pair tested9046 (pair tested9047 tested9049)))) (pair (pair (pair tested9050 tested9051) (pair tested9052 (pair tested9053 tested9054))) (pair (pair tested9055 (pair tested9056 tested9057)) (pair tested9058 (pair tested9059 tested9060))))))))

end A366724.Junco
#print axioms A366724.Junco.page8885
