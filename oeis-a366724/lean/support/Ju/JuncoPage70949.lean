import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at70949 : batch kept 70949 2 = true := by decide +kernel
theorem tested70949 : Done 70949 70951 := lane at70949
theorem at70951 : job kept 70951 = true := by decide +kernel
theorem tested70951 : Done 70951 70952 := one at70951
theorem at70952 : job kept 70952 = true := by decide +kernel
theorem tested70952 : Done 70952 70953 := one at70952
theorem at70953 : job kept 70953 = true := by decide +kernel
theorem tested70953 : Done 70953 70954 := one at70953
theorem at70954p0 : part 70954 0 = true := by decide +kernel
theorem at70954p1 : part 70954 1 = true := by decide +kernel
theorem at70954p2 : part 70954 2 = true := by decide +kernel
theorem at70954p3 : part 70954 3 = true := by decide +kernel
theorem tested70954 : Done 70954 70955 := one (join at70954p0 at70954p1 at70954p2 at70954p3)
theorem at70955 : job kept 70955 = true := by decide +kernel
theorem tested70955 : Done 70955 70956 := one at70955
theorem at70956 : job kept 70956 = true := by decide +kernel
theorem tested70956 : Done 70956 70957 := one at70956
theorem at70957 : batch kept 70957 3 = true := by decide +kernel
theorem tested70957 : Done 70957 70960 := lane at70957
theorem at70960p0 : part 70960 0 = true := by decide +kernel
theorem at70960p1 : part 70960 1 = true := by decide +kernel
theorem at70960p2 : part 70960 2 = true := by decide +kernel
theorem at70960p3 : part 70960 3 = true := by decide +kernel
theorem tested70960 : Done 70960 70961 := one (join at70960p0 at70960p1 at70960p2 at70960p3)
theorem at70961 : job kept 70961 = true := by decide +kernel
theorem tested70961 : Done 70961 70962 := one at70961
theorem at70962 : batch kept 70962 2 = true := by decide +kernel
theorem tested70962 : Done 70962 70964 := lane at70962
theorem at70964 : batch kept 70964 2 = true := by decide +kernel
theorem tested70964 : Done 70964 70966 := lane at70964
theorem at70966 : job kept 70966 = true := by decide +kernel
theorem tested70966 : Done 70966 70967 := one at70966
theorem at70967 : batch kept 70967 2 = true := by decide +kernel
theorem tested70967 : Done 70967 70969 := lane at70967
theorem at70969p0 : part 70969 0 = true := by decide +kernel
theorem at70969p1 : part 70969 1 = true := by decide +kernel
theorem at70969p2 : part 70969 2 = true := by decide +kernel
theorem at70969p3 : part 70969 3 = true := by decide +kernel
theorem tested70969 : Done 70969 70970 := one (join at70969p0 at70969p1 at70969p2 at70969p3)
theorem at70970 : batch kept 70970 2 = true := by decide +kernel
theorem tested70970 : Done 70970 70972 := lane at70970
theorem at70972 : job kept 70972 = true := by decide +kernel
theorem tested70972 : Done 70972 70973 := one at70972
theorem at70973 : job kept 70973 = true := by decide +kernel
theorem tested70973 : Done 70973 70974 := one at70973
theorem at70974 : job kept 70974 = true := by decide +kernel
theorem tested70974 : Done 70974 70975 := one at70974
theorem at70975 : job kept 70975 = true := by decide +kernel
theorem tested70975 : Done 70975 70976 := one at70975
theorem at70976 : batch kept 70976 2 = true := by decide +kernel
theorem tested70976 : Done 70976 70978 := lane at70976
theorem at70978 : batch kept 70978 2 = true := by decide +kernel
theorem tested70978 : Done 70978 70980 := lane at70978
theorem at70980 : job kept 70980 = true := by decide +kernel
theorem tested70980 : Done 70980 70981 := one at70980
theorem at70981 : job kept 70981 = true := by decide +kernel
theorem tested70981 : Done 70981 70982 := one at70981
theorem at70982 : batch kept 70982 2 = true := by decide +kernel
theorem tested70982 : Done 70982 70984 := lane at70982
theorem at70984 : job kept 70984 = true := by decide +kernel
theorem tested70984 : Done 70984 70985 := one at70984
theorem at70985 : job kept 70985 = true := by decide +kernel
theorem tested70985 : Done 70985 70986 := one at70985
theorem at70986 : job kept 70986 = true := by decide +kernel
theorem tested70986 : Done 70986 70987 := one at70986
theorem at70987 : batch kept 70987 2 = true := by decide +kernel
theorem tested70987 : Done 70987 70989 := lane at70987
theorem at70989 : job kept 70989 = true := by decide +kernel
theorem tested70989 : Done 70989 70990 := one at70989
theorem at70990 : job kept 70990 = true := by decide +kernel
theorem tested70990 : Done 70990 70991 := one at70990
theorem at70991 : batch kept 70991 2 = true := by decide +kernel
theorem tested70991 : Done 70991 70993 := lane at70991
theorem at70993p0 : part 70993 0 = true := by decide +kernel
theorem at70993p1 : part 70993 1 = true := by decide +kernel
theorem at70993p2 : part 70993 2 = true := by decide +kernel
theorem at70993p3 : part 70993 3 = true := by decide +kernel
theorem tested70993 : Done 70993 70994 := one (join at70993p0 at70993p1 at70993p2 at70993p3)
theorem at70994 : batch kept 70994 2 = true := by decide +kernel
theorem tested70994 : Done 70994 70996 := lane at70994
theorem at70996p0 : part 70996 0 = true := by decide +kernel
theorem at70996p1 : part 70996 1 = true := by decide +kernel
theorem at70996p2 : part 70996 2 = true := by decide +kernel
theorem at70996p3 : part 70996 3 = true := by decide +kernel
theorem tested70996 : Done 70996 70997 := one (join at70996p0 at70996p1 at70996p2 at70996p3)
theorem at70997 : batch kept 70997 2 = true := by decide +kernel
theorem tested70997 : Done 70997 70999 := lane at70997
theorem at70999 : job kept 70999 = true := by decide +kernel
theorem tested70999 : Done 70999 71000 := one at70999
theorem at71000 : job kept 71000 = true := by decide +kernel
theorem tested71000 : Done 71000 71001 := one at71000
theorem at71001 : job kept 71001 = true := by decide +kernel
theorem tested71001 : Done 71001 71002 := one at71001
theorem at71002 : job kept 71002 = true := by decide +kernel
theorem tested71002 : Done 71002 71003 := one at71002
theorem at71003 : job kept 71003 = true := by decide +kernel
theorem tested71003 : Done 71003 71004 := one at71003
theorem at71004 : job kept 71004 = true := by decide +kernel
theorem tested71004 : Done 71004 71005 := one at71004
theorem at71005 : batch kept 71005 2 = true := by decide +kernel
theorem tested71005 : Done 71005 71007 := lane at71005
theorem at71007 : job kept 71007 = true := by decide +kernel
theorem tested71007 : Done 71007 71008 := one at71007
theorem at71008 : job kept 71008 = true := by decide +kernel
theorem tested71008 : Done 71008 71009 := one at71008
theorem at71009 : job kept 71009 = true := by decide +kernel
theorem tested71009 : Done 71009 71010 := one at71009
theorem at71010 : job kept 71010 = true := by decide +kernel
theorem tested71010 : Done 71010 71011 := one at71010
theorem at71011 : batch kept 71011 3 = true := by decide +kernel
theorem tested71011 : Done 71011 71014 := lane at71011
theorem at71014p0 : part 71014 0 = true := by decide +kernel
theorem at71014p1 : part 71014 1 = true := by decide +kernel
theorem at71014p2 : part 71014 2 = true := by decide +kernel
theorem at71014p3 : part 71014 3 = true := by decide +kernel
theorem tested71014 : Done 71014 71015 := one (join at71014p0 at71014p1 at71014p2 at71014p3)
theorem at71015 : job kept 71015 = true := by decide +kernel
theorem tested71015 : Done 71015 71016 := one at71015
theorem at71016p0 : part 71016 0 = true := by decide +kernel
theorem at71016p1 : part 71016 1 = true := by decide +kernel
theorem at71016p2 : part 71016 2 = true := by decide +kernel
theorem at71016p3 : part 71016 3 = true := by decide +kernel
theorem tested71016 : Done 71016 71017 := one (join at71016p0 at71016p1 at71016p2 at71016p3)
theorem at71017p0 : part 71017 0 = true := by decide +kernel
theorem at71017p1 : part 71017 1 = true := by decide +kernel
theorem at71017p2 : part 71017 2 = true := by decide +kernel
theorem at71017p3 : part 71017 3 = true := by decide +kernel
theorem tested71017 : Done 71017 71018 := one (join at71017p0 at71017p1 at71017p2 at71017p3)
theorem at71018 : batch kept 71018 2 = true := by decide +kernel
theorem tested71018 : Done 71018 71020 := lane at71018
theorem at71020 : job kept 71020 = true := by decide +kernel
theorem tested71020 : Done 71020 71021 := one at71020
theorem at71021 : batch kept 71021 2 = true := by decide +kernel
theorem tested71021 : Done 71021 71023 := lane at71021
theorem at71023 : job kept 71023 = true := by decide +kernel
theorem tested71023 : Done 71023 71024 := one at71023
theorem at71024 : job kept 71024 = true := by decide +kernel
theorem tested71024 : Done 71024 71025 := one at71024
theorem at71025 : job kept 71025 = true := by decide +kernel
theorem tested71025 : Done 71025 71026 := one at71025
theorem at71026 : job kept 71026 = true := by decide +kernel
theorem tested71026 : Done 71026 71027 := one at71026
theorem at71027 : batch kept 71027 2 = true := by decide +kernel
theorem tested71027 : Done 71027 71029 := lane at71027
theorem at71029 : batch kept 71029 2 = true := by decide +kernel
theorem tested71029 : Done 71029 71031 := lane at71029
theorem at71031 : job kept 71031 = true := by decide +kernel
theorem tested71031 : Done 71031 71032 := one at71031
theorem at71032 : job kept 71032 = true := by decide +kernel
theorem tested71032 : Done 71032 71033 := one at71032
theorem at71033 : job kept 71033 = true := by decide +kernel
theorem tested71033 : Done 71033 71034 := one at71033
theorem at71034 : job kept 71034 = true := by decide +kernel
theorem tested71034 : Done 71034 71035 := one at71034
theorem at71035 : job kept 71035 = true := by decide +kernel
theorem tested71035 : Done 71035 71036 := one at71035
theorem at71036 : batch kept 71036 2 = true := by decide +kernel
theorem tested71036 : Done 71036 71038 := lane at71036
theorem at71038 : job kept 71038 = true := by decide +kernel
theorem tested71038 : Done 71038 71039 := one at71038
theorem at71039 : batch kept 71039 2 = true := by decide +kernel
theorem tested71039 : Done 71039 71041 := lane at71039
theorem at71041p0 : part 71041 0 = true := by decide +kernel
theorem at71041p1 : part 71041 1 = true := by decide +kernel
theorem at71041p2 : part 71041 2 = true := by decide +kernel
theorem at71041p3 : part 71041 3 = true := by decide +kernel
theorem tested71041 : Done 71041 71042 := one (join at71041p0 at71041p1 at71041p2 at71041p3)
theorem at71042 : batch kept 71042 2 = true := by decide +kernel
theorem tested71042 : Done 71042 71044 := lane at71042
theorem at71044p0 : part 71044 0 = true := by decide +kernel
theorem at71044p1 : part 71044 1 = true := by decide +kernel
theorem at71044p2 : part 71044 2 = true := by decide +kernel
theorem at71044p3 : part 71044 3 = true := by decide +kernel
theorem tested71044 : Done 71044 71045 := one (join at71044p0 at71044p1 at71044p2 at71044p3)
theorem at71045 : batch kept 71045 2 = true := by decide +kernel
theorem tested71045 : Done 71045 71047 := lane at71045
theorem at71047 : batch kept 71047 2 = true := by decide +kernel
theorem tested71047 : Done 71047 71049 := lane at71047
theorem at71049p0 : part 71049 0 = true := by decide +kernel
theorem at71049p1 : part 71049 1 = true := by decide +kernel
theorem at71049p2 : part 71049 2 = true := by decide +kernel
theorem at71049p3 : part 71049 3 = true := by decide +kernel
theorem tested71049 : Done 71049 71050 := one (join at71049p0 at71049p1 at71049p2 at71049p3)
theorem at71050 : job kept 71050 = true := by decide +kernel
theorem tested71050 : Done 71050 71051 := one at71050
theorem at71051 : job kept 71051 = true := by decide +kernel
theorem tested71051 : Done 71051 71052 := one at71051
theorem at71052 : job kept 71052 = true := by decide +kernel
theorem tested71052 : Done 71052 71053 := one at71052
theorem at71053 : batch kept 71053 3 = true := by decide +kernel
theorem tested71053 : Done 71053 71056 := lane at71053
theorem at71056p0 : part 71056 0 = true := by decide +kernel
theorem at71056p1 : part 71056 1 = true := by decide +kernel
theorem at71056p2 : part 71056 2 = true := by decide +kernel
theorem at71056p3 : part 71056 3 = true := by decide +kernel
theorem tested71056 : Done 71056 71057 := one (join at71056p0 at71056p1 at71056p2 at71056p3)
theorem at71057 : batch kept 71057 2 = true := by decide +kernel
theorem tested71057 : Done 71057 71059 := lane at71057
theorem at71059 : job kept 71059 = true := by decide +kernel
theorem tested71059 : Done 71059 71060 := one at71059
theorem at71060 : batch kept 71060 2 = true := by decide +kernel
theorem tested71060 : Done 71060 71062 := lane at71060
theorem at71062 : batch kept 71062 2 = true := by decide +kernel
theorem tested71062 : Done 71062 71064 := lane at71062
theorem at71064 : job kept 71064 = true := by decide +kernel
theorem tested71064 : Done 71064 71065 := one at71064
theorem at71065p0 : part 71065 0 = true := by decide +kernel
theorem at71065p1 : part 71065 1 = true := by decide +kernel
theorem at71065p2 : part 71065 2 = true := by decide +kernel
theorem at71065p3 : part 71065 3 = true := by decide +kernel
theorem tested71065 : Done 71065 71066 := one (join at71065p0 at71065p1 at71065p2 at71065p3)
theorem at71066 : batch kept 71066 2 = true := by decide +kernel
theorem tested71066 : Done 71066 71068 := lane at71066
theorem at71068 : job kept 71068 = true := by decide +kernel
theorem tested71068 : Done 71068 71069 := one at71068
theorem at71069 : job kept 71069 = true := by decide +kernel
theorem tested71069 : Done 71069 71070 := one at71069
theorem at71070 : job kept 71070 = true := by decide +kernel
theorem tested71070 : Done 71070 71071 := one at71070
theorem at71071 : batch kept 71071 2 = true := by decide +kernel
theorem tested71071 : Done 71071 71073 := lane at71071
theorem at71073 : job kept 71073 = true := by decide +kernel
theorem tested71073 : Done 71073 71074 := one at71073
theorem at71074 : job kept 71074 = true := by decide +kernel
theorem tested71074 : Done 71074 71075 := one at71074
theorem at71075 : job kept 71075 = true := by decide +kernel
theorem tested71075 : Done 71075 71076 := one at71075
theorem at71076 : job kept 71076 = true := by decide +kernel
theorem tested71076 : Done 71076 71077 := one at71076
theorem at71077 : batch kept 71077 2 = true := by decide +kernel
theorem tested71077 : Done 71077 71079 := lane at71077
theorem at71079 : job kept 71079 = true := by decide +kernel
theorem tested71079 : Done 71079 71080 := one at71079
theorem at71080p0 : part 71080 0 = true := by decide +kernel
theorem at71080p1 : part 71080 1 = true := by decide +kernel
theorem at71080p2 : part 71080 2 = true := by decide +kernel
theorem at71080p3 : part 71080 3 = true := by decide +kernel
theorem tested71080 : Done 71080 71081 := one (join at71080p0 at71080p1 at71080p2 at71080p3)
theorem at71081 : batch kept 71081 2 = true := by decide +kernel
theorem tested71081 : Done 71081 71083 := lane at71081
theorem at71083 : batch kept 71083 2 = true := by decide +kernel
theorem tested71083 : Done 71083 71085 := lane at71083
theorem at71085 : job kept 71085 = true := by decide +kernel
theorem tested71085 : Done 71085 71086 := one at71085
theorem at71086p0 : part 71086 0 = true := by decide +kernel
theorem at71086p1 : part 71086 1 = true := by decide +kernel
theorem at71086p2 : part 71086 2 = true := by decide +kernel
theorem at71086p3 : part 71086 3 = true := by decide +kernel
theorem tested71086 : Done 71086 71087 := one (join at71086p0 at71086p1 at71086p2 at71086p3)
theorem at71087 : batch kept 71087 2 = true := by decide +kernel
theorem tested71087 : Done 71087 71089 := lane at71087
theorem at71089p0 : part 71089 0 = true := by decide +kernel
theorem at71089p1 : part 71089 1 = true := by decide +kernel
theorem at71089p2 : part 71089 2 = true := by decide +kernel
theorem at71089p3 : part 71089 3 = true := by decide +kernel
theorem tested71089 : Done 71089 71090 := one (join at71089p0 at71089p1 at71089p2 at71089p3)
theorem at71090 : batch kept 71090 2 = true := by decide +kernel
theorem tested71090 : Done 71090 71092 := lane at71090
theorem at71092 : job kept 71092 = true := by decide +kernel
theorem tested71092 : Done 71092 71093 := one at71092
theorem at71093 : job kept 71093 = true := by decide +kernel
theorem tested71093 : Done 71093 71094 := one at71093
theorem at71094 : job kept 71094 = true := by decide +kernel
theorem tested71094 : Done 71094 71095 := one at71094
theorem at71095 : batch kept 71095 2 = true := by decide +kernel
theorem tested71095 : Done 71095 71097 := lane at71095
theorem at71097 : job kept 71097 = true := by decide +kernel
theorem tested71097 : Done 71097 71098 := one at71097
theorem at71098 : job kept 71098 = true := by decide +kernel
theorem tested71098 : Done 71098 71099 := one at71098
theorem at71099 : job kept 71099 = true := by decide +kernel
theorem tested71099 : Done 71099 71100 := one at71099
theorem at71100 : job kept 71100 = true := by decide +kernel
theorem tested71100 : Done 71100 71101 := one at71100
theorem at71101 : job kept 71101 = true := by decide +kernel
theorem tested71101 : Done 71101 71102 := one at71101
theorem at71102 : batch kept 71102 2 = true := by decide +kernel
theorem tested71102 : Done 71102 71104 := lane at71102
theorem at71104 : job kept 71104 = true := by decide +kernel
theorem tested71104 : Done 71104 71105 := one at71104
theorem at71105 : job kept 71105 = true := by decide +kernel
theorem tested71105 : Done 71105 71106 := one at71105
theorem at71106 : job kept 71106 = true := by decide +kernel
theorem tested71106 : Done 71106 71107 := one at71106
theorem at71107 : batch kept 71107 2 = true := by decide +kernel
theorem tested71107 : Done 71107 71109 := lane at71107
theorem at71109 : job kept 71109 = true := by decide +kernel
theorem tested71109 : Done 71109 71110 := one at71109
theorem at71110 : job kept 71110 = true := by decide +kernel
theorem tested71110 : Done 71110 71111 := one at71110
theorem at71111 : batch kept 71111 2 = true := by decide +kernel
theorem tested71111 : Done 71111 71113 := lane at71111
theorem at71113 : job kept 71113 = true := by decide +kernel
theorem tested71113 : Done 71113 71114 := one at71113
theorem at71114 : batch kept 71114 2 = true := by decide +kernel
theorem tested71114 : Done 71114 71116 := lane at71114
theorem at71116 : job kept 71116 = true := by decide +kernel
theorem tested71116 : Done 71116 71117 := one at71116
theorem at71117 : batch kept 71117 2 = true := by decide +kernel
theorem tested71117 : Done 71117 71119 := lane at71117
theorem at71119 : job kept 71119 = true := by decide +kernel
theorem tested71119 : Done 71119 71120 := one at71119
theorem at71120 : job kept 71120 = true := by decide +kernel
theorem tested71120 : Done 71120 71121 := one at71120
theorem at71121p0 : part 71121 0 = true := by decide +kernel
theorem at71121p1 : part 71121 1 = true := by decide +kernel
theorem at71121p2 : part 71121 2 = true := by decide +kernel
theorem at71121p3 : part 71121 3 = true := by decide +kernel
theorem tested71121 : Done 71121 71122 := one (join at71121p0 at71121p1 at71121p2 at71121p3)
theorem at71122 : job kept 71122 = true := by decide +kernel
theorem tested71122 : Done 71122 71123 := one at71122
theorem at71123 : job kept 71123 = true := by decide +kernel
theorem tested71123 : Done 71123 71124 := one at71123
theorem at71124 : job kept 71124 = true := by decide +kernel
theorem tested71124 : Done 71124 71125 := one at71124
theorem at71125 : batch kept 71125 3 = true := by decide +kernel
theorem tested71125 : Done 71125 71128 := lane at71125
theorem at71128 : job kept 71128 = true := by decide +kernel
theorem tested71128 : Done 71128 71129 := one at71128
theorem at71129 : job kept 71129 = true := by decide +kernel
theorem tested71129 : Done 71129 71130 := one at71129
theorem at71130 : job kept 71130 = true := by decide +kernel
theorem tested71130 : Done 71130 71131 := one at71130
theorem at71131 : batch kept 71131 2 = true := by decide +kernel
theorem tested71131 : Done 71131 71133 := lane at71131
theorem at71133 : job kept 71133 = true := by decide +kernel
theorem tested71133 : Done 71133 71134 := one at71133
theorem at71134 : job kept 71134 = true := by decide +kernel
theorem tested71134 : Done 71134 71135 := one at71134
theorem at71135 : job kept 71135 = true := by decide +kernel
theorem tested71135 : Done 71135 71136 := one at71135
theorem at71136 : job kept 71136 = true := by decide +kernel
theorem tested71136 : Done 71136 71137 := one at71136
theorem at71137 : job kept 71137 = true := by decide +kernel
theorem tested71137 : Done 71137 71138 := one at71137
theorem at71138 : batch kept 71138 2 = true := by decide +kernel
theorem tested71138 : Done 71138 71140 := lane at71138
theorem at71140p0 : part 71140 0 = true := by decide +kernel
theorem at71140p1 : part 71140 1 = true := by decide +kernel
theorem at71140p2 : part 71140 2 = true := by decide +kernel
theorem at71140p3 : part 71140 3 = true := by decide +kernel
theorem tested71140 : Done 71140 71141 := one (join at71140p0 at71140p1 at71140p2 at71140p3)
theorem at71141 : batch kept 71141 2 = true := by decide +kernel
theorem tested71141 : Done 71141 71143 := lane at71141
theorem at71143 : batch kept 71143 2 = true := by decide +kernel
theorem tested71143 : Done 71143 71145 := lane at71143
theorem at71145 : job kept 71145 = true := by decide +kernel
theorem tested71145 : Done 71145 71146 := one at71145
theorem at71146 : job kept 71146 = true := by decide +kernel
theorem tested71146 : Done 71146 71147 := one at71146
theorem at71147 : batch kept 71147 2 = true := by decide +kernel
theorem tested71147 : Done 71147 71149 := lane at71147
theorem at71149 : job kept 71149 = true := by decide +kernel
theorem tested71149 : Done 71149 71150 := one at71149
theorem at71150 : batch kept 71150 2 = true := by decide +kernel
theorem tested71150 : Done 71150 71152 := lane at71150
theorem at71152 : job kept 71152 = true := by decide +kernel
theorem tested71152 : Done 71152 71153 := one at71152
theorem at71153 : job kept 71153 = true := by decide +kernel
theorem tested71153 : Done 71153 71154 := one at71153
theorem at71154 : job kept 71154 = true := by decide +kernel
theorem tested71154 : Done 71154 71155 := one at71154
theorem at71155 : job kept 71155 = true := by decide +kernel
theorem tested71155 : Done 71155 71156 := one at71155
theorem at71156 : batch kept 71156 2 = true := by decide +kernel
theorem tested71156 : Done 71156 71158 := lane at71156
theorem at71158 : batch kept 71158 2 = true := by decide +kernel
theorem tested71158 : Done 71158 71160 := lane at71158
theorem at71160 : job kept 71160 = true := by decide +kernel
theorem tested71160 : Done 71160 71161 := one at71160
theorem at71161p0 : part 71161 0 = true := by decide +kernel
theorem at71161p1 : part 71161 1 = true := by decide +kernel
theorem at71161p2 : part 71161 2 = true := by decide +kernel
theorem at71161p3 : part 71161 3 = true := by decide +kernel
theorem tested71161 : Done 71161 71162 := one (join at71161p0 at71161p1 at71161p2 at71161p3)
theorem at71162 : batch kept 71162 2 = true := by decide +kernel
theorem tested71162 : Done 71162 71164 := lane at71162
theorem at71164p0 : part 71164 0 = true := by decide +kernel
theorem at71164p1 : part 71164 1 = true := by decide +kernel
theorem at71164p2 : part 71164 2 = true := by decide +kernel
theorem at71164p3 : part 71164 3 = true := by decide +kernel
theorem tested71164 : Done 71164 71165 := one (join at71164p0 at71164p1 at71164p2 at71164p3)
theorem at71165 : batch kept 71165 2 = true := by decide +kernel
theorem tested71165 : Done 71165 71167 := lane at71165
theorem at71167 : batch kept 71167 2 = true := by decide +kernel
theorem tested71167 : Done 71167 71169 := lane at71167
theorem at71169 : job kept 71169 = true := by decide +kernel
theorem tested71169 : Done 71169 71170 := one at71169
theorem at71170 : job kept 71170 = true := by decide +kernel
theorem tested71170 : Done 71170 71171 := one at71170
theorem at71171 : batch kept 71171 2 = true := by decide +kernel
theorem tested71171 : Done 71171 71173 := lane at71171
theorem at71173 : batch kept 71173 3 = true := by decide +kernel
theorem tested71173 : Done 71173 71176 := lane at71173
theorem at71176 : job kept 71176 = true := by decide +kernel
theorem tested71176 : Done 71176 71177 := one at71176
theorem at71177 : job kept 71177 = true := by decide +kernel
theorem tested71177 : Done 71177 71178 := one at71177
theorem at71178 : job kept 71178 = true := by decide +kernel
theorem tested71178 : Done 71178 71179 := one at71178
theorem at71179 : batch kept 71179 2 = true := by decide +kernel
theorem tested71179 : Done 71179 71181 := lane at71179
theorem at71181 : job kept 71181 = true := by decide +kernel
theorem tested71181 : Done 71181 71182 := one at71181
theorem at71182 : job kept 71182 = true := by decide +kernel
theorem tested71182 : Done 71182 71183 := one at71182
theorem at71183 : job kept 71183 = true := by decide +kernel
theorem tested71183 : Done 71183 71184 := one at71183
theorem at71184 : job kept 71184 = true := by decide +kernel
theorem tested71184 : Done 71184 71185 := one at71184
theorem at71185p0 : part 71185 0 = true := by decide +kernel
theorem at71185p1 : part 71185 1 = true := by decide +kernel
theorem at71185p2 : part 71185 2 = true := by decide +kernel
theorem at71185p3 : part 71185 3 = true := by decide +kernel
theorem tested71185 : Done 71185 71186 := one (join at71185p0 at71185p1 at71185p2 at71185p3)
theorem at71186 : batch kept 71186 2 = true := by decide +kernel
theorem tested71186 : Done 71186 71188 := lane at71186
theorem at71188 : job kept 71188 = true := by decide +kernel
theorem tested71188 : Done 71188 71189 := one at71188
theorem at71189 : batch kept 71189 2 = true := by decide +kernel
theorem tested71189 : Done 71189 71191 := lane at71189
theorem at71191 : job kept 71191 = true := by decide +kernel
theorem tested71191 : Done 71191 71192 := one at71191
theorem at71192 : batch kept 71192 2 = true := by decide +kernel
theorem tested71192 : Done 71192 71194 := lane at71192
theorem at71194 : job kept 71194 = true := by decide +kernel
theorem tested71194 : Done 71194 71195 := one at71194
theorem at71195 : job kept 71195 = true := by decide +kernel
theorem tested71195 : Done 71195 71196 := one at71195
theorem at71196p0 : part 71196 0 = true := by decide +kernel
theorem at71196p1 : part 71196 1 = true := by decide +kernel
theorem at71196p2 : part 71196 2 = true := by decide +kernel
theorem at71196p3 : part 71196 3 = true := by decide +kernel
theorem tested71196 : Done 71196 71197 := one (join at71196p0 at71196p1 at71196p2 at71196p3)
theorem at71197 : batch kept 71197 2 = true := by decide +kernel
theorem tested71197 : Done 71197 71199 := lane at71197
theorem at71199 : job kept 71199 = true := by decide +kernel
theorem tested71199 : Done 71199 71200 := one at71199
theorem at71200 : job kept 71200 = true := by decide +kernel
theorem tested71200 : Done 71200 71201 := one at71200
theorem at71201 : batch kept 71201 2 = true := by decide +kernel
theorem tested71201 : Done 71201 71203 := lane at71201
theorem at71203 : batch kept 71203 2 = true := by decide +kernel
theorem tested71203 : Done 71203 71205 := lane at71203
theorem at71205 : job kept 71205 = true := by decide +kernel
theorem tested71205 : Done 71205 71206 := one at71205
theorem at71206p0 : part 71206 0 = true := by decide +kernel
theorem at71206p1 : part 71206 1 = true := by decide +kernel
theorem at71206p2 : part 71206 2 = true := by decide +kernel
theorem at71206p3 : part 71206 3 = true := by decide +kernel
theorem tested71206 : Done 71206 71207 := one (join at71206p0 at71206p1 at71206p2 at71206p3)
theorem at71207 : batch kept 71207 2 = true := by decide +kernel
theorem tested71207 : Done 71207 71209 := lane at71207
theorem at71209p0 : part 71209 0 = true := by decide +kernel
theorem at71209p1 : part 71209 1 = true := by decide +kernel
theorem at71209p2 : part 71209 2 = true := by decide +kernel
theorem at71209p3 : part 71209 3 = true := by decide +kernel
theorem tested71209 : Done 71209 71210 := one (join at71209p0 at71209p1 at71209p2 at71209p3)
theorem at71210 : batch kept 71210 2 = true := by decide +kernel
theorem tested71210 : Done 71210 71212 := lane at71210
theorem at71212 : job kept 71212 = true := by decide +kernel
theorem tested71212 : Done 71212 71213 := one at71212
theorem at71213 : batch kept 71213 2 = true := by decide +kernel
theorem tested71213 : Done 71213 71215 := lane at71213
theorem at71215 : batch kept 71215 2 = true := by decide +kernel
theorem tested71215 : Done 71215 71217 := lane at71215
theorem at71217 : job kept 71217 = true := by decide +kernel
theorem tested71217 : Done 71217 71218 := one at71217
theorem at71218 : batch kept 71218 2 = true := by decide +kernel
theorem tested71218 : Done 71218 71220 := lane at71218
theorem at71220 : job kept 71220 = true := by decide +kernel
theorem tested71220 : Done 71220 71221 := one at71220
theorem at71221 : batch kept 71221 3 = true := by decide +kernel
theorem tested71221 : Done 71221 71224 := lane at71221
theorem at71224p0 : part 71224 0 = true := by decide +kernel
theorem at71224p1 : part 71224 1 = true := by decide +kernel
theorem at71224p2 : part 71224 2 = true := by decide +kernel
theorem at71224p3 : part 71224 3 = true := by decide +kernel
theorem tested71224 : Done 71224 71225 := one (join at71224p0 at71224p1 at71224p2 at71224p3)
theorem at71225 : job kept 71225 = true := by decide +kernel
theorem tested71225 : Done 71225 71226 := one at71225
theorem at71226 : job kept 71226 = true := by decide +kernel
theorem tested71226 : Done 71226 71227 := one at71226
theorem at71227 : batch kept 71227 2 = true := by decide +kernel
theorem tested71227 : Done 71227 71229 := lane at71227
theorem at71229 : job kept 71229 = true := by decide +kernel
theorem tested71229 : Done 71229 71230 := one at71229
theorem at71230 : job kept 71230 = true := by decide +kernel
theorem tested71230 : Done 71230 71231 := one at71230
theorem at71231 : batch kept 71231 2 = true := by decide +kernel
theorem tested71231 : Done 71231 71233 := lane at71231
theorem at71233p0 : part 71233 0 = true := by decide +kernel
theorem at71233p1 : part 71233 1 = true := by decide +kernel
theorem at71233p2 : part 71233 2 = true := by decide +kernel
theorem at71233p3 : part 71233 3 = true := by decide +kernel
theorem tested71233 : Done 71233 71234 := one (join at71233p0 at71233p1 at71233p2 at71233p3)
theorem at71234 : batch kept 71234 2 = true := by decide +kernel
theorem tested71234 : Done 71234 71236 := lane at71234
theorem at71236p0 : part 71236 0 = true := by decide +kernel
theorem at71236p1 : part 71236 1 = true := by decide +kernel
theorem at71236p2 : part 71236 2 = true := by decide +kernel
theorem at71236p3 : part 71236 3 = true := by decide +kernel
theorem tested71236 : Done 71236 71237 := one (join at71236p0 at71236p1 at71236p2 at71236p3)
theorem at71237 : batch kept 71237 2 = true := by decide +kernel
theorem tested71237 : Done 71237 71239 := lane at71237
theorem at71239 : job kept 71239 = true := by decide +kernel
theorem tested71239 : Done 71239 71240 := one at71239
theorem at71240 : job kept 71240 = true := by decide +kernel
theorem tested71240 : Done 71240 71241 := one at71240
theorem at71241p0 : part 71241 0 = true := by decide +kernel
theorem at71241p1 : part 71241 1 = true := by decide +kernel
theorem at71241p2 : part 71241 2 = true := by decide +kernel
theorem at71241p3 : part 71241 3 = true := by decide +kernel
theorem tested71241 : Done 71241 71242 := one (join at71241p0 at71241p1 at71241p2 at71241p3)
theorem at71242 : batch kept 71242 2 = true := by decide +kernel
theorem tested71242 : Done 71242 71244 := lane at71242
theorem at71244 : job kept 71244 = true := by decide +kernel
theorem tested71244 : Done 71244 71245 := one at71244
theorem at71245 : job kept 71245 = true := by decide +kernel
theorem tested71245 : Done 71245 71246 := one at71245
theorem at71246 : batch kept 71246 2 = true := by decide +kernel
theorem tested71246 : Done 71246 71248 := lane at71246
theorem at71248 : job kept 71248 = true := by decide +kernel
theorem tested71248 : Done 71248 71249 := one at71248
theorem at71249 : job kept 71249 = true := by decide +kernel
theorem tested71249 : Done 71249 71250 := one at71249
theorem at71250 : job kept 71250 = true := by decide +kernel
theorem tested71250 : Done 71250 71251 := one at71250
theorem at71251 : batch kept 71251 2 = true := by decide +kernel
theorem tested71251 : Done 71251 71253 := lane at71251
theorem at71253 : job kept 71253 = true := by decide +kernel
theorem tested71253 : Done 71253 71254 := one at71253
theorem at71254p0 : part 71254 0 = true := by decide +kernel
theorem at71254p1 : part 71254 1 = true := by decide +kernel
theorem at71254p2 : part 71254 2 = true := by decide +kernel
theorem at71254p3 : part 71254 3 = true := by decide +kernel
theorem tested71254 : Done 71254 71255 := one (join at71254p0 at71254p1 at71254p2 at71254p3)
theorem at71255 : job kept 71255 = true := by decide +kernel
theorem tested71255 : Done 71255 71256 := one at71255
theorem at71256 : job kept 71256 = true := by decide +kernel
theorem tested71256 : Done 71256 71257 := one at71256
theorem at71257 : job kept 71257 = true := by decide +kernel
theorem tested71257 : Done 71257 71258 := one at71257
theorem at71258 : batch kept 71258 2 = true := by decide +kernel
theorem tested71258 : Done 71258 71260 := lane at71258
theorem at71260 : job kept 71260 = true := by decide +kernel
theorem tested71260 : Done 71260 71261 := one at71260
theorem at71261 : batch kept 71261 2 = true := by decide +kernel
theorem tested71261 : Done 71261 71263 := lane at71261
theorem at71263 : batch kept 71263 2 = true := by decide +kernel
theorem tested71263 : Done 71263 71265 := lane at71263
theorem at71265 : job kept 71265 = true := by decide +kernel
theorem tested71265 : Done 71265 71266 := one at71265
theorem at71266p0 : part 71266 0 = true := by decide +kernel
theorem at71266p1 : part 71266 1 = true := by decide +kernel
theorem at71266p2 : part 71266 2 = true := by decide +kernel
theorem at71266p3 : part 71266 3 = true := by decide +kernel
theorem tested71266 : Done 71266 71267 := one (join at71266p0 at71266p1 at71266p2 at71266p3)
theorem at71267 : job kept 71267 = true := by decide +kernel
theorem tested71267 : Done 71267 71268 := one at71267
theorem at71268 : job kept 71268 = true := by decide +kernel
theorem tested71268 : Done 71268 71269 := one at71268
theorem at71269 : job kept 71269 = true := by decide +kernel
theorem tested71269 : Done 71269 71270 := one at71269
theorem at71270 : batch kept 71270 2 = true := by decide +kernel
theorem tested71270 : Done 71270 71272 := lane at71270
theorem at71272 : job kept 71272 = true := by decide +kernel
theorem tested71272 : Done 71272 71273 := one at71272
theorem at71273 : job kept 71273 = true := by decide +kernel
theorem tested71273 : Done 71273 71274 := one at71273
theorem at71274 : job kept 71274 = true := by decide +kernel
theorem tested71274 : Done 71274 71275 := one at71274

