import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at46970 : job kept 46970 = true := by decide +kernel
theorem tested46970 : Done 46970 46971 := one at46970
theorem at46971 : job kept 46971 = true := by decide +kernel
theorem tested46971 : Done 46971 46972 := one at46971
theorem at46972p0 : part 46972 0 = true := by decide +kernel
theorem at46972p1 : part 46972 1 = true := by decide +kernel
theorem at46972p2 : part 46972 2 = true := by decide +kernel
theorem at46972p3 : part 46972 3 = true := by decide +kernel
theorem tested46972 : Done 46972 46973 := one (join at46972p0 at46972p1 at46972p2 at46972p3)
theorem at46973 : job kept 46973 = true := by decide +kernel
theorem tested46973 : Done 46973 46974 := one at46973
theorem at46974 : job kept 46974 = true := by decide +kernel
theorem tested46974 : Done 46974 46975 := one at46974
theorem at46975 : job kept 46975 = true := by decide +kernel
theorem tested46975 : Done 46975 46976 := one at46975
theorem at46976 : job kept 46976 = true := by decide +kernel
theorem tested46976 : Done 46976 46977 := one at46976
theorem at46977 : job kept 46977 = true := by decide +kernel
theorem tested46977 : Done 46977 46978 := one at46977
theorem at46978 : job kept 46978 = true := by decide +kernel
theorem tested46978 : Done 46978 46979 := one at46978
theorem at46979 : job kept 46979 = true := by decide +kernel
theorem tested46979 : Done 46979 46980 := one at46979
theorem at46980 : job kept 46980 = true := by decide +kernel
theorem tested46980 : Done 46980 46981 := one at46980
theorem at46981 : job kept 46981 = true := by decide +kernel
theorem tested46981 : Done 46981 46982 := one at46981
theorem at46982 : batch kept 46982 2 = true := by decide +kernel
theorem tested46982 : Done 46982 46984 := lane at46982
theorem at46984p0 : part 46984 0 = true := by decide +kernel
theorem at46984p1 : part 46984 1 = true := by decide +kernel
theorem at46984p2 : part 46984 2 = true := by decide +kernel
theorem at46984p3 : part 46984 3 = true := by decide +kernel
theorem tested46984 : Done 46984 46985 := one (join at46984p0 at46984p1 at46984p2 at46984p3)
theorem at46985 : job kept 46985 = true := by decide +kernel
theorem tested46985 : Done 46985 46986 := one at46985
theorem at46986p0 : part 46986 0 = true := by decide +kernel
theorem at46986p1 : part 46986 1 = true := by decide +kernel
theorem at46986p2 : part 46986 2 = true := by decide +kernel
theorem at46986p3 : part 46986 3 = true := by decide +kernel
theorem tested46986 : Done 46986 46987 := one (join at46986p0 at46986p1 at46986p2 at46986p3)
theorem at46987 : batch kept 46987 2 = true := by decide +kernel
theorem tested46987 : Done 46987 46989 := lane at46987
theorem at46989 : job kept 46989 = true := by decide +kernel
theorem tested46989 : Done 46989 46990 := one at46989
theorem at46990p0 : part 46990 0 = true := by decide +kernel
theorem at46990p1 : part 46990 1 = true := by decide +kernel
theorem at46990p2 : part 46990 2 = true := by decide +kernel
theorem at46990p3 : part 46990 3 = true := by decide +kernel
theorem tested46990 : Done 46990 46991 := one (join at46990p0 at46990p1 at46990p2 at46990p3)
theorem at46991 : job kept 46991 = true := by decide +kernel
theorem tested46991 : Done 46991 46992 := one at46991
theorem at46992 : job kept 46992 = true := by decide +kernel
theorem tested46992 : Done 46992 46993 := one at46992
theorem at46993p0 : part 46993 0 = true := by decide +kernel
theorem at46993p1 : part 46993 1 = true := by decide +kernel
theorem at46993p2 : part 46993 2 = true := by decide +kernel
theorem at46993p3 : part 46993 3 = true := by decide +kernel
theorem tested46993 : Done 46993 46994 := one (join at46993p0 at46993p1 at46993p2 at46993p3)
theorem at46994 : batch kept 46994 2 = true := by decide +kernel
theorem tested46994 : Done 46994 46996 := lane at46994
theorem at46996p0 : part 46996 0 = true := by decide +kernel
theorem at46996p1 : part 46996 1 = true := by decide +kernel
theorem at46996p2 : part 46996 2 = true := by decide +kernel
theorem at46996p3 : part 46996 3 = true := by decide +kernel
theorem tested46996 : Done 46996 46997 := one (join at46996p0 at46996p1 at46996p2 at46996p3)
theorem at46997 : batch kept 46997 2 = true := by decide +kernel
theorem tested46997 : Done 46997 46999 := lane at46997
theorem at46999 : job kept 46999 = true := by decide +kernel
theorem tested46999 : Done 46999 47000 := one at46999
theorem at47000 : job kept 47000 = true := by decide +kernel
theorem tested47000 : Done 47000 47001 := one at47000
theorem at47001 : job kept 47001 = true := by decide +kernel
theorem tested47001 : Done 47001 47002 := one at47001
theorem at47002 : job kept 47002 = true := by decide +kernel
theorem tested47002 : Done 47002 47003 := one at47002
theorem at47003 : job kept 47003 = true := by decide +kernel
theorem tested47003 : Done 47003 47004 := one at47003
theorem at47004p0 : part 47004 0 = true := by decide +kernel
theorem at47004p1 : part 47004 1 = true := by decide +kernel
theorem at47004p2 : part 47004 2 = true := by decide +kernel
theorem at47004p3 : part 47004 3 = true := by decide +kernel
theorem tested47004 : Done 47004 47005 := one (join at47004p0 at47004p1 at47004p2 at47004p3)
theorem at47005 : job kept 47005 = true := by decide +kernel
theorem tested47005 : Done 47005 47006 := one at47005
theorem at47006 : batch kept 47006 2 = true := by decide +kernel
theorem tested47006 : Done 47006 47008 := lane at47006
theorem at47008 : job kept 47008 = true := by decide +kernel
theorem tested47008 : Done 47008 47009 := one at47008
theorem at47009 : job kept 47009 = true := by decide +kernel
theorem tested47009 : Done 47009 47010 := one at47009
theorem at47010 : job kept 47010 = true := by decide +kernel
theorem tested47010 : Done 47010 47011 := one at47010
theorem at47011 : job kept 47011 = true := by decide +kernel
theorem tested47011 : Done 47011 47012 := one at47011
theorem at47012 : batch kept 47012 2 = true := by decide +kernel
theorem tested47012 : Done 47012 47014 := lane at47012
theorem at47014p0 : part 47014 0 = true := by decide +kernel
theorem at47014p1 : part 47014 1 = true := by decide +kernel
theorem at47014p2 : part 47014 2 = true := by decide +kernel
theorem at47014p3 : part 47014 3 = true := by decide +kernel
theorem tested47014 : Done 47014 47015 := one (join at47014p0 at47014p1 at47014p2 at47014p3)
theorem at47015 : job kept 47015 = true := by decide +kernel
theorem tested47015 : Done 47015 47016 := one at47015
theorem at47016 : job kept 47016 = true := by decide +kernel
theorem tested47016 : Done 47016 47017 := one at47016
theorem at47017 : job kept 47017 = true := by decide +kernel
theorem tested47017 : Done 47017 47018 := one at47017
theorem at47018 : batch kept 47018 2 = true := by decide +kernel
theorem tested47018 : Done 47018 47020 := lane at47018
theorem at47020p0 : part 47020 0 = true := by decide +kernel
theorem at47020p1 : part 47020 1 = true := by decide +kernel
theorem at47020p2 : part 47020 2 = true := by decide +kernel
theorem at47020p3 : part 47020 3 = true := by decide +kernel
theorem tested47020 : Done 47020 47021 := one (join at47020p0 at47020p1 at47020p2 at47020p3)
theorem at47021 : batch kept 47021 2 = true := by decide +kernel
theorem tested47021 : Done 47021 47023 := lane at47021
theorem at47023 : batch kept 47023 2 = true := by decide +kernel
theorem tested47023 : Done 47023 47025 := lane at47023
theorem at47025p0 : part 47025 0 = true := by decide +kernel
theorem at47025p1 : part 47025 1 = true := by decide +kernel
theorem at47025p2 : part 47025 2 = true := by decide +kernel
theorem at47025p3 : part 47025 3 = true := by decide +kernel
theorem tested47025 : Done 47025 47026 := one (join at47025p0 at47025p1 at47025p2 at47025p3)
theorem at47026 : job kept 47026 = true := by decide +kernel
theorem tested47026 : Done 47026 47027 := one at47026
theorem at47027 : job kept 47027 = true := by decide +kernel
theorem tested47027 : Done 47027 47028 := one at47027
theorem at47028 : job kept 47028 = true := by decide +kernel
theorem tested47028 : Done 47028 47029 := one at47028
theorem at47029 : job kept 47029 = true := by decide +kernel
theorem tested47029 : Done 47029 47030 := one at47029
theorem at47030 : batch kept 47030 2 = true := by decide +kernel
theorem tested47030 : Done 47030 47032 := lane at47030
theorem at47032p0 : part 47032 0 = true := by decide +kernel
theorem at47032p1 : part 47032 1 = true := by decide +kernel
theorem at47032p2 : part 47032 2 = true := by decide +kernel
theorem at47032p3 : part 47032 3 = true := by decide +kernel
theorem tested47032 : Done 47032 47033 := one (join at47032p0 at47032p1 at47032p2 at47032p3)
theorem at47033 : job kept 47033 = true := by decide +kernel
theorem tested47033 : Done 47033 47034 := one at47033
theorem at47034 : job kept 47034 = true := by decide +kernel
theorem tested47034 : Done 47034 47035 := one at47034
theorem at47035 : job kept 47035 = true := by decide +kernel
theorem tested47035 : Done 47035 47036 := one at47035
theorem at47036 : batch kept 47036 2 = true := by decide +kernel
theorem tested47036 : Done 47036 47038 := lane at47036
theorem at47038 : job kept 47038 = true := by decide +kernel
theorem tested47038 : Done 47038 47039 := one at47038
theorem at47039 : job kept 47039 = true := by decide +kernel
theorem tested47039 : Done 47039 47040 := one at47039
theorem at47040 : job kept 47040 = true := by decide +kernel
theorem tested47040 : Done 47040 47041 := one at47040
theorem at47041p0 : part 47041 0 = true := by decide +kernel
theorem at47041p1 : part 47041 1 = true := by decide +kernel
theorem at47041p2 : part 47041 2 = true := by decide +kernel
theorem at47041p3 : part 47041 3 = true := by decide +kernel
theorem tested47041 : Done 47041 47042 := one (join at47041p0 at47041p1 at47041p2 at47041p3)
theorem at47042 : batch kept 47042 2 = true := by decide +kernel
theorem tested47042 : Done 47042 47044 := lane at47042
theorem at47044p0 : part 47044 0 = true := by decide +kernel
theorem at47044p1 : part 47044 1 = true := by decide +kernel
theorem at47044p2 : part 47044 2 = true := by decide +kernel
theorem at47044p3 : part 47044 3 = true := by decide +kernel
theorem tested47044 : Done 47044 47045 := one (join at47044p0 at47044p1 at47044p2 at47044p3)
theorem at47045 : job kept 47045 = true := by decide +kernel
theorem tested47045 : Done 47045 47046 := one at47045
theorem at47046 : job kept 47046 = true := by decide +kernel
theorem tested47046 : Done 47046 47047 := one at47046
theorem at47047 : batch kept 47047 2 = true := by decide +kernel
theorem tested47047 : Done 47047 47049 := lane at47047
theorem at47049p0 : part 47049 0 = true := by decide +kernel
theorem at47049p1 : part 47049 1 = true := by decide +kernel
theorem at47049p2 : part 47049 2 = true := by decide +kernel
theorem at47049p3 : part 47049 3 = true := by decide +kernel
theorem tested47049 : Done 47049 47050 := one (join at47049p0 at47049p1 at47049p2 at47049p3)
theorem at47050 : job kept 47050 = true := by decide +kernel
theorem tested47050 : Done 47050 47051 := one at47050
theorem at47051 : batch kept 47051 2 = true := by decide +kernel
theorem tested47051 : Done 47051 47053 := lane at47051
theorem at47053 : job kept 47053 = true := by decide +kernel
theorem tested47053 : Done 47053 47054 := one at47053
theorem at47054 : batch kept 47054 2 = true := by decide +kernel
theorem tested47054 : Done 47054 47056 := lane at47054
theorem at47056p0 : part 47056 0 = true := by decide +kernel
theorem at47056p1 : part 47056 1 = true := by decide +kernel
theorem at47056p2 : part 47056 2 = true := by decide +kernel
theorem at47056p3 : part 47056 3 = true := by decide +kernel
theorem tested47056 : Done 47056 47057 := one (join at47056p0 at47056p1 at47056p2 at47056p3)
theorem at47057 : batch kept 47057 2 = true := by decide +kernel
theorem tested47057 : Done 47057 47059 := lane at47057
theorem at47059 : job kept 47059 = true := by decide +kernel
theorem tested47059 : Done 47059 47060 := one at47059
theorem at47060 : job kept 47060 = true := by decide +kernel
theorem tested47060 : Done 47060 47061 := one at47060
theorem at47061 : job kept 47061 = true := by decide +kernel
theorem tested47061 : Done 47061 47062 := one at47061
theorem at47062 : job kept 47062 = true := by decide +kernel
theorem tested47062 : Done 47062 47063 := one at47062
theorem at47063 : job kept 47063 = true := by decide +kernel
theorem tested47063 : Done 47063 47064 := one at47063
theorem at47064 : job kept 47064 = true := by decide +kernel
theorem tested47064 : Done 47064 47065 := one at47064
theorem at47065p0 : part 47065 0 = true := by decide +kernel
theorem at47065p1 : part 47065 1 = true := by decide +kernel
theorem at47065p2 : part 47065 2 = true := by decide +kernel
theorem at47065p3 : part 47065 3 = true := by decide +kernel
theorem tested47065 : Done 47065 47066 := one (join at47065p0 at47065p1 at47065p2 at47065p3)
theorem at47066 : batch kept 47066 2 = true := by decide +kernel
theorem tested47066 : Done 47066 47068 := lane at47066
theorem at47068 : job kept 47068 = true := by decide +kernel
theorem tested47068 : Done 47068 47069 := one at47068
theorem at47069 : job kept 47069 = true := by decide +kernel
theorem tested47069 : Done 47069 47070 := one at47069
theorem at47070 : job kept 47070 = true := by decide +kernel
theorem tested47070 : Done 47070 47071 := one at47070
theorem at47071 : job kept 47071 = true := by decide +kernel
theorem tested47071 : Done 47071 47072 := one at47071
theorem at47072 : job kept 47072 = true := by decide +kernel
theorem tested47072 : Done 47072 47073 := one at47072
theorem at47073 : job kept 47073 = true := by decide +kernel
theorem tested47073 : Done 47073 47074 := one at47073
theorem at47074p0 : part 47074 0 = true := by decide +kernel
theorem at47074p1 : part 47074 1 = true := by decide +kernel
theorem at47074p2 : part 47074 2 = true := by decide +kernel
theorem at47074p3 : part 47074 3 = true := by decide +kernel
theorem tested47074 : Done 47074 47075 := one (join at47074p0 at47074p1 at47074p2 at47074p3)
theorem at47075 : job kept 47075 = true := by decide +kernel
theorem tested47075 : Done 47075 47076 := one at47075
theorem at47076p0 : part 47076 0 = true := by decide +kernel
theorem at47076p1 : part 47076 1 = true := by decide +kernel
theorem at47076p2 : part 47076 2 = true := by decide +kernel
theorem at47076p3 : part 47076 3 = true := by decide +kernel
theorem tested47076 : Done 47076 47077 := one (join at47076p0 at47076p1 at47076p2 at47076p3)
theorem at47077 : batch kept 47077 2 = true := by decide +kernel
theorem tested47077 : Done 47077 47079 := lane at47077
theorem at47079 : job kept 47079 = true := by decide +kernel
theorem tested47079 : Done 47079 47080 := one at47079
theorem at47080p0 : part 47080 0 = true := by decide +kernel
theorem at47080p1 : part 47080 1 = true := by decide +kernel
theorem at47080p2 : part 47080 2 = true := by decide +kernel
theorem at47080p3 : part 47080 3 = true := by decide +kernel
theorem tested47080 : Done 47080 47081 := one (join at47080p0 at47080p1 at47080p2 at47080p3)
theorem at47081 : job kept 47081 = true := by decide +kernel
theorem tested47081 : Done 47081 47082 := one at47081
theorem at47082 : job kept 47082 = true := by decide +kernel
theorem tested47082 : Done 47082 47083 := one at47082
theorem at47083 : job kept 47083 = true := by decide +kernel
theorem tested47083 : Done 47083 47084 := one at47083
theorem at47084 : job kept 47084 = true := by decide +kernel
theorem tested47084 : Done 47084 47085 := one at47084
theorem at47085 : job kept 47085 = true := by decide +kernel
theorem tested47085 : Done 47085 47086 := one at47085
theorem at47086 : job kept 47086 = true := by decide +kernel
theorem tested47086 : Done 47086 47087 := one at47086
theorem at47087 : job kept 47087 = true := by decide +kernel
theorem tested47087 : Done 47087 47088 := one at47087
theorem at47088 : job kept 47088 = true := by decide +kernel
theorem tested47088 : Done 47088 47089 := one at47088
theorem at47089p0 : part 47089 0 = true := by decide +kernel
theorem at47089p1 : part 47089 1 = true := by decide +kernel
theorem at47089p2 : part 47089 2 = true := by decide +kernel
theorem at47089p3 : part 47089 3 = true := by decide +kernel
theorem tested47089 : Done 47089 47090 := one (join at47089p0 at47089p1 at47089p2 at47089p3)
theorem at47090 : job kept 47090 = true := by decide +kernel
theorem tested47090 : Done 47090 47091 := one at47090
theorem at47091 : job kept 47091 = true := by decide +kernel
theorem tested47091 : Done 47091 47092 := one at47091
theorem at47092 : job kept 47092 = true := by decide +kernel
theorem tested47092 : Done 47092 47093 := one at47092
theorem at47093 : job kept 47093 = true := by decide +kernel
theorem tested47093 : Done 47093 47094 := one at47093
theorem at47094 : job kept 47094 = true := by decide +kernel
theorem tested47094 : Done 47094 47095 := one at47094
theorem at47095 : job kept 47095 = true := by decide +kernel
theorem tested47095 : Done 47095 47096 := one at47095
theorem at47096 : job kept 47096 = true := by decide +kernel
theorem tested47096 : Done 47096 47097 := one at47096
theorem at47097 : job kept 47097 = true := by decide +kernel
theorem tested47097 : Done 47097 47098 := one at47097
theorem at47098 : job kept 47098 = true := by decide +kernel
theorem tested47098 : Done 47098 47099 := one at47098
theorem at47099 : job kept 47099 = true := by decide +kernel
theorem tested47099 : Done 47099 47100 := one at47099
theorem at47100 : job kept 47100 = true := by decide +kernel
theorem tested47100 : Done 47100 47101 := one at47100
theorem at47101 : job kept 47101 = true := by decide +kernel
theorem tested47101 : Done 47101 47102 := one at47101
theorem at47102 : batch kept 47102 2 = true := by decide +kernel
theorem tested47102 : Done 47102 47104 := lane at47102
theorem at47104p0 : part 47104 0 = true := by decide +kernel
theorem at47104p1 : part 47104 1 = true := by decide +kernel
theorem at47104p2 : part 47104 2 = true := by decide +kernel
theorem at47104p3 : part 47104 3 = true := by decide +kernel
theorem tested47104 : Done 47104 47105 := one (join at47104p0 at47104p1 at47104p2 at47104p3)
theorem at47105 : job kept 47105 = true := by decide +kernel
theorem tested47105 : Done 47105 47106 := one at47105
theorem at47106 : job kept 47106 = true := by decide +kernel
theorem tested47106 : Done 47106 47107 := one at47106
theorem at47107 : batch kept 47107 2 = true := by decide +kernel
theorem tested47107 : Done 47107 47109 := lane at47107
theorem at47109 : job kept 47109 = true := by decide +kernel
theorem tested47109 : Done 47109 47110 := one at47109
theorem at47110 : job kept 47110 = true := by decide +kernel
theorem tested47110 : Done 47110 47111 := one at47110
theorem at47111 : job kept 47111 = true := by decide +kernel
theorem tested47111 : Done 47111 47112 := one at47111
theorem at47112 : job kept 47112 = true := by decide +kernel
theorem tested47112 : Done 47112 47113 := one at47112
theorem at47113 : job kept 47113 = true := by decide +kernel
theorem tested47113 : Done 47113 47114 := one at47113
theorem at47114 : batch kept 47114 2 = true := by decide +kernel
theorem tested47114 : Done 47114 47116 := lane at47114
theorem at47116p0 : part 47116 0 = true := by decide +kernel
theorem at47116p1 : part 47116 1 = true := by decide +kernel
theorem at47116p2 : part 47116 2 = true := by decide +kernel
theorem at47116p3 : part 47116 3 = true := by decide +kernel
theorem tested47116 : Done 47116 47117 := one (join at47116p0 at47116p1 at47116p2 at47116p3)
theorem at47117 : batch kept 47117 2 = true := by decide +kernel
theorem tested47117 : Done 47117 47119 := lane at47117
theorem at47119 : job kept 47119 = true := by decide +kernel
theorem tested47119 : Done 47119 47120 := one at47119
theorem at47120 : job kept 47120 = true := by decide +kernel
theorem tested47120 : Done 47120 47121 := one at47120
theorem at47121p0 : part 47121 0 = true := by decide +kernel
theorem at47121p1 : part 47121 1 = true := by decide +kernel
theorem at47121p2 : part 47121 2 = true := by decide +kernel
theorem at47121p3 : part 47121 3 = true := by decide +kernel
theorem tested47121 : Done 47121 47122 := one (join at47121p0 at47121p1 at47121p2 at47121p3)
theorem at47122 : job kept 47122 = true := by decide +kernel
theorem tested47122 : Done 47122 47123 := one at47122
theorem at47123 : job kept 47123 = true := by decide +kernel
theorem tested47123 : Done 47123 47124 := one at47123
theorem at47124 : job kept 47124 = true := by decide +kernel
theorem tested47124 : Done 47124 47125 := one at47124
theorem at47125 : job kept 47125 = true := by decide +kernel
theorem tested47125 : Done 47125 47126 := one at47125
theorem at47126 : batch kept 47126 2 = true := by decide +kernel
theorem tested47126 : Done 47126 47128 := lane at47126
theorem at47128 : job kept 47128 = true := by decide +kernel
theorem tested47128 : Done 47128 47129 := one at47128
theorem at47129 : job kept 47129 = true := by decide +kernel
theorem tested47129 : Done 47129 47130 := one at47129
theorem at47130 : job kept 47130 = true := by decide +kernel
theorem tested47130 : Done 47130 47131 := one at47130
theorem at47131 : job kept 47131 = true := by decide +kernel
theorem tested47131 : Done 47131 47132 := one at47131
theorem at47132 : batch kept 47132 2 = true := by decide +kernel
theorem tested47132 : Done 47132 47134 := lane at47132
theorem at47134 : job kept 47134 = true := by decide +kernel
theorem tested47134 : Done 47134 47135 := one at47134
theorem at47135 : job kept 47135 = true := by decide +kernel
theorem tested47135 : Done 47135 47136 := one at47135
theorem at47136 : job kept 47136 = true := by decide +kernel
theorem tested47136 : Done 47136 47137 := one at47136
theorem at47137p0 : part 47137 0 = true := by decide +kernel
theorem at47137p1 : part 47137 1 = true := by decide +kernel
theorem at47137p2 : part 47137 2 = true := by decide +kernel
theorem at47137p3 : part 47137 3 = true := by decide +kernel
theorem tested47137 : Done 47137 47138 := one (join at47137p0 at47137p1 at47137p2 at47137p3)
theorem at47138 : job kept 47138 = true := by decide +kernel
theorem tested47138 : Done 47138 47139 := one at47138
theorem at47139 : job kept 47139 = true := by decide +kernel
theorem tested47139 : Done 47139 47140 := one at47139
theorem at47140p0 : part 47140 0 = true := by decide +kernel
theorem at47140p1 : part 47140 1 = true := by decide +kernel
theorem at47140p2 : part 47140 2 = true := by decide +kernel
theorem at47140p3 : part 47140 3 = true := by decide +kernel
theorem tested47140 : Done 47140 47141 := one (join at47140p0 at47140p1 at47140p2 at47140p3)
theorem at47141 : batch kept 47141 2 = true := by decide +kernel
theorem tested47141 : Done 47141 47143 := lane at47141
theorem at47143 : job kept 47143 = true := by decide +kernel
theorem tested47143 : Done 47143 47144 := one at47143
theorem at47144 : job kept 47144 = true := by decide +kernel
theorem tested47144 : Done 47144 47145 := one at47144
theorem at47145 : job kept 47145 = true := by decide +kernel
theorem tested47145 : Done 47145 47146 := one at47145
theorem at47146p0 : part 47146 0 = true := by decide +kernel
theorem at47146p1 : part 47146 1 = true := by decide +kernel
theorem at47146p2 : part 47146 2 = true := by decide +kernel
theorem at47146p3 : part 47146 3 = true := by decide +kernel
theorem tested47146 : Done 47146 47147 := one (join at47146p0 at47146p1 at47146p2 at47146p3)
theorem at47147 : job kept 47147 = true := by decide +kernel
theorem tested47147 : Done 47147 47148 := one at47147
theorem at47148 : job kept 47148 = true := by decide +kernel
theorem tested47148 : Done 47148 47149 := one at47148
theorem at47149 : job kept 47149 = true := by decide +kernel
theorem tested47149 : Done 47149 47150 := one at47149
theorem at47150 : job kept 47150 = true := by decide +kernel
theorem tested47150 : Done 47150 47151 := one at47150
theorem at47151 : job kept 47151 = true := by decide +kernel
theorem tested47151 : Done 47151 47152 := one at47151
theorem at47152 : job kept 47152 = true := by decide +kernel
theorem tested47152 : Done 47152 47153 := one at47152
theorem at47153 : job kept 47153 = true := by decide +kernel
theorem tested47153 : Done 47153 47154 := one at47153
theorem at47154 : job kept 47154 = true := by decide +kernel
theorem tested47154 : Done 47154 47155 := one at47154
theorem at47155 : job kept 47155 = true := by decide +kernel
theorem tested47155 : Done 47155 47156 := one at47155
theorem at47156 : batch kept 47156 2 = true := by decide +kernel
theorem tested47156 : Done 47156 47158 := lane at47156
theorem at47158 : job kept 47158 = true := by decide +kernel
theorem tested47158 : Done 47158 47159 := one at47158
theorem at47159 : job kept 47159 = true := by decide +kernel
theorem tested47159 : Done 47159 47160 := one at47159
theorem at47160 : job kept 47160 = true := by decide +kernel
theorem tested47160 : Done 47160 47161 := one at47160
theorem at47161p0 : part 47161 0 = true := by decide +kernel
theorem at47161p1 : part 47161 1 = true := by decide +kernel
theorem at47161p2 : part 47161 2 = true := by decide +kernel
theorem at47161p3 : part 47161 3 = true := by decide +kernel
theorem tested47161 : Done 47161 47162 := one (join at47161p0 at47161p1 at47161p2 at47161p3)
theorem at47162 : batch kept 47162 2 = true := by decide +kernel
theorem tested47162 : Done 47162 47164 := lane at47162
theorem at47164p0 : part 47164 0 = true := by decide +kernel
theorem at47164p1 : part 47164 1 = true := by decide +kernel
theorem at47164p2 : part 47164 2 = true := by decide +kernel
theorem at47164p3 : part 47164 3 = true := by decide +kernel
theorem tested47164 : Done 47164 47165 := one (join at47164p0 at47164p1 at47164p2 at47164p3)
theorem at47165 : job kept 47165 = true := by decide +kernel
theorem tested47165 : Done 47165 47166 := one at47165
theorem at47166 : job kept 47166 = true := by decide +kernel
theorem tested47166 : Done 47166 47167 := one at47166
theorem at47167 : job kept 47167 = true := by decide +kernel
theorem tested47167 : Done 47167 47168 := one at47167
theorem at47168 : job kept 47168 = true := by decide +kernel
theorem tested47168 : Done 47168 47169 := one at47168
theorem at47169 : job kept 47169 = true := by decide +kernel
theorem tested47169 : Done 47169 47170 := one at47169
theorem at47170 : job kept 47170 = true := by decide +kernel
theorem tested47170 : Done 47170 47171 := one at47170
theorem at47171 : job kept 47171 = true := by decide +kernel
theorem tested47171 : Done 47171 47172 := one at47171
theorem at47172 : job kept 47172 = true := by decide +kernel
theorem tested47172 : Done 47172 47173 := one at47172
theorem at47173 : job kept 47173 = true := by decide +kernel
theorem tested47173 : Done 47173 47174 := one at47173
theorem at47174 : job kept 47174 = true := by decide +kernel
theorem tested47174 : Done 47174 47175 := one at47174
theorem at47175 : job kept 47175 = true := by decide +kernel
theorem tested47175 : Done 47175 47176 := one at47175
theorem at47176p0 : part 47176 0 = true := by decide +kernel
theorem at47176p1 : part 47176 1 = true := by decide +kernel
theorem at47176p2 : part 47176 2 = true := by decide +kernel
theorem at47176p3 : part 47176 3 = true := by decide +kernel
theorem tested47176 : Done 47176 47177 := one (join at47176p0 at47176p1 at47176p2 at47176p3)
theorem at47177 : batch kept 47177 2 = true := by decide +kernel
theorem tested47177 : Done 47177 47179 := lane at47177
theorem at47179 : job kept 47179 = true := by decide +kernel
theorem tested47179 : Done 47179 47180 := one at47179
theorem at47180 : job kept 47180 = true := by decide +kernel
theorem tested47180 : Done 47180 47181 := one at47180
theorem at47181 : job kept 47181 = true := by decide +kernel
theorem tested47181 : Done 47181 47182 := one at47181
theorem at47182 : job kept 47182 = true := by decide +kernel
theorem tested47182 : Done 47182 47183 := one at47182
theorem at47183 : job kept 47183 = true := by decide +kernel
theorem tested47183 : Done 47183 47184 := one at47183
theorem at47184 : job kept 47184 = true := by decide +kernel
theorem tested47184 : Done 47184 47185 := one at47184

