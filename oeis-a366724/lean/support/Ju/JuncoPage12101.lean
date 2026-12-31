import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at12101 : job kept 12101 = true := by decide +kernel
theorem tested12101 : Done 12101 12102 := one at12101
theorem at12102 : job kept 12102 = true := by decide +kernel
theorem tested12102 : Done 12102 12103 := one at12102
theorem at12103 : job kept 12103 = true := by decide +kernel
theorem tested12103 : Done 12103 12104 := one at12103
theorem at12104 : job kept 12104 = true := by decide +kernel
theorem tested12104 : Done 12104 12105 := one at12104
theorem at12105p0 : part 12105 0 = true := by decide +kernel
theorem at12105p1 : part 12105 1 = true := by decide +kernel
theorem at12105p2 : part 12105 2 = true := by decide +kernel
theorem at12105p3 : part 12105 3 = true := by decide +kernel
theorem tested12105 : Done 12105 12106 := one (join at12105p0 at12105p1 at12105p2 at12105p3)
theorem at12106p0 : part 12106 0 = true := by decide +kernel
theorem at12106p1 : part 12106 1 = true := by decide +kernel
theorem at12106p2 : part 12106 2 = true := by decide +kernel
theorem at12106p3 : part 12106 3 = true := by decide +kernel
theorem tested12106 : Done 12106 12107 := one (join at12106p0 at12106p1 at12106p2 at12106p3)
theorem at12107 : job kept 12107 = true := by decide +kernel
theorem tested12107 : Done 12107 12108 := one at12107
theorem at12108 : job kept 12108 = true := by decide +kernel
theorem tested12108 : Done 12108 12109 := one at12108
theorem at12109 : job kept 12109 = true := by decide +kernel
theorem tested12109 : Done 12109 12110 := one at12109
theorem at12110 : job kept 12110 = true := by decide +kernel
theorem tested12110 : Done 12110 12111 := one at12110
theorem at12111 : job kept 12111 = true := by decide +kernel
theorem tested12111 : Done 12111 12112 := one at12111
theorem at12112p0 : part 12112 0 = true := by decide +kernel
theorem at12112p1 : part 12112 1 = true := by decide +kernel
theorem at12112p2 : part 12112 2 = true := by decide +kernel
theorem at12112p3 : part 12112 3 = true := by decide +kernel
theorem tested12112 : Done 12112 12113 := one (join at12112p0 at12112p1 at12112p2 at12112p3)
theorem at12113 : job kept 12113 = true := by decide +kernel
theorem tested12113 : Done 12113 12114 := one at12113
theorem at12114 : job kept 12114 = true := by decide +kernel
theorem tested12114 : Done 12114 12115 := one at12114
theorem at12115 : job kept 12115 = true := by decide +kernel
theorem tested12115 : Done 12115 12116 := one at12115
theorem at12116 : job kept 12116 = true := by decide +kernel
theorem tested12116 : Done 12116 12117 := one at12116
theorem at12117 : job kept 12117 = true := by decide +kernel
theorem tested12117 : Done 12117 12118 := one at12117
theorem at12118 : job kept 12118 = true := by decide +kernel
theorem tested12118 : Done 12118 12119 := one at12118
theorem at12119 : job kept 12119 = true := by decide +kernel
theorem tested12119 : Done 12119 12120 := one at12119
theorem at12120 : job kept 12120 = true := by decide +kernel
theorem tested12120 : Done 12120 12121 := one at12120
theorem at12121p0 : part 12121 0 = true := by decide +kernel
theorem at12121p1 : part 12121 1 = true := by decide +kernel
theorem at12121p2 : part 12121 2 = true := by decide +kernel
theorem at12121p3 : part 12121 3 = true := by decide +kernel
theorem tested12121 : Done 12121 12122 := one (join at12121p0 at12121p1 at12121p2 at12121p3)
theorem at12122 : batch kept 12122 2 = true := by decide +kernel
theorem tested12122 : Done 12122 12124 := lane at12122
theorem at12124p0 : part 12124 0 = true := by decide +kernel
theorem at12124p1 : part 12124 1 = true := by decide +kernel
theorem at12124p2 : part 12124 2 = true := by decide +kernel
theorem at12124p3 : part 12124 3 = true := by decide +kernel
theorem tested12124 : Done 12124 12125 := one (join at12124p0 at12124p1 at12124p2 at12124p3)
theorem at12125 : job kept 12125 = true := by decide +kernel
theorem tested12125 : Done 12125 12126 := one at12125
theorem at12126 : job kept 12126 = true := by decide +kernel
theorem tested12126 : Done 12126 12127 := one at12126
theorem at12127 : batch kept 12127 2 = true := by decide +kernel
theorem tested12127 : Done 12127 12129 := lane at12127
theorem at12129p0 : part 12129 0 = true := by decide +kernel
theorem at12129p1 : part 12129 1 = true := by decide +kernel
theorem at12129p2 : part 12129 2 = true := by decide +kernel
theorem at12129p3 : part 12129 3 = true := by decide +kernel
theorem tested12129 : Done 12129 12130 := one (join at12129p0 at12129p1 at12129p2 at12129p3)
theorem at12130p0 : part 12130 0 = true := by decide +kernel
theorem at12130p1 : part 12130 1 = true := by decide +kernel
theorem at12130p2 : part 12130 2 = true := by decide +kernel
theorem at12130p3 : part 12130 3 = true := by decide +kernel
theorem tested12130 : Done 12130 12131 := one (join at12130p0 at12130p1 at12130p2 at12130p3)
theorem at12131 : job kept 12131 = true := by decide +kernel
theorem tested12131 : Done 12131 12132 := one at12131
theorem at12132 : job kept 12132 = true := by decide +kernel
theorem tested12132 : Done 12132 12133 := one at12132
theorem at12133 : job kept 12133 = true := by decide +kernel
theorem tested12133 : Done 12133 12134 := one at12133
theorem at12134 : batch kept 12134 2 = true := by decide +kernel
theorem tested12134 : Done 12134 12136 := lane at12134
theorem at12136p0 : part 12136 0 = true := by decide +kernel
theorem at12136p1 : part 12136 1 = true := by decide +kernel
theorem at12136p2 : part 12136 2 = true := by decide +kernel
theorem at12136p3 : part 12136 3 = true := by decide +kernel
theorem tested12136 : Done 12136 12137 := one (join at12136p0 at12136p1 at12136p2 at12136p3)
theorem at12137 : job kept 12137 = true := by decide +kernel
theorem tested12137 : Done 12137 12138 := one at12137
theorem at12138 : job kept 12138 = true := by decide +kernel
theorem tested12138 : Done 12138 12139 := one at12138
theorem at12139 : job kept 12139 = true := by decide +kernel
theorem tested12139 : Done 12139 12140 := one at12139
theorem at12140 : job kept 12140 = true := by decide +kernel
theorem tested12140 : Done 12140 12141 := one at12140
theorem at12141 : job kept 12141 = true := by decide +kernel
theorem tested12141 : Done 12141 12142 := one at12141
theorem at12142 : job kept 12142 = true := by decide +kernel
theorem tested12142 : Done 12142 12143 := one at12142
theorem at12143 : job kept 12143 = true := by decide +kernel
theorem tested12143 : Done 12143 12144 := one at12143
theorem at12144p0 : part 12144 0 = true := by decide +kernel
theorem at12144p1 : part 12144 1 = true := by decide +kernel
theorem at12144p2 : part 12144 2 = true := by decide +kernel
theorem at12144p3 : part 12144 3 = true := by decide +kernel
theorem tested12144 : Done 12144 12145 := one (join at12144p0 at12144p1 at12144p2 at12144p3)
theorem at12145p0 : part 12145 0 = true := by decide +kernel
theorem at12145p1 : part 12145 1 = true := by decide +kernel
theorem at12145p2 : part 12145 2 = true := by decide +kernel
theorem at12145p3 : part 12145 3 = true := by decide +kernel
theorem tested12145 : Done 12145 12146 := one (join at12145p0 at12145p1 at12145p2 at12145p3)
theorem at12146 : job kept 12146 = true := by decide +kernel
theorem tested12146 : Done 12146 12147 := one at12146
theorem at12147 : job kept 12147 = true := by decide +kernel
theorem tested12147 : Done 12147 12148 := one at12147
theorem at12148p0 : part 12148 0 = true := by decide +kernel
theorem at12148p1 : part 12148 1 = true := by decide +kernel
theorem at12148p2 : part 12148 2 = true := by decide +kernel
theorem at12148p3 : part 12148 3 = true := by decide +kernel
theorem tested12148 : Done 12148 12149 := one (join at12148p0 at12148p1 at12148p2 at12148p3)
theorem at12149 : job kept 12149 = true := by decide +kernel
theorem tested12149 : Done 12149 12150 := one at12149
theorem at12150 : job kept 12150 = true := by decide +kernel
theorem tested12150 : Done 12150 12151 := one at12150
theorem at12151 : job kept 12151 = true := by decide +kernel
theorem tested12151 : Done 12151 12152 := one at12151
theorem at12152 : job kept 12152 = true := by decide +kernel
theorem tested12152 : Done 12152 12153 := one at12152
theorem at12153p0 : part 12153 0 = true := by decide +kernel
theorem at12153p1 : part 12153 1 = true := by decide +kernel
theorem at12153p2 : part 12153 2 = true := by decide +kernel
theorem at12153p3 : part 12153 3 = true := by decide +kernel
theorem tested12153 : Done 12153 12154 := one (join at12153p0 at12153p1 at12153p2 at12153p3)
theorem at12154p0 : part 12154 0 = true := by decide +kernel
theorem at12154p1 : part 12154 1 = true := by decide +kernel
theorem at12154p2 : part 12154 2 = true := by decide +kernel
theorem at12154p3 : part 12154 3 = true := by decide +kernel
theorem tested12154 : Done 12154 12155 := one (join at12154p0 at12154p1 at12154p2 at12154p3)
theorem at12155 : job kept 12155 = true := by decide +kernel
theorem tested12155 : Done 12155 12156 := one at12155
theorem at12156p0 : part 12156 0 = true := by decide +kernel
theorem at12156p1 : part 12156 1 = true := by decide +kernel
theorem at12156p2 : part 12156 2 = true := by decide +kernel
theorem at12156p3 : part 12156 3 = true := by decide +kernel
theorem tested12156 : Done 12156 12157 := one (join at12156p0 at12156p1 at12156p2 at12156p3)
theorem at12157 : batch kept 12157 2 = true := by decide +kernel
theorem tested12157 : Done 12157 12159 := lane at12157
theorem at12159 : job kept 12159 = true := by decide +kernel
theorem tested12159 : Done 12159 12160 := one at12159
theorem at12160p0 : part 12160 0 = true := by decide +kernel
theorem at12160p1 : part 12160 1 = true := by decide +kernel
theorem at12160p2 : part 12160 2 = true := by decide +kernel
theorem at12160p3 : part 12160 3 = true := by decide +kernel
theorem tested12160 : Done 12160 12161 := one (join at12160p0 at12160p1 at12160p2 at12160p3)
theorem at12161 : job kept 12161 = true := by decide +kernel
theorem tested12161 : Done 12161 12162 := one at12161
theorem at12162 : job kept 12162 = true := by decide +kernel
theorem tested12162 : Done 12162 12163 := one at12162
theorem at12163 : job kept 12163 = true := by decide +kernel
theorem tested12163 : Done 12163 12164 := one at12163
theorem at12164 : job kept 12164 = true := by decide +kernel
theorem tested12164 : Done 12164 12165 := one at12164
theorem at12165 : job kept 12165 = true := by decide +kernel
theorem tested12165 : Done 12165 12166 := one at12165
theorem at12166p0 : part 12166 0 = true := by decide +kernel
theorem at12166p1 : part 12166 1 = true := by decide +kernel
theorem at12166p2 : part 12166 2 = true := by decide +kernel
theorem at12166p3 : part 12166 3 = true := by decide +kernel
theorem tested12166 : Done 12166 12167 := one (join at12166p0 at12166p1 at12166p2 at12166p3)
theorem at12167 : job kept 12167 = true := by decide +kernel
theorem tested12167 : Done 12167 12168 := one at12167
theorem at12168 : job kept 12168 = true := by decide +kernel
theorem tested12168 : Done 12168 12169 := one at12168
theorem at12169p0 : part 12169 0 = true := by decide +kernel
theorem at12169p1 : part 12169 1 = true := by decide +kernel
theorem at12169p2 : part 12169 2 = true := by decide +kernel
theorem at12169p3 : part 12169 3 = true := by decide +kernel
theorem tested12169 : Done 12169 12170 := one (join at12169p0 at12169p1 at12169p2 at12169p3)
theorem at12170 : batch kept 12170 2 = true := by decide +kernel
theorem tested12170 : Done 12170 12172 := lane at12170
theorem at12172p0 : part 12172 0 = true := by decide +kernel
theorem at12172p1 : part 12172 1 = true := by decide +kernel
theorem at12172p2 : part 12172 2 = true := by decide +kernel
theorem at12172p3 : part 12172 3 = true := by decide +kernel
theorem tested12172 : Done 12172 12173 := one (join at12172p0 at12172p1 at12172p2 at12172p3)
theorem at12173 : job kept 12173 = true := by decide +kernel
theorem tested12173 : Done 12173 12174 := one at12173
theorem at12174p0 : part 12174 0 = true := by decide +kernel
theorem at12174p1 : part 12174 1 = true := by decide +kernel
theorem at12174p2 : part 12174 2 = true := by decide +kernel
theorem at12174p3 : part 12174 3 = true := by decide +kernel
theorem tested12174 : Done 12174 12175 := one (join at12174p0 at12174p1 at12174p2 at12174p3)
theorem at12175 : job kept 12175 = true := by decide +kernel
theorem tested12175 : Done 12175 12176 := one at12175
theorem at12176 : job kept 12176 = true := by decide +kernel
theorem tested12176 : Done 12176 12177 := one at12176
theorem at12177 : job kept 12177 = true := by decide +kernel
theorem tested12177 : Done 12177 12178 := one at12177
theorem at12178 : job kept 12178 = true := by decide +kernel
theorem tested12178 : Done 12178 12179 := one at12178
theorem at12179 : job kept 12179 = true := by decide +kernel
theorem tested12179 : Done 12179 12180 := one at12179
theorem at12180 : job kept 12180 = true := by decide +kernel
theorem tested12180 : Done 12180 12181 := one at12180
theorem at12181 : job kept 12181 = true := by decide +kernel
theorem tested12181 : Done 12181 12182 := one at12181
theorem at12182 : batch kept 12182 2 = true := by decide +kernel
theorem tested12182 : Done 12182 12184 := lane at12182
theorem at12184p0 : part 12184 0 = true := by decide +kernel
theorem at12184p1 : part 12184 1 = true := by decide +kernel
theorem at12184p2 : part 12184 2 = true := by decide +kernel
theorem at12184p3 : part 12184 3 = true := by decide +kernel
theorem tested12184 : Done 12184 12185 := one (join at12184p0 at12184p1 at12184p2 at12184p3)
theorem at12185 : job kept 12185 = true := by decide +kernel
theorem tested12185 : Done 12185 12186 := one at12185
theorem at12186 : job kept 12186 = true := by decide +kernel
theorem tested12186 : Done 12186 12187 := one at12186
theorem at12187 : job kept 12187 = true := by decide +kernel
theorem tested12187 : Done 12187 12188 := one at12187
theorem at12188 : job kept 12188 = true := by decide +kernel
theorem tested12188 : Done 12188 12189 := one at12188
theorem at12189 : job kept 12189 = true := by decide +kernel
theorem tested12189 : Done 12189 12190 := one at12189
theorem at12190 : job kept 12190 = true := by decide +kernel
theorem tested12190 : Done 12190 12191 := one at12190
theorem at12191 : job kept 12191 = true := by decide +kernel
theorem tested12191 : Done 12191 12192 := one at12191
theorem at12192 : job kept 12192 = true := by decide +kernel
theorem tested12192 : Done 12192 12193 := one at12192
theorem at12193p0 : part 12193 0 = true := by decide +kernel
theorem at12193p1 : part 12193 1 = true := by decide +kernel
theorem at12193p2 : part 12193 2 = true := by decide +kernel
theorem at12193p3 : part 12193 3 = true := by decide +kernel
theorem tested12193 : Done 12193 12194 := one (join at12193p0 at12193p1 at12193p2 at12193p3)
theorem at12194 : job kept 12194 = true := by decide +kernel
theorem tested12194 : Done 12194 12195 := one at12194
theorem at12195 : job kept 12195 = true := by decide +kernel
theorem tested12195 : Done 12195 12196 := one at12195
theorem at12196p0 : part 12196 0 = true := by decide +kernel
theorem at12196p1 : part 12196 1 = true := by decide +kernel
theorem at12196p2 : part 12196 2 = true := by decide +kernel
theorem at12196p3 : part 12196 3 = true := by decide +kernel
theorem tested12196 : Done 12196 12197 := one (join at12196p0 at12196p1 at12196p2 at12196p3)
theorem at12197 : batch kept 12197 2 = true := by decide +kernel
theorem tested12197 : Done 12197 12199 := lane at12197
theorem at12199 : job kept 12199 = true := by decide +kernel
theorem tested12199 : Done 12199 12200 := one at12199
theorem at12200 : job kept 12200 = true := by decide +kernel
theorem tested12200 : Done 12200 12201 := one at12200
theorem at12201p0 : part 12201 0 = true := by decide +kernel
theorem at12201p1 : part 12201 1 = true := by decide +kernel
theorem at12201p2 : part 12201 2 = true := by decide +kernel
theorem at12201p3 : part 12201 3 = true := by decide +kernel
theorem tested12201 : Done 12201 12202 := one (join at12201p0 at12201p1 at12201p2 at12201p3)
theorem at12202 : job kept 12202 = true := by decide +kernel
theorem tested12202 : Done 12202 12203 := one at12202
theorem at12203 : job kept 12203 = true := by decide +kernel
theorem tested12203 : Done 12203 12204 := one at12203
theorem at12204 : job kept 12204 = true := by decide +kernel
theorem tested12204 : Done 12204 12205 := one at12204
theorem at12205 : job kept 12205 = true := by decide +kernel
theorem tested12205 : Done 12205 12206 := one at12205
theorem at12206 : batch kept 12206 2 = true := by decide +kernel
theorem tested12206 : Done 12206 12208 := lane at12206
theorem at12208 : job kept 12208 = true := by decide +kernel
theorem tested12208 : Done 12208 12209 := one at12208
theorem at12209 : job kept 12209 = true := by decide +kernel
theorem tested12209 : Done 12209 12210 := one at12209
theorem at12210 : job kept 12210 = true := by decide +kernel
theorem tested12210 : Done 12210 12211 := one at12210
theorem at12211 : job kept 12211 = true := by decide +kernel
theorem tested12211 : Done 12211 12212 := one at12211
theorem at12212 : batch kept 12212 2 = true := by decide +kernel
theorem tested12212 : Done 12212 12214 := lane at12212
theorem at12214p0 : part 12214 0 = true := by decide +kernel
theorem at12214p1 : part 12214 1 = true := by decide +kernel
theorem at12214p2 : part 12214 2 = true := by decide +kernel
theorem at12214p3 : part 12214 3 = true := by decide +kernel
theorem tested12214 : Done 12214 12215 := one (join at12214p0 at12214p1 at12214p2 at12214p3)
theorem at12215 : job kept 12215 = true := by decide +kernel
theorem tested12215 : Done 12215 12216 := one at12215
theorem at12216p0 : part 12216 0 = true := by decide +kernel
theorem at12216p1 : part 12216 1 = true := by decide +kernel
theorem at12216p2 : part 12216 2 = true := by decide +kernel
theorem at12216p3 : part 12216 3 = true := by decide +kernel
theorem tested12216 : Done 12216 12217 := one (join at12216p0 at12216p1 at12216p2 at12216p3)
theorem at12217p0 : part 12217 0 = true := by decide +kernel
theorem at12217p1 : part 12217 1 = true := by decide +kernel
theorem at12217p2 : part 12217 2 = true := by decide +kernel
theorem at12217p3 : part 12217 3 = true := by decide +kernel
theorem tested12217 : Done 12217 12218 := one (join at12217p0 at12217p1 at12217p2 at12217p3)
theorem at12218 : job kept 12218 = true := by decide +kernel
theorem tested12218 : Done 12218 12219 := one at12218
theorem at12219 : job kept 12219 = true := by decide +kernel
theorem tested12219 : Done 12219 12220 := one at12219
theorem at12220p0 : part 12220 0 = true := by decide +kernel
theorem at12220p1 : part 12220 1 = true := by decide +kernel
theorem at12220p2 : part 12220 2 = true := by decide +kernel
theorem at12220p3 : part 12220 3 = true := by decide +kernel
theorem tested12220 : Done 12220 12221 := one (join at12220p0 at12220p1 at12220p2 at12220p3)
theorem at12221 : batch kept 12221 2 = true := by decide +kernel
theorem tested12221 : Done 12221 12223 := lane at12221
theorem at12223 : job kept 12223 = true := by decide +kernel
theorem tested12223 : Done 12223 12224 := one at12223
theorem at12224 : job kept 12224 = true := by decide +kernel
theorem tested12224 : Done 12224 12225 := one at12224
theorem at12225 : job kept 12225 = true := by decide +kernel
theorem tested12225 : Done 12225 12226 := one at12225
theorem at12226p0 : part 12226 0 = true := by decide +kernel
theorem at12226p1 : part 12226 1 = true := by decide +kernel
theorem at12226p2 : part 12226 2 = true := by decide +kernel
theorem at12226p3 : part 12226 3 = true := by decide +kernel
theorem tested12226 : Done 12226 12227 := one (join at12226p0 at12226p1 at12226p2 at12226p3)
theorem at12227 : job kept 12227 = true := by decide +kernel
theorem tested12227 : Done 12227 12228 := one at12227
theorem at12228p0 : part 12228 0 = true := by decide +kernel
theorem at12228p1 : part 12228 1 = true := by decide +kernel
theorem at12228p2 : part 12228 2 = true := by decide +kernel
theorem at12228p3 : part 12228 3 = true := by decide +kernel
theorem tested12228 : Done 12228 12229 := one (join at12228p0 at12228p1 at12228p2 at12228p3)
theorem at12229 : job kept 12229 = true := by decide +kernel
theorem tested12229 : Done 12229 12230 := one at12229
theorem at12230 : job kept 12230 = true := by decide +kernel
theorem tested12230 : Done 12230 12231 := one at12230
theorem at12231 : job kept 12231 = true := by decide +kernel
theorem tested12231 : Done 12231 12232 := one at12231
theorem at12232 : job kept 12232 = true := by decide +kernel
theorem tested12232 : Done 12232 12233 := one at12232
theorem at12233 : job kept 12233 = true := by decide +kernel
theorem tested12233 : Done 12233 12234 := one at12233
theorem at12234 : job kept 12234 = true := by decide +kernel
theorem tested12234 : Done 12234 12235 := one at12234
theorem at12235 : job kept 12235 = true := by decide +kernel
theorem tested12235 : Done 12235 12236 := one at12235
theorem at12236 : job kept 12236 = true := by decide +kernel
theorem tested12236 : Done 12236 12237 := one at12236
theorem at12237 : job kept 12237 = true := by decide +kernel
theorem tested12237 : Done 12237 12238 := one at12237
theorem at12238 : job kept 12238 = true := by decide +kernel
theorem tested12238 : Done 12238 12239 := one at12238
theorem at12239 : job kept 12239 = true := by decide +kernel
theorem tested12239 : Done 12239 12240 := one at12239
theorem at12240 : job kept 12240 = true := by decide +kernel
theorem tested12240 : Done 12240 12241 := one at12240
theorem at12241p0 : part 12241 0 = true := by decide +kernel
theorem at12241p1 : part 12241 1 = true := by decide +kernel
theorem at12241p2 : part 12241 2 = true := by decide +kernel
theorem at12241p3 : part 12241 3 = true := by decide +kernel
theorem tested12241 : Done 12241 12242 := one (join at12241p0 at12241p1 at12241p2 at12241p3)
theorem at12242 : batch kept 12242 2 = true := by decide +kernel
theorem tested12242 : Done 12242 12244 := lane at12242
theorem at12244p0 : part 12244 0 = true := by decide +kernel
theorem at12244p1 : part 12244 1 = true := by decide +kernel
theorem at12244p2 : part 12244 2 = true := by decide +kernel
theorem at12244p3 : part 12244 3 = true := by decide +kernel
theorem tested12244 : Done 12244 12245 := one (join at12244p0 at12244p1 at12244p2 at12244p3)
theorem at12245 : job kept 12245 = true := by decide +kernel
theorem tested12245 : Done 12245 12246 := one at12245
theorem at12246 : job kept 12246 = true := by decide +kernel
theorem tested12246 : Done 12246 12247 := one at12246
theorem at12247 : batch kept 12247 2 = true := by decide +kernel
theorem tested12247 : Done 12247 12249 := lane at12247
theorem at12249p0 : part 12249 0 = true := by decide +kernel
theorem at12249p1 : part 12249 1 = true := by decide +kernel
theorem at12249p2 : part 12249 2 = true := by decide +kernel
theorem at12249p3 : part 12249 3 = true := by decide +kernel
theorem tested12249 : Done 12249 12250 := one (join at12249p0 at12249p1 at12249p2 at12249p3)
theorem at12250 : job kept 12250 = true := by decide +kernel
theorem tested12250 : Done 12250 12251 := one at12250
theorem at12251 : job kept 12251 = true := by decide +kernel
theorem tested12251 : Done 12251 12252 := one at12251
theorem at12252 : job kept 12252 = true := by decide +kernel
theorem tested12252 : Done 12252 12253 := one at12252
theorem at12253 : job kept 12253 = true := by decide +kernel
theorem tested12253 : Done 12253 12254 := one at12253
theorem at12254 : job kept 12254 = true := by decide +kernel
theorem tested12254 : Done 12254 12255 := one at12254
theorem at12255 : job kept 12255 = true := by decide +kernel
theorem tested12255 : Done 12255 12256 := one at12255
theorem at12256p0 : part 12256 0 = true := by decide +kernel
theorem at12256p1 : part 12256 1 = true := by decide +kernel
theorem at12256p2 : part 12256 2 = true := by decide +kernel
theorem at12256p3 : part 12256 3 = true := by decide +kernel
theorem tested12256 : Done 12256 12257 := one (join at12256p0 at12256p1 at12256p2 at12256p3)
theorem at12257 : job kept 12257 = true := by decide +kernel
theorem tested12257 : Done 12257 12258 := one at12257
theorem at12258 : job kept 12258 = true := by decide +kernel
theorem tested12258 : Done 12258 12259 := one at12258
theorem at12259 : job kept 12259 = true := by decide +kernel
theorem tested12259 : Done 12259 12260 := one at12259
theorem at12260 : job kept 12260 = true := by decide +kernel
theorem tested12260 : Done 12260 12261 := one at12260
theorem at12261 : job kept 12261 = true := by decide +kernel
theorem tested12261 : Done 12261 12262 := one at12261
theorem at12262 : job kept 12262 = true := by decide +kernel
theorem tested12262 : Done 12262 12263 := one at12262
theorem at12263 : job kept 12263 = true := by decide +kernel
theorem tested12263 : Done 12263 12264 := one at12263
theorem at12264p0 : part 12264 0 = true := by decide +kernel
theorem at12264p1 : part 12264 1 = true := by decide +kernel
theorem at12264p2 : part 12264 2 = true := by decide +kernel
theorem at12264p3 : part 12264 3 = true := by decide +kernel
theorem tested12264 : Done 12264 12265 := one (join at12264p0 at12264p1 at12264p2 at12264p3)
theorem at12265p0 : part 12265 0 = true := by decide +kernel
theorem at12265p1 : part 12265 1 = true := by decide +kernel
theorem at12265p2 : part 12265 2 = true := by decide +kernel
theorem at12265p3 : part 12265 3 = true := by decide +kernel
theorem tested12265 : Done 12265 12266 := one (join at12265p0 at12265p1 at12265p2 at12265p3)
theorem at12266 : job kept 12266 = true := by decide +kernel
theorem tested12266 : Done 12266 12267 := one at12266
theorem at12267 : job kept 12267 = true := by decide +kernel
theorem tested12267 : Done 12267 12268 := one at12267
theorem at12268 : job kept 12268 = true := by decide +kernel
theorem tested12268 : Done 12268 12269 := one at12268

