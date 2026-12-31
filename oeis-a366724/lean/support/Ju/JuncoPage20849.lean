import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at20849 : job kept 20849 = true := by decide +kernel
theorem tested20849 : Done 20849 20850 := one at20849
theorem at20850 : job kept 20850 = true := by decide +kernel
theorem tested20850 : Done 20850 20851 := one at20850
theorem at20851 : job kept 20851 = true := by decide +kernel
theorem tested20851 : Done 20851 20852 := one at20851
theorem at20852 : batch kept 20852 2 = true := by decide +kernel
theorem tested20852 : Done 20852 20854 := lane at20852
theorem at20854p0 : part 20854 0 = true := by decide +kernel
theorem at20854p1 : part 20854 1 = true := by decide +kernel
theorem at20854p2 : part 20854 2 = true := by decide +kernel
theorem at20854p3 : part 20854 3 = true := by decide +kernel
theorem tested20854 : Done 20854 20855 := one (join at20854p0 at20854p1 at20854p2 at20854p3)
theorem at20855 : job kept 20855 = true := by decide +kernel
theorem tested20855 : Done 20855 20856 := one at20855
theorem at20856 : job kept 20856 = true := by decide +kernel
theorem tested20856 : Done 20856 20857 := one at20856
theorem at20857p0 : part 20857 0 = true := by decide +kernel
theorem at20857p1 : part 20857 1 = true := by decide +kernel
theorem at20857p2 : part 20857 2 = true := by decide +kernel
theorem at20857p3 : part 20857 3 = true := by decide +kernel
theorem tested20857 : Done 20857 20858 := one (join at20857p0 at20857p1 at20857p2 at20857p3)
theorem at20858 : job kept 20858 = true := by decide +kernel
theorem tested20858 : Done 20858 20859 := one at20858
theorem at20859 : job kept 20859 = true := by decide +kernel
theorem tested20859 : Done 20859 20860 := one at20859
theorem at20860p0 : part 20860 0 = true := by decide +kernel
theorem at20860p1 : part 20860 1 = true := by decide +kernel
theorem at20860p2 : part 20860 2 = true := by decide +kernel
theorem at20860p3 : part 20860 3 = true := by decide +kernel
theorem tested20860 : Done 20860 20861 := one (join at20860p0 at20860p1 at20860p2 at20860p3)
theorem at20861 : job kept 20861 = true := by decide +kernel
theorem tested20861 : Done 20861 20862 := one at20861
theorem at20862 : job kept 20862 = true := by decide +kernel
theorem tested20862 : Done 20862 20863 := one at20862
theorem at20863 : job kept 20863 = true := by decide +kernel
theorem tested20863 : Done 20863 20864 := one at20863
theorem at20864 : job kept 20864 = true := by decide +kernel
theorem tested20864 : Done 20864 20865 := one at20864
theorem at20865 : job kept 20865 = true := by decide +kernel
theorem tested20865 : Done 20865 20866 := one at20865
theorem at20866p0 : part 20866 0 = true := by decide +kernel
theorem at20866p1 : part 20866 1 = true := by decide +kernel
theorem at20866p2 : part 20866 2 = true := by decide +kernel
theorem at20866p3 : part 20866 3 = true := by decide +kernel
theorem tested20866 : Done 20866 20867 := one (join at20866p0 at20866p1 at20866p2 at20866p3)
theorem at20867 : job kept 20867 = true := by decide +kernel
theorem tested20867 : Done 20867 20868 := one at20867
theorem at20868p0 : part 20868 0 = true := by decide +kernel
theorem at20868p1 : part 20868 1 = true := by decide +kernel
theorem at20868p2 : part 20868 2 = true := by decide +kernel
theorem at20868p3 : part 20868 3 = true := by decide +kernel
theorem tested20868 : Done 20868 20869 := one (join at20868p0 at20868p1 at20868p2 at20868p3)
theorem at20869 : job kept 20869 = true := by decide +kernel
theorem tested20869 : Done 20869 20870 := one at20869
theorem at20870 : batch kept 20870 2 = true := by decide +kernel
theorem tested20870 : Done 20870 20872 := lane at20870
theorem at20872 : job kept 20872 = true := by decide +kernel
theorem tested20872 : Done 20872 20873 := one at20872
theorem at20873 : job kept 20873 = true := by decide +kernel
theorem tested20873 : Done 20873 20874 := one at20873
theorem at20874 : job kept 20874 = true := by decide +kernel
theorem tested20874 : Done 20874 20875 := one at20874
theorem at20875 : job kept 20875 = true := by decide +kernel
theorem tested20875 : Done 20875 20876 := one at20875
theorem at20876 : job kept 20876 = true := by decide +kernel
theorem tested20876 : Done 20876 20877 := one at20876
theorem at20877 : job kept 20877 = true := by decide +kernel
theorem tested20877 : Done 20877 20878 := one at20877
theorem at20878 : job kept 20878 = true := by decide +kernel
theorem tested20878 : Done 20878 20879 := one at20878
theorem at20879 : job kept 20879 = true := by decide +kernel
theorem tested20879 : Done 20879 20880 := one at20879
theorem at20880p0 : part 20880 0 = true := by decide +kernel
theorem at20880p1 : part 20880 1 = true := by decide +kernel
theorem at20880p2 : part 20880 2 = true := by decide +kernel
theorem at20880p3 : part 20880 3 = true := by decide +kernel
theorem tested20880 : Done 20880 20881 := one (join at20880p0 at20880p1 at20880p2 at20880p3)
theorem at20881p0 : part 20881 0 = true := by decide +kernel
theorem at20881p1 : part 20881 1 = true := by decide +kernel
theorem at20881p2 : part 20881 2 = true := by decide +kernel
theorem at20881p3 : part 20881 3 = true := by decide +kernel
theorem tested20881 : Done 20881 20882 := one (join at20881p0 at20881p1 at20881p2 at20881p3)
theorem at20882 : batch kept 20882 2 = true := by decide +kernel
theorem tested20882 : Done 20882 20884 := lane at20882
theorem at20884p0 : part 20884 0 = true := by decide +kernel
theorem at20884p1 : part 20884 1 = true := by decide +kernel
theorem at20884p2 : part 20884 2 = true := by decide +kernel
theorem at20884p3 : part 20884 3 = true := by decide +kernel
theorem tested20884 : Done 20884 20885 := one (join at20884p0 at20884p1 at20884p2 at20884p3)
theorem at20885 : job kept 20885 = true := by decide +kernel
theorem tested20885 : Done 20885 20886 := one at20885
theorem at20886 : job kept 20886 = true := by decide +kernel
theorem tested20886 : Done 20886 20887 := one at20886
theorem at20887 : job kept 20887 = true := by decide +kernel
theorem tested20887 : Done 20887 20888 := one at20887
theorem at20888 : job kept 20888 = true := by decide +kernel
theorem tested20888 : Done 20888 20889 := one at20888
theorem at20889p0 : part 20889 0 = true := by decide +kernel
theorem at20889p1 : part 20889 1 = true := by decide +kernel
theorem at20889p2 : part 20889 2 = true := by decide +kernel
theorem at20889p3 : part 20889 3 = true := by decide +kernel
theorem tested20889 : Done 20889 20890 := one (join at20889p0 at20889p1 at20889p2 at20889p3)
theorem at20890p0 : part 20890 0 = true := by decide +kernel
theorem at20890p1 : part 20890 1 = true := by decide +kernel
theorem at20890p2 : part 20890 2 = true := by decide +kernel
theorem at20890p3 : part 20890 3 = true := by decide +kernel
theorem tested20890 : Done 20890 20891 := one (join at20890p0 at20890p1 at20890p2 at20890p3)
theorem at20891 : job kept 20891 = true := by decide +kernel
theorem tested20891 : Done 20891 20892 := one at20891
theorem at20892 : job kept 20892 = true := by decide +kernel
theorem tested20892 : Done 20892 20893 := one at20892
theorem at20893 : job kept 20893 = true := by decide +kernel
theorem tested20893 : Done 20893 20894 := one at20893
theorem at20894 : job kept 20894 = true := by decide +kernel
theorem tested20894 : Done 20894 20895 := one at20894
theorem at20895 : job kept 20895 = true := by decide +kernel
theorem tested20895 : Done 20895 20896 := one at20895
theorem at20896p0 : part 20896 0 = true := by decide +kernel
theorem at20896p1 : part 20896 1 = true := by decide +kernel
theorem at20896p2 : part 20896 2 = true := by decide +kernel
theorem at20896p3 : part 20896 3 = true := by decide +kernel
theorem tested20896 : Done 20896 20897 := one (join at20896p0 at20896p1 at20896p2 at20896p3)
theorem at20897 : job kept 20897 = true := by decide +kernel
theorem tested20897 : Done 20897 20898 := one at20897
theorem at20898 : job kept 20898 = true := by decide +kernel
theorem tested20898 : Done 20898 20899 := one at20898
theorem at20899 : job kept 20899 = true := by decide +kernel
theorem tested20899 : Done 20899 20900 := one at20899
theorem at20900 : job kept 20900 = true := by decide +kernel
theorem tested20900 : Done 20900 20901 := one at20900
theorem at20901 : job kept 20901 = true := by decide +kernel
theorem tested20901 : Done 20901 20902 := one at20901
theorem at20902 : job kept 20902 = true := by decide +kernel
theorem tested20902 : Done 20902 20903 := one at20902
theorem at20903 : job kept 20903 = true := by decide +kernel
theorem tested20903 : Done 20903 20904 := one at20903
theorem at20904p0 : part 20904 0 = true := by decide +kernel
theorem at20904p1 : part 20904 1 = true := by decide +kernel
theorem at20904p2 : part 20904 2 = true := by decide +kernel
theorem at20904p3 : part 20904 3 = true := by decide +kernel
theorem tested20904 : Done 20904 20905 := one (join at20904p0 at20904p1 at20904p2 at20904p3)
theorem at20905p0 : part 20905 0 = true := by decide +kernel
theorem at20905p1 : part 20905 1 = true := by decide +kernel
theorem at20905p2 : part 20905 2 = true := by decide +kernel
theorem at20905p3 : part 20905 3 = true := by decide +kernel
theorem tested20905 : Done 20905 20906 := one (join at20905p0 at20905p1 at20905p2 at20905p3)
theorem at20906 : batch kept 20906 2 = true := by decide +kernel
theorem tested20906 : Done 20906 20908 := lane at20906
theorem at20908p0 : part 20908 0 = true := by decide +kernel
theorem at20908p1 : part 20908 1 = true := by decide +kernel
theorem at20908p2 : part 20908 2 = true := by decide +kernel
theorem at20908p3 : part 20908 3 = true := by decide +kernel
theorem tested20908 : Done 20908 20909 := one (join at20908p0 at20908p1 at20908p2 at20908p3)
theorem at20909 : job kept 20909 = true := by decide +kernel
theorem tested20909 : Done 20909 20910 := one at20909
theorem at20910 : job kept 20910 = true := by decide +kernel
theorem tested20910 : Done 20910 20911 := one at20910
theorem at20911 : job kept 20911 = true := by decide +kernel
theorem tested20911 : Done 20911 20912 := one at20911
theorem at20912 : job kept 20912 = true := by decide +kernel
theorem tested20912 : Done 20912 20913 := one at20912
theorem at20913 : job kept 20913 = true := by decide +kernel
theorem tested20913 : Done 20913 20914 := one at20913
theorem at20914p0 : part 20914 0 = true := by decide +kernel
theorem at20914p1 : part 20914 1 = true := by decide +kernel
theorem at20914p2 : part 20914 2 = true := by decide +kernel
theorem at20914p3 : part 20914 3 = true := by decide +kernel
theorem tested20914 : Done 20914 20915 := one (join at20914p0 at20914p1 at20914p2 at20914p3)
theorem at20915 : job kept 20915 = true := by decide +kernel
theorem tested20915 : Done 20915 20916 := one at20915
theorem at20916p0 : part 20916 0 = true := by decide +kernel
theorem at20916p1 : part 20916 1 = true := by decide +kernel
theorem at20916p2 : part 20916 2 = true := by decide +kernel
theorem at20916p3 : part 20916 3 = true := by decide +kernel
theorem tested20916 : Done 20916 20917 := one (join at20916p0 at20916p1 at20916p2 at20916p3)
theorem at20917 : job kept 20917 = true := by decide +kernel
theorem tested20917 : Done 20917 20918 := one at20917
theorem at20918 : batch kept 20918 2 = true := by decide +kernel
theorem tested20918 : Done 20918 20920 := lane at20918
theorem at20920p0 : part 20920 0 = true := by decide +kernel
theorem at20920p1 : part 20920 1 = true := by decide +kernel
theorem at20920p2 : part 20920 2 = true := by decide +kernel
theorem at20920p3 : part 20920 3 = true := by decide +kernel
theorem tested20920 : Done 20920 20921 := one (join at20920p0 at20920p1 at20920p2 at20920p3)
theorem at20921 : job kept 20921 = true := by decide +kernel
theorem tested20921 : Done 20921 20922 := one at20921
theorem at20922 : job kept 20922 = true := by decide +kernel
theorem tested20922 : Done 20922 20923 := one at20922
theorem at20923 : job kept 20923 = true := by decide +kernel
theorem tested20923 : Done 20923 20924 := one at20923
theorem at20924 : job kept 20924 = true := by decide +kernel
theorem tested20924 : Done 20924 20925 := one at20924
theorem at20925 : job kept 20925 = true := by decide +kernel
theorem tested20925 : Done 20925 20926 := one at20925
theorem at20926p0 : part 20926 0 = true := by decide +kernel
theorem at20926p1 : part 20926 1 = true := by decide +kernel
theorem at20926p2 : part 20926 2 = true := by decide +kernel
theorem at20926p3 : part 20926 3 = true := by decide +kernel
theorem tested20926 : Done 20926 20927 := one (join at20926p0 at20926p1 at20926p2 at20926p3)
theorem at20927 : job kept 20927 = true := by decide +kernel
theorem tested20927 : Done 20927 20928 := one at20927
theorem at20928 : job kept 20928 = true := by decide +kernel
theorem tested20928 : Done 20928 20929 := one at20928
theorem at20929p0 : part 20929 0 = true := by decide +kernel
theorem at20929p1 : part 20929 1 = true := by decide +kernel
theorem at20929p2 : part 20929 2 = true := by decide +kernel
theorem at20929p3 : part 20929 3 = true := by decide +kernel
theorem tested20929 : Done 20929 20930 := one (join at20929p0 at20929p1 at20929p2 at20929p3)
theorem at20930 : job kept 20930 = true := by decide +kernel
theorem tested20930 : Done 20930 20931 := one at20930
theorem at20931 : job kept 20931 = true := by decide +kernel
theorem tested20931 : Done 20931 20932 := one at20931
theorem at20932p0 : part 20932 0 = true := by decide +kernel
theorem at20932p1 : part 20932 1 = true := by decide +kernel
theorem at20932p2 : part 20932 2 = true := by decide +kernel
theorem at20932p3 : part 20932 3 = true := by decide +kernel
theorem tested20932 : Done 20932 20933 := one (join at20932p0 at20932p1 at20932p2 at20932p3)
theorem at20933 : job kept 20933 = true := by decide +kernel
theorem tested20933 : Done 20933 20934 := one at20933
theorem at20934 : job kept 20934 = true := by decide +kernel
theorem tested20934 : Done 20934 20935 := one at20934
theorem at20935 : job kept 20935 = true := by decide +kernel
theorem tested20935 : Done 20935 20936 := one at20935
theorem at20936 : job kept 20936 = true := by decide +kernel
theorem tested20936 : Done 20936 20937 := one at20936
theorem at20937 : job kept 20937 = true := by decide +kernel
theorem tested20937 : Done 20937 20938 := one at20937
theorem at20938 : job kept 20938 = true := by decide +kernel
theorem tested20938 : Done 20938 20939 := one at20938
theorem at20939 : job kept 20939 = true := by decide +kernel
theorem tested20939 : Done 20939 20940 := one at20939
theorem at20940 : job kept 20940 = true := by decide +kernel
theorem tested20940 : Done 20940 20941 := one at20940
theorem at20941 : job kept 20941 = true := by decide +kernel
theorem tested20941 : Done 20941 20942 := one at20941
theorem at20942 : batch kept 20942 2 = true := by decide +kernel
theorem tested20942 : Done 20942 20944 := lane at20942
theorem at20944p0 : part 20944 0 = true := by decide +kernel
theorem at20944p1 : part 20944 1 = true := by decide +kernel
theorem at20944p2 : part 20944 2 = true := by decide +kernel
theorem at20944p3 : part 20944 3 = true := by decide +kernel
theorem tested20944 : Done 20944 20945 := one (join at20944p0 at20944p1 at20944p2 at20944p3)
theorem at20945 : job kept 20945 = true := by decide +kernel
theorem tested20945 : Done 20945 20946 := one at20945
theorem at20946 : job kept 20946 = true := by decide +kernel
theorem tested20946 : Done 20946 20947 := one at20946
theorem at20947 : batch kept 20947 2 = true := by decide +kernel
theorem tested20947 : Done 20947 20949 := lane at20947
theorem at20949 : job kept 20949 = true := by decide +kernel
theorem tested20949 : Done 20949 20950 := one at20949
theorem at20950p0 : part 20950 0 = true := by decide +kernel
theorem at20950p1 : part 20950 1 = true := by decide +kernel
theorem at20950p2 : part 20950 2 = true := by decide +kernel
theorem at20950p3 : part 20950 3 = true := by decide +kernel
theorem tested20950 : Done 20950 20951 := one (join at20950p0 at20950p1 at20950p2 at20950p3)
theorem at20951 : job kept 20951 = true := by decide +kernel
theorem tested20951 : Done 20951 20952 := one at20951
theorem at20952 : job kept 20952 = true := by decide +kernel
theorem tested20952 : Done 20952 20953 := one at20952
theorem at20953p0 : part 20953 0 = true := by decide +kernel
theorem at20953p1 : part 20953 1 = true := by decide +kernel
theorem at20953p2 : part 20953 2 = true := by decide +kernel
theorem at20953p3 : part 20953 3 = true := by decide +kernel
theorem tested20953 : Done 20953 20954 := one (join at20953p0 at20953p1 at20953p2 at20953p3)
theorem at20954 : batch kept 20954 2 = true := by decide +kernel
theorem tested20954 : Done 20954 20956 := lane at20954
theorem at20956p0 : part 20956 0 = true := by decide +kernel
theorem at20956p1 : part 20956 1 = true := by decide +kernel
theorem at20956p2 : part 20956 2 = true := by decide +kernel
theorem at20956p3 : part 20956 3 = true := by decide +kernel
theorem tested20956 : Done 20956 20957 := one (join at20956p0 at20956p1 at20956p2 at20956p3)
theorem at20957 : batch kept 20957 2 = true := by decide +kernel
theorem tested20957 : Done 20957 20959 := lane at20957
theorem at20959 : job kept 20959 = true := by decide +kernel
theorem tested20959 : Done 20959 20960 := one at20959
theorem at20960 : job kept 20960 = true := by decide +kernel
theorem tested20960 : Done 20960 20961 := one at20960
theorem at20961p0 : part 20961 0 = true := by decide +kernel
theorem at20961p1 : part 20961 1 = true := by decide +kernel
theorem at20961p2 : part 20961 2 = true := by decide +kernel
theorem at20961p3 : part 20961 3 = true := by decide +kernel
theorem tested20961 : Done 20961 20962 := one (join at20961p0 at20961p1 at20961p2 at20961p3)
theorem at20962 : job kept 20962 = true := by decide +kernel
theorem tested20962 : Done 20962 20963 := one at20962
theorem at20963 : job kept 20963 = true := by decide +kernel
theorem tested20963 : Done 20963 20964 := one at20963
theorem at20964p0 : part 20964 0 = true := by decide +kernel
theorem at20964p1 : part 20964 1 = true := by decide +kernel
theorem at20964p2 : part 20964 2 = true := by decide +kernel
theorem at20964p3 : part 20964 3 = true := by decide +kernel
theorem tested20964 : Done 20964 20965 := one (join at20964p0 at20964p1 at20964p2 at20964p3)
theorem at20965 : job kept 20965 = true := by decide +kernel
theorem tested20965 : Done 20965 20966 := one at20965
theorem at20966 : job kept 20966 = true := by decide +kernel
theorem tested20966 : Done 20966 20967 := one at20966
theorem at20967 : job kept 20967 = true := by decide +kernel
theorem tested20967 : Done 20967 20968 := one at20967
theorem at20968 : job kept 20968 = true := by decide +kernel
theorem tested20968 : Done 20968 20969 := one at20968
theorem at20969 : job kept 20969 = true := by decide +kernel
theorem tested20969 : Done 20969 20970 := one at20969
theorem at20970 : job kept 20970 = true := by decide +kernel
theorem tested20970 : Done 20970 20971 := one at20970
theorem at20971 : job kept 20971 = true := by decide +kernel
theorem tested20971 : Done 20971 20972 := one at20971
theorem at20972 : batch kept 20972 2 = true := by decide +kernel
theorem tested20972 : Done 20972 20974 := lane at20972
theorem at20974p0 : part 20974 0 = true := by decide +kernel
theorem at20974p1 : part 20974 1 = true := by decide +kernel
theorem at20974p2 : part 20974 2 = true := by decide +kernel
theorem at20974p3 : part 20974 3 = true := by decide +kernel
theorem tested20974 : Done 20974 20975 := one (join at20974p0 at20974p1 at20974p2 at20974p3)
theorem at20975 : job kept 20975 = true := by decide +kernel
theorem tested20975 : Done 20975 20976 := one at20975
theorem at20976p0 : part 20976 0 = true := by decide +kernel
theorem at20976p1 : part 20976 1 = true := by decide +kernel
theorem at20976p2 : part 20976 2 = true := by decide +kernel
theorem at20976p3 : part 20976 3 = true := by decide +kernel
theorem tested20976 : Done 20976 20977 := one (join at20976p0 at20976p1 at20976p2 at20976p3)
theorem at20977p0 : part 20977 0 = true := by decide +kernel
theorem at20977p1 : part 20977 1 = true := by decide +kernel
theorem at20977p2 : part 20977 2 = true := by decide +kernel
theorem at20977p3 : part 20977 3 = true := by decide +kernel
theorem tested20977 : Done 20977 20978 := one (join at20977p0 at20977p1 at20977p2 at20977p3)
theorem at20978 : batch kept 20978 2 = true := by decide +kernel
theorem tested20978 : Done 20978 20980 := lane at20978
theorem at20980p0 : part 20980 0 = true := by decide +kernel
theorem at20980p1 : part 20980 1 = true := by decide +kernel
theorem at20980p2 : part 20980 2 = true := by decide +kernel
theorem at20980p3 : part 20980 3 = true := by decide +kernel
theorem tested20980 : Done 20980 20981 := one (join at20980p0 at20980p1 at20980p2 at20980p3)
theorem at20981 : batch kept 20981 2 = true := by decide +kernel
theorem tested20981 : Done 20981 20983 := lane at20981
theorem at20983 : job kept 20983 = true := by decide +kernel
theorem tested20983 : Done 20983 20984 := one at20983
theorem at20984 : job kept 20984 = true := by decide +kernel
theorem tested20984 : Done 20984 20985 := one at20984
theorem at20985p0 : part 20985 0 = true := by decide +kernel
theorem at20985p1 : part 20985 1 = true := by decide +kernel
theorem at20985p2 : part 20985 2 = true := by decide +kernel
theorem at20985p3 : part 20985 3 = true := by decide +kernel
theorem tested20985 : Done 20985 20986 := one (join at20985p0 at20985p1 at20985p2 at20985p3)
theorem at20986p0 : part 20986 0 = true := by decide +kernel
theorem at20986p1 : part 20986 1 = true := by decide +kernel
theorem at20986p2 : part 20986 2 = true := by decide +kernel
theorem at20986p3 : part 20986 3 = true := by decide +kernel
theorem tested20986 : Done 20986 20987 := one (join at20986p0 at20986p1 at20986p2 at20986p3)
theorem at20987 : job kept 20987 = true := by decide +kernel
theorem tested20987 : Done 20987 20988 := one at20987
theorem at20988 : job kept 20988 = true := by decide +kernel
theorem tested20988 : Done 20988 20989 := one at20988
theorem at20989 : job kept 20989 = true := by decide +kernel
theorem tested20989 : Done 20989 20990 := one at20989
theorem at20990 : batch kept 20990 2 = true := by decide +kernel
theorem tested20990 : Done 20990 20992 := lane at20990
theorem at20992p0 : part 20992 0 = true := by decide +kernel
theorem at20992p1 : part 20992 1 = true := by decide +kernel
theorem at20992p2 : part 20992 2 = true := by decide +kernel
theorem at20992p3 : part 20992 3 = true := by decide +kernel
theorem tested20992 : Done 20992 20993 := one (join at20992p0 at20992p1 at20992p2 at20992p3)
theorem at20993 : job kept 20993 = true := by decide +kernel
theorem tested20993 : Done 20993 20994 := one at20993
theorem at20994p0 : part 20994 0 = true := by decide +kernel
theorem at20994p1 : part 20994 1 = true := by decide +kernel
theorem at20994p2 : part 20994 2 = true := by decide +kernel
theorem at20994p3 : part 20994 3 = true := by decide +kernel
theorem tested20994 : Done 20994 20995 := one (join at20994p0 at20994p1 at20994p2 at20994p3)
theorem at20995 : job kept 20995 = true := by decide +kernel
theorem tested20995 : Done 20995 20996 := one at20995
theorem at20996 : job kept 20996 = true := by decide +kernel
theorem tested20996 : Done 20996 20997 := one at20996
theorem at20997 : job kept 20997 = true := by decide +kernel
theorem tested20997 : Done 20997 20998 := one at20997
theorem at20998 : job kept 20998 = true := by decide +kernel
theorem tested20998 : Done 20998 20999 := one at20998
theorem at20999 : job kept 20999 = true := by decide +kernel
theorem tested20999 : Done 20999 21000 := one at20999
theorem at21000 : job kept 21000 = true := by decide +kernel
theorem tested21000 : Done 21000 21001 := one at21000
theorem at21001p0 : part 21001 0 = true := by decide +kernel
theorem at21001p1 : part 21001 1 = true := by decide +kernel
theorem at21001p2 : part 21001 2 = true := by decide +kernel
theorem at21001p3 : part 21001 3 = true := by decide +kernel
theorem tested21001 : Done 21001 21002 := one (join at21001p0 at21001p1 at21001p2 at21001p3)
theorem at21002 : batch kept 21002 2 = true := by decide +kernel
theorem tested21002 : Done 21002 21004 := lane at21002
theorem at21004p0 : part 21004 0 = true := by decide +kernel
theorem at21004p1 : part 21004 1 = true := by decide +kernel
theorem at21004p2 : part 21004 2 = true := by decide +kernel
theorem at21004p3 : part 21004 3 = true := by decide +kernel
theorem tested21004 : Done 21004 21005 := one (join at21004p0 at21004p1 at21004p2 at21004p3)
theorem at21005 : job kept 21005 = true := by decide +kernel
theorem tested21005 : Done 21005 21006 := one at21005
theorem at21006 : job kept 21006 = true := by decide +kernel
theorem tested21006 : Done 21006 21007 := one at21006
theorem at21007 : job kept 21007 = true := by decide +kernel
theorem tested21007 : Done 21007 21008 := one at21007
theorem at21008 : job kept 21008 = true := by decide +kernel
theorem tested21008 : Done 21008 21009 := one at21008
theorem at21009p0 : part 21009 0 = true := by decide +kernel
theorem at21009p1 : part 21009 1 = true := by decide +kernel
theorem at21009p2 : part 21009 2 = true := by decide +kernel
theorem at21009p3 : part 21009 3 = true := by decide +kernel
theorem tested21009 : Done 21009 21010 := one (join at21009p0 at21009p1 at21009p2 at21009p3)
theorem at21010 : job kept 21010 = true := by decide +kernel
theorem tested21010 : Done 21010 21011 := one at21010
theorem at21011 : job kept 21011 = true := by decide +kernel
theorem tested21011 : Done 21011 21012 := one at21011
theorem at21012 : job kept 21012 = true := by decide +kernel
theorem tested21012 : Done 21012 21013 := one at21012
theorem at21013 : job kept 21013 = true := by decide +kernel
theorem tested21013 : Done 21013 21014 := one at21013
theorem at21014 : job kept 21014 = true := by decide +kernel
theorem tested21014 : Done 21014 21015 := one at21014
theorem at21015 : job kept 21015 = true := by decide +kernel
theorem tested21015 : Done 21015 21016 := one at21015
theorem at21016p0 : part 21016 0 = true := by decide +kernel
theorem at21016p1 : part 21016 1 = true := by decide +kernel
theorem at21016p2 : part 21016 2 = true := by decide +kernel
theorem at21016p3 : part 21016 3 = true := by decide +kernel
theorem tested21016 : Done 21016 21017 := one (join at21016p0 at21016p1 at21016p2 at21016p3)

