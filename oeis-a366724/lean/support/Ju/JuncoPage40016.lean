import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at40016 : job kept 40016 = true := by decide +kernel
theorem tested40016 : Done 40016 40017 := one at40016
theorem at40017 : job kept 40017 = true := by decide +kernel
theorem tested40017 : Done 40017 40018 := one at40017
theorem at40018 : job kept 40018 = true := by decide +kernel
theorem tested40018 : Done 40018 40019 := one at40018
theorem at40019 : job kept 40019 = true := by decide +kernel
theorem tested40019 : Done 40019 40020 := one at40019
theorem at40020p0 : part 40020 0 = true := by decide +kernel
theorem at40020p1 : part 40020 1 = true := by decide +kernel
theorem at40020p2 : part 40020 2 = true := by decide +kernel
theorem at40020p3 : part 40020 3 = true := by decide +kernel
theorem tested40020 : Done 40020 40021 := one (join at40020p0 at40020p1 at40020p2 at40020p3)
theorem at40021 : job kept 40021 = true := by decide +kernel
theorem tested40021 : Done 40021 40022 := one at40021
theorem at40022 : batch kept 40022 2 = true := by decide +kernel
theorem tested40022 : Done 40022 40024 := lane at40022
theorem at40024p0 : part 40024 0 = true := by decide +kernel
theorem at40024p1 : part 40024 1 = true := by decide +kernel
theorem at40024p2 : part 40024 2 = true := by decide +kernel
theorem at40024p3 : part 40024 3 = true := by decide +kernel
theorem tested40024 : Done 40024 40025 := one (join at40024p0 at40024p1 at40024p2 at40024p3)
theorem at40025 : job kept 40025 = true := by decide +kernel
theorem tested40025 : Done 40025 40026 := one at40025
theorem at40026 : job kept 40026 = true := by decide +kernel
theorem tested40026 : Done 40026 40027 := one at40026
theorem at40027 : job kept 40027 = true := by decide +kernel
theorem tested40027 : Done 40027 40028 := one at40027
theorem at40028 : job kept 40028 = true := by decide +kernel
theorem tested40028 : Done 40028 40029 := one at40028
theorem at40029 : job kept 40029 = true := by decide +kernel
theorem tested40029 : Done 40029 40030 := one at40029
theorem at40030 : job kept 40030 = true := by decide +kernel
theorem tested40030 : Done 40030 40031 := one at40030
theorem at40031 : job kept 40031 = true := by decide +kernel
theorem tested40031 : Done 40031 40032 := one at40031
theorem at40032 : job kept 40032 = true := by decide +kernel
theorem tested40032 : Done 40032 40033 := one at40032
theorem at40033p0 : part 40033 0 = true := by decide +kernel
theorem at40033p1 : part 40033 1 = true := by decide +kernel
theorem at40033p2 : part 40033 2 = true := by decide +kernel
theorem at40033p3 : part 40033 3 = true := by decide +kernel
theorem tested40033 : Done 40033 40034 := one (join at40033p0 at40033p1 at40033p2 at40033p3)
theorem at40034 : job kept 40034 = true := by decide +kernel
theorem tested40034 : Done 40034 40035 := one at40034
theorem at40035 : job kept 40035 = true := by decide +kernel
theorem tested40035 : Done 40035 40036 := one at40035
theorem at40036p0 : part 40036 0 = true := by decide +kernel
theorem at40036p1 : part 40036 1 = true := by decide +kernel
theorem at40036p2 : part 40036 2 = true := by decide +kernel
theorem at40036p3 : part 40036 3 = true := by decide +kernel
theorem tested40036 : Done 40036 40037 := one (join at40036p0 at40036p1 at40036p2 at40036p3)
theorem at40037 : batch kept 40037 2 = true := by decide +kernel
theorem tested40037 : Done 40037 40039 := lane at40037
theorem at40039 : job kept 40039 = true := by decide +kernel
theorem tested40039 : Done 40039 40040 := one at40039
theorem at40040 : job kept 40040 = true := by decide +kernel
theorem tested40040 : Done 40040 40041 := one at40040
theorem at40041p0 : part 40041 0 = true := by decide +kernel
theorem at40041p1 : part 40041 1 = true := by decide +kernel
theorem at40041p2 : part 40041 2 = true := by decide +kernel
theorem at40041p3 : part 40041 3 = true := by decide +kernel
theorem tested40041 : Done 40041 40042 := one (join at40041p0 at40041p1 at40041p2 at40041p3)
theorem at40042 : job kept 40042 = true := by decide +kernel
theorem tested40042 : Done 40042 40043 := one at40042
theorem at40043 : job kept 40043 = true := by decide +kernel
theorem tested40043 : Done 40043 40044 := one at40043
theorem at40044 : job kept 40044 = true := by decide +kernel
theorem tested40044 : Done 40044 40045 := one at40044
theorem at40045 : job kept 40045 = true := by decide +kernel
theorem tested40045 : Done 40045 40046 := one at40045
theorem at40046 : batch kept 40046 2 = true := by decide +kernel
theorem tested40046 : Done 40046 40048 := lane at40046
theorem at40048p0 : part 40048 0 = true := by decide +kernel
theorem at40048p1 : part 40048 1 = true := by decide +kernel
theorem at40048p2 : part 40048 2 = true := by decide +kernel
theorem at40048p3 : part 40048 3 = true := by decide +kernel
theorem tested40048 : Done 40048 40049 := one (join at40048p0 at40048p1 at40048p2 at40048p3)
theorem at40049 : job kept 40049 = true := by decide +kernel
theorem tested40049 : Done 40049 40050 := one at40049
theorem at40050 : job kept 40050 = true := by decide +kernel
theorem tested40050 : Done 40050 40051 := one at40050
theorem at40051 : job kept 40051 = true := by decide +kernel
theorem tested40051 : Done 40051 40052 := one at40051
theorem at40052 : batch kept 40052 2 = true := by decide +kernel
theorem tested40052 : Done 40052 40054 := lane at40052
theorem at40054p0 : part 40054 0 = true := by decide +kernel
theorem at40054p1 : part 40054 1 = true := by decide +kernel
theorem at40054p2 : part 40054 2 = true := by decide +kernel
theorem at40054p3 : part 40054 3 = true := by decide +kernel
theorem tested40054 : Done 40054 40055 := one (join at40054p0 at40054p1 at40054p2 at40054p3)
theorem at40055 : job kept 40055 = true := by decide +kernel
theorem tested40055 : Done 40055 40056 := one at40055
theorem at40056p0 : part 40056 0 = true := by decide +kernel
theorem at40056p1 : part 40056 1 = true := by decide +kernel
theorem at40056p2 : part 40056 2 = true := by decide +kernel
theorem at40056p3 : part 40056 3 = true := by decide +kernel
theorem tested40056 : Done 40056 40057 := one (join at40056p0 at40056p1 at40056p2 at40056p3)
theorem at40057p0 : part 40057 0 = true := by decide +kernel
theorem at40057p1 : part 40057 1 = true := by decide +kernel
theorem at40057p2 : part 40057 2 = true := by decide +kernel
theorem at40057p3 : part 40057 3 = true := by decide +kernel
theorem tested40057 : Done 40057 40058 := one (join at40057p0 at40057p1 at40057p2 at40057p3)
theorem at40058 : batch kept 40058 2 = true := by decide +kernel
theorem tested40058 : Done 40058 40060 := lane at40058
theorem at40060p0 : part 40060 0 = true := by decide +kernel
theorem at40060p1 : part 40060 1 = true := by decide +kernel
theorem at40060p2 : part 40060 2 = true := by decide +kernel
theorem at40060p3 : part 40060 3 = true := by decide +kernel
theorem tested40060 : Done 40060 40061 := one (join at40060p0 at40060p1 at40060p2 at40060p3)
theorem at40061 : job kept 40061 = true := by decide +kernel
theorem tested40061 : Done 40061 40062 := one at40061
theorem at40062 : job kept 40062 = true := by decide +kernel
theorem tested40062 : Done 40062 40063 := one at40062
theorem at40063 : job kept 40063 = true := by decide +kernel
theorem tested40063 : Done 40063 40064 := one at40063
theorem at40064 : job kept 40064 = true := by decide +kernel
theorem tested40064 : Done 40064 40065 := one at40064
theorem at40065p0 : part 40065 0 = true := by decide +kernel
theorem at40065p1 : part 40065 1 = true := by decide +kernel
theorem at40065p2 : part 40065 2 = true := by decide +kernel
theorem at40065p3 : part 40065 3 = true := by decide +kernel
theorem tested40065 : Done 40065 40066 := one (join at40065p0 at40065p1 at40065p2 at40065p3)
theorem at40066p0 : part 40066 0 = true := by decide +kernel
theorem at40066p1 : part 40066 1 = true := by decide +kernel
theorem at40066p2 : part 40066 2 = true := by decide +kernel
theorem at40066p3 : part 40066 3 = true := by decide +kernel
theorem tested40066 : Done 40066 40067 := one (join at40066p0 at40066p1 at40066p2 at40066p3)
theorem at40067 : job kept 40067 = true := by decide +kernel
theorem tested40067 : Done 40067 40068 := one at40067
theorem at40068 : job kept 40068 = true := by decide +kernel
theorem tested40068 : Done 40068 40069 := one at40068
theorem at40069 : job kept 40069 = true := by decide +kernel
theorem tested40069 : Done 40069 40070 := one at40069
theorem at40070 : batch kept 40070 2 = true := by decide +kernel
theorem tested40070 : Done 40070 40072 := lane at40070
theorem at40072 : job kept 40072 = true := by decide +kernel
theorem tested40072 : Done 40072 40073 := one at40072
theorem at40073 : job kept 40073 = true := by decide +kernel
theorem tested40073 : Done 40073 40074 := one at40073
theorem at40074p0 : part 40074 0 = true := by decide +kernel
theorem at40074p1 : part 40074 1 = true := by decide +kernel
theorem at40074p2 : part 40074 2 = true := by decide +kernel
theorem at40074p3 : part 40074 3 = true := by decide +kernel
theorem tested40074 : Done 40074 40075 := one (join at40074p0 at40074p1 at40074p2 at40074p3)
theorem at40075 : job kept 40075 = true := by decide +kernel
theorem tested40075 : Done 40075 40076 := one at40075
theorem at40076 : job kept 40076 = true := by decide +kernel
theorem tested40076 : Done 40076 40077 := one at40076
theorem at40077 : job kept 40077 = true := by decide +kernel
theorem tested40077 : Done 40077 40078 := one at40077
theorem at40078 : job kept 40078 = true := by decide +kernel
theorem tested40078 : Done 40078 40079 := one at40078
theorem at40079 : job kept 40079 = true := by decide +kernel
theorem tested40079 : Done 40079 40080 := one at40079
theorem at40080 : job kept 40080 = true := by decide +kernel
theorem tested40080 : Done 40080 40081 := one at40080
theorem at40081p0 : part 40081 0 = true := by decide +kernel
theorem at40081p1 : part 40081 1 = true := by decide +kernel
theorem at40081p2 : part 40081 2 = true := by decide +kernel
theorem at40081p3 : part 40081 3 = true := by decide +kernel
theorem tested40081 : Done 40081 40082 := one (join at40081p0 at40081p1 at40081p2 at40081p3)
theorem at40082 : batch kept 40082 2 = true := by decide +kernel
theorem tested40082 : Done 40082 40084 := lane at40082
theorem at40084p0 : part 40084 0 = true := by decide +kernel
theorem at40084p1 : part 40084 1 = true := by decide +kernel
theorem at40084p2 : part 40084 2 = true := by decide +kernel
theorem at40084p3 : part 40084 3 = true := by decide +kernel
theorem tested40084 : Done 40084 40085 := one (join at40084p0 at40084p1 at40084p2 at40084p3)
theorem at40085 : job kept 40085 = true := by decide +kernel
theorem tested40085 : Done 40085 40086 := one at40085
theorem at40086 : job kept 40086 = true := by decide +kernel
theorem tested40086 : Done 40086 40087 := one at40086
theorem at40087 : batch kept 40087 2 = true := by decide +kernel
theorem tested40087 : Done 40087 40089 := lane at40087
theorem at40089p0 : part 40089 0 = true := by decide +kernel
theorem at40089p1 : part 40089 1 = true := by decide +kernel
theorem at40089p2 : part 40089 2 = true := by decide +kernel
theorem at40089p3 : part 40089 3 = true := by decide +kernel
theorem tested40089 : Done 40089 40090 := one (join at40089p0 at40089p1 at40089p2 at40089p3)
theorem at40090p0 : part 40090 0 = true := by decide +kernel
theorem at40090p1 : part 40090 1 = true := by decide +kernel
theorem at40090p2 : part 40090 2 = true := by decide +kernel
theorem at40090p3 : part 40090 3 = true := by decide +kernel
theorem tested40090 : Done 40090 40091 := one (join at40090p0 at40090p1 at40090p2 at40090p3)
theorem at40091 : job kept 40091 = true := by decide +kernel
theorem tested40091 : Done 40091 40092 := one at40091
theorem at40092 : job kept 40092 = true := by decide +kernel
theorem tested40092 : Done 40092 40093 := one at40092
theorem at40093 : batch kept 40093 2 = true := by decide +kernel
theorem tested40093 : Done 40093 40095 := lane at40093
theorem at40095 : job kept 40095 = true := by decide +kernel
theorem tested40095 : Done 40095 40096 := one at40095
theorem at40096p0 : part 40096 0 = true := by decide +kernel
theorem at40096p1 : part 40096 1 = true := by decide +kernel
theorem at40096p2 : part 40096 2 = true := by decide +kernel
theorem at40096p3 : part 40096 3 = true := by decide +kernel
theorem tested40096 : Done 40096 40097 := one (join at40096p0 at40096p1 at40096p2 at40096p3)
theorem at40097 : job kept 40097 = true := by decide +kernel
theorem tested40097 : Done 40097 40098 := one at40097
theorem at40098 : job kept 40098 = true := by decide +kernel
theorem tested40098 : Done 40098 40099 := one at40098
theorem at40099 : job kept 40099 = true := by decide +kernel
theorem tested40099 : Done 40099 40100 := one at40099
theorem at40100 : job kept 40100 = true := by decide +kernel
theorem tested40100 : Done 40100 40101 := one at40100
theorem at40101 : job kept 40101 = true := by decide +kernel
theorem tested40101 : Done 40101 40102 := one at40101
theorem at40102 : job kept 40102 = true := by decide +kernel
theorem tested40102 : Done 40102 40103 := one at40102
theorem at40103 : job kept 40103 = true := by decide +kernel
theorem tested40103 : Done 40103 40104 := one at40103
theorem at40104p0 : part 40104 0 = true := by decide +kernel
theorem at40104p1 : part 40104 1 = true := by decide +kernel
theorem at40104p2 : part 40104 2 = true := by decide +kernel
theorem at40104p3 : part 40104 3 = true := by decide +kernel
theorem tested40104 : Done 40104 40105 := one (join at40104p0 at40104p1 at40104p2 at40104p3)
theorem at40105p0 : part 40105 0 = true := by decide +kernel
theorem at40105p1 : part 40105 1 = true := by decide +kernel
theorem at40105p2 : part 40105 2 = true := by decide +kernel
theorem at40105p3 : part 40105 3 = true := by decide +kernel
theorem tested40105 : Done 40105 40106 := one (join at40105p0 at40105p1 at40105p2 at40105p3)
theorem at40106 : batch kept 40106 2 = true := by decide +kernel
theorem tested40106 : Done 40106 40108 := lane at40106
theorem at40108 : job kept 40108 = true := by decide +kernel
theorem tested40108 : Done 40108 40109 := one at40108
theorem at40109 : job kept 40109 = true := by decide +kernel
theorem tested40109 : Done 40109 40110 := one at40109
theorem at40110 : job kept 40110 = true := by decide +kernel
theorem tested40110 : Done 40110 40111 := one at40110
theorem at40111 : job kept 40111 = true := by decide +kernel
theorem tested40111 : Done 40111 40112 := one at40111
theorem at40112 : job kept 40112 = true := by decide +kernel
theorem tested40112 : Done 40112 40113 := one at40112
theorem at40113 : job kept 40113 = true := by decide +kernel
theorem tested40113 : Done 40113 40114 := one at40113
theorem at40114p0 : part 40114 0 = true := by decide +kernel
theorem at40114p1 : part 40114 1 = true := by decide +kernel
theorem at40114p2 : part 40114 2 = true := by decide +kernel
theorem at40114p3 : part 40114 3 = true := by decide +kernel
theorem tested40114 : Done 40114 40115 := one (join at40114p0 at40114p1 at40114p2 at40114p3)
theorem at40115 : job kept 40115 = true := by decide +kernel
theorem tested40115 : Done 40115 40116 := one at40115
theorem at40116p0 : part 40116 0 = true := by decide +kernel
theorem at40116p1 : part 40116 1 = true := by decide +kernel
theorem at40116p2 : part 40116 2 = true := by decide +kernel
theorem at40116p3 : part 40116 3 = true := by decide +kernel
theorem tested40116 : Done 40116 40117 := one (join at40116p0 at40116p1 at40116p2 at40116p3)
theorem at40117 : batch kept 40117 2 = true := by decide +kernel
theorem tested40117 : Done 40117 40119 := lane at40117
theorem at40119 : job kept 40119 = true := by decide +kernel
theorem tested40119 : Done 40119 40120 := one at40119
theorem at40120p0 : part 40120 0 = true := by decide +kernel
theorem at40120p1 : part 40120 1 = true := by decide +kernel
theorem at40120p2 : part 40120 2 = true := by decide +kernel
theorem at40120p3 : part 40120 3 = true := by decide +kernel
theorem tested40120 : Done 40120 40121 := one (join at40120p0 at40120p1 at40120p2 at40120p3)
theorem at40121 : job kept 40121 = true := by decide +kernel
theorem tested40121 : Done 40121 40122 := one at40121
theorem at40122 : job kept 40122 = true := by decide +kernel
theorem tested40122 : Done 40122 40123 := one at40122
theorem at40123 : job kept 40123 = true := by decide +kernel
theorem tested40123 : Done 40123 40124 := one at40123
theorem at40124 : job kept 40124 = true := by decide +kernel
theorem tested40124 : Done 40124 40125 := one at40124
theorem at40125 : job kept 40125 = true := by decide +kernel
theorem tested40125 : Done 40125 40126 := one at40125
theorem at40126p0 : part 40126 0 = true := by decide +kernel
theorem at40126p1 : part 40126 1 = true := by decide +kernel
theorem at40126p2 : part 40126 2 = true := by decide +kernel
theorem at40126p3 : part 40126 3 = true := by decide +kernel
theorem tested40126 : Done 40126 40127 := one (join at40126p0 at40126p1 at40126p2 at40126p3)
theorem at40127 : job kept 40127 = true := by decide +kernel
theorem tested40127 : Done 40127 40128 := one at40127
theorem at40128 : job kept 40128 = true := by decide +kernel
theorem tested40128 : Done 40128 40129 := one at40128
theorem at40129p0 : part 40129 0 = true := by decide +kernel
theorem at40129p1 : part 40129 1 = true := by decide +kernel
theorem at40129p2 : part 40129 2 = true := by decide +kernel
theorem at40129p3 : part 40129 3 = true := by decide +kernel
theorem tested40129 : Done 40129 40130 := one (join at40129p0 at40129p1 at40129p2 at40129p3)
theorem at40130 : batch kept 40130 2 = true := by decide +kernel
theorem tested40130 : Done 40130 40132 := lane at40130
theorem at40132p0 : part 40132 0 = true := by decide +kernel
theorem at40132p1 : part 40132 1 = true := by decide +kernel
theorem at40132p2 : part 40132 2 = true := by decide +kernel
theorem at40132p3 : part 40132 3 = true := by decide +kernel
theorem tested40132 : Done 40132 40133 := one (join at40132p0 at40132p1 at40132p2 at40132p3)
theorem at40133 : job kept 40133 = true := by decide +kernel
theorem tested40133 : Done 40133 40134 := one at40133
theorem at40134 : job kept 40134 = true := by decide +kernel
theorem tested40134 : Done 40134 40135 := one at40134
theorem at40135 : job kept 40135 = true := by decide +kernel
theorem tested40135 : Done 40135 40136 := one at40135
theorem at40136 : job kept 40136 = true := by decide +kernel
theorem tested40136 : Done 40136 40137 := one at40136
theorem at40137p0 : part 40137 0 = true := by decide +kernel
theorem at40137p1 : part 40137 1 = true := by decide +kernel
theorem at40137p2 : part 40137 2 = true := by decide +kernel
theorem at40137p3 : part 40137 3 = true := by decide +kernel
theorem tested40137 : Done 40137 40138 := one (join at40137p0 at40137p1 at40137p2 at40137p3)
theorem at40138 : job kept 40138 = true := by decide +kernel
theorem tested40138 : Done 40138 40139 := one at40138
theorem at40139 : job kept 40139 = true := by decide +kernel
theorem tested40139 : Done 40139 40140 := one at40139
theorem at40140 : job kept 40140 = true := by decide +kernel
theorem tested40140 : Done 40140 40141 := one at40140
theorem at40141 : job kept 40141 = true := by decide +kernel
theorem tested40141 : Done 40141 40142 := one at40141
theorem at40142 : batch kept 40142 2 = true := by decide +kernel
theorem tested40142 : Done 40142 40144 := lane at40142
theorem at40144p0 : part 40144 0 = true := by decide +kernel
theorem at40144p1 : part 40144 1 = true := by decide +kernel
theorem at40144p2 : part 40144 2 = true := by decide +kernel
theorem at40144p3 : part 40144 3 = true := by decide +kernel
theorem tested40144 : Done 40144 40145 := one (join at40144p0 at40144p1 at40144p2 at40144p3)
theorem at40145 : job kept 40145 = true := by decide +kernel
theorem tested40145 : Done 40145 40146 := one at40145
theorem at40146p0 : part 40146 0 = true := by decide +kernel
theorem at40146p1 : part 40146 1 = true := by decide +kernel
theorem at40146p2 : part 40146 2 = true := by decide +kernel
theorem at40146p3 : part 40146 3 = true := by decide +kernel
theorem tested40146 : Done 40146 40147 := one (join at40146p0 at40146p1 at40146p2 at40146p3)
theorem at40147 : job kept 40147 = true := by decide +kernel
theorem tested40147 : Done 40147 40148 := one at40147
theorem at40148 : batch kept 40148 2 = true := by decide +kernel
theorem tested40148 : Done 40148 40150 := lane at40148
theorem at40150 : job kept 40150 = true := by decide +kernel
theorem tested40150 : Done 40150 40151 := one at40150
theorem at40151 : job kept 40151 = true := by decide +kernel
theorem tested40151 : Done 40151 40152 := one at40151
theorem at40152 : job kept 40152 = true := by decide +kernel
theorem tested40152 : Done 40152 40153 := one at40152
theorem at40153p0 : part 40153 0 = true := by decide +kernel
theorem at40153p1 : part 40153 1 = true := by decide +kernel
theorem at40153p2 : part 40153 2 = true := by decide +kernel
theorem at40153p3 : part 40153 3 = true := by decide +kernel
theorem tested40153 : Done 40153 40154 := one (join at40153p0 at40153p1 at40153p2 at40153p3)
theorem at40154 : job kept 40154 = true := by decide +kernel
theorem tested40154 : Done 40154 40155 := one at40154
theorem at40155 : job kept 40155 = true := by decide +kernel
theorem tested40155 : Done 40155 40156 := one at40155
theorem at40156p0 : part 40156 0 = true := by decide +kernel
theorem at40156p1 : part 40156 1 = true := by decide +kernel
theorem at40156p2 : part 40156 2 = true := by decide +kernel
theorem at40156p3 : part 40156 3 = true := by decide +kernel
theorem tested40156 : Done 40156 40157 := one (join at40156p0 at40156p1 at40156p2 at40156p3)
theorem at40157 : batch kept 40157 2 = true := by decide +kernel
theorem tested40157 : Done 40157 40159 := lane at40157
theorem at40159 : job kept 40159 = true := by decide +kernel
theorem tested40159 : Done 40159 40160 := one at40159
theorem at40160 : job kept 40160 = true := by decide +kernel
theorem tested40160 : Done 40160 40161 := one at40160
theorem at40161p0 : part 40161 0 = true := by decide +kernel
theorem at40161p1 : part 40161 1 = true := by decide +kernel
theorem at40161p2 : part 40161 2 = true := by decide +kernel
theorem at40161p3 : part 40161 3 = true := by decide +kernel
theorem tested40161 : Done 40161 40162 := one (join at40161p0 at40161p1 at40161p2 at40161p3)
theorem at40162 : job kept 40162 = true := by decide +kernel
theorem tested40162 : Done 40162 40163 := one at40162
theorem at40163 : job kept 40163 = true := by decide +kernel
theorem tested40163 : Done 40163 40164 := one at40163
theorem at40164p0 : part 40164 0 = true := by decide +kernel
theorem at40164p1 : part 40164 1 = true := by decide +kernel
theorem at40164p2 : part 40164 2 = true := by decide +kernel
theorem at40164p3 : part 40164 3 = true := by decide +kernel
theorem tested40164 : Done 40164 40165 := one (join at40164p0 at40164p1 at40164p2 at40164p3)
theorem at40165 : job kept 40165 = true := by decide +kernel
theorem tested40165 : Done 40165 40166 := one at40165
theorem at40166 : batch kept 40166 2 = true := by decide +kernel
theorem tested40166 : Done 40166 40168 := lane at40166
theorem at40168p0 : part 40168 0 = true := by decide +kernel
theorem at40168p1 : part 40168 1 = true := by decide +kernel
theorem at40168p2 : part 40168 2 = true := by decide +kernel
theorem at40168p3 : part 40168 3 = true := by decide +kernel
theorem tested40168 : Done 40168 40169 := one (join at40168p0 at40168p1 at40168p2 at40168p3)
theorem at40169 : job kept 40169 = true := by decide +kernel
theorem tested40169 : Done 40169 40170 := one at40169
theorem at40170 : job kept 40170 = true := by decide +kernel
theorem tested40170 : Done 40170 40171 := one at40170
theorem at40171 : job kept 40171 = true := by decide +kernel
theorem tested40171 : Done 40171 40172 := one at40171
theorem at40172 : batch kept 40172 2 = true := by decide +kernel
theorem tested40172 : Done 40172 40174 := lane at40172
theorem at40174p0 : part 40174 0 = true := by decide +kernel
theorem at40174p1 : part 40174 1 = true := by decide +kernel
theorem at40174p2 : part 40174 2 = true := by decide +kernel
theorem at40174p3 : part 40174 3 = true := by decide +kernel
theorem tested40174 : Done 40174 40175 := one (join at40174p0 at40174p1 at40174p2 at40174p3)
theorem at40175 : job kept 40175 = true := by decide +kernel
theorem tested40175 : Done 40175 40176 := one at40175
theorem at40176 : job kept 40176 = true := by decide +kernel
theorem tested40176 : Done 40176 40177 := one at40176
theorem at40177p0 : part 40177 0 = true := by decide +kernel
theorem at40177p1 : part 40177 1 = true := by decide +kernel
theorem at40177p2 : part 40177 2 = true := by decide +kernel
theorem at40177p3 : part 40177 3 = true := by decide +kernel
theorem tested40177 : Done 40177 40178 := one (join at40177p0 at40177p1 at40177p2 at40177p3)
theorem at40178 : job kept 40178 = true := by decide +kernel
theorem tested40178 : Done 40178 40179 := one at40178
theorem at40179 : job kept 40179 = true := by decide +kernel
theorem tested40179 : Done 40179 40180 := one at40179
theorem at40180p0 : part 40180 0 = true := by decide +kernel
theorem at40180p1 : part 40180 1 = true := by decide +kernel
theorem at40180p2 : part 40180 2 = true := by decide +kernel
theorem at40180p3 : part 40180 3 = true := by decide +kernel
theorem tested40180 : Done 40180 40181 := one (join at40180p0 at40180p1 at40180p2 at40180p3)
theorem at40181 : job kept 40181 = true := by decide +kernel
theorem tested40181 : Done 40181 40182 := one at40181
theorem at40182 : job kept 40182 = true := by decide +kernel
theorem tested40182 : Done 40182 40183 := one at40182
theorem at40183 : job kept 40183 = true := by decide +kernel
theorem tested40183 : Done 40183 40184 := one at40183
theorem at40184 : job kept 40184 = true := by decide +kernel
theorem tested40184 : Done 40184 40185 := one at40184
theorem at40185 : job kept 40185 = true := by decide +kernel
theorem tested40185 : Done 40185 40186 := one at40185
theorem at40186p0 : part 40186 0 = true := by decide +kernel
theorem at40186p1 : part 40186 1 = true := by decide +kernel
theorem at40186p2 : part 40186 2 = true := by decide +kernel
theorem at40186p3 : part 40186 3 = true := by decide +kernel
theorem tested40186 : Done 40186 40187 := one (join at40186p0 at40186p1 at40186p2 at40186p3)
theorem at40187 : job kept 40187 = true := by decide +kernel
theorem tested40187 : Done 40187 40188 := one at40187
theorem at40188 : job kept 40188 = true := by decide +kernel
theorem tested40188 : Done 40188 40189 := one at40188
theorem at40189 : job kept 40189 = true := by decide +kernel
theorem tested40189 : Done 40189 40190 := one at40189
theorem at40190 : batch kept 40190 2 = true := by decide +kernel
theorem tested40190 : Done 40190 40192 := lane at40190
theorem at40192 : job kept 40192 = true := by decide +kernel
theorem tested40192 : Done 40192 40193 := one at40192
theorem at40193 : job kept 40193 = true := by decide +kernel
theorem tested40193 : Done 40193 40194 := one at40193
theorem at40194 : job kept 40194 = true := by decide +kernel
theorem tested40194 : Done 40194 40195 := one at40194
theorem at40195 : job kept 40195 = true := by decide +kernel
theorem tested40195 : Done 40195 40196 := one at40195
theorem at40196 : job kept 40196 = true := by decide +kernel
theorem tested40196 : Done 40196 40197 := one at40196
theorem at40197 : job kept 40197 = true := by decide +kernel
theorem tested40197 : Done 40197 40198 := one at40197
theorem at40198 : job kept 40198 = true := by decide +kernel
theorem tested40198 : Done 40198 40199 := one at40198
theorem at40199 : job kept 40199 = true := by decide +kernel
theorem tested40199 : Done 40199 40200 := one at40199
theorem at40200p0 : part 40200 0 = true := by decide +kernel
theorem at40200p1 : part 40200 1 = true := by decide +kernel
theorem at40200p2 : part 40200 2 = true := by decide +kernel
theorem at40200p3 : part 40200 3 = true := by decide +kernel
theorem tested40200 : Done 40200 40201 := one (join at40200p0 at40200p1 at40200p2 at40200p3)
theorem at40201p0 : part 40201 0 = true := by decide +kernel
theorem at40201p1 : part 40201 1 = true := by decide +kernel
theorem at40201p2 : part 40201 2 = true := by decide +kernel
theorem at40201p3 : part 40201 3 = true := by decide +kernel
theorem tested40201 : Done 40201 40202 := one (join at40201p0 at40201p1 at40201p2 at40201p3)
theorem at40202 : batch kept 40202 2 = true := by decide +kernel
theorem tested40202 : Done 40202 40204 := lane at40202
theorem at40204p0 : part 40204 0 = true := by decide +kernel
theorem at40204p1 : part 40204 1 = true := by decide +kernel
theorem at40204p2 : part 40204 2 = true := by decide +kernel
theorem at40204p3 : part 40204 3 = true := by decide +kernel
theorem tested40204 : Done 40204 40205 := one (join at40204p0 at40204p1 at40204p2 at40204p3)
theorem at40205 : job kept 40205 = true := by decide +kernel
theorem tested40205 : Done 40205 40206 := one at40205
theorem at40206 : job kept 40206 = true := by decide +kernel
theorem tested40206 : Done 40206 40207 := one at40206
theorem at40207 : job kept 40207 = true := by decide +kernel
theorem tested40207 : Done 40207 40208 := one at40207
theorem at40208 : job kept 40208 = true := by decide +kernel
theorem tested40208 : Done 40208 40209 := one at40208
theorem at40209p0 : part 40209 0 = true := by decide +kernel
theorem at40209p1 : part 40209 1 = true := by decide +kernel
theorem at40209p2 : part 40209 2 = true := by decide +kernel
theorem at40209p3 : part 40209 3 = true := by decide +kernel
theorem tested40209 : Done 40209 40210 := one (join at40209p0 at40209p1 at40209p2 at40209p3)
theorem at40210p0 : part 40210 0 = true := by decide +kernel
theorem at40210p1 : part 40210 1 = true := by decide +kernel
theorem at40210p2 : part 40210 2 = true := by decide +kernel
theorem at40210p3 : part 40210 3 = true := by decide +kernel
theorem tested40210 : Done 40210 40211 := one (join at40210p0 at40210p1 at40210p2 at40210p3)

