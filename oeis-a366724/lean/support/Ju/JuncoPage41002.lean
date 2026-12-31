import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at41002 : job kept 41002 = true := by decide +kernel
theorem tested41002 : Done 41002 41003 := one at41002
theorem at41003 : job kept 41003 = true := by decide +kernel
theorem tested41003 : Done 41003 41004 := one at41003
theorem at41004 : job kept 41004 = true := by decide +kernel
theorem tested41004 : Done 41004 41005 := one at41004
theorem at41005 : job kept 41005 = true := by decide +kernel
theorem tested41005 : Done 41005 41006 := one at41005
theorem at41006 : batch kept 41006 2 = true := by decide +kernel
theorem tested41006 : Done 41006 41008 := lane at41006
theorem at41008p0 : part 41008 0 = true := by decide +kernel
theorem at41008p1 : part 41008 1 = true := by decide +kernel
theorem at41008p2 : part 41008 2 = true := by decide +kernel
theorem at41008p3 : part 41008 3 = true := by decide +kernel
theorem tested41008 : Done 41008 41009 := one (join at41008p0 at41008p1 at41008p2 at41008p3)
theorem at41009 : job kept 41009 = true := by decide +kernel
theorem tested41009 : Done 41009 41010 := one at41009
theorem at41010 : job kept 41010 = true := by decide +kernel
theorem tested41010 : Done 41010 41011 := one at41010
theorem at41011 : job kept 41011 = true := by decide +kernel
theorem tested41011 : Done 41011 41012 := one at41011
theorem at41012 : batch kept 41012 2 = true := by decide +kernel
theorem tested41012 : Done 41012 41014 := lane at41012
theorem at41014p0 : part 41014 0 = true := by decide +kernel
theorem at41014p1 : part 41014 1 = true := by decide +kernel
theorem at41014p2 : part 41014 2 = true := by decide +kernel
theorem at41014p3 : part 41014 3 = true := by decide +kernel
theorem tested41014 : Done 41014 41015 := one (join at41014p0 at41014p1 at41014p2 at41014p3)
theorem at41015 : job kept 41015 = true := by decide +kernel
theorem tested41015 : Done 41015 41016 := one at41015
theorem at41016 : job kept 41016 = true := by decide +kernel
theorem tested41016 : Done 41016 41017 := one at41016
theorem at41017p0 : part 41017 0 = true := by decide +kernel
theorem at41017p1 : part 41017 1 = true := by decide +kernel
theorem at41017p2 : part 41017 2 = true := by decide +kernel
theorem at41017p3 : part 41017 3 = true := by decide +kernel
theorem tested41017 : Done 41017 41018 := one (join at41017p0 at41017p1 at41017p2 at41017p3)
theorem at41018 : job kept 41018 = true := by decide +kernel
theorem tested41018 : Done 41018 41019 := one at41018
theorem at41019 : job kept 41019 = true := by decide +kernel
theorem tested41019 : Done 41019 41020 := one at41019
theorem at41020p0 : part 41020 0 = true := by decide +kernel
theorem at41020p1 : part 41020 1 = true := by decide +kernel
theorem at41020p2 : part 41020 2 = true := by decide +kernel
theorem at41020p3 : part 41020 3 = true := by decide +kernel
theorem tested41020 : Done 41020 41021 := one (join at41020p0 at41020p1 at41020p2 at41020p3)
theorem at41021 : job kept 41021 = true := by decide +kernel
theorem tested41021 : Done 41021 41022 := one at41021
theorem at41022 : job kept 41022 = true := by decide +kernel
theorem tested41022 : Done 41022 41023 := one at41022
theorem at41023 : job kept 41023 = true := by decide +kernel
theorem tested41023 : Done 41023 41024 := one at41023
theorem at41024 : job kept 41024 = true := by decide +kernel
theorem tested41024 : Done 41024 41025 := one at41024
theorem at41025 : job kept 41025 = true := by decide +kernel
theorem tested41025 : Done 41025 41026 := one at41025
theorem at41026p0 : part 41026 0 = true := by decide +kernel
theorem at41026p1 : part 41026 1 = true := by decide +kernel
theorem at41026p2 : part 41026 2 = true := by decide +kernel
theorem at41026p3 : part 41026 3 = true := by decide +kernel
theorem tested41026 : Done 41026 41027 := one (join at41026p0 at41026p1 at41026p2 at41026p3)
theorem at41027 : job kept 41027 = true := by decide +kernel
theorem tested41027 : Done 41027 41028 := one at41027
theorem at41028 : job kept 41028 = true := by decide +kernel
theorem tested41028 : Done 41028 41029 := one at41028
theorem at41029 : job kept 41029 = true := by decide +kernel
theorem tested41029 : Done 41029 41030 := one at41029
theorem at41030 : batch kept 41030 2 = true := by decide +kernel
theorem tested41030 : Done 41030 41032 := lane at41030
theorem at41032 : job kept 41032 = true := by decide +kernel
theorem tested41032 : Done 41032 41033 := one at41032
theorem at41033 : job kept 41033 = true := by decide +kernel
theorem tested41033 : Done 41033 41034 := one at41033
theorem at41034 : job kept 41034 = true := by decide +kernel
theorem tested41034 : Done 41034 41035 := one at41034
theorem at41035 : job kept 41035 = true := by decide +kernel
theorem tested41035 : Done 41035 41036 := one at41035
theorem at41036 : job kept 41036 = true := by decide +kernel
theorem tested41036 : Done 41036 41037 := one at41036
theorem at41037 : job kept 41037 = true := by decide +kernel
theorem tested41037 : Done 41037 41038 := one at41037
theorem at41038 : job kept 41038 = true := by decide +kernel
theorem tested41038 : Done 41038 41039 := one at41038
theorem at41039 : job kept 41039 = true := by decide +kernel
theorem tested41039 : Done 41039 41040 := one at41039
theorem at41040 : job kept 41040 = true := by decide +kernel
theorem tested41040 : Done 41040 41041 := one at41040
theorem at41041p0 : part 41041 0 = true := by decide +kernel
theorem at41041p1 : part 41041 1 = true := by decide +kernel
theorem at41041p2 : part 41041 2 = true := by decide +kernel
theorem at41041p3 : part 41041 3 = true := by decide +kernel
theorem tested41041 : Done 41041 41042 := one (join at41041p0 at41041p1 at41041p2 at41041p3)
theorem at41042 : batch kept 41042 2 = true := by decide +kernel
theorem tested41042 : Done 41042 41044 := lane at41042
theorem at41044p0 : part 41044 0 = true := by decide +kernel
theorem at41044p1 : part 41044 1 = true := by decide +kernel
theorem at41044p2 : part 41044 2 = true := by decide +kernel
theorem at41044p3 : part 41044 3 = true := by decide +kernel
theorem tested41044 : Done 41044 41045 := one (join at41044p0 at41044p1 at41044p2 at41044p3)
theorem at41045 : job kept 41045 = true := by decide +kernel
theorem tested41045 : Done 41045 41046 := one at41045
theorem at41046 : job kept 41046 = true := by decide +kernel
theorem tested41046 : Done 41046 41047 := one at41046
theorem at41047 : job kept 41047 = true := by decide +kernel
theorem tested41047 : Done 41047 41048 := one at41047
theorem at41048 : job kept 41048 = true := by decide +kernel
theorem tested41048 : Done 41048 41049 := one at41048
theorem at41049p0 : part 41049 0 = true := by decide +kernel
theorem at41049p1 : part 41049 1 = true := by decide +kernel
theorem at41049p2 : part 41049 2 = true := by decide +kernel
theorem at41049p3 : part 41049 3 = true := by decide +kernel
theorem tested41049 : Done 41049 41050 := one (join at41049p0 at41049p1 at41049p2 at41049p3)
theorem at41050p0 : part 41050 0 = true := by decide +kernel
theorem at41050p1 : part 41050 1 = true := by decide +kernel
theorem at41050p2 : part 41050 2 = true := by decide +kernel
theorem at41050p3 : part 41050 3 = true := by decide +kernel
theorem tested41050 : Done 41050 41051 := one (join at41050p0 at41050p1 at41050p2 at41050p3)
theorem at41051 : batch kept 41051 2 = true := by decide +kernel
theorem tested41051 : Done 41051 41053 := lane at41051
theorem at41053 : job kept 41053 = true := by decide +kernel
theorem tested41053 : Done 41053 41054 := one at41053
theorem at41054 : job kept 41054 = true := by decide +kernel
theorem tested41054 : Done 41054 41055 := one at41054
theorem at41055 : job kept 41055 = true := by decide +kernel
theorem tested41055 : Done 41055 41056 := one at41055
theorem at41056p0 : part 41056 0 = true := by decide +kernel
theorem at41056p1 : part 41056 1 = true := by decide +kernel
theorem at41056p2 : part 41056 2 = true := by decide +kernel
theorem at41056p3 : part 41056 3 = true := by decide +kernel
theorem tested41056 : Done 41056 41057 := one (join at41056p0 at41056p1 at41056p2 at41056p3)
theorem at41057 : job kept 41057 = true := by decide +kernel
theorem tested41057 : Done 41057 41058 := one at41057
theorem at41058 : job kept 41058 = true := by decide +kernel
theorem tested41058 : Done 41058 41059 := one at41058
theorem at41059 : job kept 41059 = true := by decide +kernel
theorem tested41059 : Done 41059 41060 := one at41059
theorem at41060 : job kept 41060 = true := by decide +kernel
theorem tested41060 : Done 41060 41061 := one at41060
theorem at41061 : job kept 41061 = true := by decide +kernel
theorem tested41061 : Done 41061 41062 := one at41061
theorem at41062 : job kept 41062 = true := by decide +kernel
theorem tested41062 : Done 41062 41063 := one at41062
theorem at41063 : job kept 41063 = true := by decide +kernel
theorem tested41063 : Done 41063 41064 := one at41063
theorem at41064p0 : part 41064 0 = true := by decide +kernel
theorem at41064p1 : part 41064 1 = true := by decide +kernel
theorem at41064p2 : part 41064 2 = true := by decide +kernel
theorem at41064p3 : part 41064 3 = true := by decide +kernel
theorem tested41064 : Done 41064 41065 := one (join at41064p0 at41064p1 at41064p2 at41064p3)
theorem at41065p0 : part 41065 0 = true := by decide +kernel
theorem at41065p1 : part 41065 1 = true := by decide +kernel
theorem at41065p2 : part 41065 2 = true := by decide +kernel
theorem at41065p3 : part 41065 3 = true := by decide +kernel
theorem tested41065 : Done 41065 41066 := one (join at41065p0 at41065p1 at41065p2 at41065p3)
theorem at41066 : batch kept 41066 2 = true := by decide +kernel
theorem tested41066 : Done 41066 41068 := lane at41066
theorem at41068p0 : part 41068 0 = true := by decide +kernel
theorem at41068p1 : part 41068 1 = true := by decide +kernel
theorem at41068p2 : part 41068 2 = true := by decide +kernel
theorem at41068p3 : part 41068 3 = true := by decide +kernel
theorem tested41068 : Done 41068 41069 := one (join at41068p0 at41068p1 at41068p2 at41068p3)
theorem at41069 : job kept 41069 = true := by decide +kernel
theorem tested41069 : Done 41069 41070 := one at41069
theorem at41070 : job kept 41070 = true := by decide +kernel
theorem tested41070 : Done 41070 41071 := one at41070
theorem at41071 : job kept 41071 = true := by decide +kernel
theorem tested41071 : Done 41071 41072 := one at41071
theorem at41072 : job kept 41072 = true := by decide +kernel
theorem tested41072 : Done 41072 41073 := one at41072
theorem at41073 : job kept 41073 = true := by decide +kernel
theorem tested41073 : Done 41073 41074 := one at41073
theorem at41074p0 : part 41074 0 = true := by decide +kernel
theorem at41074p1 : part 41074 1 = true := by decide +kernel
theorem at41074p2 : part 41074 2 = true := by decide +kernel
theorem at41074p3 : part 41074 3 = true := by decide +kernel
theorem tested41074 : Done 41074 41075 := one (join at41074p0 at41074p1 at41074p2 at41074p3)
theorem at41075 : job kept 41075 = true := by decide +kernel
theorem tested41075 : Done 41075 41076 := one at41075
theorem at41076 : job kept 41076 = true := by decide +kernel
theorem tested41076 : Done 41076 41077 := one at41076
theorem at41077 : job kept 41077 = true := by decide +kernel
theorem tested41077 : Done 41077 41078 := one at41077
theorem at41078 : batch kept 41078 2 = true := by decide +kernel
theorem tested41078 : Done 41078 41080 := lane at41078
theorem at41080p0 : part 41080 0 = true := by decide +kernel
theorem at41080p1 : part 41080 1 = true := by decide +kernel
theorem at41080p2 : part 41080 2 = true := by decide +kernel
theorem at41080p3 : part 41080 3 = true := by decide +kernel
theorem tested41080 : Done 41080 41081 := one (join at41080p0 at41080p1 at41080p2 at41080p3)
theorem at41081 : job kept 41081 = true := by decide +kernel
theorem tested41081 : Done 41081 41082 := one at41081
theorem at41082 : job kept 41082 = true := by decide +kernel
theorem tested41082 : Done 41082 41083 := one at41082
theorem at41083 : job kept 41083 = true := by decide +kernel
theorem tested41083 : Done 41083 41084 := one at41083
theorem at41084 : job kept 41084 = true := by decide +kernel
theorem tested41084 : Done 41084 41085 := one at41084
theorem at41085 : job kept 41085 = true := by decide +kernel
theorem tested41085 : Done 41085 41086 := one at41085
theorem at41086p0 : part 41086 0 = true := by decide +kernel
theorem at41086p1 : part 41086 1 = true := by decide +kernel
theorem at41086p2 : part 41086 2 = true := by decide +kernel
theorem at41086p3 : part 41086 3 = true := by decide +kernel
theorem tested41086 : Done 41086 41087 := one (join at41086p0 at41086p1 at41086p2 at41086p3)
theorem at41087 : batch kept 41087 2 = true := by decide +kernel
theorem tested41087 : Done 41087 41089 := lane at41087
theorem at41089p0 : part 41089 0 = true := by decide +kernel
theorem at41089p1 : part 41089 1 = true := by decide +kernel
theorem at41089p2 : part 41089 2 = true := by decide +kernel
theorem at41089p3 : part 41089 3 = true := by decide +kernel
theorem tested41089 : Done 41089 41090 := one (join at41089p0 at41089p1 at41089p2 at41089p3)
theorem at41090 : job kept 41090 = true := by decide +kernel
theorem tested41090 : Done 41090 41091 := one at41090
theorem at41091 : job kept 41091 = true := by decide +kernel
theorem tested41091 : Done 41091 41092 := one at41091
theorem at41092p0 : part 41092 0 = true := by decide +kernel
theorem at41092p1 : part 41092 1 = true := by decide +kernel
theorem at41092p2 : part 41092 2 = true := by decide +kernel
theorem at41092p3 : part 41092 3 = true := by decide +kernel
theorem tested41092 : Done 41092 41093 := one (join at41092p0 at41092p1 at41092p2 at41092p3)
theorem at41093 : job kept 41093 = true := by decide +kernel
theorem tested41093 : Done 41093 41094 := one at41093
theorem at41094 : job kept 41094 = true := by decide +kernel
theorem tested41094 : Done 41094 41095 := one at41094
theorem at41095 : job kept 41095 = true := by decide +kernel
theorem tested41095 : Done 41095 41096 := one at41095
theorem at41096 : job kept 41096 = true := by decide +kernel
theorem tested41096 : Done 41096 41097 := one at41096
theorem at41097 : job kept 41097 = true := by decide +kernel
theorem tested41097 : Done 41097 41098 := one at41097
theorem at41098 : job kept 41098 = true := by decide +kernel
theorem tested41098 : Done 41098 41099 := one at41098
theorem at41099 : job kept 41099 = true := by decide +kernel
theorem tested41099 : Done 41099 41100 := one at41099
theorem at41100 : job kept 41100 = true := by decide +kernel
theorem tested41100 : Done 41100 41101 := one at41100
theorem at41101 : job kept 41101 = true := by decide +kernel
theorem tested41101 : Done 41101 41102 := one at41101
theorem at41102 : batch kept 41102 2 = true := by decide +kernel
theorem tested41102 : Done 41102 41104 := lane at41102
theorem at41104p0 : part 41104 0 = true := by decide +kernel
theorem at41104p1 : part 41104 1 = true := by decide +kernel
theorem at41104p2 : part 41104 2 = true := by decide +kernel
theorem at41104p3 : part 41104 3 = true := by decide +kernel
theorem tested41104 : Done 41104 41105 := one (join at41104p0 at41104p1 at41104p2 at41104p3)
theorem at41105 : job kept 41105 = true := by decide +kernel
theorem tested41105 : Done 41105 41106 := one at41105
theorem at41106 : job kept 41106 = true := by decide +kernel
theorem tested41106 : Done 41106 41107 := one at41106
theorem at41107 : batch kept 41107 2 = true := by decide +kernel
theorem tested41107 : Done 41107 41109 := lane at41107
theorem at41109 : job kept 41109 = true := by decide +kernel
theorem tested41109 : Done 41109 41110 := one at41109
theorem at41110p0 : part 41110 0 = true := by decide +kernel
theorem at41110p1 : part 41110 1 = true := by decide +kernel
theorem at41110p2 : part 41110 2 = true := by decide +kernel
theorem at41110p3 : part 41110 3 = true := by decide +kernel
theorem tested41110 : Done 41110 41111 := one (join at41110p0 at41110p1 at41110p2 at41110p3)
theorem at41111 : job kept 41111 = true := by decide +kernel
theorem tested41111 : Done 41111 41112 := one at41111
theorem at41112 : job kept 41112 = true := by decide +kernel
theorem tested41112 : Done 41112 41113 := one at41112
theorem at41113p0 : part 41113 0 = true := by decide +kernel
theorem at41113p1 : part 41113 1 = true := by decide +kernel
theorem at41113p2 : part 41113 2 = true := by decide +kernel
theorem at41113p3 : part 41113 3 = true := by decide +kernel
theorem tested41113 : Done 41113 41114 := one (join at41113p0 at41113p1 at41113p2 at41113p3)
theorem at41114 : batch kept 41114 2 = true := by decide +kernel
theorem tested41114 : Done 41114 41116 := lane at41114
theorem at41116p0 : part 41116 0 = true := by decide +kernel
theorem at41116p1 : part 41116 1 = true := by decide +kernel
theorem at41116p2 : part 41116 2 = true := by decide +kernel
theorem at41116p3 : part 41116 3 = true := by decide +kernel
theorem tested41116 : Done 41116 41117 := one (join at41116p0 at41116p1 at41116p2 at41116p3)
theorem at41117 : batch kept 41117 2 = true := by decide +kernel
theorem tested41117 : Done 41117 41119 := lane at41117
theorem at41119 : job kept 41119 = true := by decide +kernel
theorem tested41119 : Done 41119 41120 := one at41119
theorem at41120 : job kept 41120 = true := by decide +kernel
theorem tested41120 : Done 41120 41121 := one at41120
theorem at41121p0 : part 41121 0 = true := by decide +kernel
theorem at41121p1 : part 41121 1 = true := by decide +kernel
theorem at41121p2 : part 41121 2 = true := by decide +kernel
theorem at41121p3 : part 41121 3 = true := by decide +kernel
theorem tested41121 : Done 41121 41122 := one (join at41121p0 at41121p1 at41121p2 at41121p3)
theorem at41122 : job kept 41122 = true := by decide +kernel
theorem tested41122 : Done 41122 41123 := one at41122
theorem at41123 : job kept 41123 = true := by decide +kernel
theorem tested41123 : Done 41123 41124 := one at41123
theorem at41124p0 : part 41124 0 = true := by decide +kernel
theorem at41124p1 : part 41124 1 = true := by decide +kernel
theorem at41124p2 : part 41124 2 = true := by decide +kernel
theorem at41124p3 : part 41124 3 = true := by decide +kernel
theorem tested41124 : Done 41124 41125 := one (join at41124p0 at41124p1 at41124p2 at41124p3)
theorem at41125 : job kept 41125 = true := by decide +kernel
theorem tested41125 : Done 41125 41126 := one at41125
theorem at41126 : job kept 41126 = true := by decide +kernel
theorem tested41126 : Done 41126 41127 := one at41126
theorem at41127 : job kept 41127 = true := by decide +kernel
theorem tested41127 : Done 41127 41128 := one at41127
theorem at41128 : job kept 41128 = true := by decide +kernel
theorem tested41128 : Done 41128 41129 := one at41128
theorem at41129 : job kept 41129 = true := by decide +kernel
theorem tested41129 : Done 41129 41130 := one at41129
theorem at41130 : job kept 41130 = true := by decide +kernel
theorem tested41130 : Done 41130 41131 := one at41130
theorem at41131 : job kept 41131 = true := by decide +kernel
theorem tested41131 : Done 41131 41132 := one at41131
theorem at41132 : batch kept 41132 2 = true := by decide +kernel
theorem tested41132 : Done 41132 41134 := lane at41132
theorem at41134p0 : part 41134 0 = true := by decide +kernel
theorem at41134p1 : part 41134 1 = true := by decide +kernel
theorem at41134p2 : part 41134 2 = true := by decide +kernel
theorem at41134p3 : part 41134 3 = true := by decide +kernel
theorem tested41134 : Done 41134 41135 := one (join at41134p0 at41134p1 at41134p2 at41134p3)
theorem at41135 : job kept 41135 = true := by decide +kernel
theorem tested41135 : Done 41135 41136 := one at41135
theorem at41136p0 : part 41136 0 = true := by decide +kernel
theorem at41136p1 : part 41136 1 = true := by decide +kernel
theorem at41136p2 : part 41136 2 = true := by decide +kernel
theorem at41136p3 : part 41136 3 = true := by decide +kernel
theorem tested41136 : Done 41136 41137 := one (join at41136p0 at41136p1 at41136p2 at41136p3)
theorem at41137p0 : part 41137 0 = true := by decide +kernel
theorem at41137p1 : part 41137 1 = true := by decide +kernel
theorem at41137p2 : part 41137 2 = true := by decide +kernel
theorem at41137p3 : part 41137 3 = true := by decide +kernel
theorem tested41137 : Done 41137 41138 := one (join at41137p0 at41137p1 at41137p2 at41137p3)
theorem at41138 : batch kept 41138 2 = true := by decide +kernel
theorem tested41138 : Done 41138 41140 := lane at41138
theorem at41140p0 : part 41140 0 = true := by decide +kernel
theorem at41140p1 : part 41140 1 = true := by decide +kernel
theorem at41140p2 : part 41140 2 = true := by decide +kernel
theorem at41140p3 : part 41140 3 = true := by decide +kernel
theorem tested41140 : Done 41140 41141 := one (join at41140p0 at41140p1 at41140p2 at41140p3)
theorem at41141 : batch kept 41141 2 = true := by decide +kernel
theorem tested41141 : Done 41141 41143 := lane at41141
theorem at41143 : job kept 41143 = true := by decide +kernel
theorem tested41143 : Done 41143 41144 := one at41143
theorem at41144 : job kept 41144 = true := by decide +kernel
theorem tested41144 : Done 41144 41145 := one at41144
theorem at41145p0 : part 41145 0 = true := by decide +kernel
theorem at41145p1 : part 41145 1 = true := by decide +kernel
theorem at41145p2 : part 41145 2 = true := by decide +kernel
theorem at41145p3 : part 41145 3 = true := by decide +kernel
theorem tested41145 : Done 41145 41146 := one (join at41145p0 at41145p1 at41145p2 at41145p3)
theorem at41146p0 : part 41146 0 = true := by decide +kernel
theorem at41146p1 : part 41146 1 = true := by decide +kernel
theorem at41146p2 : part 41146 2 = true := by decide +kernel
theorem at41146p3 : part 41146 3 = true := by decide +kernel
theorem tested41146 : Done 41146 41147 := one (join at41146p0 at41146p1 at41146p2 at41146p3)
theorem at41147 : job kept 41147 = true := by decide +kernel
theorem tested41147 : Done 41147 41148 := one at41147
theorem at41148 : job kept 41148 = true := by decide +kernel
theorem tested41148 : Done 41148 41149 := one at41148
theorem at41149 : job kept 41149 = true := by decide +kernel
theorem tested41149 : Done 41149 41150 := one at41149
theorem at41150 : batch kept 41150 2 = true := by decide +kernel
theorem tested41150 : Done 41150 41152 := lane at41150
theorem at41152p0 : part 41152 0 = true := by decide +kernel
theorem at41152p1 : part 41152 1 = true := by decide +kernel
theorem at41152p2 : part 41152 2 = true := by decide +kernel
theorem at41152p3 : part 41152 3 = true := by decide +kernel
theorem tested41152 : Done 41152 41153 := one (join at41152p0 at41152p1 at41152p2 at41152p3)
theorem at41153 : job kept 41153 = true := by decide +kernel
theorem tested41153 : Done 41153 41154 := one at41153
theorem at41154p0 : part 41154 0 = true := by decide +kernel
theorem at41154p1 : part 41154 1 = true := by decide +kernel
theorem at41154p2 : part 41154 2 = true := by decide +kernel
theorem at41154p3 : part 41154 3 = true := by decide +kernel
theorem tested41154 : Done 41154 41155 := one (join at41154p0 at41154p1 at41154p2 at41154p3)
theorem at41155 : job kept 41155 = true := by decide +kernel
theorem tested41155 : Done 41155 41156 := one at41155
theorem at41156 : batch kept 41156 2 = true := by decide +kernel
theorem tested41156 : Done 41156 41158 := lane at41156
theorem at41158 : job kept 41158 = true := by decide +kernel
theorem tested41158 : Done 41158 41159 := one at41158
theorem at41159 : job kept 41159 = true := by decide +kernel
theorem tested41159 : Done 41159 41160 := one at41159
theorem at41160 : job kept 41160 = true := by decide +kernel
theorem tested41160 : Done 41160 41161 := one at41160
theorem at41161p0 : part 41161 0 = true := by decide +kernel
theorem at41161p1 : part 41161 1 = true := by decide +kernel
theorem at41161p2 : part 41161 2 = true := by decide +kernel
theorem at41161p3 : part 41161 3 = true := by decide +kernel
theorem tested41161 : Done 41161 41162 := one (join at41161p0 at41161p1 at41161p2 at41161p3)
theorem at41162 : batch kept 41162 2 = true := by decide +kernel
theorem tested41162 : Done 41162 41164 := lane at41162
theorem at41164p0 : part 41164 0 = true := by decide +kernel
theorem at41164p1 : part 41164 1 = true := by decide +kernel
theorem at41164p2 : part 41164 2 = true := by decide +kernel
theorem at41164p3 : part 41164 3 = true := by decide +kernel
theorem tested41164 : Done 41164 41165 := one (join at41164p0 at41164p1 at41164p2 at41164p3)
theorem at41165 : job kept 41165 = true := by decide +kernel
theorem tested41165 : Done 41165 41166 := one at41165
theorem at41166 : job kept 41166 = true := by decide +kernel
theorem tested41166 : Done 41166 41167 := one at41166
theorem at41167 : batch kept 41167 2 = true := by decide +kernel
theorem tested41167 : Done 41167 41169 := lane at41167
theorem at41169p0 : part 41169 0 = true := by decide +kernel
theorem at41169p1 : part 41169 1 = true := by decide +kernel
theorem at41169p2 : part 41169 2 = true := by decide +kernel
theorem at41169p3 : part 41169 3 = true := by decide +kernel
theorem tested41169 : Done 41169 41170 := one (join at41169p0 at41169p1 at41169p2 at41169p3)
theorem at41170 : job kept 41170 = true := by decide +kernel
theorem tested41170 : Done 41170 41171 := one at41170
theorem at41171 : job kept 41171 = true := by decide +kernel
theorem tested41171 : Done 41171 41172 := one at41171
theorem at41172 : job kept 41172 = true := by decide +kernel
theorem tested41172 : Done 41172 41173 := one at41172
theorem at41173 : job kept 41173 = true := by decide +kernel
theorem tested41173 : Done 41173 41174 := one at41173
theorem at41174 : batch kept 41174 2 = true := by decide +kernel
theorem tested41174 : Done 41174 41176 := lane at41174
theorem at41176p0 : part 41176 0 = true := by decide +kernel
theorem at41176p1 : part 41176 1 = true := by decide +kernel
theorem at41176p2 : part 41176 2 = true := by decide +kernel
theorem at41176p3 : part 41176 3 = true := by decide +kernel
theorem tested41176 : Done 41176 41177 := one (join at41176p0 at41176p1 at41176p2 at41176p3)
theorem at41177 : batch kept 41177 2 = true := by decide +kernel
theorem tested41177 : Done 41177 41179 := lane at41177
theorem at41179 : job kept 41179 = true := by decide +kernel
theorem tested41179 : Done 41179 41180 := one at41179
theorem at41180 : job kept 41180 = true := by decide +kernel
theorem tested41180 : Done 41180 41181 := one at41180
theorem at41181 : job kept 41181 = true := by decide +kernel
theorem tested41181 : Done 41181 41182 := one at41181
theorem at41182 : job kept 41182 = true := by decide +kernel
theorem tested41182 : Done 41182 41183 := one at41182
theorem at41183 : job kept 41183 = true := by decide +kernel
theorem tested41183 : Done 41183 41184 := one at41183
theorem at41184 : job kept 41184 = true := by decide +kernel
theorem tested41184 : Done 41184 41185 := one at41184
theorem at41185p0 : part 41185 0 = true := by decide +kernel
theorem at41185p1 : part 41185 1 = true := by decide +kernel
theorem at41185p2 : part 41185 2 = true := by decide +kernel
theorem at41185p3 : part 41185 3 = true := by decide +kernel
theorem tested41185 : Done 41185 41186 := one (join at41185p0 at41185p1 at41185p2 at41185p3)
theorem at41186 : batch kept 41186 2 = true := by decide +kernel
theorem tested41186 : Done 41186 41188 := lane at41186
theorem at41188 : job kept 41188 = true := by decide +kernel
theorem tested41188 : Done 41188 41189 := one at41188
theorem at41189 : job kept 41189 = true := by decide +kernel
theorem tested41189 : Done 41189 41190 := one at41189
theorem at41190 : job kept 41190 = true := by decide +kernel
theorem tested41190 : Done 41190 41191 := one at41190
theorem at41191 : job kept 41191 = true := by decide +kernel
theorem tested41191 : Done 41191 41192 := one at41191
theorem at41192 : job kept 41192 = true := by decide +kernel
theorem tested41192 : Done 41192 41193 := one at41192
theorem at41193 : job kept 41193 = true := by decide +kernel
theorem tested41193 : Done 41193 41194 := one at41193
theorem at41194p0 : part 41194 0 = true := by decide +kernel
theorem at41194p1 : part 41194 1 = true := by decide +kernel
theorem at41194p2 : part 41194 2 = true := by decide +kernel
theorem at41194p3 : part 41194 3 = true := by decide +kernel
theorem tested41194 : Done 41194 41195 := one (join at41194p0 at41194p1 at41194p2 at41194p3)
theorem at41195 : job kept 41195 = true := by decide +kernel
theorem tested41195 : Done 41195 41196 := one at41195
theorem at41196p0 : part 41196 0 = true := by decide +kernel
theorem at41196p1 : part 41196 1 = true := by decide +kernel
theorem at41196p2 : part 41196 2 = true := by decide +kernel
theorem at41196p3 : part 41196 3 = true := by decide +kernel
theorem tested41196 : Done 41196 41197 := one (join at41196p0 at41196p1 at41196p2 at41196p3)
theorem at41197 : job kept 41197 = true := by decide +kernel
theorem tested41197 : Done 41197 41198 := one at41197
theorem at41198 : batch kept 41198 2 = true := by decide +kernel
theorem tested41198 : Done 41198 41200 := lane at41198
theorem at41200p0 : part 41200 0 = true := by decide +kernel
theorem at41200p1 : part 41200 1 = true := by decide +kernel
theorem at41200p2 : part 41200 2 = true := by decide +kernel
theorem at41200p3 : part 41200 3 = true := by decide +kernel
theorem tested41200 : Done 41200 41201 := one (join at41200p0 at41200p1 at41200p2 at41200p3)
theorem at41201 : job kept 41201 = true := by decide +kernel
theorem tested41201 : Done 41201 41202 := one at41201