theorem page12101 : Done 12101 12269 :=
  (pair (pair (pair (pair (pair (pair (pair tested12101 tested12102) (pair tested12103 tested12104)) (pair (pair tested12105 tested12106) (pair tested12107 (pair tested12108 tested12109)))) (pair (pair (pair tested12110 tested12111) (pair tested12112 (pair tested12113 tested12114))) (pair (pair tested12115 tested12116) (pair tested12117 (pair tested12118 tested12119))))) (pair (pair (pair (pair tested12120 tested12121) (pair tested12122 (pair tested12124 tested12125))) (pair (pair tested12126 tested12127) (pair tested12129 (pair tested12130 tested12131)))) (pair (pair (pair tested12132 tested12133) (pair tested12134 (pair tested12136 tested12137))) (pair (pair tested12138 tested12139) (pair tested12140 (pair tested12141 tested12142)))))) (pair (pair (pair (pair (pair tested12143 tested12144) (pair tested12145 tested12146)) (pair (pair tested12147 tested12148) (pair tested12149 (pair tested12150 tested12151)))) (pair (pair (pair tested12152 tested12153) (pair tested12154 (pair tested12155 tested12156))) (pair (pair tested12157 tested12159) (pair tested12160 (pair tested12161 tested12162))))) (pair (pair (pair (pair tested12163 tested12164) (pair tested12165 (pair tested12166 tested12167))) (pair (pair tested12168 tested12169) (pair tested12170 (pair tested12172 tested12173)))) (pair (pair (pair tested12174 tested12175) (pair tested12176 (pair tested12177 tested12178))) (pair (pair tested12179 tested12180) (pair tested12181 (pair tested12182 tested12184))))))) (pair (pair (pair (pair (pair (pair tested12185 tested12186) (pair tested12187 tested12188)) (pair (pair tested12189 tested12190) (pair tested12191 (pair tested12192 tested12193)))) (pair (pair (pair tested12194 tested12195) (pair tested12196 (pair tested12197 tested12199))) (pair (pair tested12200 tested12201) (pair tested12202 (pair tested12203 tested12204))))) (pair (pair (pair (pair tested12205 tested12206) (pair tested12208 (pair tested12209 tested12210))) (pair (pair tested12211 tested12212) (pair tested12214 (pair tested12215 tested12216)))) (pair (pair (pair tested12217 tested12218) (pair tested12219 (pair tested12220 tested12221))) (pair (pair tested12223 tested12224) (pair tested12225 (pair tested12226 tested12227)))))) (pair (pair (pair (pair (pair tested12228 tested12229) (pair tested12230 tested12231)) (pair (pair tested12232 tested12233) (pair tested12234 (pair tested12235 tested12236)))) (pair (pair (pair tested12237 tested12238) (pair tested12239 (pair tested12240 tested12241))) (pair (pair tested12242 tested12244) (pair tested12245 (pair tested12246 tested12247))))) (pair (pair (pair (pair tested12249 tested12250) (pair tested12251 (pair tested12252 tested12253))) (pair (pair tested12254 tested12255) (pair tested12256 (pair tested12257 tested12258)))) (pair (pair (pair tested12259 tested12260) (pair tested12261 (pair tested12262 tested12263))) (pair (pair tested12264 tested12265) (pair tested12266 (pair tested12267 tested12268))))))))

end A366724.Junco
#print axioms A366724.Junco.page12101
