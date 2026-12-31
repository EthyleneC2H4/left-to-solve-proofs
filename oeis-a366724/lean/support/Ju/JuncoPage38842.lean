import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at38842 : job kept 38842 = true := by decide +kernel
theorem tested38842 : Done 38842 38843 := one at38842
theorem at38843 : job kept 38843 = true := by decide +kernel
theorem tested38843 : Done 38843 38844 := one at38843
theorem at38844p0 : part 38844 0 = true := by decide +kernel
theorem at38844p1 : part 38844 1 = true := by decide +kernel
theorem at38844p2 : part 38844 2 = true := by decide +kernel
theorem at38844p3 : part 38844 3 = true := by decide +kernel
theorem tested38844 : Done 38844 38845 := one (join at38844p0 at38844p1 at38844p2 at38844p3)
theorem at38845 : job kept 38845 = true := by decide +kernel
theorem tested38845 : Done 38845 38846 := one at38845
theorem at38846 : batch kept 38846 2 = true := by decide +kernel
theorem tested38846 : Done 38846 38848 := lane at38846
theorem at38848 : job kept 38848 = true := by decide +kernel
theorem tested38848 : Done 38848 38849 := one at38848
theorem at38849 : job kept 38849 = true := by decide +kernel
theorem tested38849 : Done 38849 38850 := one at38849
theorem at38850 : job kept 38850 = true := by decide +kernel
theorem tested38850 : Done 38850 38851 := one at38850
theorem at38851 : job kept 38851 = true := by decide +kernel
theorem tested38851 : Done 38851 38852 := one at38851
theorem at38852 : batch kept 38852 2 = true := by decide +kernel
theorem tested38852 : Done 38852 38854 := lane at38852
theorem at38854p0 : part 38854 0 = true := by decide +kernel
theorem at38854p1 : part 38854 1 = true := by decide +kernel
theorem at38854p2 : part 38854 2 = true := by decide +kernel
theorem at38854p3 : part 38854 3 = true := by decide +kernel
theorem tested38854 : Done 38854 38855 := one (join at38854p0 at38854p1 at38854p2 at38854p3)
theorem at38855 : job kept 38855 = true := by decide +kernel
theorem tested38855 : Done 38855 38856 := one at38855
theorem at38856p0 : part 38856 0 = true := by decide +kernel
theorem at38856p1 : part 38856 1 = true := by decide +kernel
theorem at38856p2 : part 38856 2 = true := by decide +kernel
theorem at38856p3 : part 38856 3 = true := by decide +kernel
theorem tested38856 : Done 38856 38857 := one (join at38856p0 at38856p1 at38856p2 at38856p3)
theorem at38857p0 : part 38857 0 = true := by decide +kernel
theorem at38857p1 : part 38857 1 = true := by decide +kernel
theorem at38857p2 : part 38857 2 = true := by decide +kernel
theorem at38857p3 : part 38857 3 = true := by decide +kernel
theorem tested38857 : Done 38857 38858 := one (join at38857p0 at38857p1 at38857p2 at38857p3)
theorem at38858 : job kept 38858 = true := by decide +kernel
theorem tested38858 : Done 38858 38859 := one at38858
theorem at38859 : job kept 38859 = true := by decide +kernel
theorem tested38859 : Done 38859 38860 := one at38859
theorem at38860p0 : part 38860 0 = true := by decide +kernel
theorem at38860p1 : part 38860 1 = true := by decide +kernel
theorem at38860p2 : part 38860 2 = true := by decide +kernel
theorem at38860p3 : part 38860 3 = true := by decide +kernel
theorem tested38860 : Done 38860 38861 := one (join at38860p0 at38860p1 at38860p2 at38860p3)
theorem at38861 : batch kept 38861 2 = true := by decide +kernel
theorem tested38861 : Done 38861 38863 := lane at38861
theorem at38863 : job kept 38863 = true := by decide +kernel
theorem tested38863 : Done 38863 38864 := one at38863
theorem at38864 : job kept 38864 = true := by decide +kernel
theorem tested38864 : Done 38864 38865 := one at38864
theorem at38865p0 : part 38865 0 = true := by decide +kernel
theorem at38865p1 : part 38865 1 = true := by decide +kernel
theorem at38865p2 : part 38865 2 = true := by decide +kernel
theorem at38865p3 : part 38865 3 = true := by decide +kernel
theorem tested38865 : Done 38865 38866 := one (join at38865p0 at38865p1 at38865p2 at38865p3)
theorem at38866p0 : part 38866 0 = true := by decide +kernel
theorem at38866p1 : part 38866 1 = true := by decide +kernel
theorem at38866p2 : part 38866 2 = true := by decide +kernel
theorem at38866p3 : part 38866 3 = true := by decide +kernel
theorem tested38866 : Done 38866 38867 := one (join at38866p0 at38866p1 at38866p2 at38866p3)
theorem at38867 : job kept 38867 = true := by decide +kernel
theorem tested38867 : Done 38867 38868 := one at38867
theorem at38868 : job kept 38868 = true := by decide +kernel
theorem tested38868 : Done 38868 38869 := one at38868
theorem at38869 : job kept 38869 = true := by decide +kernel
theorem tested38869 : Done 38869 38870 := one at38869
theorem at38870 : batch kept 38870 2 = true := by decide +kernel
theorem tested38870 : Done 38870 38872 := lane at38870
theorem at38872p0 : part 38872 0 = true := by decide +kernel
theorem at38872p1 : part 38872 1 = true := by decide +kernel
theorem at38872p2 : part 38872 2 = true := by decide +kernel
theorem at38872p3 : part 38872 3 = true := by decide +kernel
theorem tested38872 : Done 38872 38873 := one (join at38872p0 at38872p1 at38872p2 at38872p3)
theorem at38873 : job kept 38873 = true := by decide +kernel
theorem tested38873 : Done 38873 38874 := one at38873
theorem at38874 : job kept 38874 = true := by decide +kernel
theorem tested38874 : Done 38874 38875 := one at38874
theorem at38875 : job kept 38875 = true := by decide +kernel
theorem tested38875 : Done 38875 38876 := one at38875
theorem at38876 : job kept 38876 = true := by decide +kernel
theorem tested38876 : Done 38876 38877 := one at38876
theorem at38877 : job kept 38877 = true := by decide +kernel
theorem tested38877 : Done 38877 38878 := one at38877
theorem at38878 : job kept 38878 = true := by decide +kernel
theorem tested38878 : Done 38878 38879 := one at38878
theorem at38879 : job kept 38879 = true := by decide +kernel
theorem tested38879 : Done 38879 38880 := one at38879
theorem at38880 : job kept 38880 = true := by decide +kernel
theorem tested38880 : Done 38880 38881 := one at38880
theorem at38881p0 : part 38881 0 = true := by decide +kernel
theorem at38881p1 : part 38881 1 = true := by decide +kernel
theorem at38881p2 : part 38881 2 = true := by decide +kernel
theorem at38881p3 : part 38881 3 = true := by decide +kernel
theorem tested38881 : Done 38881 38882 := one (join at38881p0 at38881p1 at38881p2 at38881p3)
theorem at38882 : batch kept 38882 2 = true := by decide +kernel
theorem tested38882 : Done 38882 38884 := lane at38882
theorem at38884p0 : part 38884 0 = true := by decide +kernel
theorem at38884p1 : part 38884 1 = true := by decide +kernel
theorem at38884p2 : part 38884 2 = true := by decide +kernel
theorem at38884p3 : part 38884 3 = true := by decide +kernel
theorem tested38884 : Done 38884 38885 := one (join at38884p0 at38884p1 at38884p2 at38884p3)
theorem at38885 : job kept 38885 = true := by decide +kernel
theorem tested38885 : Done 38885 38886 := one at38885
theorem at38886p0 : part 38886 0 = true := by decide +kernel
theorem at38886p1 : part 38886 1 = true := by decide +kernel
theorem at38886p2 : part 38886 2 = true := by decide +kernel
theorem at38886p3 : part 38886 3 = true := by decide +kernel
theorem tested38886 : Done 38886 38887 := one (join at38886p0 at38886p1 at38886p2 at38886p3)
theorem at38887 : job kept 38887 = true := by decide +kernel
theorem tested38887 : Done 38887 38888 := one at38887
theorem at38888 : job kept 38888 = true := by decide +kernel
theorem tested38888 : Done 38888 38889 := one at38888
theorem at38889p0 : part 38889 0 = true := by decide +kernel
theorem at38889p1 : part 38889 1 = true := by decide +kernel
theorem at38889p2 : part 38889 2 = true := by decide +kernel
theorem at38889p3 : part 38889 3 = true := by decide +kernel
theorem tested38889 : Done 38889 38890 := one (join at38889p0 at38889p1 at38889p2 at38889p3)
theorem at38890 : job kept 38890 = true := by decide +kernel
theorem tested38890 : Done 38890 38891 := one at38890
theorem at38891 : job kept 38891 = true := by decide +kernel
theorem tested38891 : Done 38891 38892 := one at38891
theorem at38892 : job kept 38892 = true := by decide +kernel
theorem tested38892 : Done 38892 38893 := one at38892
theorem at38893 : job kept 38893 = true := by decide +kernel
theorem tested38893 : Done 38893 38894 := one at38893
theorem at38894 : job kept 38894 = true := by decide +kernel
theorem tested38894 : Done 38894 38895 := one at38894
theorem at38895 : job kept 38895 = true := by decide +kernel
theorem tested38895 : Done 38895 38896 := one at38895
theorem at38896p0 : part 38896 0 = true := by decide +kernel
theorem at38896p1 : part 38896 1 = true := by decide +kernel
theorem at38896p2 : part 38896 2 = true := by decide +kernel
theorem at38896p3 : part 38896 3 = true := by decide +kernel
theorem tested38896 : Done 38896 38897 := one (join at38896p0 at38896p1 at38896p2 at38896p3)
theorem at38897 : job kept 38897 = true := by decide +kernel
theorem tested38897 : Done 38897 38898 := one at38897
theorem at38898 : job kept 38898 = true := by decide +kernel
theorem tested38898 : Done 38898 38899 := one at38898
theorem at38899 : job kept 38899 = true := by decide +kernel
theorem tested38899 : Done 38899 38900 := one at38899
theorem at38900 : job kept 38900 = true := by decide +kernel
theorem tested38900 : Done 38900 38901 := one at38900
theorem at38901 : job kept 38901 = true := by decide +kernel
theorem tested38901 : Done 38901 38902 := one at38901
theorem at38902 : job kept 38902 = true := by decide +kernel
theorem tested38902 : Done 38902 38903 := one at38902
theorem at38903 : job kept 38903 = true := by decide +kernel
theorem tested38903 : Done 38903 38904 := one at38903
theorem at38904p0 : part 38904 0 = true := by decide +kernel
theorem at38904p1 : part 38904 1 = true := by decide +kernel
theorem at38904p2 : part 38904 2 = true := by decide +kernel
theorem at38904p3 : part 38904 3 = true := by decide +kernel
theorem tested38904 : Done 38904 38905 := one (join at38904p0 at38904p1 at38904p2 at38904p3)
theorem at38905p0 : part 38905 0 = true := by decide +kernel
theorem at38905p1 : part 38905 1 = true := by decide +kernel
theorem at38905p2 : part 38905 2 = true := by decide +kernel
theorem at38905p3 : part 38905 3 = true := by decide +kernel
theorem tested38905 : Done 38905 38906 := one (join at38905p0 at38905p1 at38905p2 at38905p3)
theorem at38906 : batch kept 38906 2 = true := by decide +kernel
theorem tested38906 : Done 38906 38908 := lane at38906
theorem at38908p0 : part 38908 0 = true := by decide +kernel
theorem at38908p1 : part 38908 1 = true := by decide +kernel
theorem at38908p2 : part 38908 2 = true := by decide +kernel
theorem at38908p3 : part 38908 3 = true := by decide +kernel
theorem tested38908 : Done 38908 38909 := one (join at38908p0 at38908p1 at38908p2 at38908p3)
theorem at38909 : batch kept 38909 2 = true := by decide +kernel
theorem tested38909 : Done 38909 38911 := lane at38909
theorem at38911 : job kept 38911 = true := by decide +kernel
theorem tested38911 : Done 38911 38912 := one at38911
theorem at38912 : job kept 38912 = true := by decide +kernel
theorem tested38912 : Done 38912 38913 := one at38912
theorem at38913 : job kept 38913 = true := by decide +kernel
theorem tested38913 : Done 38913 38914 := one at38913
theorem at38914p0 : part 38914 0 = true := by decide +kernel
theorem at38914p1 : part 38914 1 = true := by decide +kernel
theorem at38914p2 : part 38914 2 = true := by decide +kernel
theorem at38914p3 : part 38914 3 = true := by decide +kernel
theorem tested38914 : Done 38914 38915 := one (join at38914p0 at38914p1 at38914p2 at38914p3)
theorem at38915 : job kept 38915 = true := by decide +kernel
theorem tested38915 : Done 38915 38916 := one at38915
theorem at38916 : job kept 38916 = true := by decide +kernel
theorem tested38916 : Done 38916 38917 := one at38916
theorem at38917 : batch kept 38917 2 = true := by decide +kernel
theorem tested38917 : Done 38917 38919 := lane at38917
theorem at38919 : job kept 38919 = true := by decide +kernel
theorem tested38919 : Done 38919 38920 := one at38919
theorem at38920p0 : part 38920 0 = true := by decide +kernel
theorem at38920p1 : part 38920 1 = true := by decide +kernel
theorem at38920p2 : part 38920 2 = true := by decide +kernel
theorem at38920p3 : part 38920 3 = true := by decide +kernel
theorem tested38920 : Done 38920 38921 := one (join at38920p0 at38920p1 at38920p2 at38920p3)
theorem at38921 : job kept 38921 = true := by decide +kernel
theorem tested38921 : Done 38921 38922 := one at38921
theorem at38922 : job kept 38922 = true := by decide +kernel
theorem tested38922 : Done 38922 38923 := one at38922
theorem at38923 : job kept 38923 = true := by decide +kernel
theorem tested38923 : Done 38923 38924 := one at38923
theorem at38924 : batch kept 38924 2 = true := by decide +kernel
theorem tested38924 : Done 38924 38926 := lane at38924
theorem at38926p0 : part 38926 0 = true := by decide +kernel
theorem at38926p1 : part 38926 1 = true := by decide +kernel
theorem at38926p2 : part 38926 2 = true := by decide +kernel
theorem at38926p3 : part 38926 3 = true := by decide +kernel
theorem tested38926 : Done 38926 38927 := one (join at38926p0 at38926p1 at38926p2 at38926p3)
theorem at38927 : job kept 38927 = true := by decide +kernel
theorem tested38927 : Done 38927 38928 := one at38927
theorem at38928 : job kept 38928 = true := by decide +kernel
theorem tested38928 : Done 38928 38929 := one at38928
theorem at38929p0 : part 38929 0 = true := by decide +kernel
theorem at38929p1 : part 38929 1 = true := by decide +kernel
theorem at38929p2 : part 38929 2 = true := by decide +kernel
theorem at38929p3 : part 38929 3 = true := by decide +kernel
theorem tested38929 : Done 38929 38930 := one (join at38929p0 at38929p1 at38929p2 at38929p3)
theorem at38930 : batch kept 38930 2 = true := by decide +kernel
theorem tested38930 : Done 38930 38932 := lane at38930
theorem at38932 : job kept 38932 = true := by decide +kernel
theorem tested38932 : Done 38932 38933 := one at38932
theorem at38933 : job kept 38933 = true := by decide +kernel
theorem tested38933 : Done 38933 38934 := one at38933
theorem at38934 : job kept 38934 = true := by decide +kernel
theorem tested38934 : Done 38934 38935 := one at38934
theorem at38935 : job kept 38935 = true := by decide +kernel
theorem tested38935 : Done 38935 38936 := one at38935
theorem at38936 : job kept 38936 = true := by decide +kernel
theorem tested38936 : Done 38936 38937 := one at38936
theorem at38937 : job kept 38937 = true := by decide +kernel
theorem tested38937 : Done 38937 38938 := one at38937
theorem at38938 : job kept 38938 = true := by decide +kernel
theorem tested38938 : Done 38938 38939 := one at38938
theorem at38939 : job kept 38939 = true := by decide +kernel
theorem tested38939 : Done 38939 38940 := one at38939
theorem at38940p0 : part 38940 0 = true := by decide +kernel
theorem at38940p1 : part 38940 1 = true := by decide +kernel
theorem at38940p2 : part 38940 2 = true := by decide +kernel
theorem at38940p3 : part 38940 3 = true := by decide +kernel
theorem tested38940 : Done 38940 38941 := one (join at38940p0 at38940p1 at38940p2 at38940p3)
theorem at38941 : job kept 38941 = true := by decide +kernel
theorem tested38941 : Done 38941 38942 := one at38941
theorem at38942 : batch kept 38942 2 = true := by decide +kernel
theorem tested38942 : Done 38942 38944 := lane at38942
theorem at38944p0 : part 38944 0 = true := by decide +kernel
theorem at38944p1 : part 38944 1 = true := by decide +kernel
theorem at38944p2 : part 38944 2 = true := by decide +kernel
theorem at38944p3 : part 38944 3 = true := by decide +kernel
theorem tested38944 : Done 38944 38945 := one (join at38944p0 at38944p1 at38944p2 at38944p3)
theorem at38945 : job kept 38945 = true := by decide +kernel
theorem tested38945 : Done 38945 38946 := one at38945
theorem at38946 : job kept 38946 = true := by decide +kernel
theorem tested38946 : Done 38946 38947 := one at38946
theorem at38947 : job kept 38947 = true := by decide +kernel
theorem tested38947 : Done 38947 38948 := one at38947
theorem at38948 : job kept 38948 = true := by decide +kernel
theorem tested38948 : Done 38948 38949 := one at38948
theorem at38949 : job kept 38949 = true := by decide +kernel
theorem tested38949 : Done 38949 38950 := one at38949
theorem at38950p0 : part 38950 0 = true := by decide +kernel
theorem at38950p1 : part 38950 1 = true := by decide +kernel
theorem at38950p2 : part 38950 2 = true := by decide +kernel
theorem at38950p3 : part 38950 3 = true := by decide +kernel
theorem tested38950 : Done 38950 38951 := one (join at38950p0 at38950p1 at38950p2 at38950p3)
theorem at38951 : batch kept 38951 2 = true := by decide +kernel
theorem tested38951 : Done 38951 38953 := lane at38951
theorem at38953p0 : part 38953 0 = true := by decide +kernel
theorem at38953p1 : part 38953 1 = true := by decide +kernel
theorem at38953p2 : part 38953 2 = true := by decide +kernel
theorem at38953p3 : part 38953 3 = true := by decide +kernel
theorem tested38953 : Done 38953 38954 := one (join at38953p0 at38953p1 at38953p2 at38953p3)
theorem at38954 : batch kept 38954 2 = true := by decide +kernel
theorem tested38954 : Done 38954 38956 := lane at38954
theorem at38956p0 : part 38956 0 = true := by decide +kernel
theorem at38956p1 : part 38956 1 = true := by decide +kernel
theorem at38956p2 : part 38956 2 = true := by decide +kernel
theorem at38956p3 : part 38956 3 = true := by decide +kernel
theorem tested38956 : Done 38956 38957 := one (join at38956p0 at38956p1 at38956p2 at38956p3)
theorem at38957 : batch kept 38957 2 = true := by decide +kernel
theorem tested38957 : Done 38957 38959 := lane at38957
theorem at38959 : job kept 38959 = true := by decide +kernel
theorem tested38959 : Done 38959 38960 := one at38959
theorem at38960 : job kept 38960 = true := by decide +kernel
theorem tested38960 : Done 38960 38961 := one at38960
theorem at38961p0 : part 38961 0 = true := by decide +kernel
theorem at38961p1 : part 38961 1 = true := by decide +kernel
theorem at38961p2 : part 38961 2 = true := by decide +kernel
theorem at38961p3 : part 38961 3 = true := by decide +kernel
theorem tested38961 : Done 38961 38962 := one (join at38961p0 at38961p1 at38961p2 at38961p3)
theorem at38962 : job kept 38962 = true := by decide +kernel
theorem tested38962 : Done 38962 38963 := one at38962
theorem at38963 : job kept 38963 = true := by decide +kernel
theorem tested38963 : Done 38963 38964 := one at38963
theorem at38964p0 : part 38964 0 = true := by decide +kernel
theorem at38964p1 : part 38964 1 = true := by decide +kernel
theorem at38964p2 : part 38964 2 = true := by decide +kernel
theorem at38964p3 : part 38964 3 = true := by decide +kernel
theorem tested38964 : Done 38964 38965 := one (join at38964p0 at38964p1 at38964p2 at38964p3)
theorem at38965 : job kept 38965 = true := by decide +kernel
theorem tested38965 : Done 38965 38966 := one at38965
theorem at38966 : batch kept 38966 2 = true := by decide +kernel
theorem tested38966 : Done 38966 38968 := lane at38966
theorem at38968p0 : part 38968 0 = true := by decide +kernel
theorem at38968p1 : part 38968 1 = true := by decide +kernel
theorem at38968p2 : part 38968 2 = true := by decide +kernel
theorem at38968p3 : part 38968 3 = true := by decide +kernel
theorem tested38968 : Done 38968 38969 := one (join at38968p0 at38968p1 at38968p2 at38968p3)
theorem at38969 : job kept 38969 = true := by decide +kernel
theorem tested38969 : Done 38969 38970 := one at38969
theorem at38970 : job kept 38970 = true := by decide +kernel
theorem tested38970 : Done 38970 38971 := one at38970
theorem at38971 : job kept 38971 = true := by decide +kernel
theorem tested38971 : Done 38971 38972 := one at38971
theorem at38972 : batch kept 38972 2 = true := by decide +kernel
theorem tested38972 : Done 38972 38974 := lane at38972
theorem at38974p0 : part 38974 0 = true := by decide +kernel
theorem at38974p1 : part 38974 1 = true := by decide +kernel
theorem at38974p2 : part 38974 2 = true := by decide +kernel
theorem at38974p3 : part 38974 3 = true := by decide +kernel
theorem tested38974 : Done 38974 38975 := one (join at38974p0 at38974p1 at38974p2 at38974p3)
theorem at38975 : job kept 38975 = true := by decide +kernel
theorem tested38975 : Done 38975 38976 := one at38975
theorem at38976p0 : part 38976 0 = true := by decide +kernel
theorem at38976p1 : part 38976 1 = true := by decide +kernel
theorem at38976p2 : part 38976 2 = true := by decide +kernel
theorem at38976p3 : part 38976 3 = true := by decide +kernel
theorem tested38976 : Done 38976 38977 := one (join at38976p0 at38976p1 at38976p2 at38976p3)
theorem at38977p0 : part 38977 0 = true := by decide +kernel
theorem at38977p1 : part 38977 1 = true := by decide +kernel
theorem at38977p2 : part 38977 2 = true := by decide +kernel
theorem at38977p3 : part 38977 3 = true := by decide +kernel
theorem tested38977 : Done 38977 38978 := one (join at38977p0 at38977p1 at38977p2 at38977p3)
theorem at38978 : batch kept 38978 2 = true := by decide +kernel
theorem tested38978 : Done 38978 38980 := lane at38978
theorem at38980p0 : part 38980 0 = true := by decide +kernel
theorem at38980p1 : part 38980 1 = true := by decide +kernel
theorem at38980p2 : part 38980 2 = true := by decide +kernel
theorem at38980p3 : part 38980 3 = true := by decide +kernel
theorem tested38980 : Done 38980 38981 := one (join at38980p0 at38980p1 at38980p2 at38980p3)
theorem at38981 : job kept 38981 = true := by decide +kernel
theorem tested38981 : Done 38981 38982 := one at38981
theorem at38982 : job kept 38982 = true := by decide +kernel
theorem tested38982 : Done 38982 38983 := one at38982
theorem at38983 : job kept 38983 = true := by decide +kernel
theorem tested38983 : Done 38983 38984 := one at38983
theorem at38984 : job kept 38984 = true := by decide +kernel
theorem tested38984 : Done 38984 38985 := one at38984
theorem at38985p0 : part 38985 0 = true := by decide +kernel
theorem at38985p1 : part 38985 1 = true := by decide +kernel
theorem at38985p2 : part 38985 2 = true := by decide +kernel
theorem at38985p3 : part 38985 3 = true := by decide +kernel
theorem tested38985 : Done 38985 38986 := one (join at38985p0 at38985p1 at38985p2 at38985p3)
theorem at38986p0 : part 38986 0 = true := by decide +kernel
theorem at38986p1 : part 38986 1 = true := by decide +kernel
theorem at38986p2 : part 38986 2 = true := by decide +kernel
theorem at38986p3 : part 38986 3 = true := by decide +kernel
theorem tested38986 : Done 38986 38987 := one (join at38986p0 at38986p1 at38986p2 at38986p3)
theorem at38987 : batch kept 38987 2 = true := by decide +kernel
theorem tested38987 : Done 38987 38989 := lane at38987
theorem at38989 : job kept 38989 = true := by decide +kernel
theorem tested38989 : Done 38989 38990 := one at38989
theorem at38990 : job kept 38990 = true := by decide +kernel
theorem tested38990 : Done 38990 38991 := one at38990
theorem at38991 : job kept 38991 = true := by decide +kernel
theorem tested38991 : Done 38991 38992 := one at38991
theorem at38992p0 : part 38992 0 = true := by decide +kernel
theorem at38992p1 : part 38992 1 = true := by decide +kernel
theorem at38992p2 : part 38992 2 = true := by decide +kernel
theorem at38992p3 : part 38992 3 = true := by decide +kernel
theorem tested38992 : Done 38992 38993 := one (join at38992p0 at38992p1 at38992p2 at38992p3)
theorem at38993 : job kept 38993 = true := by decide +kernel
theorem tested38993 : Done 38993 38994 := one at38993
theorem at38994 : job kept 38994 = true := by decide +kernel
theorem tested38994 : Done 38994 38995 := one at38994
theorem at38995 : job kept 38995 = true := by decide +kernel
theorem tested38995 : Done 38995 38996 := one at38995
theorem at38996 : job kept 38996 = true := by decide +kernel
theorem tested38996 : Done 38996 38997 := one at38996
theorem at38997 : job kept 38997 = true := by decide +kernel
theorem tested38997 : Done 38997 38998 := one at38997
theorem at38998 : job kept 38998 = true := by decide +kernel
theorem tested38998 : Done 38998 38999 := one at38998
theorem at38999 : job kept 38999 = true := by decide +kernel
theorem tested38999 : Done 38999 39000 := one at38999
theorem at39000 : job kept 39000 = true := by decide +kernel
theorem tested39000 : Done 39000 39001 := one at39000
theorem at39001p0 : part 39001 0 = true := by decide +kernel
theorem at39001p1 : part 39001 1 = true := by decide +kernel
theorem at39001p2 : part 39001 2 = true := by decide +kernel
theorem at39001p3 : part 39001 3 = true := by decide +kernel
theorem tested39001 : Done 39001 39002 := one (join at39001p0 at39001p1 at39001p2 at39001p3)
theorem at39002 : batch kept 39002 2 = true := by decide +kernel
theorem tested39002 : Done 39002 39004 := lane at39002
theorem at39004p0 : part 39004 0 = true := by decide +kernel
theorem at39004p1 : part 39004 1 = true := by decide +kernel
theorem at39004p2 : part 39004 2 = true := by decide +kernel
theorem at39004p3 : part 39004 3 = true := by decide +kernel
theorem tested39004 : Done 39004 39005 := one (join at39004p0 at39004p1 at39004p2 at39004p3)
theorem at39005 : job kept 39005 = true := by decide +kernel
theorem tested39005 : Done 39005 39006 := one at39005
theorem at39006 : job kept 39006 = true := by decide +kernel
theorem tested39006 : Done 39006 39007 := one at39006
theorem at39007 : batch kept 39007 2 = true := by decide +kernel
theorem tested39007 : Done 39007 39009 := lane at39007
theorem at39009p0 : part 39009 0 = true := by decide +kernel
theorem at39009p1 : part 39009 1 = true := by decide +kernel
theorem at39009p2 : part 39009 2 = true := by decide +kernel
theorem at39009p3 : part 39009 3 = true := by decide +kernel
theorem tested39009 : Done 39009 39010 := one (join at39009p0 at39009p1 at39009p2 at39009p3)
theorem at39010p0 : part 39010 0 = true := by decide +kernel
theorem at39010p1 : part 39010 1 = true := by decide +kernel
theorem at39010p2 : part 39010 2 = true := by decide +kernel
theorem at39010p3 : part 39010 3 = true := by decide +kernel
theorem tested39010 : Done 39010 39011 := one (join at39010p0 at39010p1 at39010p2 at39010p3)
theorem at39011 : job kept 39011 = true := by decide +kernel
theorem tested39011 : Done 39011 39012 := one at39011
theorem at39012 : job kept 39012 = true := by decide +kernel
theorem tested39012 : Done 39012 39013 := one at39012
theorem at39013 : job kept 39013 = true := by decide +kernel
theorem tested39013 : Done 39013 39014 := one at39013
theorem at39014 : batch kept 39014 2 = true := by decide +kernel
theorem tested39014 : Done 39014 39016 := lane at39014
theorem at39016p0 : part 39016 0 = true := by decide +kernel
theorem at39016p1 : part 39016 1 = true := by decide +kernel
theorem at39016p2 : part 39016 2 = true := by decide +kernel
theorem at39016p3 : part 39016 3 = true := by decide +kernel
theorem tested39016 : Done 39016 39017 := one (join at39016p0 at39016p1 at39016p2 at39016p3)
theorem at39017 : job kept 39017 = true := by decide +kernel
theorem tested39017 : Done 39017 39018 := one at39017
theorem at39018 : job kept 39018 = true := by decide +kernel
theorem tested39018 : Done 39018 39019 := one at39018
theorem at39019 : job kept 39019 = true := by decide +kernel
theorem tested39019 : Done 39019 39020 := one at39019
theorem at39020 : job kept 39020 = true := by decide +kernel
theorem tested39020 : Done 39020 39021 := one at39020
theorem at39021 : job kept 39021 = true := by decide +kernel
theorem tested39021 : Done 39021 39022 := one at39021
theorem at39022 : job kept 39022 = true := by decide +kernel
theorem tested39022 : Done 39022 39023 := one at39022
theorem at39023 : job kept 39023 = true := by decide +kernel
theorem tested39023 : Done 39023 39024 := one at39023
theorem at39024p0 : part 39024 0 = true := by decide +kernel
theorem at39024p1 : part 39024 1 = true := by decide +kernel
theorem at39024p2 : part 39024 2 = true := by decide +kernel
theorem at39024p3 : part 39024 3 = true := by decide +kernel
theorem tested39024 : Done 39024 39025 := one (join at39024p0 at39024p1 at39024p2 at39024p3)
theorem at39025p0 : part 39025 0 = true := by decide +kernel
theorem at39025p1 : part 39025 1 = true := by decide +kernel
theorem at39025p2 : part 39025 2 = true := by decide +kernel
theorem at39025p3 : part 39025 3 = true := by decide +kernel
theorem tested39025 : Done 39025 39026 := one (join at39025p0 at39025p1 at39025p2 at39025p3)
theorem at39026 : job kept 39026 = true := by decide +kernel
theorem tested39026 : Done 39026 39027 := one at39026
theorem at39027 : job kept 39027 = true := by decide +kernel
theorem tested39027 : Done 39027 39028 := one at39027
theorem at39028 : job kept 39028 = true := by decide +kernel
theorem tested39028 : Done 39028 39029 := one at39028
theorem at39029 : job kept 39029 = true := by decide +kernel
theorem tested39029 : Done 39029 39030 := one at39029
theorem at39030 : job kept 39030 = true := by decide +kernel
theorem tested39030 : Done 39030 39031 := one at39030
theorem at39031 : job kept 39031 = true := by decide +kernel
theorem tested39031 : Done 39031 39032 := one at39031
theorem at39032 : job kept 39032 = true := by decide +kernel
theorem tested39032 : Done 39032 39033 := one at39032
theorem at39033 : job kept 39033 = true := by decide +kernel
theorem tested39033 : Done 39033 39034 := one at39033
theorem at39034p0 : part 39034 0 = true := by decide +kernel
theorem at39034p1 : part 39034 1 = true := by decide +kernel
theorem at39034p2 : part 39034 2 = true := by decide +kernel
theorem at39034p3 : part 39034 3 = true := by decide +kernel
theorem tested39034 : Done 39034 39035 := one (join at39034p0 at39034p1 at39034p2 at39034p3)
theorem at39035 : job kept 39035 = true := by decide +kernel
theorem tested39035 : Done 39035 39036 := one at39035
theorem at39036 : job kept 39036 = true := by decide +kernel
theorem tested39036 : Done 39036 39037 := one at39036