theorem page40016 : Done 40016 40211 :=
  (pair (pair (pair (pair (pair (pair (pair tested40016 tested40017) (pair tested40018 (pair tested40019 tested40020))) (pair (pair tested40021 (pair tested40022 tested40024)) (pair tested40025 (pair tested40026 tested40027)))) (pair (pair (pair tested40028 tested40029) (pair tested40030 (pair tested40031 tested40032))) (pair (pair tested40033 (pair tested40034 tested40035)) (pair tested40036 (pair tested40037 tested40039))))) (pair (pair (pair (pair tested40040 tested40041) (pair tested40042 (pair tested40043 tested40044))) (pair (pair tested40045 (pair tested40046 tested40048)) (pair tested40049 (pair tested40050 tested40051)))) (pair (pair (pair tested40052 tested40054) (pair tested40055 (pair tested40056 tested40057))) (pair (pair tested40058 (pair tested40060 tested40061)) (pair tested40062 (pair tested40063 tested40064)))))) (pair (pair (pair (pair (pair tested40065 tested40066) (pair tested40067 (pair tested40068 tested40069))) (pair (pair tested40070 (pair tested40072 tested40073)) (pair tested40074 (pair tested40075 tested40076)))) (pair (pair (pair tested40077 tested40078) (pair tested40079 (pair tested40080 tested40081))) (pair (pair tested40082 (pair tested40084 tested40085)) (pair tested40086 (pair tested40087 tested40089))))) (pair (pair (pair (pair tested40090 tested40091) (pair tested40092 (pair tested40093 tested40095))) (pair (pair tested40096 (pair tested40097 tested40098)) (pair tested40099 (pair tested40100 tested40101)))) (pair (pair (pair tested40102 tested40103) (pair tested40104 (pair tested40105 tested40106))) (pair (pair tested40108 (pair tested40109 tested40110)) (pair tested40111 (pair tested40112 tested40113))))))) (pair (pair (pair (pair (pair (pair tested40114 tested40115) (pair tested40116 (pair tested40117 tested40119))) (pair (pair tested40120 (pair tested40121 tested40122)) (pair tested40123 (pair tested40124 tested40125)))) (pair (pair (pair tested40126 tested40127) (pair tested40128 (pair tested40129 tested40130))) (pair (pair tested40132 (pair tested40133 tested40134)) (pair tested40135 (pair tested40136 tested40137))))) (pair (pair (pair (pair tested40138 tested40139) (pair tested40140 (pair tested40141 tested40142))) (pair (pair tested40144 (pair tested40145 tested40146)) (pair tested40147 (pair tested40148 tested40150)))) (pair (pair (pair tested40151 tested40152) (pair tested40153 (pair tested40154 tested40155))) (pair (pair tested40156 (pair tested40157 tested40159)) (pair tested40160 (pair tested40161 tested40162)))))) (pair (pair (pair (pair (pair tested40163 tested40164) (pair tested40165 (pair tested40166 tested40168))) (pair (pair tested40169 (pair tested40170 tested40171)) (pair tested40172 (pair tested40174 tested40175)))) (pair (pair (pair tested40176 tested40177) (pair tested40178 (pair tested40179 tested40180))) (pair (pair tested40181 (pair tested40182 tested40183)) (pair tested40184 (pair tested40185 tested40186))))) (pair (pair (pair (pair tested40187 tested40188) (pair tested40189 (pair tested40190 tested40192))) (pair (pair tested40193 (pair tested40194 tested40195)) (pair tested40196 (pair tested40197 tested40198)))) (pair (pair (pair tested40199 tested40200) (pair tested40201 (pair tested40202 tested40204))) (pair (pair tested40205 (pair tested40206 tested40207)) (pair tested40208 (pair tested40209 tested40210))))))))

end A366724.Junco
#print axioms A366724.Junco.page40016
