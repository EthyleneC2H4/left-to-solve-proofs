import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at7002 : job kept 7002 = true := by decide +kernel
theorem tested7002 : Done 7002 7003 := one at7002
theorem at7003 : job kept 7003 = true := by decide +kernel
theorem tested7003 : Done 7003 7004 := one at7003
theorem at7004 : batch kept 7004 2 = true := by decide +kernel
theorem tested7004 : Done 7004 7006 := lane at7004
theorem at7006p0 : part 7006 0 = true := by decide +kernel
theorem at7006p1 : part 7006 1 = true := by decide +kernel
theorem at7006p2 : part 7006 2 = true := by decide +kernel
theorem at7006p3 : part 7006 3 = true := by decide +kernel
theorem tested7006 : Done 7006 7007 := one (join at7006p0 at7006p1 at7006p2 at7006p3)
theorem at7007 : job kept 7007 = true := by decide +kernel
theorem tested7007 : Done 7007 7008 := one at7007
theorem at7008 : job kept 7008 = true := by decide +kernel
theorem tested7008 : Done 7008 7009 := one at7008
theorem at7009p0 : part 7009 0 = true := by decide +kernel
theorem at7009p1 : part 7009 1 = true := by decide +kernel
theorem at7009p2 : part 7009 2 = true := by decide +kernel
theorem at7009p3 : part 7009 3 = true := by decide +kernel
theorem tested7009 : Done 7009 7010 := one (join at7009p0 at7009p1 at7009p2 at7009p3)
theorem at7010 : batch kept 7010 2 = true := by decide +kernel
theorem tested7010 : Done 7010 7012 := lane at7010
theorem at7012 : job kept 7012 = true := by decide +kernel
theorem tested7012 : Done 7012 7013 := one at7012
theorem at7013 : job kept 7013 = true := by decide +kernel
theorem tested7013 : Done 7013 7014 := one at7013
theorem at7014 : job kept 7014 = true := by decide +kernel
theorem tested7014 : Done 7014 7015 := one at7014
theorem at7015 : job kept 7015 = true := by decide +kernel
theorem tested7015 : Done 7015 7016 := one at7015
theorem at7016 : job kept 7016 = true := by decide +kernel
theorem tested7016 : Done 7016 7017 := one at7016
theorem at7017 : job kept 7017 = true := by decide +kernel
theorem tested7017 : Done 7017 7018 := one at7017
theorem at7018 : job kept 7018 = true := by decide +kernel
theorem tested7018 : Done 7018 7019 := one at7018
theorem at7019 : job kept 7019 = true := by decide +kernel
theorem tested7019 : Done 7019 7020 := one at7019
theorem at7020 : job kept 7020 = true := by decide +kernel
theorem tested7020 : Done 7020 7021 := one at7020
theorem at7021 : job kept 7021 = true := by decide +kernel
theorem tested7021 : Done 7021 7022 := one at7021
theorem at7022 : batch kept 7022 2 = true := by decide +kernel
theorem tested7022 : Done 7022 7024 := lane at7022
theorem at7024p0 : part 7024 0 = true := by decide +kernel
theorem at7024p1 : part 7024 1 = true := by decide +kernel
theorem at7024p2 : part 7024 2 = true := by decide +kernel
theorem at7024p3 : part 7024 3 = true := by decide +kernel
theorem tested7024 : Done 7024 7025 := one (join at7024p0 at7024p1 at7024p2 at7024p3)
theorem at7025 : job kept 7025 = true := by decide +kernel
theorem tested7025 : Done 7025 7026 := one at7025
theorem at7026 : job kept 7026 = true := by decide +kernel
theorem tested7026 : Done 7026 7027 := one at7026
theorem at7027 : job kept 7027 = true := by decide +kernel
theorem tested7027 : Done 7027 7028 := one at7027
theorem at7028 : job kept 7028 = true := by decide +kernel
theorem tested7028 : Done 7028 7029 := one at7028
theorem at7029 : job kept 7029 = true := by decide +kernel
theorem tested7029 : Done 7029 7030 := one at7029
theorem at7030p0 : part 7030 0 = true := by decide +kernel
theorem at7030p1 : part 7030 1 = true := by decide +kernel
theorem at7030p2 : part 7030 2 = true := by decide +kernel
theorem at7030p3 : part 7030 3 = true := by decide +kernel
theorem tested7030 : Done 7030 7031 := one (join at7030p0 at7030p1 at7030p2 at7030p3)
theorem at7031 : batch kept 7031 2 = true := by decide +kernel
theorem tested7031 : Done 7031 7033 := lane at7031
theorem at7033p0 : part 7033 0 = true := by decide +kernel
theorem at7033p1 : part 7033 1 = true := by decide +kernel
theorem at7033p2 : part 7033 2 = true := by decide +kernel
theorem at7033p3 : part 7033 3 = true := by decide +kernel
theorem tested7033 : Done 7033 7034 := one (join at7033p0 at7033p1 at7033p2 at7033p3)
theorem at7034 : job kept 7034 = true := by decide +kernel
theorem tested7034 : Done 7034 7035 := one at7034
theorem at7035 : job kept 7035 = true := by decide +kernel
theorem tested7035 : Done 7035 7036 := one at7035
theorem at7036p0 : part 7036 0 = true := by decide +kernel
theorem at7036p1 : part 7036 1 = true := by decide +kernel
theorem at7036p2 : part 7036 2 = true := by decide +kernel
theorem at7036p3 : part 7036 3 = true := by decide +kernel
theorem tested7036 : Done 7036 7037 := one (join at7036p0 at7036p1 at7036p2 at7036p3)
theorem at7037 : batch kept 7037 2 = true := by decide +kernel
theorem tested7037 : Done 7037 7039 := lane at7037
theorem at7039 : job kept 7039 = true := by decide +kernel
theorem tested7039 : Done 7039 7040 := one at7039
theorem at7040 : job kept 7040 = true := by decide +kernel
theorem tested7040 : Done 7040 7041 := one at7040
theorem at7041p0 : part 7041 0 = true := by decide +kernel
theorem at7041p1 : part 7041 1 = true := by decide +kernel
theorem at7041p2 : part 7041 2 = true := by decide +kernel
theorem at7041p3 : part 7041 3 = true := by decide +kernel
theorem tested7041 : Done 7041 7042 := one (join at7041p0 at7041p1 at7041p2 at7041p3)
theorem at7042 : job kept 7042 = true := by decide +kernel
theorem tested7042 : Done 7042 7043 := one at7042
theorem at7043 : job kept 7043 = true := by decide +kernel
theorem tested7043 : Done 7043 7044 := one at7043
theorem at7044p0 : part 7044 0 = true := by decide +kernel
theorem at7044p1 : part 7044 1 = true := by decide +kernel
theorem at7044p2 : part 7044 2 = true := by decide +kernel
theorem at7044p3 : part 7044 3 = true := by decide +kernel
theorem tested7044 : Done 7044 7045 := one (join at7044p0 at7044p1 at7044p2 at7044p3)
theorem at7045 : job kept 7045 = true := by decide +kernel
theorem tested7045 : Done 7045 7046 := one at7045
theorem at7046 : batch kept 7046 2 = true := by decide +kernel
theorem tested7046 : Done 7046 7048 := lane at7046
theorem at7048p0 : part 7048 0 = true := by decide +kernel
theorem at7048p1 : part 7048 1 = true := by decide +kernel
theorem at7048p2 : part 7048 2 = true := by decide +kernel
theorem at7048p3 : part 7048 3 = true := by decide +kernel
theorem tested7048 : Done 7048 7049 := one (join at7048p0 at7048p1 at7048p2 at7048p3)
theorem at7049 : job kept 7049 = true := by decide +kernel
theorem tested7049 : Done 7049 7050 := one at7049
theorem at7050 : job kept 7050 = true := by decide +kernel
theorem tested7050 : Done 7050 7051 := one at7050
theorem at7051 : job kept 7051 = true := by decide +kernel
theorem tested7051 : Done 7051 7052 := one at7051
theorem at7052 : batch kept 7052 2 = true := by decide +kernel
theorem tested7052 : Done 7052 7054 := lane at7052
theorem at7054 : job kept 7054 = true := by decide +kernel
theorem tested7054 : Done 7054 7055 := one at7054
theorem at7055 : job kept 7055 = true := by decide +kernel
theorem tested7055 : Done 7055 7056 := one at7055
theorem at7056 : job kept 7056 = true := by decide +kernel
theorem tested7056 : Done 7056 7057 := one at7056
theorem at7057p0 : part 7057 0 = true := by decide +kernel
theorem at7057p1 : part 7057 1 = true := by decide +kernel
theorem at7057p2 : part 7057 2 = true := by decide +kernel
theorem at7057p3 : part 7057 3 = true := by decide +kernel
theorem tested7057 : Done 7057 7058 := one (join at7057p0 at7057p1 at7057p2 at7057p3)
theorem at7058 : batch kept 7058 2 = true := by decide +kernel
theorem tested7058 : Done 7058 7060 := lane at7058
theorem at7060p0 : part 7060 0 = true := by decide +kernel
theorem at7060p1 : part 7060 1 = true := by decide +kernel
theorem at7060p2 : part 7060 2 = true := by decide +kernel
theorem at7060p3 : part 7060 3 = true := by decide +kernel
theorem tested7060 : Done 7060 7061 := one (join at7060p0 at7060p1 at7060p2 at7060p3)
theorem at7061 : job kept 7061 = true := by decide +kernel
theorem tested7061 : Done 7061 7062 := one at7061
theorem at7062 : job kept 7062 = true := by decide +kernel
theorem tested7062 : Done 7062 7063 := one at7062
theorem at7063 : job kept 7063 = true := by decide +kernel
theorem tested7063 : Done 7063 7064 := one at7063
theorem at7064 : job kept 7064 = true := by decide +kernel
theorem tested7064 : Done 7064 7065 := one at7064
theorem at7065p0 : part 7065 0 = true := by decide +kernel
theorem at7065p1 : part 7065 1 = true := by decide +kernel
theorem at7065p2 : part 7065 2 = true := by decide +kernel
theorem at7065p3 : part 7065 3 = true := by decide +kernel
theorem tested7065 : Done 7065 7066 := one (join at7065p0 at7065p1 at7065p2 at7065p3)
theorem at7066 : job kept 7066 = true := by decide +kernel
theorem tested7066 : Done 7066 7067 := one at7066
theorem at7067 : batch kept 7067 2 = true := by decide +kernel
theorem tested7067 : Done 7067 7069 := lane at7067
theorem at7069 : job kept 7069 = true := by decide +kernel
theorem tested7069 : Done 7069 7070 := one at7069
theorem at7070 : job kept 7070 = true := by decide +kernel
theorem tested7070 : Done 7070 7071 := one at7070
theorem at7071 : job kept 7071 = true := by decide +kernel
theorem tested7071 : Done 7071 7072 := one at7071
theorem at7072p0 : part 7072 0 = true := by decide +kernel
theorem at7072p1 : part 7072 1 = true := by decide +kernel
theorem at7072p2 : part 7072 2 = true := by decide +kernel
theorem at7072p3 : part 7072 3 = true := by decide +kernel
theorem tested7072 : Done 7072 7073 := one (join at7072p0 at7072p1 at7072p2 at7072p3)
theorem at7073 : job kept 7073 = true := by decide +kernel
theorem tested7073 : Done 7073 7074 := one at7073
theorem at7074 : job kept 7074 = true := by decide +kernel
theorem tested7074 : Done 7074 7075 := one at7074
theorem at7075 : job kept 7075 = true := by decide +kernel
theorem tested7075 : Done 7075 7076 := one at7075
theorem at7076 : job kept 7076 = true := by decide +kernel
theorem tested7076 : Done 7076 7077 := one at7076
theorem at7077 : job kept 7077 = true := by decide +kernel
theorem tested7077 : Done 7077 7078 := one at7077
theorem at7078 : job kept 7078 = true := by decide +kernel
theorem tested7078 : Done 7078 7079 := one at7078
theorem at7079 : job kept 7079 = true := by decide +kernel
theorem tested7079 : Done 7079 7080 := one at7079
theorem at7080 : job kept 7080 = true := by decide +kernel
theorem tested7080 : Done 7080 7081 := one at7080
theorem at7081p0 : part 7081 0 = true := by decide +kernel
theorem at7081p1 : part 7081 1 = true := by decide +kernel
theorem at7081p2 : part 7081 2 = true := by decide +kernel
theorem at7081p3 : part 7081 3 = true := by decide +kernel
theorem tested7081 : Done 7081 7082 := one (join at7081p0 at7081p1 at7081p2 at7081p3)
theorem at7082 : batch kept 7082 2 = true := by decide +kernel
theorem tested7082 : Done 7082 7084 := lane at7082
theorem at7084p0 : part 7084 0 = true := by decide +kernel
theorem at7084p1 : part 7084 1 = true := by decide +kernel
theorem at7084p2 : part 7084 2 = true := by decide +kernel
theorem at7084p3 : part 7084 3 = true := by decide +kernel
theorem tested7084 : Done 7084 7085 := one (join at7084p0 at7084p1 at7084p2 at7084p3)
theorem at7085 : job kept 7085 = true := by decide +kernel
theorem tested7085 : Done 7085 7086 := one at7085
theorem at7086 : job kept 7086 = true := by decide +kernel
theorem tested7086 : Done 7086 7087 := one at7086
theorem at7087 : batch kept 7087 2 = true := by decide +kernel
theorem tested7087 : Done 7087 7089 := lane at7087
theorem at7089p0 : part 7089 0 = true := by decide +kernel
theorem at7089p1 : part 7089 1 = true := by decide +kernel
theorem at7089p2 : part 7089 2 = true := by decide +kernel
theorem at7089p3 : part 7089 3 = true := by decide +kernel
theorem tested7089 : Done 7089 7090 := one (join at7089p0 at7089p1 at7089p2 at7089p3)
theorem at7090p0 : part 7090 0 = true := by decide +kernel
theorem at7090p1 : part 7090 1 = true := by decide +kernel
theorem at7090p2 : part 7090 2 = true := by decide +kernel
theorem at7090p3 : part 7090 3 = true := by decide +kernel
theorem tested7090 : Done 7090 7091 := one (join at7090p0 at7090p1 at7090p2 at7090p3)
theorem at7091 : job kept 7091 = true := by decide +kernel
theorem tested7091 : Done 7091 7092 := one at7091
theorem at7092 : job kept 7092 = true := by decide +kernel
theorem tested7092 : Done 7092 7093 := one at7092
theorem at7093 : job kept 7093 = true := by decide +kernel
theorem tested7093 : Done 7093 7094 := one at7093
theorem at7094 : batch kept 7094 2 = true := by decide +kernel
theorem tested7094 : Done 7094 7096 := lane at7094
theorem at7096p0 : part 7096 0 = true := by decide +kernel
theorem at7096p1 : part 7096 1 = true := by decide +kernel
theorem at7096p2 : part 7096 2 = true := by decide +kernel
theorem at7096p3 : part 7096 3 = true := by decide +kernel
theorem tested7096 : Done 7096 7097 := one (join at7096p0 at7096p1 at7096p2 at7096p3)
theorem at7097 : job kept 7097 = true := by decide +kernel
theorem tested7097 : Done 7097 7098 := one at7097
theorem at7098 : job kept 7098 = true := by decide +kernel
theorem tested7098 : Done 7098 7099 := one at7098
theorem at7099 : job kept 7099 = true := by decide +kernel
theorem tested7099 : Done 7099 7100 := one at7099
theorem at7100 : job kept 7100 = true := by decide +kernel
theorem tested7100 : Done 7100 7101 := one at7100
theorem at7101 : job kept 7101 = true := by decide +kernel
theorem tested7101 : Done 7101 7102 := one at7101
theorem at7102 : job kept 7102 = true := by decide +kernel
theorem tested7102 : Done 7102 7103 := one at7102
theorem at7103 : job kept 7103 = true := by decide +kernel
theorem tested7103 : Done 7103 7104 := one at7103
theorem at7104p0 : part 7104 0 = true := by decide +kernel
theorem at7104p1 : part 7104 1 = true := by decide +kernel
theorem at7104p2 : part 7104 2 = true := by decide +kernel
theorem at7104p3 : part 7104 3 = true := by decide +kernel
theorem tested7104 : Done 7104 7105 := one (join at7104p0 at7104p1 at7104p2 at7104p3)
theorem at7105p0 : part 7105 0 = true := by decide +kernel
theorem at7105p1 : part 7105 1 = true := by decide +kernel
theorem at7105p2 : part 7105 2 = true := by decide +kernel
theorem at7105p3 : part 7105 3 = true := by decide +kernel
theorem tested7105 : Done 7105 7106 := one (join at7105p0 at7105p1 at7105p2 at7105p3)
theorem at7106 : job kept 7106 = true := by decide +kernel
theorem tested7106 : Done 7106 7107 := one at7106
theorem at7107 : job kept 7107 = true := by decide +kernel
theorem tested7107 : Done 7107 7108 := one at7107
theorem at7108 : job kept 7108 = true := by decide +kernel
theorem tested7108 : Done 7108 7109 := one at7108
theorem at7109 : batch kept 7109 2 = true := by decide +kernel
theorem tested7109 : Done 7109 7111 := lane at7109
theorem at7111 : job kept 7111 = true := by decide +kernel
theorem tested7111 : Done 7111 7112 := one at7111
theorem at7112 : job kept 7112 = true := by decide +kernel
theorem tested7112 : Done 7112 7113 := one at7112
theorem at7113 : job kept 7113 = true := by decide +kernel
theorem tested7113 : Done 7113 7114 := one at7113
theorem at7114p0 : part 7114 0 = true := by decide +kernel
theorem at7114p1 : part 7114 1 = true := by decide +kernel
theorem at7114p2 : part 7114 2 = true := by decide +kernel
theorem at7114p3 : part 7114 3 = true := by decide +kernel
theorem tested7114 : Done 7114 7115 := one (join at7114p0 at7114p1 at7114p2 at7114p3)
theorem at7115 : job kept 7115 = true := by decide +kernel
theorem tested7115 : Done 7115 7116 := one at7115
theorem at7116p0 : part 7116 0 = true := by decide +kernel
theorem at7116p1 : part 7116 1 = true := by decide +kernel
theorem at7116p2 : part 7116 2 = true := by decide +kernel
theorem at7116p3 : part 7116 3 = true := by decide +kernel
theorem tested7116 : Done 7116 7117 := one (join at7116p0 at7116p1 at7116p2 at7116p3)
theorem at7117 : batch kept 7117 2 = true := by decide +kernel
theorem tested7117 : Done 7117 7119 := lane at7117
theorem at7119 : job kept 7119 = true := by decide +kernel
theorem tested7119 : Done 7119 7120 := one at7119
theorem at7120p0 : part 7120 0 = true := by decide +kernel
theorem at7120p1 : part 7120 1 = true := by decide +kernel
theorem at7120p2 : part 7120 2 = true := by decide +kernel
theorem at7120p3 : part 7120 3 = true := by decide +kernel
theorem tested7120 : Done 7120 7121 := one (join at7120p0 at7120p1 at7120p2 at7120p3)
theorem at7121 : job kept 7121 = true := by decide +kernel
theorem tested7121 : Done 7121 7122 := one at7121
theorem at7122 : job kept 7122 = true := by decide +kernel
theorem tested7122 : Done 7122 7123 := one at7122
theorem at7123 : job kept 7123 = true := by decide +kernel
theorem tested7123 : Done 7123 7124 := one at7123
theorem at7124 : job kept 7124 = true := by decide +kernel
theorem tested7124 : Done 7124 7125 := one at7124
theorem at7125 : job kept 7125 = true := by decide +kernel
theorem tested7125 : Done 7125 7126 := one at7125
theorem at7126p0 : part 7126 0 = true := by decide +kernel
theorem at7126p1 : part 7126 1 = true := by decide +kernel
theorem at7126p2 : part 7126 2 = true := by decide +kernel
theorem at7126p3 : part 7126 3 = true := by decide +kernel
theorem tested7126 : Done 7126 7127 := one (join at7126p0 at7126p1 at7126p2 at7126p3)
theorem at7127 : job kept 7127 = true := by decide +kernel
theorem tested7127 : Done 7127 7128 := one at7127
theorem at7128 : job kept 7128 = true := by decide +kernel
theorem tested7128 : Done 7128 7129 := one at7128
theorem at7129p0 : part 7129 0 = true := by decide +kernel
theorem at7129p1 : part 7129 1 = true := by decide +kernel
theorem at7129p2 : part 7129 2 = true := by decide +kernel
theorem at7129p3 : part 7129 3 = true := by decide +kernel
theorem tested7129 : Done 7129 7130 := one (join at7129p0 at7129p1 at7129p2 at7129p3)
theorem at7130 : batch kept 7130 2 = true := by decide +kernel
theorem tested7130 : Done 7130 7132 := lane at7130
theorem at7132p0 : part 7132 0 = true := by decide +kernel
theorem at7132p1 : part 7132 1 = true := by decide +kernel
theorem at7132p2 : part 7132 2 = true := by decide +kernel
theorem at7132p3 : part 7132 3 = true := by decide +kernel
theorem tested7132 : Done 7132 7133 := one (join at7132p0 at7132p1 at7132p2 at7132p3)
theorem at7133 : job kept 7133 = true := by decide +kernel
theorem tested7133 : Done 7133 7134 := one at7133
theorem at7134p0 : part 7134 0 = true := by decide +kernel
theorem at7134p1 : part 7134 1 = true := by decide +kernel
theorem at7134p2 : part 7134 2 = true := by decide +kernel
theorem at7134p3 : part 7134 3 = true := by decide +kernel
theorem tested7134 : Done 7134 7135 := one (join at7134p0 at7134p1 at7134p2 at7134p3)
theorem at7135 : job kept 7135 = true := by decide +kernel
theorem tested7135 : Done 7135 7136 := one at7135
theorem at7136 : job kept 7136 = true := by decide +kernel
theorem tested7136 : Done 7136 7137 := one at7136
theorem at7137 : job kept 7137 = true := by decide +kernel
theorem tested7137 : Done 7137 7138 := one at7137
theorem at7138 : job kept 7138 = true := by decide +kernel
theorem tested7138 : Done 7138 7139 := one at7138
theorem at7139 : job kept 7139 = true := by decide +kernel
theorem tested7139 : Done 7139 7140 := one at7139
theorem at7140 : job kept 7140 = true := by decide +kernel
theorem tested7140 : Done 7140 7141 := one at7140
theorem at7141 : job kept 7141 = true := by decide +kernel
theorem tested7141 : Done 7141 7142 := one at7141
theorem at7142 : batch kept 7142 2 = true := by decide +kernel
theorem tested7142 : Done 7142 7144 := lane at7142
theorem at7144p0 : part 7144 0 = true := by decide +kernel
theorem at7144p1 : part 7144 1 = true := by decide +kernel
theorem at7144p2 : part 7144 2 = true := by decide +kernel
theorem at7144p3 : part 7144 3 = true := by decide +kernel
theorem tested7144 : Done 7144 7145 := one (join at7144p0 at7144p1 at7144p2 at7144p3)
theorem at7145 : job kept 7145 = true := by decide +kernel
theorem tested7145 : Done 7145 7146 := one at7145
theorem at7146 : job kept 7146 = true := by decide +kernel
theorem tested7146 : Done 7146 7147 := one at7146
theorem at7147 : batch kept 7147 2 = true := by decide +kernel
theorem tested7147 : Done 7147 7149 := lane at7147
theorem at7149 : job kept 7149 = true := by decide +kernel
theorem tested7149 : Done 7149 7150 := one at7149
theorem at7150 : job kept 7150 = true := by decide +kernel
theorem tested7150 : Done 7150 7151 := one at7150
theorem at7151 : job kept 7151 = true := by decide +kernel
theorem tested7151 : Done 7151 7152 := one at7151
theorem at7152 : job kept 7152 = true := by decide +kernel
theorem tested7152 : Done 7152 7153 := one at7152
theorem at7153p0 : part 7153 0 = true := by decide +kernel
theorem at7153p1 : part 7153 1 = true := by decide +kernel
theorem at7153p2 : part 7153 2 = true := by decide +kernel
theorem at7153p3 : part 7153 3 = true := by decide +kernel
theorem tested7153 : Done 7153 7154 := one (join at7153p0 at7153p1 at7153p2 at7153p3)
theorem at7154 : job kept 7154 = true := by decide +kernel
theorem tested7154 : Done 7154 7155 := one at7154
theorem at7155 : job kept 7155 = true := by decide +kernel
theorem tested7155 : Done 7155 7156 := one at7155
theorem at7156p0 : part 7156 0 = true := by decide +kernel
theorem at7156p1 : part 7156 1 = true := by decide +kernel
theorem at7156p2 : part 7156 2 = true := by decide +kernel
theorem at7156p3 : part 7156 3 = true := by decide +kernel
theorem tested7156 : Done 7156 7157 := one (join at7156p0 at7156p1 at7156p2 at7156p3)
theorem at7157 : batch kept 7157 2 = true := by decide +kernel
theorem tested7157 : Done 7157 7159 := lane at7157
theorem at7159 : job kept 7159 = true := by decide +kernel
theorem tested7159 : Done 7159 7160 := one at7159
theorem at7160 : job kept 7160 = true := by decide +kernel
theorem tested7160 : Done 7160 7161 := one at7160
theorem at7161p0 : part 7161 0 = true := by decide +kernel
theorem at7161p1 : part 7161 1 = true := by decide +kernel
theorem at7161p2 : part 7161 2 = true := by decide +kernel
theorem at7161p3 : part 7161 3 = true := by decide +kernel
theorem tested7161 : Done 7161 7162 := one (join at7161p0 at7161p1 at7161p2 at7161p3)
theorem at7162 : job kept 7162 = true := by decide +kernel
theorem tested7162 : Done 7162 7163 := one at7162
theorem at7163 : job kept 7163 = true := by decide +kernel
theorem tested7163 : Done 7163 7164 := one at7163
theorem at7164 : job kept 7164 = true := by decide +kernel
theorem tested7164 : Done 7164 7165 := one at7164
theorem at7165 : job kept 7165 = true := by decide +kernel
theorem tested7165 : Done 7165 7166 := one at7165
theorem at7166 : batch kept 7166 2 = true := by decide +kernel
theorem tested7166 : Done 7166 7168 := lane at7166
theorem at7168 : job kept 7168 = true := by decide +kernel
theorem tested7168 : Done 7168 7169 := one at7168
theorem at7169 : job kept 7169 = true := by decide +kernel
theorem tested7169 : Done 7169 7170 := one at7169
theorem at7170 : job kept 7170 = true := by decide +kernel
theorem tested7170 : Done 7170 7171 := one at7170
theorem at7171 : job kept 7171 = true := by decide +kernel
theorem tested7171 : Done 7171 7172 := one at7171
theorem at7172 : batch kept 7172 2 = true := by decide +kernel
theorem tested7172 : Done 7172 7174 := lane at7172
theorem at7174p0 : part 7174 0 = true := by decide +kernel
theorem at7174p1 : part 7174 1 = true := by decide +kernel
theorem at7174p2 : part 7174 2 = true := by decide +kernel
theorem at7174p3 : part 7174 3 = true := by decide +kernel
theorem tested7174 : Done 7174 7175 := one (join at7174p0 at7174p1 at7174p2 at7174p3)
theorem at7175 : job kept 7175 = true := by decide +kernel
theorem tested7175 : Done 7175 7176 := one at7175
theorem at7176p0 : part 7176 0 = true := by decide +kernel
theorem at7176p1 : part 7176 1 = true := by decide +kernel
theorem at7176p2 : part 7176 2 = true := by decide +kernel
theorem at7176p3 : part 7176 3 = true := by decide +kernel
theorem tested7176 : Done 7176 7177 := one (join at7176p0 at7176p1 at7176p2 at7176p3)
theorem at7177p0 : part 7177 0 = true := by decide +kernel
theorem at7177p1 : part 7177 1 = true := by decide +kernel
theorem at7177p2 : part 7177 2 = true := by decide +kernel
theorem at7177p3 : part 7177 3 = true := by decide +kernel
theorem tested7177 : Done 7177 7178 := one (join at7177p0 at7177p1 at7177p2 at7177p3)
theorem at7178 : batch kept 7178 2 = true := by decide +kernel
theorem tested7178 : Done 7178 7180 := lane at7178
theorem at7180p0 : part 7180 0 = true := by decide +kernel
theorem at7180p1 : part 7180 1 = true := by decide +kernel
theorem at7180p2 : part 7180 2 = true := by decide +kernel
theorem at7180p3 : part 7180 3 = true := by decide +kernel
theorem tested7180 : Done 7180 7181 := one (join at7180p0 at7180p1 at7180p2 at7180p3)
theorem at7181 : batch kept 7181 2 = true := by decide +kernel
theorem tested7181 : Done 7181 7183 := lane at7181
theorem at7183 : job kept 7183 = true := by decide +kernel
theorem tested7183 : Done 7183 7184 := one at7183
theorem at7184 : job kept 7184 = true := by decide +kernel
theorem tested7184 : Done 7184 7185 := one at7184
theorem at7185 : job kept 7185 = true := by decide +kernel
theorem tested7185 : Done 7185 7186 := one at7185
theorem at7186p0 : part 7186 0 = true := by decide +kernel
theorem at7186p1 : part 7186 1 = true := by decide +kernel
theorem at7186p2 : part 7186 2 = true := by decide +kernel
theorem at7186p3 : part 7186 3 = true := by decide +kernel
theorem tested7186 : Done 7186 7187 := one (join at7186p0 at7186p1 at7186p2 at7186p3)
theorem at7187 : job kept 7187 = true := by decide +kernel
theorem tested7187 : Done 7187 7188 := one at7187
theorem at7188 : job kept 7188 = true := by decide +kernel
theorem tested7188 : Done 7188 7189 := one at7188
theorem at7189 : job kept 7189 = true := by decide +kernel
theorem tested7189 : Done 7189 7190 := one at7189
theorem at7190 : job kept 7190 = true := by decide +kernel
theorem tested7190 : Done 7190 7191 := one at7190
theorem at7191 : job kept 7191 = true := by decide +kernel
theorem tested7191 : Done 7191 7192 := one at7191
theorem at7192 : job kept 7192 = true := by decide +kernel
theorem tested7192 : Done 7192 7193 := one at7192
theorem at7193 : job kept 7193 = true := by decide +kernel
theorem tested7193 : Done 7193 7194 := one at7193
theorem at7194 : job kept 7194 = true := by decide +kernel
theorem tested7194 : Done 7194 7195 := one at7194
theorem at7195 : job kept 7195 = true := by decide +kernel
theorem tested7195 : Done 7195 7196 := one at7195
theorem at7196 : job kept 7196 = true := by decide +kernel
theorem tested7196 : Done 7196 7197 := one at7196
theorem at7197 : job kept 7197 = true := by decide +kernel
theorem tested7197 : Done 7197 7198 := one at7197
theorem at7198 : job kept 7198 = true := by decide +kernel
theorem tested7198 : Done 7198 7199 := one at7198
theorem at7199 : job kept 7199 = true := by decide +kernel
theorem tested7199 : Done 7199 7200 := one at7199
theorem at7200 : job kept 7200 = true := by decide +kernel
theorem tested7200 : Done 7200 7201 := one at7200
theorem at7201p0 : part 7201 0 = true := by decide +kernel
theorem at7201p1 : part 7201 1 = true := by decide +kernel
theorem at7201p2 : part 7201 2 = true := by decide +kernel
theorem at7201p3 : part 7201 3 = true := by decide +kernel
theorem tested7201 : Done 7201 7202 := one (join at7201p0 at7201p1 at7201p2 at7201p3)