theorem page38842 : Done 38842 39037 :=
  (pair (pair (pair (pair (pair (pair (pair tested38842 tested38843) (pair tested38844 (pair tested38845 tested38846))) (pair (pair tested38848 tested38849) (pair tested38850 (pair tested38851 tested38852)))) (pair (pair (pair tested38854 tested38855) (pair tested38856 (pair tested38857 tested38858))) (pair (pair tested38859 (pair tested38860 tested38861)) (pair tested38863 (pair tested38864 tested38865))))) (pair (pair (pair (pair tested38866 tested38867) (pair tested38868 (pair tested38869 tested38870))) (pair (pair tested38872 (pair tested38873 tested38874)) (pair tested38875 (pair tested38876 tested38877)))) (pair (pair (pair tested38878 tested38879) (pair tested38880 (pair tested38881 tested38882))) (pair (pair tested38884 (pair tested38885 tested38886)) (pair tested38887 (pair tested38888 tested38889)))))) (pair (pair (pair (pair (pair tested38890 tested38891) (pair tested38892 (pair tested38893 tested38894))) (pair (pair tested38895 (pair tested38896 tested38897)) (pair tested38898 (pair tested38899 tested38900)))) (pair (pair (pair tested38901 tested38902) (pair tested38903 (pair tested38904 tested38905))) (pair (pair tested38906 (pair tested38908 tested38909)) (pair tested38911 (pair tested38912 tested38913))))) (pair (pair (pair (pair tested38914 tested38915) (pair tested38916 (pair tested38917 tested38919))) (pair (pair tested38920 (pair tested38921 tested38922)) (pair tested38923 (pair tested38924 tested38926)))) (pair (pair (pair tested38927 tested38928) (pair tested38929 (pair tested38930 tested38932))) (pair (pair tested38933 (pair tested38934 tested38935)) (pair tested38936 (pair tested38937 tested38938))))))) (pair (pair (pair (pair (pair (pair tested38939 tested38940) (pair tested38941 (pair tested38942 tested38944))) (pair (pair tested38945 tested38946) (pair tested38947 (pair tested38948 tested38949)))) (pair (pair (pair tested38950 tested38951) (pair tested38953 (pair tested38954 tested38956))) (pair (pair tested38957 (pair tested38959 tested38960)) (pair tested38961 (pair tested38962 tested38963))))) (pair (pair (pair (pair tested38964 tested38965) (pair tested38966 (pair tested38968 tested38969))) (pair (pair tested38970 (pair tested38971 tested38972)) (pair tested38974 (pair tested38975 tested38976)))) (pair (pair (pair tested38977 tested38978) (pair tested38980 (pair tested38981 tested38982))) (pair (pair tested38983 (pair tested38984 tested38985)) (pair tested38986 (pair tested38987 tested38989)))))) (pair (pair (pair (pair (pair tested38990 tested38991) (pair tested38992 (pair tested38993 tested38994))) (pair (pair tested38995 (pair tested38996 tested38997)) (pair tested38998 (pair tested38999 tested39000)))) (pair (pair (pair tested39001 tested39002) (pair tested39004 (pair tested39005 tested39006))) (pair (pair tested39007 (pair tested39009 tested39010)) (pair tested39011 (pair tested39012 tested39013))))) (pair (pair (pair (pair tested39014 tested39016) (pair tested39017 (pair tested39018 tested39019))) (pair (pair tested39020 (pair tested39021 tested39022)) (pair tested39023 (pair tested39024 tested39025)))) (pair (pair (pair tested39026 tested39027) (pair tested39028 (pair tested39029 tested39030))) (pair (pair tested39031 (pair tested39032 tested39033)) (pair tested39034 (pair tested39035 tested39036))))))))

end A366724.Junco
#print axioms A366724.Junco.page38842