theorem page20849 : Done 20849 21017 :=
  (pair (pair (pair (pair (pair (pair (pair tested20849 tested20850) (pair tested20851 tested20852)) (pair (pair tested20854 tested20855) (pair tested20856 (pair tested20857 tested20858)))) (pair (pair (pair tested20859 tested20860) (pair tested20861 (pair tested20862 tested20863))) (pair (pair tested20864 tested20865) (pair tested20866 (pair tested20867 tested20868))))) (pair (pair (pair (pair tested20869 tested20870) (pair tested20872 tested20873)) (pair (pair tested20874 tested20875) (pair tested20876 (pair tested20877 tested20878)))) (pair (pair (pair tested20879 tested20880) (pair tested20881 (pair tested20882 tested20884))) (pair (pair tested20885 tested20886) (pair tested20887 (pair tested20888 tested20889)))))) (pair (pair (pair (pair (pair tested20890 tested20891) (pair tested20892 tested20893)) (pair (pair tested20894 tested20895) (pair tested20896 (pair tested20897 tested20898)))) (pair (pair (pair tested20899 tested20900) (pair tested20901 (pair tested20902 tested20903))) (pair (pair tested20904 tested20905) (pair tested20906 (pair tested20908 tested20909))))) (pair (pair (pair (pair tested20910 tested20911) (pair tested20912 (pair tested20913 tested20914))) (pair (pair tested20915 tested20916) (pair tested20917 (pair tested20918 tested20920)))) (pair (pair (pair tested20921 tested20922) (pair tested20923 (pair tested20924 tested20925))) (pair (pair tested20926 tested20927) (pair tested20928 (pair tested20929 tested20930))))))) (pair (pair (pair (pair (pair (pair tested20931 tested20932) (pair tested20933 tested20934)) (pair (pair tested20935 tested20936) (pair tested20937 (pair tested20938 tested20939)))) (pair (pair (pair tested20940 tested20941) (pair tested20942 (pair tested20944 tested20945))) (pair (pair tested20946 tested20947) (pair tested20949 (pair tested20950 tested20951))))) (pair (pair (pair (pair tested20952 tested20953) (pair tested20954 tested20956)) (pair (pair tested20957 tested20959) (pair tested20960 (pair tested20961 tested20962)))) (pair (pair (pair tested20963 tested20964) (pair tested20965 (pair tested20966 tested20967))) (pair (pair tested20968 tested20969) (pair tested20970 (pair tested20971 tested20972)))))) (pair (pair (pair (pair (pair tested20974 tested20975) (pair tested20976 tested20977)) (pair (pair tested20978 tested20980) (pair tested20981 (pair tested20983 tested20984)))) (pair (pair (pair tested20985 tested20986) (pair tested20987 (pair tested20988 tested20989))) (pair (pair tested20990 tested20992) (pair tested20993 (pair tested20994 tested20995))))) (pair (pair (pair (pair tested20996 tested20997) (pair tested20998 (pair tested20999 tested21000))) (pair (pair tested21001 tested21002) (pair tested21004 (pair tested21005 tested21006)))) (pair (pair (pair tested21007 tested21008) (pair tested21009 (pair tested21010 tested21011))) (pair (pair tested21012 tested21013) (pair tested21014 (pair tested21015 tested21016))))))))

end A366724.Junco
#print axioms A366724.Junco.page20849
