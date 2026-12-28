import PeakPage3p4
namespace A366724.Peak

def hitsPeakRun3p4m0 : Ark.Hits := [
  (1730857,-2609,12),(1723024,-2603,12),(1715209,-2597,12),(1707412,-2591,12),(1699633,-2585,12),
  (1691872,-2579,12),(1684129,-2573,12),(1676404,-2567,12),(1668697,-2561,12),(1661008,-2555,12),
  (1653337,-2549,12),(1645684,-2543,12),(1638049,-2537,12),(1630432,-2531,12),(1622833,-2525,12),
  (4714574,-2521,12),(1615252,-2519,12),(1607689,-2513,12),(1600144,-2507,12),(1592617,-2501,12),
  (1585108,-2495,12),(1577617,-2489,12),(1570144,-2483,12),(1562689,-2477,12),(1555252,-2471,12),
  (1547833,-2465,12),(1540432,-2459,12),(1533049,-2453,12),(1525684,-2447,12),(1518337,-2441,12),
  (1511008,-2435,12),(1503697,-2429,12),(1496404,-2423,12),(1489129,-2417,12),(1481872,-2411,12),
  (1474633,-2405,12),(1467412,-2399,12),(1460209,-2393,12),(-1228472,-2390,12),(1453024,-2387,12),
  (1445857,-2381,12),(1438708,-2375,12),(1431577,-2369,12),(1424464,-2363,12),(1417369,-2357,12),
  (1410292,-2351,12),(1403233,-2345,12),(1396192,-2339,12),(1389169,-2333,12),(1382164,-2327,12),
  (1191693,-2325,12),(1375177,-2321,12),(1368208,-2315,12),(1361257,-2309,12),(1354324,-2303,12),
  (1347409,-2297,12),(1340512,-2291,12),(1333633,-2285,12),(1326772,-2279,12),(1319929,-2273,12),
  (1313104,-2267,12),(1306297,-2261,12),(1299508,-2255,12),(1292737,-2249,12),(1285984,-2243,12),
  (1279249,-2237,12),(1272532,-2231,12),(1265833,-2225,12),(1259152,-2219,12),(1252489,-2213,12),
  (1245844,-2207,12),(1239217,-2201,12),(1232608,-2195,12),(1226017,-2189,12),(1219444,-2183,12),
  (1212889,-2177,12),(1206352,-2171,12),(1199833,-2165,12),(1193332,-2159,12),(1186849,-2153,12),
  (1180384,-2147,12),(1173937,-2141,12),(1167508,-2135,12),(1161097,-2129,12),(1154704,-2123,12),
  (1148329,-2117,12),(1141972,-2111,12),(1135633,-2105,12),(1129312,-2099,12),(1123009,-2093,12),
  (1116724,-2087,12),(1110457,-2081,12),(1104208,-2075,12),(1097977,-2069,12),(1091764,-2063,12),
  (1085569,-2057,12),(1079392,-2051,12),(1073233,-2045,12),(1067092,-2039,12),(1060969,-2033,12),
  (1054864,-2027,12),(1048777,-2021,12),(1042708,-2015,12),(-3595672,-2011,12),(1036657,-2009,12),
  (1030624,-2003,12),(1024609,-1997,12),(1018612,-1991,12),(1012633,-1985,12),(1006672,-1979,12),
  (1000729,-1973,12),(994804,-1967,12),(988897,-1961,12),(983008,-1955,12),(977137,-1949,12),
  (971284,-1943,12),(3769768,-1940,12),(3761994,-1938,12),(965449,-1937,12),(3758110,-1937,12),
  (3750348,-1935,12),(3746470,-1934,12),(3738720,-1932,12),(959632,-1931,12),(3734848,-1931,12),
  (3727110,-1929,12),(3723244,-1928,12),(3715518,-1926,12),(953833,-1925,12),(3711658,-1925,12),
  (3703944,-1923,12),(3700090,-1922,12),(3692388,-1920,12),(948052,-1919,12),(3688540,-1919,12),
  (3680850,-1917,12),(3677008,-1916,12),(3669330,-1914,12),(942289,-1913,12),(3665494,-1913,12),
  (3657828,-1911,12),(3653998,-1910,12),(3646344,-1908,12),(936544,-1907,12),(3642520,-1907,12),
  (3634878,-1905,12),(3631060,-1904,12),(3623430,-1902,12),(930817,-1901,12),(3619618,-1901,12),
  (3612000,-1899,12),(3608194,-1898,12),(3600588,-1896,12),(925108,-1895,12),(3596788,-1895,12),
  (3589194,-1893,12),(3585400,-1892,12),(3577818,-1890,12),(919417,-1889,12),(3574030,-1889,12),
  (3566460,-1887,12),(3562678,-1886,12)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j0 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-5970) 1600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j1 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-4370) 1600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j2 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2770) 183=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j3 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2587) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j4 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2560) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j5 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2533) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j6 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2506) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j7 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2479) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j8 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2452) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j9 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2425) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j10 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2398) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j11 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2371) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j12 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2344) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j13 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2317) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j14 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2290) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j15 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2263) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j16 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2236) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j17 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2209) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j18 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2182) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j19 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2155) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j20 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2128) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j21 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2101) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j22 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2074) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j23 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2047) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j24 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-2020) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j25 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-1993) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j26 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-1966) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j27 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-1939) 27=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun3p4m0j28 : Ark.batch (row 9551700 3 12 hitsPeakRun3p4m0 stored3p4) (-1912) 27=true := by decide +kernel

end A366724.Peak
#print axioms A366724.Peak.checkedPeakRun3p4m0j0
#print axioms A366724.Peak.checkedPeakRun3p4m0j1
#print axioms A366724.Peak.checkedPeakRun3p4m0j2
#print axioms A366724.Peak.checkedPeakRun3p4m0j3
#print axioms A366724.Peak.checkedPeakRun3p4m0j4
#print axioms A366724.Peak.checkedPeakRun3p4m0j5
#print axioms A366724.Peak.checkedPeakRun3p4m0j6
#print axioms A366724.Peak.checkedPeakRun3p4m0j7
#print axioms A366724.Peak.checkedPeakRun3p4m0j8
#print axioms A366724.Peak.checkedPeakRun3p4m0j9
#print axioms A366724.Peak.checkedPeakRun3p4m0j10
#print axioms A366724.Peak.checkedPeakRun3p4m0j11
#print axioms A366724.Peak.checkedPeakRun3p4m0j12
#print axioms A366724.Peak.checkedPeakRun3p4m0j13
#print axioms A366724.Peak.checkedPeakRun3p4m0j14
#print axioms A366724.Peak.checkedPeakRun3p4m0j15
#print axioms A366724.Peak.checkedPeakRun3p4m0j16
#print axioms A366724.Peak.checkedPeakRun3p4m0j17
#print axioms A366724.Peak.checkedPeakRun3p4m0j18
#print axioms A366724.Peak.checkedPeakRun3p4m0j19
#print axioms A366724.Peak.checkedPeakRun3p4m0j20
#print axioms A366724.Peak.checkedPeakRun3p4m0j21
#print axioms A366724.Peak.checkedPeakRun3p4m0j22
#print axioms A366724.Peak.checkedPeakRun3p4m0j23
#print axioms A366724.Peak.checkedPeakRun3p4m0j24
#print axioms A366724.Peak.checkedPeakRun3p4m0j25
#print axioms A366724.Peak.checkedPeakRun3p4m0j26
#print axioms A366724.Peak.checkedPeakRun3p4m0j27
#print axioms A366724.Peak.checkedPeakRun3p4m0j28
