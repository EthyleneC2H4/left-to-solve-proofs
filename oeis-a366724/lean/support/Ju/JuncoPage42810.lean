import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at42810 : job kept 42810 = true := by decide +kernel
theorem tested42810 : Done 42810 42811 := one at42810
theorem at42811 : job kept 42811 = true := by decide +kernel
theorem tested42811 : Done 42811 42812 := one at42811
theorem at42812 : batch kept 42812 2 = true := by decide +kernel
theorem tested42812 : Done 42812 42814 := lane at42812
theorem at42814p0 : part 42814 0 = true := by decide +kernel
theorem at42814p1 : part 42814 1 = true := by decide +kernel
theorem at42814p2 : part 42814 2 = true := by decide +kernel
theorem at42814p3 : part 42814 3 = true := by decide +kernel
theorem tested42814 : Done 42814 42815 := one (join at42814p0 at42814p1 at42814p2 at42814p3)
theorem at42815 : job kept 42815 = true := by decide +kernel
theorem tested42815 : Done 42815 42816 := one at42815
theorem at42816 : job kept 42816 = true := by decide +kernel
theorem tested42816 : Done 42816 42817 := one at42816
theorem at42817p0 : part 42817 0 = true := by decide +kernel
theorem at42817p1 : part 42817 1 = true := by decide +kernel
theorem at42817p2 : part 42817 2 = true := by decide +kernel
theorem at42817p3 : part 42817 3 = true := by decide +kernel
theorem tested42817 : Done 42817 42818 := one (join at42817p0 at42817p1 at42817p2 at42817p3)
theorem at42818 : batch kept 42818 2 = true := by decide +kernel
theorem tested42818 : Done 42818 42820 := lane at42818
theorem at42820p0 : part 42820 0 = true := by decide +kernel
theorem at42820p1 : part 42820 1 = true := by decide +kernel
theorem at42820p2 : part 42820 2 = true := by decide +kernel
theorem at42820p3 : part 42820 3 = true := by decide +kernel
theorem tested42820 : Done 42820 42821 := one (join at42820p0 at42820p1 at42820p2 at42820p3)
theorem at42821 : batch kept 42821 2 = true := by decide +kernel
theorem tested42821 : Done 42821 42823 := lane at42821
theorem at42823 : job kept 42823 = true := by decide +kernel
theorem tested42823 : Done 42823 42824 := one at42823
theorem at42824 : job kept 42824 = true := by decide +kernel
theorem tested42824 : Done 42824 42825 := one at42824
theorem at42825p0 : part 42825 0 = true := by decide +kernel
theorem at42825p1 : part 42825 1 = true := by decide +kernel
theorem at42825p2 : part 42825 2 = true := by decide +kernel
theorem at42825p3 : part 42825 3 = true := by decide +kernel
theorem tested42825 : Done 42825 42826 := one (join at42825p0 at42825p1 at42825p2 at42825p3)
theorem at42826 : job kept 42826 = true := by decide +kernel
theorem tested42826 : Done 42826 42827 := one at42826
theorem at42827 : job kept 42827 = true := by decide +kernel
theorem tested42827 : Done 42827 42828 := one at42827
theorem at42828 : job kept 42828 = true := by decide +kernel
theorem tested42828 : Done 42828 42829 := one at42828
theorem at42829 : job kept 42829 = true := by decide +kernel
theorem tested42829 : Done 42829 42830 := one at42829
theorem at42830 : batch kept 42830 2 = true := by decide +kernel
theorem tested42830 : Done 42830 42832 := lane at42830
theorem at42832p0 : part 42832 0 = true := by decide +kernel
theorem at42832p1 : part 42832 1 = true := by decide +kernel
theorem at42832p2 : part 42832 2 = true := by decide +kernel
theorem at42832p3 : part 42832 3 = true := by decide +kernel
theorem tested42832 : Done 42832 42833 := one (join at42832p0 at42832p1 at42832p2 at42832p3)
theorem at42833 : job kept 42833 = true := by decide +kernel
theorem tested42833 : Done 42833 42834 := one at42833
theorem at42834 : job kept 42834 = true := by decide +kernel
theorem tested42834 : Done 42834 42835 := one at42834
theorem at42835 : job kept 42835 = true := by decide +kernel
theorem tested42835 : Done 42835 42836 := one at42835
theorem at42836 : batch kept 42836 2 = true := by decide +kernel
theorem tested42836 : Done 42836 42838 := lane at42836
theorem at42838 : job kept 42838 = true := by decide +kernel
theorem tested42838 : Done 42838 42839 := one at42838
theorem at42839 : job kept 42839 = true := by decide +kernel
theorem tested42839 : Done 42839 42840 := one at42839
theorem at42840 : job kept 42840 = true := by decide +kernel
theorem tested42840 : Done 42840 42841 := one at42840
theorem at42841p0 : part 42841 0 = true := by decide +kernel
theorem at42841p1 : part 42841 1 = true := by decide +kernel
theorem at42841p2 : part 42841 2 = true := by decide +kernel
theorem at42841p3 : part 42841 3 = true := by decide +kernel
theorem tested42841 : Done 42841 42842 := one (join at42841p0 at42841p1 at42841p2 at42841p3)
theorem at42842 : batch kept 42842 2 = true := by decide +kernel
theorem tested42842 : Done 42842 42844 := lane at42842
theorem at42844p0 : part 42844 0 = true := by decide +kernel
theorem at42844p1 : part 42844 1 = true := by decide +kernel
theorem at42844p2 : part 42844 2 = true := by decide +kernel
theorem at42844p3 : part 42844 3 = true := by decide +kernel
theorem tested42844 : Done 42844 42845 := one (join at42844p0 at42844p1 at42844p2 at42844p3)
theorem at42845 : job kept 42845 = true := by decide +kernel
theorem tested42845 : Done 42845 42846 := one at42845
theorem at42846p0 : part 42846 0 = true := by decide +kernel
theorem at42846p1 : part 42846 1 = true := by decide +kernel
theorem at42846p2 : part 42846 2 = true := by decide +kernel
theorem at42846p3 : part 42846 3 = true := by decide +kernel
theorem tested42846 : Done 42846 42847 := one (join at42846p0 at42846p1 at42846p2 at42846p3)
theorem at42847 : batch kept 42847 2 = true := by decide +kernel
theorem tested42847 : Done 42847 42849 := lane at42847
theorem at42849p0 : part 42849 0 = true := by decide +kernel
theorem at42849p1 : part 42849 1 = true := by decide +kernel
theorem at42849p2 : part 42849 2 = true := by decide +kernel
theorem at42849p3 : part 42849 3 = true := by decide +kernel
theorem tested42849 : Done 42849 42850 := one (join at42849p0 at42849p1 at42849p2 at42849p3)
theorem at42850 : job kept 42850 = true := by decide +kernel
theorem tested42850 : Done 42850 42851 := one at42850
theorem at42851 : job kept 42851 = true := by decide +kernel
theorem tested42851 : Done 42851 42852 := one at42851
theorem at42852 : job kept 42852 = true := by decide +kernel
theorem tested42852 : Done 42852 42853 := one at42852
theorem at42853 : job kept 42853 = true := by decide +kernel
theorem tested42853 : Done 42853 42854 := one at42853
theorem at42854 : job kept 42854 = true := by decide +kernel
theorem tested42854 : Done 42854 42855 := one at42854
theorem at42855 : job kept 42855 = true := by decide +kernel
theorem tested42855 : Done 42855 42856 := one at42855
theorem at42856p0 : part 42856 0 = true := by decide +kernel
theorem at42856p1 : part 42856 1 = true := by decide +kernel
theorem at42856p2 : part 42856 2 = true := by decide +kernel
theorem at42856p3 : part 42856 3 = true := by decide +kernel
theorem tested42856 : Done 42856 42857 := one (join at42856p0 at42856p1 at42856p2 at42856p3)
theorem at42857 : batch kept 42857 2 = true := by decide +kernel
theorem tested42857 : Done 42857 42859 := lane at42857
theorem at42859 : job kept 42859 = true := by decide +kernel
theorem tested42859 : Done 42859 42860 := one at42859
theorem at42860 : job kept 42860 = true := by decide +kernel
theorem tested42860 : Done 42860 42861 := one at42860
theorem at42861 : job kept 42861 = true := by decide +kernel
theorem tested42861 : Done 42861 42862 := one at42861
theorem at42862 : job kept 42862 = true := by decide +kernel
theorem tested42862 : Done 42862 42863 := one at42862
theorem at42863 : job kept 42863 = true := by decide +kernel
theorem tested42863 : Done 42863 42864 := one at42863
theorem at42864 : job kept 42864 = true := by decide +kernel
theorem tested42864 : Done 42864 42865 := one at42864
theorem at42865p0 : part 42865 0 = true := by decide +kernel
theorem at42865p1 : part 42865 1 = true := by decide +kernel
theorem at42865p2 : part 42865 2 = true := by decide +kernel
theorem at42865p3 : part 42865 3 = true := by decide +kernel
theorem tested42865 : Done 42865 42866 := one (join at42865p0 at42865p1 at42865p2 at42865p3)
theorem at42866 : batch kept 42866 2 = true := by decide +kernel
theorem tested42866 : Done 42866 42868 := lane at42866
theorem at42868 : job kept 42868 = true := by decide +kernel
theorem tested42868 : Done 42868 42869 := one at42868
theorem at42869 : job kept 42869 = true := by decide +kernel
theorem tested42869 : Done 42869 42870 := one at42869
theorem at42870 : job kept 42870 = true := by decide +kernel
theorem tested42870 : Done 42870 42871 := one at42870
theorem at42871 : job kept 42871 = true := by decide +kernel
theorem tested42871 : Done 42871 42872 := one at42871
theorem at42872 : job kept 42872 = true := by decide +kernel
theorem tested42872 : Done 42872 42873 := one at42872
theorem at42873 : job kept 42873 = true := by decide +kernel
theorem tested42873 : Done 42873 42874 := one at42873
theorem at42874p0 : part 42874 0 = true := by decide +kernel
theorem at42874p1 : part 42874 1 = true := by decide +kernel
theorem at42874p2 : part 42874 2 = true := by decide +kernel
theorem at42874p3 : part 42874 3 = true := by decide +kernel
theorem tested42874 : Done 42874 42875 := one (join at42874p0 at42874p1 at42874p2 at42874p3)
theorem at42875 : job kept 42875 = true := by decide +kernel
theorem tested42875 : Done 42875 42876 := one at42875
theorem at42876p0 : part 42876 0 = true := by decide +kernel
theorem at42876p1 : part 42876 1 = true := by decide +kernel
theorem at42876p2 : part 42876 2 = true := by decide +kernel
theorem at42876p3 : part 42876 3 = true := by decide +kernel
theorem tested42876 : Done 42876 42877 := one (join at42876p0 at42876p1 at42876p2 at42876p3)
theorem at42877 : job kept 42877 = true := by decide +kernel
theorem tested42877 : Done 42877 42878 := one at42877
theorem at42878 : batch kept 42878 2 = true := by decide +kernel
theorem tested42878 : Done 42878 42880 := lane at42878
theorem at42880p0 : part 42880 0 = true := by decide +kernel
theorem at42880p1 : part 42880 1 = true := by decide +kernel
theorem at42880p2 : part 42880 2 = true := by decide +kernel
theorem at42880p3 : part 42880 3 = true := by decide +kernel
theorem tested42880 : Done 42880 42881 := one (join at42880p0 at42880p1 at42880p2 at42880p3)
theorem at42881 : job kept 42881 = true := by decide +kernel
theorem tested42881 : Done 42881 42882 := one at42881
theorem at42882 : job kept 42882 = true := by decide +kernel
theorem tested42882 : Done 42882 42883 := one at42882
theorem at42883 : job kept 42883 = true := by decide +kernel
theorem tested42883 : Done 42883 42884 := one at42883
theorem at42884 : job kept 42884 = true := by decide +kernel
theorem tested42884 : Done 42884 42885 := one at42884
theorem at42885 : job kept 42885 = true := by decide +kernel
theorem tested42885 : Done 42885 42886 := one at42885
theorem at42886 : job kept 42886 = true := by decide +kernel
theorem tested42886 : Done 42886 42887 := one at42886
theorem at42887 : job kept 42887 = true := by decide +kernel
theorem tested42887 : Done 42887 42888 := one at42887
theorem at42888 : job kept 42888 = true := by decide +kernel
theorem tested42888 : Done 42888 42889 := one at42888
theorem at42889p0 : part 42889 0 = true := by decide +kernel
theorem at42889p1 : part 42889 1 = true := by decide +kernel
theorem at42889p2 : part 42889 2 = true := by decide +kernel
theorem at42889p3 : part 42889 3 = true := by decide +kernel
theorem tested42889 : Done 42889 42890 := one (join at42889p0 at42889p1 at42889p2 at42889p3)
theorem at42890 : job kept 42890 = true := by decide +kernel
theorem tested42890 : Done 42890 42891 := one at42890
theorem at42891 : job kept 42891 = true := by decide +kernel
theorem tested42891 : Done 42891 42892 := one at42891
theorem at42892 : job kept 42892 = true := by decide +kernel
theorem tested42892 : Done 42892 42893 := one at42892
theorem at42893 : job kept 42893 = true := by decide +kernel
theorem tested42893 : Done 42893 42894 := one at42893
theorem at42894 : job kept 42894 = true := by decide +kernel
theorem tested42894 : Done 42894 42895 := one at42894
theorem at42895 : job kept 42895 = true := by decide +kernel
theorem tested42895 : Done 42895 42896 := one at42895
theorem at42896 : job kept 42896 = true := by decide +kernel
theorem tested42896 : Done 42896 42897 := one at42896
theorem at42897 : job kept 42897 = true := by decide +kernel
theorem tested42897 : Done 42897 42898 := one at42897
theorem at42898 : job kept 42898 = true := by decide +kernel
theorem tested42898 : Done 42898 42899 := one at42898
theorem at42899 : job kept 42899 = true := by decide +kernel
theorem tested42899 : Done 42899 42900 := one at42899
theorem at42900 : job kept 42900 = true := by decide +kernel
theorem tested42900 : Done 42900 42901 := one at42900
theorem at42901 : job kept 42901 = true := by decide +kernel
theorem tested42901 : Done 42901 42902 := one at42901
theorem at42902 : batch kept 42902 2 = true := by decide +kernel
theorem tested42902 : Done 42902 42904 := lane at42902
theorem at42904p0 : part 42904 0 = true := by decide +kernel
theorem at42904p1 : part 42904 1 = true := by decide +kernel
theorem at42904p2 : part 42904 2 = true := by decide +kernel
theorem at42904p3 : part 42904 3 = true := by decide +kernel
theorem tested42904 : Done 42904 42905 := one (join at42904p0 at42904p1 at42904p2 at42904p3)
theorem at42905 : job kept 42905 = true := by decide +kernel
theorem tested42905 : Done 42905 42906 := one at42905
theorem at42906 : job kept 42906 = true := by decide +kernel
theorem tested42906 : Done 42906 42907 := one at42906
theorem at42907 : batch kept 42907 2 = true := by decide +kernel
theorem tested42907 : Done 42907 42909 := lane at42907
theorem at42909 : job kept 42909 = true := by decide +kernel
theorem tested42909 : Done 42909 42910 := one at42909
theorem at42910 : job kept 42910 = true := by decide +kernel
theorem tested42910 : Done 42910 42911 := one at42910
theorem at42911 : job kept 42911 = true := by decide +kernel
theorem tested42911 : Done 42911 42912 := one at42911
theorem at42912 : job kept 42912 = true := by decide +kernel
theorem tested42912 : Done 42912 42913 := one at42912
theorem at42913p0 : part 42913 0 = true := by decide +kernel
theorem at42913p1 : part 42913 1 = true := by decide +kernel
theorem at42913p2 : part 42913 2 = true := by decide +kernel
theorem at42913p3 : part 42913 3 = true := by decide +kernel
theorem tested42913 : Done 42913 42914 := one (join at42913p0 at42913p1 at42913p2 at42913p3)
theorem at42914 : batch kept 42914 2 = true := by decide +kernel
theorem tested42914 : Done 42914 42916 := lane at42914
theorem at42916p0 : part 42916 0 = true := by decide +kernel
theorem at42916p1 : part 42916 1 = true := by decide +kernel
theorem at42916p2 : part 42916 2 = true := by decide +kernel
theorem at42916p3 : part 42916 3 = true := by decide +kernel
theorem tested42916 : Done 42916 42917 := one (join at42916p0 at42916p1 at42916p2 at42916p3)
theorem at42917 : job kept 42917 = true := by decide +kernel
theorem tested42917 : Done 42917 42918 := one at42917
theorem at42918 : job kept 42918 = true := by decide +kernel
theorem tested42918 : Done 42918 42919 := one at42918
theorem at42919 : job kept 42919 = true := by decide +kernel
theorem tested42919 : Done 42919 42920 := one at42919
theorem at42920 : job kept 42920 = true := by decide +kernel
theorem tested42920 : Done 42920 42921 := one at42920
theorem at42921p0 : part 42921 0 = true := by decide +kernel
theorem at42921p1 : part 42921 1 = true := by decide +kernel
theorem at42921p2 : part 42921 2 = true := by decide +kernel
theorem at42921p3 : part 42921 3 = true := by decide +kernel
theorem tested42921 : Done 42921 42922 := one (join at42921p0 at42921p1 at42921p2 at42921p3)
theorem at42922 : job kept 42922 = true := by decide +kernel
theorem tested42922 : Done 42922 42923 := one at42922
theorem at42923 : job kept 42923 = true := by decide +kernel
theorem tested42923 : Done 42923 42924 := one at42923
theorem at42924 : job kept 42924 = true := by decide +kernel
theorem tested42924 : Done 42924 42925 := one at42924
theorem at42925 : job kept 42925 = true := by decide +kernel
theorem tested42925 : Done 42925 42926 := one at42925
theorem at42926 : batch kept 42926 2 = true := by decide +kernel
theorem tested42926 : Done 42926 42928 := lane at42926
theorem at42928 : job kept 42928 = true := by decide +kernel
theorem tested42928 : Done 42928 42929 := one at42928
theorem at42929 : job kept 42929 = true := by decide +kernel
theorem tested42929 : Done 42929 42930 := one at42929
theorem at42930 : job kept 42930 = true := by decide +kernel
theorem tested42930 : Done 42930 42931 := one at42930
theorem at42931 : job kept 42931 = true := by decide +kernel
theorem tested42931 : Done 42931 42932 := one at42931
theorem at42932 : batch kept 42932 2 = true := by decide +kernel
theorem tested42932 : Done 42932 42934 := lane at42932
theorem at42934 : job kept 42934 = true := by decide +kernel
theorem tested42934 : Done 42934 42935 := one at42934
theorem at42935 : job kept 42935 = true := by decide +kernel
theorem tested42935 : Done 42935 42936 := one at42935
theorem at42936 : job kept 42936 = true := by decide +kernel
theorem tested42936 : Done 42936 42937 := one at42936
theorem at42937p0 : part 42937 0 = true := by decide +kernel
theorem at42937p1 : part 42937 1 = true := by decide +kernel
theorem at42937p2 : part 42937 2 = true := by decide +kernel
theorem at42937p3 : part 42937 3 = true := by decide +kernel
theorem tested42937 : Done 42937 42938 := one (join at42937p0 at42937p1 at42937p2 at42937p3)
theorem at42938 : job kept 42938 = true := by decide +kernel
theorem tested42938 : Done 42938 42939 := one at42938
theorem at42939 : job kept 42939 = true := by decide +kernel
theorem tested42939 : Done 42939 42940 := one at42939
theorem at42940p0 : part 42940 0 = true := by decide +kernel
theorem at42940p1 : part 42940 1 = true := by decide +kernel
theorem at42940p2 : part 42940 2 = true := by decide +kernel
theorem at42940p3 : part 42940 3 = true := by decide +kernel
theorem tested42940 : Done 42940 42941 := one (join at42940p0 at42940p1 at42940p2 at42940p3)
theorem at42941 : batch kept 42941 2 = true := by decide +kernel
theorem tested42941 : Done 42941 42943 := lane at42941
theorem at42943 : job kept 42943 = true := by decide +kernel
theorem tested42943 : Done 42943 42944 := one at42943
theorem at42944 : job kept 42944 = true := by decide +kernel
theorem tested42944 : Done 42944 42945 := one at42944
theorem at42945p0 : part 42945 0 = true := by decide +kernel
theorem at42945p1 : part 42945 1 = true := by decide +kernel
theorem at42945p2 : part 42945 2 = true := by decide +kernel
theorem at42945p3 : part 42945 3 = true := by decide +kernel
theorem tested42945 : Done 42945 42946 := one (join at42945p0 at42945p1 at42945p2 at42945p3)
theorem at42946p0 : part 42946 0 = true := by decide +kernel
theorem at42946p1 : part 42946 1 = true := by decide +kernel
theorem at42946p2 : part 42946 2 = true := by decide +kernel
theorem at42946p3 : part 42946 3 = true := by decide +kernel
theorem tested42946 : Done 42946 42947 := one (join at42946p0 at42946p1 at42946p2 at42946p3)
theorem at42947 : job kept 42947 = true := by decide +kernel
theorem tested42947 : Done 42947 42948 := one at42947
theorem at42948 : job kept 42948 = true := by decide +kernel
theorem tested42948 : Done 42948 42949 := one at42948
theorem at42949 : job kept 42949 = true := by decide +kernel
theorem tested42949 : Done 42949 42950 := one at42949
theorem at42950 : job kept 42950 = true := by decide +kernel
theorem tested42950 : Done 42950 42951 := one at42950
theorem at42951 : job kept 42951 = true := by decide +kernel
theorem tested42951 : Done 42951 42952 := one at42951
theorem at42952 : job kept 42952 = true := by decide +kernel
theorem tested42952 : Done 42952 42953 := one at42952
theorem at42953 : job kept 42953 = true := by decide +kernel
theorem tested42953 : Done 42953 42954 := one at42953
theorem at42954p0 : part 42954 0 = true := by decide +kernel
theorem at42954p1 : part 42954 1 = true := by decide +kernel
theorem at42954p2 : part 42954 2 = true := by decide +kernel
theorem at42954p3 : part 42954 3 = true := by decide +kernel
theorem tested42954 : Done 42954 42955 := one (join at42954p0 at42954p1 at42954p2 at42954p3)
theorem at42955 : job kept 42955 = true := by decide +kernel
theorem tested42955 : Done 42955 42956 := one at42955
theorem at42956 : batch kept 42956 2 = true := by decide +kernel
theorem tested42956 : Done 42956 42958 := lane at42956
theorem at42958 : job kept 42958 = true := by decide +kernel
theorem tested42958 : Done 42958 42959 := one at42958
theorem at42959 : job kept 42959 = true := by decide +kernel
theorem tested42959 : Done 42959 42960 := one at42959
theorem at42960 : job kept 42960 = true := by decide +kernel
theorem tested42960 : Done 42960 42961 := one at42960
theorem at42961p0 : part 42961 0 = true := by decide +kernel
theorem at42961p1 : part 42961 1 = true := by decide +kernel
theorem at42961p2 : part 42961 2 = true := by decide +kernel
theorem at42961p3 : part 42961 3 = true := by decide +kernel
theorem tested42961 : Done 42961 42962 := one (join at42961p0 at42961p1 at42961p2 at42961p3)
theorem at42962 : batch kept 42962 2 = true := by decide +kernel
theorem tested42962 : Done 42962 42964 := lane at42962
theorem at42964p0 : part 42964 0 = true := by decide +kernel
theorem at42964p1 : part 42964 1 = true := by decide +kernel
theorem at42964p2 : part 42964 2 = true := by decide +kernel
theorem at42964p3 : part 42964 3 = true := by decide +kernel
theorem tested42964 : Done 42964 42965 := one (join at42964p0 at42964p1 at42964p2 at42964p3)
theorem at42965 : job kept 42965 = true := by decide +kernel
theorem tested42965 : Done 42965 42966 := one at42965
theorem at42966 : job kept 42966 = true := by decide +kernel
theorem tested42966 : Done 42966 42967 := one at42966
theorem at42967 : job kept 42967 = true := by decide +kernel
theorem tested42967 : Done 42967 42968 := one at42967
theorem at42968 : job kept 42968 = true := by decide +kernel
theorem tested42968 : Done 42968 42969 := one at42968
theorem at42969p0 : part 42969 0 = true := by decide +kernel
theorem at42969p1 : part 42969 1 = true := by decide +kernel
theorem at42969p2 : part 42969 2 = true := by decide +kernel
theorem at42969p3 : part 42969 3 = true := by decide +kernel
theorem tested42969 : Done 42969 42970 := one (join at42969p0 at42969p1 at42969p2 at42969p3)
theorem at42970 : job kept 42970 = true := by decide +kernel
theorem tested42970 : Done 42970 42971 := one at42970
theorem at42971 : job kept 42971 = true := by decide +kernel
theorem tested42971 : Done 42971 42972 := one at42971
theorem at42972 : job kept 42972 = true := by decide +kernel
theorem tested42972 : Done 42972 42973 := one at42972
theorem at42973 : job kept 42973 = true := by decide +kernel
theorem tested42973 : Done 42973 42974 := one at42973
theorem at42974 : job kept 42974 = true := by decide +kernel
theorem tested42974 : Done 42974 42975 := one at42974
theorem at42975 : job kept 42975 = true := by decide +kernel
theorem tested42975 : Done 42975 42976 := one at42975
theorem at42976p0 : part 42976 0 = true := by decide +kernel
theorem at42976p1 : part 42976 1 = true := by decide +kernel
theorem at42976p2 : part 42976 2 = true := by decide +kernel
theorem at42976p3 : part 42976 3 = true := by decide +kernel
theorem tested42976 : Done 42976 42977 := one (join at42976p0 at42976p1 at42976p2 at42976p3)
theorem at42977 : batch kept 42977 2 = true := by decide +kernel
theorem tested42977 : Done 42977 42979 := lane at42977
theorem at42979 : job kept 42979 = true := by decide +kernel
theorem tested42979 : Done 42979 42980 := one at42979
theorem at42980 : job kept 42980 = true := by decide +kernel
theorem tested42980 : Done 42980 42981 := one at42980
theorem at42981 : job kept 42981 = true := by decide +kernel
theorem tested42981 : Done 42981 42982 := one at42981
theorem at42982 : job kept 42982 = true := by decide +kernel
theorem tested42982 : Done 42982 42983 := one at42982
theorem at42983 : job kept 42983 = true := by decide +kernel
theorem tested42983 : Done 42983 42984 := one at42983
theorem at42984 : job kept 42984 = true := by decide +kernel
theorem tested42984 : Done 42984 42985 := one at42984
theorem at42985p0 : part 42985 0 = true := by decide +kernel
theorem at42985p1 : part 42985 1 = true := by decide +kernel
theorem at42985p2 : part 42985 2 = true := by decide +kernel
theorem at42985p3 : part 42985 3 = true := by decide +kernel
theorem tested42985 : Done 42985 42986 := one (join at42985p0 at42985p1 at42985p2 at42985p3)
theorem at42986 : batch kept 42986 2 = true := by decide +kernel
theorem tested42986 : Done 42986 42988 := lane at42986
theorem at42988p0 : part 42988 0 = true := by decide +kernel
theorem at42988p1 : part 42988 1 = true := by decide +kernel
theorem at42988p2 : part 42988 2 = true := by decide +kernel
theorem at42988p3 : part 42988 3 = true := by decide +kernel
theorem tested42988 : Done 42988 42989 := one (join at42988p0 at42988p1 at42988p2 at42988p3)
theorem at42989 : job kept 42989 = true := by decide +kernel
theorem tested42989 : Done 42989 42990 := one at42989
theorem at42990 : job kept 42990 = true := by decide +kernel
theorem tested42990 : Done 42990 42991 := one at42990
theorem at42991 : job kept 42991 = true := by decide +kernel
theorem tested42991 : Done 42991 42992 := one at42991
theorem at42992 : job kept 42992 = true := by decide +kernel
theorem tested42992 : Done 42992 42993 := one at42992
theorem at42993 : job kept 42993 = true := by decide +kernel
theorem tested42993 : Done 42993 42994 := one at42993
theorem at42994 : job kept 42994 = true := by decide +kernel
theorem tested42994 : Done 42994 42995 := one at42994
theorem at42995 : job kept 42995 = true := by decide +kernel
theorem tested42995 : Done 42995 42996 := one at42995
theorem at42996p0 : part 42996 0 = true := by decide +kernel
theorem at42996p1 : part 42996 1 = true := by decide +kernel
theorem at42996p2 : part 42996 2 = true := by decide +kernel
theorem at42996p3 : part 42996 3 = true := by decide +kernel
theorem tested42996 : Done 42996 42997 := one (join at42996p0 at42996p1 at42996p2 at42996p3)
theorem at42997 : batch kept 42997 2 = true := by decide +kernel
theorem tested42997 : Done 42997 42999 := lane at42997
theorem at42999 : job kept 42999 = true := by decide +kernel
theorem tested42999 : Done 42999 43000 := one at42999
theorem at43000p0 : part 43000 0 = true := by decide +kernel
theorem at43000p1 : part 43000 1 = true := by decide +kernel
theorem at43000p2 : part 43000 2 = true := by decide +kernel
theorem at43000p3 : part 43000 3 = true := by decide +kernel
theorem tested43000 : Done 43000 43001 := one (join at43000p0 at43000p1 at43000p2 at43000p3)
theorem at43001 : job kept 43001 = true := by decide +kernel
theorem tested43001 : Done 43001 43002 := one at43001
theorem at43002 : job kept 43002 = true := by decide +kernel
theorem tested43002 : Done 43002 43003 := one at43002
theorem at43003 : job kept 43003 = true := by decide +kernel
theorem tested43003 : Done 43003 43004 := one at43003
theorem at43004 : batch kept 43004 2 = true := by decide +kernel
theorem tested43004 : Done 43004 43006 := lane at43004
theorem at43006 : job kept 43006 = true := by decide +kernel
theorem tested43006 : Done 43006 43007 := one at43006
theorem at43007 : job kept 43007 = true := by decide +kernel
theorem tested43007 : Done 43007 43008 := one at43007
theorem at43008 : job kept 43008 = true := by decide +kernel
theorem tested43008 : Done 43008 43009 := one at43008
theorem at43009p0 : part 43009 0 = true := by decide +kernel
theorem at43009p1 : part 43009 1 = true := by decide +kernel
theorem at43009p2 : part 43009 2 = true := by decide +kernel
theorem at43009p3 : part 43009 3 = true := by decide +kernel
theorem tested43009 : Done 43009 43010 := one (join at43009p0 at43009p1 at43009p2 at43009p3)

