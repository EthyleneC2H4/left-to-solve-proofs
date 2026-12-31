import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at1906 : job kept 1906 = true := by decide +kernel
theorem tested1906 : Done 1906 1907 := one at1906
theorem at1907 : batch kept 1907 2 = true := by decide +kernel
theorem tested1907 : Done 1907 1909 := lane at1907
theorem at1909 : batch kept 1909 2 = true := by decide +kernel
theorem tested1909 : Done 1909 1911 := lane at1909
theorem at1911 : job kept 1911 = true := by decide +kernel
theorem tested1911 : Done 1911 1912 := one at1911
theorem at1912 : job kept 1912 = true := by decide +kernel
theorem tested1912 : Done 1912 1913 := one at1912
theorem at1913 : job kept 1913 = true := by decide +kernel
theorem tested1913 : Done 1913 1914 := one at1913
theorem at1914 : job kept 1914 = true := by decide +kernel
theorem tested1914 : Done 1914 1915 := one at1914
theorem at1915 : batch kept 1915 3 = true := by decide +kernel
theorem tested1915 : Done 1915 1918 := lane at1915
theorem at1918 : batch kept 1918 2 = true := by decide +kernel
theorem tested1918 : Done 1918 1920 := lane at1918
theorem at1920 : job kept 1920 = true := by decide +kernel
theorem tested1920 : Done 1920 1921 := one at1920
theorem at1921p0 : part 1921 0 = true := by decide +kernel
theorem at1921p1 : part 1921 1 = true := by decide +kernel
theorem at1921p2 : part 1921 2 = true := by decide +kernel
theorem at1921p3 : part 1921 3 = true := by decide +kernel
theorem tested1921 : Done 1921 1922 := one (join at1921p0 at1921p1 at1921p2 at1921p3)
theorem at1922 : batch kept 1922 2 = true := by decide +kernel
theorem tested1922 : Done 1922 1924 := lane at1922
theorem at1924p0 : part 1924 0 = true := by decide +kernel
theorem at1924p1 : part 1924 1 = true := by decide +kernel
theorem at1924p2 : part 1924 2 = true := by decide +kernel
theorem at1924p3 : part 1924 3 = true := by decide +kernel
theorem tested1924 : Done 1924 1925 := one (join at1924p0 at1924p1 at1924p2 at1924p3)
theorem at1925 : batch kept 1925 2 = true := by decide +kernel
theorem tested1925 : Done 1925 1927 := lane at1925
theorem at1927 : batch kept 1927 2 = true := by decide +kernel
theorem tested1927 : Done 1927 1929 := lane at1927
theorem at1929 : job kept 1929 = true := by decide +kernel
theorem tested1929 : Done 1929 1930 := one at1929
theorem at1930 : batch kept 1930 2 = true := by decide +kernel
theorem tested1930 : Done 1930 1932 := lane at1930
theorem at1932 : batch kept 1932 2 = true := by decide +kernel
theorem tested1932 : Done 1932 1934 := lane at1932
theorem at1934 : batch kept 1934 2 = true := by decide +kernel
theorem tested1934 : Done 1934 1936 := lane at1934
theorem at1936 : job kept 1936 = true := by decide +kernel
theorem tested1936 : Done 1936 1937 := one at1936
theorem at1937 : batch kept 1937 2 = true := by decide +kernel
theorem tested1937 : Done 1937 1939 := lane at1937
theorem at1939 : batch kept 1939 2 = true := by decide +kernel
theorem tested1939 : Done 1939 1941 := lane at1939
theorem at1941 : job kept 1941 = true := by decide +kernel
theorem tested1941 : Done 1941 1942 := one at1941
theorem at1942 : batch kept 1942 2 = true := by decide +kernel
theorem tested1942 : Done 1942 1944 := lane at1942
theorem at1944 : job kept 1944 = true := by decide +kernel
theorem tested1944 : Done 1944 1945 := one at1944
theorem at1945p0 : part 1945 0 = true := by decide +kernel
theorem at1945p1 : part 1945 1 = true := by decide +kernel
theorem at1945p2 : part 1945 2 = true := by decide +kernel
theorem at1945p3 : part 1945 3 = true := by decide +kernel
theorem tested1945 : Done 1945 1946 := one (join at1945p0 at1945p1 at1945p2 at1945p3)
theorem at1946 : batch kept 1946 2 = true := by decide +kernel
theorem tested1946 : Done 1946 1948 := lane at1946
theorem at1948 : job kept 1948 = true := by decide +kernel
theorem tested1948 : Done 1948 1949 := one at1948
theorem at1949 : batch kept 1949 2 = true := by decide +kernel
theorem tested1949 : Done 1949 1951 := lane at1949
theorem at1951 : batch kept 1951 2 = true := by decide +kernel
theorem tested1951 : Done 1951 1953 := lane at1951
theorem at1953 : job kept 1953 = true := by decide +kernel
theorem tested1953 : Done 1953 1954 := one at1953
theorem at1954 : job kept 1954 = true := by decide +kernel
theorem tested1954 : Done 1954 1955 := one at1954
theorem at1955 : job kept 1955 = true := by decide +kernel
theorem tested1955 : Done 1955 1956 := one at1955
theorem at1956 : job kept 1956 = true := by decide +kernel
theorem tested1956 : Done 1956 1957 := one at1956
theorem at1957 : batch kept 1957 3 = true := by decide +kernel
theorem tested1957 : Done 1957 1960 := lane at1957
theorem at1960 : job kept 1960 = true := by decide +kernel
theorem tested1960 : Done 1960 1961 := one at1960
theorem at1961 : job kept 1961 = true := by decide +kernel
theorem tested1961 : Done 1961 1962 := one at1961
theorem at1962 : batch kept 1962 3 = true := by decide +kernel
theorem tested1962 : Done 1962 1965 := lane at1962
theorem at1965 : job kept 1965 = true := by decide +kernel
theorem tested1965 : Done 1965 1966 := one at1965
theorem at1966 : job kept 1966 = true := by decide +kernel
theorem tested1966 : Done 1966 1967 := one at1966
theorem at1967 : batch kept 1967 2 = true := by decide +kernel
theorem tested1967 : Done 1967 1969 := lane at1967
theorem at1969p0 : part 1969 0 = true := by decide +kernel
theorem at1969p1 : part 1969 1 = true := by decide +kernel
theorem at1969p2 : part 1969 2 = true := by decide +kernel
theorem at1969p3 : part 1969 3 = true := by decide +kernel
theorem tested1969 : Done 1969 1970 := one (join at1969p0 at1969p1 at1969p2 at1969p3)
theorem at1970 : batch kept 1970 2 = true := by decide +kernel
theorem tested1970 : Done 1970 1972 := lane at1970
theorem at1972 : job kept 1972 = true := by decide +kernel
theorem tested1972 : Done 1972 1973 := one at1972
theorem at1973 : batch kept 1973 2 = true := by decide +kernel
theorem tested1973 : Done 1973 1975 := lane at1973
theorem at1975 : job kept 1975 = true := by decide +kernel
theorem tested1975 : Done 1975 1976 := one at1975
theorem at1976 : job kept 1976 = true := by decide +kernel
theorem tested1976 : Done 1976 1977 := one at1976
theorem at1977 : job kept 1977 = true := by decide +kernel
theorem tested1977 : Done 1977 1978 := one at1977
theorem at1978 : batch kept 1978 2 = true := by decide +kernel
theorem tested1978 : Done 1978 1980 := lane at1978
theorem at1980 : job kept 1980 = true := by decide +kernel
theorem tested1980 : Done 1980 1981 := one at1980
theorem at1981 : batch kept 1981 3 = true := by decide +kernel
theorem tested1981 : Done 1981 1984 := lane at1981
theorem at1984 : job kept 1984 = true := by decide +kernel
theorem tested1984 : Done 1984 1985 := one at1984
theorem at1985 : job kept 1985 = true := by decide +kernel
theorem tested1985 : Done 1985 1986 := one at1985
theorem at1986 : job kept 1986 = true := by decide +kernel
theorem tested1986 : Done 1986 1987 := one at1986
theorem at1987 : batch kept 1987 2 = true := by decide +kernel
theorem tested1987 : Done 1987 1989 := lane at1987
theorem at1989 : job kept 1989 = true := by decide +kernel
theorem tested1989 : Done 1989 1990 := one at1989
theorem at1990 : job kept 1990 = true := by decide +kernel
theorem tested1990 : Done 1990 1991 := one at1990
theorem at1991 : batch kept 1991 2 = true := by decide +kernel
theorem tested1991 : Done 1991 1993 := lane at1991
theorem at1993 : job kept 1993 = true := by decide +kernel
theorem tested1993 : Done 1993 1994 := one at1993
theorem at1994 : batch kept 1994 2 = true := by decide +kernel
theorem tested1994 : Done 1994 1996 := lane at1994
theorem at1996p0 : part 1996 0 = true := by decide +kernel
theorem at1996p1 : part 1996 1 = true := by decide +kernel
theorem at1996p2 : part 1996 2 = true := by decide +kernel
theorem at1996p3 : part 1996 3 = true := by decide +kernel
theorem tested1996 : Done 1996 1997 := one (join at1996p0 at1996p1 at1996p2 at1996p3)
theorem at1997 : batch kept 1997 3 = true := by decide +kernel
theorem tested1997 : Done 1997 2000 := lane at1997
theorem at2000 : job kept 2000 = true := by decide +kernel
theorem tested2000 : Done 2000 2001 := one at2000
theorem at2001 : job kept 2001 = true := by decide +kernel
theorem tested2001 : Done 2001 2002 := one at2001
theorem at2002 : batch kept 2002 2 = true := by decide +kernel
theorem tested2002 : Done 2002 2004 := lane at2002
theorem at2004p0 : part 2004 0 = true := by decide +kernel
theorem at2004p1 : part 2004 1 = true := by decide +kernel
theorem at2004p2 : part 2004 2 = true := by decide +kernel
theorem at2004p3 : part 2004 3 = true := by decide +kernel
theorem tested2004 : Done 2004 2005 := one (join at2004p0 at2004p1 at2004p2 at2004p3)
theorem at2005 : batch kept 2005 3 = true := by decide +kernel
theorem tested2005 : Done 2005 2008 := lane at2005
theorem at2008 : job kept 2008 = true := by decide +kernel
theorem tested2008 : Done 2008 2009 := one at2008
theorem at2009 : job kept 2009 = true := by decide +kernel
theorem tested2009 : Done 2009 2010 := one at2009
theorem at2010 : job kept 2010 = true := by decide +kernel
theorem tested2010 : Done 2010 2011 := one at2010
theorem at2011 : job kept 2011 = true := by decide +kernel
theorem tested2011 : Done 2011 2012 := one at2011
theorem at2012 : batch kept 2012 2 = true := by decide +kernel
theorem tested2012 : Done 2012 2014 := lane at2012
theorem at2014 : job kept 2014 = true := by decide +kernel
theorem tested2014 : Done 2014 2015 := one at2014
theorem at2015 : batch kept 2015 2 = true := by decide +kernel
theorem tested2015 : Done 2015 2017 := lane at2015
theorem at2017 : job kept 2017 = true := by decide +kernel
theorem tested2017 : Done 2017 2018 := one at2017
theorem at2018 : batch kept 2018 2 = true := by decide +kernel
theorem tested2018 : Done 2018 2020 := lane at2018
theorem at2020 : job kept 2020 = true := by decide +kernel
theorem tested2020 : Done 2020 2021 := one at2020
theorem at2021 : batch kept 2021 3 = true := by decide +kernel
theorem tested2021 : Done 2021 2024 := lane at2021
theorem at2024 : job kept 2024 = true := by decide +kernel
theorem tested2024 : Done 2024 2025 := one at2024
theorem at2025 : job kept 2025 = true := by decide +kernel
theorem tested2025 : Done 2025 2026 := one at2025
theorem at2026 : job kept 2026 = true := by decide +kernel
theorem tested2026 : Done 2026 2027 := one at2026
theorem at2027 : batch kept 2027 2 = true := by decide +kernel
theorem tested2027 : Done 2027 2029 := lane at2027
theorem at2029 : job kept 2029 = true := by decide +kernel
theorem tested2029 : Done 2029 2030 := one at2029
theorem at2030 : batch kept 2030 2 = true := by decide +kernel
theorem tested2030 : Done 2030 2032 := lane at2030
theorem at2032 : job kept 2032 = true := by decide +kernel
theorem tested2032 : Done 2032 2033 := one at2032
theorem at2033 : batch kept 2033 2 = true := by decide +kernel
theorem tested2033 : Done 2033 2035 := lane at2033
theorem at2035 : batch kept 2035 2 = true := by decide +kernel
theorem tested2035 : Done 2035 2037 := lane at2035
theorem at2037 : job kept 2037 = true := by decide +kernel
theorem tested2037 : Done 2037 2038 := one at2037
theorem at2038 : job kept 2038 = true := by decide +kernel
theorem tested2038 : Done 2038 2039 := one at2038
theorem at2039 : batch kept 2039 2 = true := by decide +kernel
theorem tested2039 : Done 2039 2041 := lane at2039
theorem at2041p0 : part 2041 0 = true := by decide +kernel
theorem at2041p1 : part 2041 1 = true := by decide +kernel
theorem at2041p2 : part 2041 2 = true := by decide +kernel
theorem at2041p3 : part 2041 3 = true := by decide +kernel
theorem tested2041 : Done 2041 2042 := one (join at2041p0 at2041p1 at2041p2 at2041p3)
theorem at2042 : batch kept 2042 2 = true := by decide +kernel
theorem tested2042 : Done 2042 2044 := lane at2042
theorem at2044 : job kept 2044 = true := by decide +kernel
theorem tested2044 : Done 2044 2045 := one at2044
theorem at2045 : job kept 2045 = true := by decide +kernel
theorem tested2045 : Done 2045 2046 := one at2045
theorem at2046 : job kept 2046 = true := by decide +kernel
theorem tested2046 : Done 2046 2047 := one at2046
theorem at2047 : batch kept 2047 2 = true := by decide +kernel
theorem tested2047 : Done 2047 2049 := lane at2047
theorem at2049 : job kept 2049 = true := by decide +kernel
theorem tested2049 : Done 2049 2050 := one at2049
theorem at2050 : job kept 2050 = true := by decide +kernel
theorem tested2050 : Done 2050 2051 := one at2050
theorem at2051 : batch kept 2051 2 = true := by decide +kernel
theorem tested2051 : Done 2051 2053 := lane at2051
theorem at2053 : batch kept 2053 3 = true := by decide +kernel
theorem tested2053 : Done 2053 2056 := lane at2053
theorem at2056 : job kept 2056 = true := by decide +kernel
theorem tested2056 : Done 2056 2057 := one at2056
theorem at2057 : batch kept 2057 2 = true := by decide +kernel
theorem tested2057 : Done 2057 2059 := lane at2057
theorem at2059 : job kept 2059 = true := by decide +kernel
theorem tested2059 : Done 2059 2060 := one at2059
theorem at2060 : batch kept 2060 2 = true := by decide +kernel
theorem tested2060 : Done 2060 2062 := lane at2060
theorem at2062 : batch kept 2062 2 = true := by decide +kernel
theorem tested2062 : Done 2062 2064 := lane at2062
theorem at2064 : job kept 2064 = true := by decide +kernel
theorem tested2064 : Done 2064 2065 := one at2064
theorem at2065 : job kept 2065 = true := by decide +kernel
theorem tested2065 : Done 2065 2066 := one at2065
theorem at2066 : batch kept 2066 2 = true := by decide +kernel
theorem tested2066 : Done 2066 2068 := lane at2066
theorem at2068 : job kept 2068 = true := by decide +kernel
theorem tested2068 : Done 2068 2069 := one at2068
theorem at2069 : batch kept 2069 2 = true := by decide +kernel
theorem tested2069 : Done 2069 2071 := lane at2069
theorem at2071 : job kept 2071 = true := by decide +kernel
theorem tested2071 : Done 2071 2072 := one at2071
theorem at2072 : job kept 2072 = true := by decide +kernel
theorem tested2072 : Done 2072 2073 := one at2072
theorem at2073 : job kept 2073 = true := by decide +kernel
theorem tested2073 : Done 2073 2074 := one at2073
theorem at2074 : job kept 2074 = true := by decide +kernel
theorem tested2074 : Done 2074 2075 := one at2074
theorem at2075 : job kept 2075 = true := by decide +kernel
theorem tested2075 : Done 2075 2076 := one at2075
theorem at2076 : job kept 2076 = true := by decide +kernel
theorem tested2076 : Done 2076 2077 := one at2076
theorem at2077 : batch kept 2077 3 = true := by decide +kernel
theorem tested2077 : Done 2077 2080 := lane at2077
theorem at2080p0 : part 2080 0 = true := by decide +kernel
theorem at2080p1 : part 2080 1 = true := by decide +kernel
theorem at2080p2 : part 2080 2 = true := by decide +kernel
theorem at2080p3 : part 2080 3 = true := by decide +kernel
theorem tested2080 : Done 2080 2081 := one (join at2080p0 at2080p1 at2080p2 at2080p3)
theorem at2081 : batch kept 2081 2 = true := by decide +kernel
theorem tested2081 : Done 2081 2083 := lane at2081
theorem at2083 : batch kept 2083 2 = true := by decide +kernel
theorem tested2083 : Done 2083 2085 := lane at2083
theorem at2085 : job kept 2085 = true := by decide +kernel
theorem tested2085 : Done 2085 2086 := one at2085
theorem at2086 : job kept 2086 = true := by decide +kernel
theorem tested2086 : Done 2086 2087 := one at2086
theorem at2087 : batch kept 2087 2 = true := by decide +kernel
theorem tested2087 : Done 2087 2089 := lane at2087
theorem at2089p0 : part 2089 0 = true := by decide +kernel
theorem at2089p1 : part 2089 1 = true := by decide +kernel
theorem at2089p2 : part 2089 2 = true := by decide +kernel
theorem at2089p3 : part 2089 3 = true := by decide +kernel
theorem tested2089 : Done 2089 2090 := one (join at2089p0 at2089p1 at2089p2 at2089p3)
theorem at2090 : batch kept 2090 2 = true := by decide +kernel
theorem tested2090 : Done 2090 2092 := lane at2090
theorem at2092 : job kept 2092 = true := by decide +kernel
theorem tested2092 : Done 2092 2093 := one at2092
theorem at2093 : job kept 2093 = true := by decide +kernel
theorem tested2093 : Done 2093 2094 := one at2093
theorem at2094 : job kept 2094 = true := by decide +kernel
theorem tested2094 : Done 2094 2095 := one at2094
theorem at2095 : batch kept 2095 2 = true := by decide +kernel
theorem tested2095 : Done 2095 2097 := lane at2095
theorem at2097 : job kept 2097 = true := by decide +kernel
theorem tested2097 : Done 2097 2098 := one at2097
theorem at2098 : batch kept 2098 2 = true := by decide +kernel
theorem tested2098 : Done 2098 2100 := lane at2098
theorem at2100 : job kept 2100 = true := by decide +kernel
theorem tested2100 : Done 2100 2101 := one at2100
theorem at2101 : job kept 2101 = true := by decide +kernel
theorem tested2101 : Done 2101 2102 := one at2101
theorem at2102 : batch kept 2102 2 = true := by decide +kernel
theorem tested2102 : Done 2102 2104 := lane at2102
theorem at2104 : job kept 2104 = true := by decide +kernel
theorem tested2104 : Done 2104 2105 := one at2104
theorem at2105 : job kept 2105 = true := by decide +kernel
theorem tested2105 : Done 2105 2106 := one at2105
theorem at2106 : job kept 2106 = true := by decide +kernel
theorem tested2106 : Done 2106 2107 := one at2106
theorem at2107 : batch kept 2107 3 = true := by decide +kernel
theorem tested2107 : Done 2107 2110 := lane at2107
theorem at2110 : batch kept 2110 2 = true := by decide +kernel
theorem tested2110 : Done 2110 2112 := lane at2110
theorem at2112 : job kept 2112 = true := by decide +kernel
theorem tested2112 : Done 2112 2113 := one at2112
theorem at2113 : job kept 2113 = true := by decide +kernel
theorem tested2113 : Done 2113 2114 := one at2113
theorem at2114 : batch kept 2114 2 = true := by decide +kernel
theorem tested2114 : Done 2114 2116 := lane at2114
theorem at2116p0 : part 2116 0 = true := by decide +kernel
theorem at2116p1 : part 2116 1 = true := by decide +kernel
theorem at2116p2 : part 2116 2 = true := by decide +kernel
theorem at2116p3 : part 2116 3 = true := by decide +kernel
theorem tested2116 : Done 2116 2117 := one (join at2116p0 at2116p1 at2116p2 at2116p3)
theorem at2117 : batch kept 2117 3 = true := by decide +kernel
theorem tested2117 : Done 2117 2120 := lane at2117
theorem at2120 : job kept 2120 = true := by decide +kernel
theorem tested2120 : Done 2120 2121 := one at2120
theorem at2121 : job kept 2121 = true := by decide +kernel
theorem tested2121 : Done 2121 2122 := one at2121
theorem at2122 : job kept 2122 = true := by decide +kernel
theorem tested2122 : Done 2122 2123 := one at2122
theorem at2123 : batch kept 2123 2 = true := by decide +kernel
theorem tested2123 : Done 2123 2125 := lane at2123
theorem at2125 : batch kept 2125 3 = true := by decide +kernel
theorem tested2125 : Done 2125 2128 := lane at2125
theorem at2128 : job kept 2128 = true := by decide +kernel
theorem tested2128 : Done 2128 2129 := one at2128
theorem at2129 : job kept 2129 = true := by decide +kernel
theorem tested2129 : Done 2129 2130 := one at2129
theorem at2130 : job kept 2130 = true := by decide +kernel
theorem tested2130 : Done 2130 2131 := one at2130
theorem at2131 : batch kept 2131 3 = true := by decide +kernel
theorem tested2131 : Done 2131 2134 := lane at2131
theorem at2134 : job kept 2134 = true := by decide +kernel
theorem tested2134 : Done 2134 2135 := one at2134
theorem at2135 : job kept 2135 = true := by decide +kernel
theorem tested2135 : Done 2135 2136 := one at2135
theorem at2136 : job kept 2136 = true := by decide +kernel
theorem tested2136 : Done 2136 2137 := one at2136
theorem at2137 : job kept 2137 = true := by decide +kernel
theorem tested2137 : Done 2137 2138 := one at2137
theorem at2138 : batch kept 2138 2 = true := by decide +kernel
theorem tested2138 : Done 2138 2140 := lane at2138
theorem at2140 : job kept 2140 = true := by decide +kernel
theorem tested2140 : Done 2140 2141 := one at2140
theorem at2141 : batch kept 2141 3 = true := by decide +kernel
theorem tested2141 : Done 2141 2144 := lane at2141
theorem at2144 : job kept 2144 = true := by decide +kernel
theorem tested2144 : Done 2144 2145 := one at2144
theorem at2145 : job kept 2145 = true := by decide +kernel
theorem tested2145 : Done 2145 2146 := one at2145
theorem at2146 : job kept 2146 = true := by decide +kernel
theorem tested2146 : Done 2146 2147 := one at2146
theorem at2147 : job kept 2147 = true := by decide +kernel
theorem tested2147 : Done 2147 2148 := one at2147
theorem at2148 : job kept 2148 = true := by decide +kernel
theorem tested2148 : Done 2148 2149 := one at2148
theorem at2149 : batch kept 2149 2 = true := by decide +kernel
theorem tested2149 : Done 2149 2151 := lane at2149
theorem at2151 : job kept 2151 = true := by decide +kernel
theorem tested2151 : Done 2151 2152 := one at2151
theorem at2152 : job kept 2152 = true := by decide +kernel
theorem tested2152 : Done 2152 2153 := one at2152
theorem at2153 : batch kept 2153 2 = true := by decide +kernel
theorem tested2153 : Done 2153 2155 := lane at2153
theorem at2155 : batch kept 2155 2 = true := by decide +kernel
theorem tested2155 : Done 2155 2157 := lane at2155
theorem at2157 : job kept 2157 = true := by decide +kernel
theorem tested2157 : Done 2157 2158 := one at2157
theorem at2158 : job kept 2158 = true := by decide +kernel
theorem tested2158 : Done 2158 2159 := one at2158
theorem at2159 : batch kept 2159 2 = true := by decide +kernel
theorem tested2159 : Done 2159 2161 := lane at2159
theorem at2161p0 : part 2161 0 = true := by decide +kernel
theorem at2161p1 : part 2161 1 = true := by decide +kernel
theorem at2161p2 : part 2161 2 = true := by decide +kernel
theorem at2161p3 : part 2161 3 = true := by decide +kernel
theorem tested2161 : Done 2161 2162 := one (join at2161p0 at2161p1 at2161p2 at2161p3)
theorem at2162 : batch kept 2162 2 = true := by decide +kernel
theorem tested2162 : Done 2162 2164 := lane at2162
theorem at2164p0 : part 2164 0 = true := by decide +kernel
theorem at2164p1 : part 2164 1 = true := by decide +kernel
theorem at2164p2 : part 2164 2 = true := by decide +kernel
theorem at2164p3 : part 2164 3 = true := by decide +kernel
theorem tested2164 : Done 2164 2165 := one (join at2164p0 at2164p1 at2164p2 at2164p3)
theorem at2165 : batch kept 2165 2 = true := by decide +kernel
theorem tested2165 : Done 2165 2167 := lane at2165
theorem at2167 : batch kept 2167 2 = true := by decide +kernel
theorem tested2167 : Done 2167 2169 := lane at2167
theorem at2169 : job kept 2169 = true := by decide +kernel
theorem tested2169 : Done 2169 2170 := one at2169
theorem at2170 : job kept 2170 = true := by decide +kernel
theorem tested2170 : Done 2170 2171 := one at2170
theorem at2171 : batch kept 2171 2 = true := by decide +kernel
theorem tested2171 : Done 2171 2173 := lane at2171
theorem at2173 : batch kept 2173 3 = true := by decide +kernel
theorem tested2173 : Done 2173 2176 := lane at2173
theorem at2176p0 : part 2176 0 = true := by decide +kernel
theorem at2176p1 : part 2176 1 = true := by decide +kernel
theorem at2176p2 : part 2176 2 = true := by decide +kernel
theorem at2176p3 : part 2176 3 = true := by decide +kernel
theorem tested2176 : Done 2176 2177 := one (join at2176p0 at2176p1 at2176p2 at2176p3)
theorem at2177 : batch kept 2177 2 = true := by decide +kernel
theorem tested2177 : Done 2177 2179 := lane at2177
theorem at2179 : job kept 2179 = true := by decide +kernel
theorem tested2179 : Done 2179 2180 := one at2179
theorem at2180 : batch kept 2180 2 = true := by decide +kernel
theorem tested2180 : Done 2180 2182 := lane at2180
theorem at2182 : batch kept 2182 2 = true := by decide +kernel
theorem tested2182 : Done 2182 2184 := lane at2182
theorem at2184 : job kept 2184 = true := by decide +kernel
theorem tested2184 : Done 2184 2185 := one at2184
theorem at2185p0 : part 2185 0 = true := by decide +kernel
theorem at2185p1 : part 2185 1 = true := by decide +kernel
theorem at2185p2 : part 2185 2 = true := by decide +kernel
theorem at2185p3 : part 2185 3 = true := by decide +kernel
theorem tested2185 : Done 2185 2186 := one (join at2185p0 at2185p1 at2185p2 at2185p3)
theorem at2186 : batch kept 2186 2 = true := by decide +kernel
theorem tested2186 : Done 2186 2188 := lane at2186
theorem at2188 : batch kept 2188 2 = true := by decide +kernel
theorem tested2188 : Done 2188 2190 := lane at2188
theorem at2190 : job kept 2190 = true := by decide +kernel
theorem tested2190 : Done 2190 2191 := one at2190
theorem at2191 : batch kept 2191 2 = true := by decide +kernel
theorem tested2191 : Done 2191 2193 := lane at2191
theorem at2193 : job kept 2193 = true := by decide +kernel
theorem tested2193 : Done 2193 2194 := one at2193
theorem at2194 : job kept 2194 = true := by decide +kernel
theorem tested2194 : Done 2194 2195 := one at2194
theorem at2195 : job kept 2195 = true := by decide +kernel
theorem tested2195 : Done 2195 2196 := one at2195
theorem at2196 : job kept 2196 = true := by decide +kernel
theorem tested2196 : Done 2196 2197 := one at2196
theorem at2197 : batch kept 2197 2 = true := by decide +kernel
theorem tested2197 : Done 2197 2199 := lane at2197
theorem at2199 : job kept 2199 = true := by decide +kernel
theorem tested2199 : Done 2199 2200 := one at2199
theorem at2200p0 : part 2200 0 = true := by decide +kernel
theorem at2200p1 : part 2200 1 = true := by decide +kernel
theorem at2200p2 : part 2200 2 = true := by decide +kernel
theorem at2200p3 : part 2200 3 = true := by decide +kernel
theorem tested2200 : Done 2200 2201 := one (join at2200p0 at2200p1 at2200p2 at2200p3)
theorem at2201 : batch kept 2201 2 = true := by decide +kernel
theorem tested2201 : Done 2201 2203 := lane at2201
theorem at2203 : batch kept 2203 3 = true := by decide +kernel
theorem tested2203 : Done 2203 2206 := lane at2203
theorem at2206 : job kept 2206 = true := by decide +kernel
theorem tested2206 : Done 2206 2207 := one at2206
theorem at2207 : batch kept 2207 2 = true := by decide +kernel
theorem tested2207 : Done 2207 2209 := lane at2207
theorem at2209p0 : part 2209 0 = true := by decide +kernel
theorem at2209p1 : part 2209 1 = true := by decide +kernel
theorem at2209p2 : part 2209 2 = true := by decide +kernel
theorem at2209p3 : part 2209 3 = true := by decide +kernel
theorem tested2209 : Done 2209 2210 := one (join at2209p0 at2209p1 at2209p2 at2209p3)
theorem at2210 : batch kept 2210 2 = true := by decide +kernel
theorem tested2210 : Done 2210 2212 := lane at2210
theorem at2212 : job kept 2212 = true := by decide +kernel
theorem tested2212 : Done 2212 2213 := one at2212
theorem at2213 : job kept 2213 = true := by decide +kernel
theorem tested2213 : Done 2213 2214 := one at2213
theorem at2214 : job kept 2214 = true := by decide +kernel
theorem tested2214 : Done 2214 2215 := one at2214
theorem at2215 : batch kept 2215 2 = true := by decide +kernel
theorem tested2215 : Done 2215 2217 := lane at2215
theorem at2217 : job kept 2217 = true := by decide +kernel
theorem tested2217 : Done 2217 2218 := one at2217
theorem at2218 : job kept 2218 = true := by decide +kernel
theorem tested2218 : Done 2218 2219 := one at2218
theorem at2219 : job kept 2219 = true := by decide +kernel
theorem tested2219 : Done 2219 2220 := one at2219
theorem at2220 : job kept 2220 = true := by decide +kernel
theorem tested2220 : Done 2220 2221 := one at2220
theorem at2221 : job kept 2221 = true := by decide +kernel
theorem tested2221 : Done 2221 2222 := one at2221
theorem at2222 : batch kept 2222 2 = true := by decide +kernel
theorem tested2222 : Done 2222 2224 := lane at2222
theorem at2224 : job kept 2224 = true := by decide +kernel
theorem tested2224 : Done 2224 2225 := one at2224
theorem at2225 : job kept 2225 = true := by decide +kernel
theorem tested2225 : Done 2225 2226 := one at2225
theorem at2226 : job kept 2226 = true := by decide +kernel
theorem tested2226 : Done 2226 2227 := one at2226
theorem at2227 : batch kept 2227 2 = true := by decide +kernel
theorem tested2227 : Done 2227 2229 := lane at2227
theorem at2229 : job kept 2229 = true := by decide +kernel
theorem tested2229 : Done 2229 2230 := one at2229
theorem at2230 : batch kept 2230 2 = true := by decide +kernel
theorem tested2230 : Done 2230 2232 := lane at2230
theorem at2232 : job kept 2232 = true := by decide +kernel
theorem tested2232 : Done 2232 2233 := one at2232
theorem at2233 : job kept 2233 = true := by decide +kernel
theorem tested2233 : Done 2233 2234 := one at2233
theorem at2234 : batch kept 2234 2 = true := by decide +kernel
theorem tested2234 : Done 2234 2236 := lane at2234
theorem at2236 : job kept 2236 = true := by decide +kernel
theorem tested2236 : Done 2236 2237 := one at2236
theorem at2237 : batch kept 2237 2 = true := by decide +kernel
theorem tested2237 : Done 2237 2239 := lane at2237
theorem at2239 : job kept 2239 = true := by decide +kernel
theorem tested2239 : Done 2239 2240 := one at2239
theorem at2240 : job kept 2240 = true := by decide +kernel
theorem tested2240 : Done 2240 2241 := one at2240
theorem at2241 : job kept 2241 = true := by decide +kernel
theorem tested2241 : Done 2241 2242 := one at2241
theorem at2242 : job kept 2242 = true := by decide +kernel
theorem tested2242 : Done 2242 2243 := one at2242
theorem at2243 : job kept 2243 = true := by decide +kernel
theorem tested2243 : Done 2243 2244 := one at2243
theorem at2244 : job kept 2244 = true := by decide +kernel
theorem tested2244 : Done 2244 2245 := one at2244
theorem at2245 : batch kept 2245 3 = true := by decide +kernel
theorem tested2245 : Done 2245 2248 := lane at2245
theorem at2248 : job kept 2248 = true := by decide +kernel
theorem tested2248 : Done 2248 2249 := one at2248
theorem at2249 : job kept 2249 = true := by decide +kernel
theorem tested2249 : Done 2249 2250 := one at2249
theorem at2250 : job kept 2250 = true := by decide +kernel
theorem tested2250 : Done 2250 2251 := one at2250
theorem at2251 : batch kept 2251 3 = true := by decide +kernel
theorem tested2251 : Done 2251 2254 := lane at2251
theorem at2254 : job kept 2254 = true := by decide +kernel
theorem tested2254 : Done 2254 2255 := one at2254
theorem at2255 : job kept 2255 = true := by decide +kernel
theorem tested2255 : Done 2255 2256 := one at2255
theorem at2256 : job kept 2256 = true := by decide +kernel
theorem tested2256 : Done 2256 2257 := one at2256
theorem at2257 : job kept 2257 = true := by decide +kernel
theorem tested2257 : Done 2257 2258 := one at2257
theorem at2258 : batch kept 2258 2 = true := by decide +kernel
theorem tested2258 : Done 2258 2260 := lane at2258
theorem at2260p0 : part 2260 0 = true := by decide +kernel
theorem at2260p1 : part 2260 1 = true := by decide +kernel
theorem at2260p2 : part 2260 2 = true := by decide +kernel
theorem at2260p3 : part 2260 3 = true := by decide +kernel
theorem tested2260 : Done 2260 2261 := one (join at2260p0 at2260p1 at2260p2 at2260p3)
theorem at2261 : batch kept 2261 2 = true := by decide +kernel
theorem tested2261 : Done 2261 2263 := lane at2261
theorem at2263 : batch kept 2263 2 = true := by decide +kernel
theorem tested2263 : Done 2263 2265 := lane at2263
theorem at2265 : job kept 2265 = true := by decide +kernel
theorem tested2265 : Done 2265 2266 := one at2265
theorem at2266 : job kept 2266 = true := by decide +kernel
theorem tested2266 : Done 2266 2267 := one at2266
theorem at2267 : batch kept 2267 2 = true := by decide +kernel
theorem tested2267 : Done 2267 2269 := lane at2267
theorem at2269 : job kept 2269 = true := by decide +kernel
theorem tested2269 : Done 2269 2270 := one at2269
theorem at2270 : batch kept 2270 2 = true := by decide +kernel
theorem tested2270 : Done 2270 2272 := lane at2270
theorem at2272 : job kept 2272 = true := by decide +kernel
theorem tested2272 : Done 2272 2273 := one at2272
theorem at2273 : job kept 2273 = true := by decide +kernel
theorem tested2273 : Done 2273 2274 := one at2273
theorem at2274 : job kept 2274 = true := by decide +kernel
theorem tested2274 : Done 2274 2275 := one at2274
theorem at2275 : job kept 2275 = true := by decide +kernel
theorem tested2275 : Done 2275 2276 := one at2275
theorem at2276 : job kept 2276 = true := by decide +kernel
theorem tested2276 : Done 2276 2277 := one at2276