theorem page70949 : Done 70949 71275 :=
  (pair (pair (pair (pair (pair (pair (pair tested70949 (pair tested70951 tested70952)) (pair (pair tested70953 tested70954) (pair tested70955 tested70956))) (pair (pair (pair tested70957 tested70960) (pair tested70961 tested70962)) (pair (pair tested70964 tested70966) (pair tested70967 tested70969)))) (pair (pair (pair tested70970 (pair tested70972 tested70973)) (pair (pair tested70974 tested70975) (pair tested70976 tested70978))) (pair (pair (pair tested70980 tested70981) (pair tested70982 tested70984)) (pair (pair tested70985 tested70986) (pair tested70987 tested70989))))) (pair (pair (pair (pair tested70990 (pair tested70991 tested70993)) (pair (pair tested70994 tested70996) (pair tested70997 tested70999))) (pair (pair (pair tested71000 tested71001) (pair tested71002 tested71003)) (pair (pair tested71004 tested71005) (pair tested71007 tested71008)))) (pair (pair (pair tested71009 (pair tested71010 tested71011)) (pair (pair tested71014 tested71015) (pair tested71016 tested71017))) (pair (pair (pair tested71018 tested71020) (pair tested71021 tested71023)) (pair (pair tested71024 tested71025) (pair tested71026 tested71027)))))) (pair (pair (pair (pair (pair tested71029 (pair tested71031 tested71032)) (pair (pair tested71033 tested71034) (pair tested71035 tested71036))) (pair (pair (pair tested71038 tested71039) (pair tested71041 tested71042)) (pair (pair tested71044 tested71045) (pair tested71047 tested71049)))) (pair (pair (pair tested71050 (pair tested71051 tested71052)) (pair (pair tested71053 tested71056) (pair tested71057 tested71059))) (pair (pair (pair tested71060 tested71062) (pair tested71064 tested71065)) (pair (pair tested71066 tested71068) (pair tested71069 tested71070))))) (pair (pair (pair (pair tested71071 (pair tested71073 tested71074)) (pair (pair tested71075 tested71076) (pair tested71077 tested71079))) (pair (pair (pair tested71080 tested71081) (pair tested71083 tested71085)) (pair (pair tested71086 tested71087) (pair tested71089 tested71090)))) (pair (pair (pair tested71092 (pair tested71093 tested71094)) (pair (pair tested71095 tested71097) (pair tested71098 tested71099))) (pair (pair (pair tested71100 tested71101) (pair tested71102 tested71104)) (pair (pair tested71105 tested71106) (pair tested71107 tested71109))))))) (pair (pair (pair (pair (pair (pair tested71110 (pair tested71111 tested71113)) (pair (pair tested71114 tested71116) (pair tested71117 tested71119))) (pair (pair (pair tested71120 tested71121) (pair tested71122 tested71123)) (pair (pair tested71124 tested71125) (pair tested71128 tested71129)))) (pair (pair (pair tested71130 (pair tested71131 tested71133)) (pair (pair tested71134 tested71135) (pair tested71136 tested71137))) (pair (pair (pair tested71138 tested71140) (pair tested71141 tested71143)) (pair (pair tested71145 tested71146) (pair tested71147 tested71149))))) (pair (pair (pair (pair tested71150 (pair tested71152 tested71153)) (pair (pair tested71154 tested71155) (pair tested71156 tested71158))) (pair (pair (pair tested71160 tested71161) (pair tested71162 tested71164)) (pair (pair tested71165 tested71167) (pair tested71169 tested71170)))) (pair (pair (pair tested71171 (pair tested71173 tested71176)) (pair (pair tested71177 tested71178) (pair tested71179 tested71181))) (pair (pair (pair tested71182 tested71183) (pair tested71184 tested71185)) (pair (pair tested71186 tested71188) (pair tested71189 tested71191)))))) (pair (pair (pair (pair (pair tested71192 (pair tested71194 tested71195)) (pair (pair tested71196 tested71197) (pair tested71199 tested71200))) (pair (pair (pair tested71201 tested71203) (pair tested71205 tested71206)) (pair (pair tested71207 tested71209) (pair tested71210 tested71212)))) (pair (pair (pair tested71213 (pair tested71215 tested71217)) (pair (pair tested71218 tested71220) (pair tested71221 tested71224))) (pair (pair (pair tested71225 tested71226) (pair tested71227 tested71229)) (pair (pair tested71230 tested71231) (pair tested71233 tested71234))))) (pair (pair (pair (pair tested71236 (pair tested71237 tested71239)) (pair (pair tested71240 tested71241) (pair tested71242 tested71244))) (pair (pair (pair tested71245 tested71246) (pair tested71248 tested71249)) (pair (pair tested71250 tested71251) (pair tested71253 tested71254)))) (pair (pair (pair (pair tested71255 tested71256) (pair tested71257 tested71258)) (pair (pair tested71260 tested71261) (pair tested71263 tested71265))) (pair (pair (pair tested71266 tested71267) (pair tested71268 tested71269)) (pair (pair tested71270 tested71272) (pair tested71273 tested71274))))))))

end A366724.Junco
#print axioms A366724.Junco.page70949