theorem page42810 : Done 42810 43010 :=
  (pair (pair (pair (pair (pair (pair (pair tested42810 tested42811) (pair tested42812 (pair tested42814 tested42815))) (pair (pair tested42816 (pair tested42817 tested42818)) (pair tested42820 (pair tested42821 tested42823)))) (pair (pair (pair tested42824 tested42825) (pair tested42826 (pair tested42827 tested42828))) (pair (pair tested42829 (pair tested42830 tested42832)) (pair tested42833 (pair tested42834 tested42835))))) (pair (pair (pair (pair tested42836 tested42838) (pair tested42839 (pair tested42840 tested42841))) (pair (pair tested42842 (pair tested42844 tested42845)) (pair tested42846 (pair tested42847 tested42849)))) (pair (pair (pair tested42850 tested42851) (pair tested42852 (pair tested42853 tested42854))) (pair (pair tested42855 (pair tested42856 tested42857)) (pair tested42859 (pair tested42860 tested42861)))))) (pair (pair (pair (pair (pair tested42862 tested42863) (pair tested42864 (pair tested42865 tested42866))) (pair (pair tested42868 (pair tested42869 tested42870)) (pair tested42871 (pair tested42872 tested42873)))) (pair (pair (pair tested42874 tested42875) (pair tested42876 (pair tested42877 tested42878))) (pair (pair tested42880 (pair tested42881 tested42882)) (pair tested42883 (pair tested42884 tested42885))))) (pair (pair (pair (pair tested42886 tested42887) (pair tested42888 (pair tested42889 tested42890))) (pair (pair tested42891 (pair tested42892 tested42893)) (pair tested42894 (pair tested42895 tested42896)))) (pair (pair (pair tested42897 (pair tested42898 tested42899)) (pair tested42900 (pair tested42901 tested42902))) (pair (pair tested42904 (pair tested42905 tested42906)) (pair tested42907 (pair tested42909 tested42910))))))) (pair (pair (pair (pair (pair (pair tested42911 tested42912) (pair tested42913 (pair tested42914 tested42916))) (pair (pair tested42917 (pair tested42918 tested42919)) (pair tested42920 (pair tested42921 tested42922)))) (pair (pair (pair tested42923 tested42924) (pair tested42925 (pair tested42926 tested42928))) (pair (pair tested42929 (pair tested42930 tested42931)) (pair tested42932 (pair tested42934 tested42935))))) (pair (pair (pair (pair tested42936 tested42937) (pair tested42938 (pair tested42939 tested42940))) (pair (pair tested42941 (pair tested42943 tested42944)) (pair tested42945 (pair tested42946 tested42947)))) (pair (pair (pair tested42948 tested42949) (pair tested42950 (pair tested42951 tested42952))) (pair (pair tested42953 (pair tested42954 tested42955)) (pair tested42956 (pair tested42958 tested42959)))))) (pair (pair (pair (pair (pair tested42960 tested42961) (pair tested42962 (pair tested42964 tested42965))) (pair (pair tested42966 (pair tested42967 tested42968)) (pair tested42969 (pair tested42970 tested42971)))) (pair (pair (pair tested42972 tested42973) (pair tested42974 (pair tested42975 tested42976))) (pair (pair tested42977 (pair tested42979 tested42980)) (pair tested42981 (pair tested42982 tested42983))))) (pair (pair (pair (pair tested42984 tested42985) (pair tested42986 (pair tested42988 tested42989))) (pair (pair tested42990 (pair tested42991 tested42992)) (pair tested42993 (pair tested42994 tested42995)))) (pair (pair (pair tested42996 (pair tested42997 tested42999)) (pair tested43000 (pair tested43001 tested43002))) (pair (pair tested43003 (pair tested43004 tested43006)) (pair tested43007 (pair tested43008 tested43009))))))))

end A366724.Junco
#print axioms A366724.Junco.page42810