theorem page46970 : Done 46970 47185 :=
  (pair (pair (pair (pair (pair (pair (pair tested46970 tested46971) (pair tested46972 (pair tested46973 tested46974))) (pair (pair tested46975 (pair tested46976 tested46977)) (pair tested46978 (pair tested46979 tested46980)))) (pair (pair (pair tested46981 (pair tested46982 tested46984)) (pair tested46985 (pair tested46986 tested46987))) (pair (pair tested46989 (pair tested46990 tested46991)) (pair tested46992 (pair tested46993 tested46994))))) (pair (pair (pair (pair tested46996 tested46997) (pair tested46999 (pair tested47000 tested47001))) (pair (pair tested47002 (pair tested47003 tested47004)) (pair tested47005 (pair tested47006 tested47008)))) (pair (pair (pair tested47009 (pair tested47010 tested47011)) (pair tested47012 (pair tested47014 tested47015))) (pair (pair tested47016 (pair tested47017 tested47018)) (pair tested47020 (pair tested47021 tested47023)))))) (pair (pair (pair (pair (pair tested47025 tested47026) (pair tested47027 (pair tested47028 tested47029))) (pair (pair tested47030 (pair tested47032 tested47033)) (pair tested47034 (pair tested47035 tested47036)))) (pair (pair (pair tested47038 (pair tested47039 tested47040)) (pair tested47041 (pair tested47042 tested47044))) (pair (pair tested47045 (pair tested47046 tested47047)) (pair tested47049 (pair tested47050 tested47051))))) (pair (pair (pair (pair tested47053 (pair tested47054 tested47056)) (pair tested47057 (pair tested47059 tested47060))) (pair (pair tested47061 (pair tested47062 tested47063)) (pair tested47064 (pair tested47065 tested47066)))) (pair (pair (pair tested47068 (pair tested47069 tested47070)) (pair tested47071 (pair tested47072 tested47073))) (pair (pair tested47074 (pair tested47075 tested47076)) (pair tested47077 (pair tested47079 tested47080))))))) (pair (pair (pair (pair (pair (pair tested47081 tested47082) (pair tested47083 (pair tested47084 tested47085))) (pair (pair tested47086 (pair tested47087 tested47088)) (pair tested47089 (pair tested47090 tested47091)))) (pair (pair (pair tested47092 (pair tested47093 tested47094)) (pair tested47095 (pair tested47096 tested47097))) (pair (pair tested47098 (pair tested47099 tested47100)) (pair tested47101 (pair tested47102 tested47104))))) (pair (pair (pair (pair tested47105 (pair tested47106 tested47107)) (pair tested47109 (pair tested47110 tested47111))) (pair (pair tested47112 (pair tested47113 tested47114)) (pair tested47116 (pair tested47117 tested47119)))) (pair (pair (pair tested47120 (pair tested47121 tested47122)) (pair tested47123 (pair tested47124 tested47125))) (pair (pair tested47126 (pair tested47128 tested47129)) (pair tested47130 (pair tested47131 tested47132)))))) (pair (pair (pair (pair (pair tested47134 tested47135) (pair tested47136 (pair tested47137 tested47138))) (pair (pair tested47139 (pair tested47140 tested47141)) (pair tested47143 (pair tested47144 tested47145)))) (pair (pair (pair tested47146 (pair tested47147 tested47148)) (pair tested47149 (pair tested47150 tested47151))) (pair (pair tested47152 (pair tested47153 tested47154)) (pair tested47155 (pair tested47156 tested47158))))) (pair (pair (pair (pair tested47159 (pair tested47160 tested47161)) (pair tested47162 (pair tested47164 tested47165))) (pair (pair tested47166 (pair tested47167 tested47168)) (pair tested47169 (pair tested47170 tested47171)))) (pair (pair (pair tested47172 (pair tested47173 tested47174)) (pair tested47175 (pair tested47176 tested47177))) (pair (pair tested47179 (pair tested47180 tested47181)) (pair tested47182 (pair tested47183 tested47184))))))))

end A366724.Junco
#print axioms A366724.Junco.page46970