theorem page1906 : Done 1906 2277 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested1906 tested1907) (pair tested1909 tested1911)) (pair (pair tested1912 tested1913) (pair tested1914 tested1915))) (pair (pair (pair tested1918 tested1920) (pair tested1921 tested1922)) (pair (pair tested1924 tested1925) (pair tested1927 tested1929)))) (pair (pair (pair (pair tested1930 tested1932) (pair tested1934 tested1936)) (pair (pair tested1937 tested1939) (pair tested1941 tested1942))) (pair (pair (pair tested1944 tested1945) (pair tested1946 tested1948)) (pair (pair tested1949 tested1951) (pair tested1953 tested1954))))) (pair (pair (pair (pair (pair tested1955 tested1956) (pair tested1957 tested1960)) (pair (pair tested1961 tested1962) (pair tested1965 tested1966))) (pair (pair (pair tested1967 tested1969) (pair tested1970 tested1972)) (pair (pair tested1973 tested1975) (pair tested1976 tested1977)))) (pair (pair (pair (pair tested1978 tested1980) (pair tested1981 tested1984)) (pair (pair tested1985 tested1986) (pair tested1987 tested1989))) (pair (pair (pair tested1990 tested1991) (pair tested1993 tested1994)) (pair (pair tested1996 tested1997) (pair tested2000 tested2001)))))) (pair (pair (pair (pair (pair (pair tested2002 tested2004) (pair tested2005 tested2008)) (pair (pair tested2009 tested2010) (pair tested2011 tested2012))) (pair (pair (pair tested2014 tested2015) (pair tested2017 tested2018)) (pair (pair tested2020 tested2021) (pair tested2024 tested2025)))) (pair (pair (pair (pair tested2026 tested2027) (pair tested2029 tested2030)) (pair (pair tested2032 tested2033) (pair tested2035 tested2037))) (pair (pair (pair tested2038 tested2039) (pair tested2041 tested2042)) (pair (pair tested2044 tested2045) (pair tested2046 tested2047))))) (pair (pair (pair (pair (pair tested2049 tested2050) (pair tested2051 tested2053)) (pair (pair tested2056 tested2057) (pair tested2059 tested2060))) (pair (pair (pair tested2062 tested2064) (pair tested2065 tested2066)) (pair (pair tested2068 tested2069) (pair tested2071 tested2072)))) (pair (pair (pair (pair tested2073 tested2074) (pair tested2075 tested2076)) (pair (pair tested2077 tested2080) (pair tested2081 tested2083))) (pair (pair (pair tested2085 tested2086) (pair tested2087 tested2089)) (pair (pair tested2090 tested2092) (pair tested2093 tested2094))))))) (pair (pair (pair (pair (pair (pair (pair tested2095 tested2097) (pair tested2098 tested2100)) (pair (pair tested2101 tested2102) (pair tested2104 tested2105))) (pair (pair (pair tested2106 tested2107) (pair tested2110 tested2112)) (pair (pair tested2113 tested2114) (pair tested2116 tested2117)))) (pair (pair (pair (pair tested2120 tested2121) (pair tested2122 tested2123)) (pair (pair tested2125 tested2128) (pair tested2129 tested2130))) (pair (pair (pair tested2131 tested2134) (pair tested2135 tested2136)) (pair (pair tested2137 tested2138) (pair tested2140 tested2141))))) (pair (pair (pair (pair (pair tested2144 tested2145) (pair tested2146 tested2147)) (pair (pair tested2148 tested2149) (pair tested2151 tested2152))) (pair (pair (pair tested2153 tested2155) (pair tested2157 tested2158)) (pair (pair tested2159 tested2161) (pair tested2162 tested2164)))) (pair (pair (pair (pair tested2165 tested2167) (pair tested2169 tested2170)) (pair (pair tested2171 tested2173) (pair tested2176 tested2177))) (pair (pair (pair tested2179 tested2180) (pair tested2182 tested2184)) (pair (pair tested2185 tested2186) (pair tested2188 tested2190)))))) (pair (pair (pair (pair (pair (pair tested2191 tested2193) (pair tested2194 tested2195)) (pair (pair tested2196 tested2197) (pair tested2199 tested2200))) (pair (pair (pair tested2201 tested2203) (pair tested2206 tested2207)) (pair (pair tested2209 tested2210) (pair tested2212 tested2213)))) (pair (pair (pair (pair tested2214 tested2215) (pair tested2217 tested2218)) (pair (pair tested2219 tested2220) (pair tested2221 tested2222))) (pair (pair (pair tested2224 tested2225) (pair tested2226 tested2227)) (pair (pair tested2229 tested2230) (pair tested2232 tested2233))))) (pair (pair (pair (pair (pair tested2234 tested2236) (pair tested2237 tested2239)) (pair (pair tested2240 tested2241) (pair tested2242 tested2243))) (pair (pair (pair tested2244 tested2245) (pair tested2248 tested2249)) (pair (pair tested2250 tested2251) (pair tested2254 tested2255)))) (pair (pair (pair (pair tested2256 tested2257) (pair tested2258 tested2260)) (pair (pair tested2261 tested2263) (pair tested2265 tested2266))) (pair (pair (pair tested2267 tested2269) (pair tested2270 tested2272)) (pair (pair tested2273 tested2274) (pair tested2275 tested2276))))))))

end A366724.Junco
#print axioms A366724.Junco.page1906