theorem page41002 : Done 41002 41202 :=
  (pair (pair (pair (pair (pair (pair (pair tested41002 tested41003) (pair tested41004 (pair tested41005 tested41006))) (pair (pair tested41008 (pair tested41009 tested41010)) (pair tested41011 (pair tested41012 tested41014)))) (pair (pair (pair tested41015 tested41016) (pair tested41017 (pair tested41018 tested41019))) (pair (pair tested41020 (pair tested41021 tested41022)) (pair tested41023 (pair tested41024 tested41025))))) (pair (pair (pair (pair tested41026 tested41027) (pair tested41028 (pair tested41029 tested41030))) (pair (pair tested41032 (pair tested41033 tested41034)) (pair tested41035 (pair tested41036 tested41037)))) (pair (pair (pair tested41038 tested41039) (pair tested41040 (pair tested41041 tested41042))) (pair (pair tested41044 (pair tested41045 tested41046)) (pair tested41047 (pair tested41048 tested41049)))))) (pair (pair (pair (pair (pair tested41050 tested41051) (pair tested41053 (pair tested41054 tested41055))) (pair (pair tested41056 (pair tested41057 tested41058)) (pair tested41059 (pair tested41060 tested41061)))) (pair (pair (pair tested41062 tested41063) (pair tested41064 (pair tested41065 tested41066))) (pair (pair tested41068 (pair tested41069 tested41070)) (pair tested41071 (pair tested41072 tested41073))))) (pair (pair (pair (pair tested41074 tested41075) (pair tested41076 (pair tested41077 tested41078))) (pair (pair tested41080 (pair tested41081 tested41082)) (pair tested41083 (pair tested41084 tested41085)))) (pair (pair (pair tested41086 tested41087) (pair tested41089 (pair tested41090 tested41091))) (pair (pair tested41092 (pair tested41093 tested41094)) (pair tested41095 (pair tested41096 tested41097))))))) (pair (pair (pair (pair (pair (pair tested41098 tested41099) (pair tested41100 (pair tested41101 tested41102))) (pair (pair tested41104 (pair tested41105 tested41106)) (pair tested41107 (pair tested41109 tested41110)))) (pair (pair (pair tested41111 tested41112) (pair tested41113 (pair tested41114 tested41116))) (pair (pair tested41117 (pair tested41119 tested41120)) (pair tested41121 (pair tested41122 tested41123))))) (pair (pair (pair (pair tested41124 tested41125) (pair tested41126 (pair tested41127 tested41128))) (pair (pair tested41129 (pair tested41130 tested41131)) (pair tested41132 (pair tested41134 tested41135)))) (pair (pair (pair tested41136 tested41137) (pair tested41138 (pair tested41140 tested41141))) (pair (pair tested41143 (pair tested41144 tested41145)) (pair tested41146 (pair tested41147 tested41148)))))) (pair (pair (pair (pair (pair tested41149 tested41150) (pair tested41152 (pair tested41153 tested41154))) (pair (pair tested41155 (pair tested41156 tested41158)) (pair tested41159 (pair tested41160 tested41161)))) (pair (pair (pair tested41162 tested41164) (pair tested41165 (pair tested41166 tested41167))) (pair (pair tested41169 (pair tested41170 tested41171)) (pair tested41172 (pair tested41173 tested41174))))) (pair (pair (pair (pair tested41176 tested41177) (pair tested41179 (pair tested41180 tested41181))) (pair (pair tested41182 (pair tested41183 tested41184)) (pair tested41185 (pair tested41186 tested41188)))) (pair (pair (pair tested41189 (pair tested41190 tested41191)) (pair tested41192 (pair tested41193 tested41194))) (pair (pair tested41195 (pair tested41196 tested41197)) (pair tested41198 (pair tested41200 tested41201))))))))

end A366724.Junco
#print axioms A366724.Junco.page41002