theorem page7002 : Done 7002 7202 :=
  (pair (pair (pair (pair (pair (pair (pair tested7002 tested7003) (pair tested7004 (pair tested7006 tested7007))) (pair (pair tested7008 (pair tested7009 tested7010)) (pair tested7012 (pair tested7013 tested7014)))) (pair (pair (pair tested7015 tested7016) (pair tested7017 (pair tested7018 tested7019))) (pair (pair tested7020 (pair tested7021 tested7022)) (pair tested7024 (pair tested7025 tested7026))))) (pair (pair (pair (pair tested7027 tested7028) (pair tested7029 (pair tested7030 tested7031))) (pair (pair tested7033 (pair tested7034 tested7035)) (pair tested7036 (pair tested7037 tested7039)))) (pair (pair (pair tested7040 tested7041) (pair tested7042 (pair tested7043 tested7044))) (pair (pair tested7045 (pair tested7046 tested7048)) (pair tested7049 (pair tested7050 tested7051)))))) (pair (pair (pair (pair (pair tested7052 tested7054) (pair tested7055 (pair tested7056 tested7057))) (pair (pair tested7058 (pair tested7060 tested7061)) (pair tested7062 (pair tested7063 tested7064)))) (pair (pair (pair tested7065 tested7066) (pair tested7067 (pair tested7069 tested7070))) (pair (pair tested7071 (pair tested7072 tested7073)) (pair tested7074 (pair tested7075 tested7076))))) (pair (pair (pair (pair tested7077 tested7078) (pair tested7079 (pair tested7080 tested7081))) (pair (pair tested7082 (pair tested7084 tested7085)) (pair tested7086 (pair tested7087 tested7089)))) (pair (pair (pair tested7090 (pair tested7091 tested7092)) (pair tested7093 (pair tested7094 tested7096))) (pair (pair tested7097 (pair tested7098 tested7099)) (pair tested7100 (pair tested7101 tested7102))))))) (pair (pair (pair (pair (pair (pair tested7103 tested7104) (pair tested7105 (pair tested7106 tested7107))) (pair (pair tested7108 (pair tested7109 tested7111)) (pair tested7112 (pair tested7113 tested7114)))) (pair (pair (pair tested7115 tested7116) (pair tested7117 (pair tested7119 tested7120))) (pair (pair tested7121 (pair tested7122 tested7123)) (pair tested7124 (pair tested7125 tested7126))))) (pair (pair (pair (pair tested7127 tested7128) (pair tested7129 (pair tested7130 tested7132))) (pair (pair tested7133 (pair tested7134 tested7135)) (pair tested7136 (pair tested7137 tested7138)))) (pair (pair (pair tested7139 tested7140) (pair tested7141 (pair tested7142 tested7144))) (pair (pair tested7145 (pair tested7146 tested7147)) (pair tested7149 (pair tested7150 tested7151)))))) (pair (pair (pair (pair (pair tested7152 tested7153) (pair tested7154 (pair tested7155 tested7156))) (pair (pair tested7157 (pair tested7159 tested7160)) (pair tested7161 (pair tested7162 tested7163)))) (pair (pair (pair tested7164 tested7165) (pair tested7166 (pair tested7168 tested7169))) (pair (pair tested7170 (pair tested7171 tested7172)) (pair tested7174 (pair tested7175 tested7176))))) (pair (pair (pair (pair tested7177 tested7178) (pair tested7180 (pair tested7181 tested7183))) (pair (pair tested7184 (pair tested7185 tested7186)) (pair tested7187 (pair tested7188 tested7189)))) (pair (pair (pair tested7190 (pair tested7191 tested7192)) (pair tested7193 (pair tested7194 tested7195))) (pair (pair tested7196 (pair tested7197 tested7198)) (pair tested7199 (pair tested7200 tested7201))))))))

end A366724.Junco
#print axioms A366724.Junco.page7002
