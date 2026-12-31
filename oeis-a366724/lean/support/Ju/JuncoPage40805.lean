import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at40805 : job kept 40805 = true := by decide +kernel
theorem tested40805 : Done 40805 40806 := one at40805
theorem at40806 : job kept 40806 = true := by decide +kernel
theorem tested40806 : Done 40806 40807 := one at40806
theorem at40807 : batch kept 40807 2 = true := by decide +kernel
theorem tested40807 : Done 40807 40809 := lane at40807
theorem at40809p0 : part 40809 0 = true := by decide +kernel
theorem at40809p1 : part 40809 1 = true := by decide +kernel
theorem at40809p2 : part 40809 2 = true := by decide +kernel
theorem at40809p3 : part 40809 3 = true := by decide +kernel
theorem tested40809 : Done 40809 40810 := one (join at40809p0 at40809p1 at40809p2 at40809p3)
theorem at40810 : job kept 40810 = true := by decide +kernel
theorem tested40810 : Done 40810 40811 := one at40810
theorem at40811 : job kept 40811 = true := by decide +kernel
theorem tested40811 : Done 40811 40812 := one at40811
theorem at40812 : job kept 40812 = true := by decide +kernel
theorem tested40812 : Done 40812 40813 := one at40812
theorem at40813 : batch kept 40813 2 = true := by decide +kernel
theorem tested40813 : Done 40813 40815 := lane at40813
theorem at40815 : job kept 40815 = true := by decide +kernel
theorem tested40815 : Done 40815 40816 := one at40815
theorem at40816p0 : part 40816 0 = true := by decide +kernel
theorem at40816p1 : part 40816 1 = true := by decide +kernel
theorem at40816p2 : part 40816 2 = true := by decide +kernel
theorem at40816p3 : part 40816 3 = true := by decide +kernel
theorem tested40816 : Done 40816 40817 := one (join at40816p0 at40816p1 at40816p2 at40816p3)
theorem at40817 : job kept 40817 = true := by decide +kernel
theorem tested40817 : Done 40817 40818 := one at40817
theorem at40818 : job kept 40818 = true := by decide +kernel
theorem tested40818 : Done 40818 40819 := one at40818
theorem at40819 : job kept 40819 = true := by decide +kernel
theorem tested40819 : Done 40819 40820 := one at40819
theorem at40820 : job kept 40820 = true := by decide +kernel
theorem tested40820 : Done 40820 40821 := one at40820
theorem at40821 : job kept 40821 = true := by decide +kernel
theorem tested40821 : Done 40821 40822 := one at40821
theorem at40822 : job kept 40822 = true := by decide +kernel
theorem tested40822 : Done 40822 40823 := one at40822
theorem at40823 : job kept 40823 = true := by decide +kernel
theorem tested40823 : Done 40823 40824 := one at40823
theorem at40824 : job kept 40824 = true := by decide +kernel
theorem tested40824 : Done 40824 40825 := one at40824
theorem at40825p0 : part 40825 0 = true := by decide +kernel
theorem at40825p1 : part 40825 1 = true := by decide +kernel
theorem at40825p2 : part 40825 2 = true := by decide +kernel
theorem at40825p3 : part 40825 3 = true := by decide +kernel
theorem tested40825 : Done 40825 40826 := one (join at40825p0 at40825p1 at40825p2 at40825p3)
theorem at40826 : batch kept 40826 2 = true := by decide +kernel
theorem tested40826 : Done 40826 40828 := lane at40826
theorem at40828 : job kept 40828 = true := by decide +kernel
theorem tested40828 : Done 40828 40829 := one at40828
theorem at40829 : job kept 40829 = true := by decide +kernel
theorem tested40829 : Done 40829 40830 := one at40829
theorem at40830 : job kept 40830 = true := by decide +kernel
theorem tested40830 : Done 40830 40831 := one at40830
theorem at40831 : job kept 40831 = true := by decide +kernel
theorem tested40831 : Done 40831 40832 := one at40831
theorem at40832 : job kept 40832 = true := by decide +kernel
theorem tested40832 : Done 40832 40833 := one at40832
theorem at40833 : job kept 40833 = true := by decide +kernel
theorem tested40833 : Done 40833 40834 := one at40833
theorem at40834p0 : part 40834 0 = true := by decide +kernel
theorem at40834p1 : part 40834 1 = true := by decide +kernel
theorem at40834p2 : part 40834 2 = true := by decide +kernel
theorem at40834p3 : part 40834 3 = true := by decide +kernel
theorem tested40834 : Done 40834 40835 := one (join at40834p0 at40834p1 at40834p2 at40834p3)
theorem at40835 : job kept 40835 = true := by decide +kernel
theorem tested40835 : Done 40835 40836 := one at40835
theorem at40836 : job kept 40836 = true := by decide +kernel
theorem tested40836 : Done 40836 40837 := one at40836
theorem at40837 : job kept 40837 = true := by decide +kernel
theorem tested40837 : Done 40837 40838 := one at40837
theorem at40838 : job kept 40838 = true := by decide +kernel
theorem tested40838 : Done 40838 40839 := one at40838
theorem at40839 : job kept 40839 = true := by decide +kernel
theorem tested40839 : Done 40839 40840 := one at40839
theorem at40840p0 : part 40840 0 = true := by decide +kernel
theorem at40840p1 : part 40840 1 = true := by decide +kernel
theorem at40840p2 : part 40840 2 = true := by decide +kernel
theorem at40840p3 : part 40840 3 = true := by decide +kernel
theorem tested40840 : Done 40840 40841 := one (join at40840p0 at40840p1 at40840p2 at40840p3)
theorem at40841 : job kept 40841 = true := by decide +kernel
theorem tested40841 : Done 40841 40842 := one at40841
theorem at40842 : job kept 40842 = true := by decide +kernel
theorem tested40842 : Done 40842 40843 := one at40842
theorem at40843 : job kept 40843 = true := by decide +kernel
theorem tested40843 : Done 40843 40844 := one at40843
theorem at40844 : job kept 40844 = true := by decide +kernel
theorem tested40844 : Done 40844 40845 := one at40844
theorem at40845 : job kept 40845 = true := by decide +kernel
theorem tested40845 : Done 40845 40846 := one at40845
theorem at40846p0 : part 40846 0 = true := by decide +kernel
theorem at40846p1 : part 40846 1 = true := by decide +kernel
theorem at40846p2 : part 40846 2 = true := by decide +kernel
theorem at40846p3 : part 40846 3 = true := by decide +kernel
theorem tested40846 : Done 40846 40847 := one (join at40846p0 at40846p1 at40846p2 at40846p3)
theorem at40847 : job kept 40847 = true := by decide +kernel
theorem tested40847 : Done 40847 40848 := one at40847
theorem at40848 : job kept 40848 = true := by decide +kernel
theorem tested40848 : Done 40848 40849 := one at40848
theorem at40849p0 : part 40849 0 = true := by decide +kernel
theorem at40849p1 : part 40849 1 = true := by decide +kernel
theorem at40849p2 : part 40849 2 = true := by decide +kernel
theorem at40849p3 : part 40849 3 = true := by decide +kernel
theorem tested40849 : Done 40849 40850 := one (join at40849p0 at40849p1 at40849p2 at40849p3)
theorem at40850 : job kept 40850 = true := by decide +kernel
theorem tested40850 : Done 40850 40851 := one at40850
theorem at40851 : job kept 40851 = true := by decide +kernel
theorem tested40851 : Done 40851 40852 := one at40851
theorem at40852 : job kept 40852 = true := by decide +kernel
theorem tested40852 : Done 40852 40853 := one at40852
theorem at40853 : job kept 40853 = true := by decide +kernel
theorem tested40853 : Done 40853 40854 := one at40853
theorem at40854 : job kept 40854 = true := by decide +kernel
theorem tested40854 : Done 40854 40855 := one at40854
theorem at40855 : job kept 40855 = true := by decide +kernel
theorem tested40855 : Done 40855 40856 := one at40855
theorem at40856 : job kept 40856 = true := by decide +kernel
theorem tested40856 : Done 40856 40857 := one at40856
theorem at40857 : job kept 40857 = true := by decide +kernel
theorem tested40857 : Done 40857 40858 := one at40857
theorem at40858 : job kept 40858 = true := by decide +kernel
theorem tested40858 : Done 40858 40859 := one at40858
theorem at40859 : job kept 40859 = true := by decide +kernel
theorem tested40859 : Done 40859 40860 := one at40859
theorem at40860 : job kept 40860 = true := by decide +kernel
theorem tested40860 : Done 40860 40861 := one at40860
theorem at40861 : job kept 40861 = true := by decide +kernel
theorem tested40861 : Done 40861 40862 := one at40861
theorem at40862 : batch kept 40862 2 = true := by decide +kernel
theorem tested40862 : Done 40862 40864 := lane at40862
theorem at40864p0 : part 40864 0 = true := by decide +kernel
theorem at40864p1 : part 40864 1 = true := by decide +kernel
theorem at40864p2 : part 40864 2 = true := by decide +kernel
theorem at40864p3 : part 40864 3 = true := by decide +kernel
theorem tested40864 : Done 40864 40865 := one (join at40864p0 at40864p1 at40864p2 at40864p3)
theorem at40865 : job kept 40865 = true := by decide +kernel
theorem tested40865 : Done 40865 40866 := one at40865
theorem at40866 : job kept 40866 = true := by decide +kernel
theorem tested40866 : Done 40866 40867 := one at40866
theorem at40867 : job kept 40867 = true := by decide +kernel
theorem tested40867 : Done 40867 40868 := one at40867
theorem at40868 : job kept 40868 = true := by decide +kernel
theorem tested40868 : Done 40868 40869 := one at40868
theorem at40869 : job kept 40869 = true := by decide +kernel
theorem tested40869 : Done 40869 40870 := one at40869
theorem at40870 : job kept 40870 = true := by decide +kernel
theorem tested40870 : Done 40870 40871 := one at40870
theorem at40871 : job kept 40871 = true := by decide +kernel
theorem tested40871 : Done 40871 40872 := one at40871
theorem at40872 : job kept 40872 = true := by decide +kernel
theorem tested40872 : Done 40872 40873 := one at40872
theorem at40873p0 : part 40873 0 = true := by decide +kernel
theorem at40873p1 : part 40873 1 = true := by decide +kernel
theorem at40873p2 : part 40873 2 = true := by decide +kernel
theorem at40873p3 : part 40873 3 = true := by decide +kernel
theorem tested40873 : Done 40873 40874 := one (join at40873p0 at40873p1 at40873p2 at40873p3)
theorem at40874 : job kept 40874 = true := by decide +kernel
theorem tested40874 : Done 40874 40875 := one at40874
theorem at40875 : job kept 40875 = true := by decide +kernel
theorem tested40875 : Done 40875 40876 := one at40875
theorem at40876p0 : part 40876 0 = true := by decide +kernel
theorem at40876p1 : part 40876 1 = true := by decide +kernel
theorem at40876p2 : part 40876 2 = true := by decide +kernel
theorem at40876p3 : part 40876 3 = true := by decide +kernel
theorem tested40876 : Done 40876 40877 := one (join at40876p0 at40876p1 at40876p2 at40876p3)
theorem at40877 : batch kept 40877 2 = true := by decide +kernel
theorem tested40877 : Done 40877 40879 := lane at40877
theorem at40879 : job kept 40879 = true := by decide +kernel
theorem tested40879 : Done 40879 40880 := one at40879
theorem at40880 : job kept 40880 = true := by decide +kernel
theorem tested40880 : Done 40880 40881 := one at40880
theorem at40881p0 : part 40881 0 = true := by decide +kernel
theorem at40881p1 : part 40881 1 = true := by decide +kernel
theorem at40881p2 : part 40881 2 = true := by decide +kernel
theorem at40881p3 : part 40881 3 = true := by decide +kernel
theorem tested40881 : Done 40881 40882 := one (join at40881p0 at40881p1 at40881p2 at40881p3)
theorem at40882 : job kept 40882 = true := by decide +kernel
theorem tested40882 : Done 40882 40883 := one at40882
theorem at40883 : job kept 40883 = true := by decide +kernel
theorem tested40883 : Done 40883 40884 := one at40883
theorem at40884p0 : part 40884 0 = true := by decide +kernel
theorem at40884p1 : part 40884 1 = true := by decide +kernel
theorem at40884p2 : part 40884 2 = true := by decide +kernel
theorem at40884p3 : part 40884 3 = true := by decide +kernel
theorem tested40884 : Done 40884 40885 := one (join at40884p0 at40884p1 at40884p2 at40884p3)
theorem at40885 : job kept 40885 = true := by decide +kernel
theorem tested40885 : Done 40885 40886 := one at40885
theorem at40886 : batch kept 40886 2 = true := by decide +kernel
theorem tested40886 : Done 40886 40888 := lane at40886
theorem at40888p0 : part 40888 0 = true := by decide +kernel
theorem at40888p1 : part 40888 1 = true := by decide +kernel
theorem at40888p2 : part 40888 2 = true := by decide +kernel
theorem at40888p3 : part 40888 3 = true := by decide +kernel
theorem tested40888 : Done 40888 40889 := one (join at40888p0 at40888p1 at40888p2 at40888p3)
theorem at40889 : job kept 40889 = true := by decide +kernel
theorem tested40889 : Done 40889 40890 := one at40889
theorem at40890 : job kept 40890 = true := by decide +kernel
theorem tested40890 : Done 40890 40891 := one at40890
theorem at40891 : job kept 40891 = true := by decide +kernel
theorem tested40891 : Done 40891 40892 := one at40891
theorem at40892 : batch kept 40892 2 = true := by decide +kernel
theorem tested40892 : Done 40892 40894 := lane at40892
theorem at40894p0 : part 40894 0 = true := by decide +kernel
theorem at40894p1 : part 40894 1 = true := by decide +kernel
theorem at40894p2 : part 40894 2 = true := by decide +kernel
theorem at40894p3 : part 40894 3 = true := by decide +kernel
theorem tested40894 : Done 40894 40895 := one (join at40894p0 at40894p1 at40894p2 at40894p3)
theorem at40895 : job kept 40895 = true := by decide +kernel
theorem tested40895 : Done 40895 40896 := one at40895
theorem at40896p0 : part 40896 0 = true := by decide +kernel
theorem at40896p1 : part 40896 1 = true := by decide +kernel
theorem at40896p2 : part 40896 2 = true := by decide +kernel
theorem at40896p3 : part 40896 3 = true := by decide +kernel
theorem tested40896 : Done 40896 40897 := one (join at40896p0 at40896p1 at40896p2 at40896p3)
theorem at40897p0 : part 40897 0 = true := by decide +kernel
theorem at40897p1 : part 40897 1 = true := by decide +kernel
theorem at40897p2 : part 40897 2 = true := by decide +kernel
theorem at40897p3 : part 40897 3 = true := by decide +kernel
theorem tested40897 : Done 40897 40898 := one (join at40897p0 at40897p1 at40897p2 at40897p3)
theorem at40898 : batch kept 40898 2 = true := by decide +kernel
theorem tested40898 : Done 40898 40900 := lane at40898
theorem at40900p0 : part 40900 0 = true := by decide +kernel
theorem at40900p1 : part 40900 1 = true := by decide +kernel
theorem at40900p2 : part 40900 2 = true := by decide +kernel
theorem at40900p3 : part 40900 3 = true := by decide +kernel
theorem tested40900 : Done 40900 40901 := one (join at40900p0 at40900p1 at40900p2 at40900p3)
theorem at40901 : job kept 40901 = true := by decide +kernel
theorem tested40901 : Done 40901 40902 := one at40901
theorem at40902 : job kept 40902 = true := by decide +kernel
theorem tested40902 : Done 40902 40903 := one at40902
theorem at40903 : job kept 40903 = true := by decide +kernel
theorem tested40903 : Done 40903 40904 := one at40903
theorem at40904 : job kept 40904 = true := by decide +kernel
theorem tested40904 : Done 40904 40905 := one at40904
theorem at40905 : job kept 40905 = true := by decide +kernel
theorem tested40905 : Done 40905 40906 := one at40905
theorem at40906p0 : part 40906 0 = true := by decide +kernel
theorem at40906p1 : part 40906 1 = true := by decide +kernel
theorem at40906p2 : part 40906 2 = true := by decide +kernel
theorem at40906p3 : part 40906 3 = true := by decide +kernel
theorem tested40906 : Done 40906 40907 := one (join at40906p0 at40906p1 at40906p2 at40906p3)
theorem at40907 : batch kept 40907 2 = true := by decide +kernel
theorem tested40907 : Done 40907 40909 := lane at40907
theorem at40909 : job kept 40909 = true := by decide +kernel
theorem tested40909 : Done 40909 40910 := one at40909
theorem at40910 : job kept 40910 = true := by decide +kernel
theorem tested40910 : Done 40910 40911 := one at40910
theorem at40911 : job kept 40911 = true := by decide +kernel
theorem tested40911 : Done 40911 40912 := one at40911
theorem at40912 : job kept 40912 = true := by decide +kernel
theorem tested40912 : Done 40912 40913 := one at40912
theorem at40913 : job kept 40913 = true := by decide +kernel
theorem tested40913 : Done 40913 40914 := one at40913
theorem at40914 : job kept 40914 = true := by decide +kernel
theorem tested40914 : Done 40914 40915 := one at40914
theorem at40915 : job kept 40915 = true := by decide +kernel
theorem tested40915 : Done 40915 40916 := one at40915
theorem at40916 : job kept 40916 = true := by decide +kernel
theorem tested40916 : Done 40916 40917 := one at40916
theorem at40917 : job kept 40917 = true := by decide +kernel
theorem tested40917 : Done 40917 40918 := one at40917
theorem at40918 : job kept 40918 = true := by decide +kernel
theorem tested40918 : Done 40918 40919 := one at40918
theorem at40919 : job kept 40919 = true := by decide +kernel
theorem tested40919 : Done 40919 40920 := one at40919
theorem at40920 : job kept 40920 = true := by decide +kernel
theorem tested40920 : Done 40920 40921 := one at40920
theorem at40921p0 : part 40921 0 = true := by decide +kernel
theorem at40921p1 : part 40921 1 = true := by decide +kernel
theorem at40921p2 : part 40921 2 = true := by decide +kernel
theorem at40921p3 : part 40921 3 = true := by decide +kernel
theorem tested40921 : Done 40921 40922 := one (join at40921p0 at40921p1 at40921p2 at40921p3)
theorem at40922 : batch kept 40922 2 = true := by decide +kernel
theorem tested40922 : Done 40922 40924 := lane at40922
theorem at40924p0 : part 40924 0 = true := by decide +kernel
theorem at40924p1 : part 40924 1 = true := by decide +kernel
theorem at40924p2 : part 40924 2 = true := by decide +kernel
theorem at40924p3 : part 40924 3 = true := by decide +kernel
theorem tested40924 : Done 40924 40925 := one (join at40924p0 at40924p1 at40924p2 at40924p3)
theorem at40925 : job kept 40925 = true := by decide +kernel
theorem tested40925 : Done 40925 40926 := one at40925
theorem at40926 : job kept 40926 = true := by decide +kernel
theorem tested40926 : Done 40926 40927 := one at40926
theorem at40927 : batch kept 40927 2 = true := by decide +kernel
theorem tested40927 : Done 40927 40929 := lane at40927
theorem at40929p0 : part 40929 0 = true := by decide +kernel
theorem at40929p1 : part 40929 1 = true := by decide +kernel
theorem at40929p2 : part 40929 2 = true := by decide +kernel
theorem at40929p3 : part 40929 3 = true := by decide +kernel
theorem tested40929 : Done 40929 40930 := one (join at40929p0 at40929p1 at40929p2 at40929p3)
theorem at40930p0 : part 40930 0 = true := by decide +kernel
theorem at40930p1 : part 40930 1 = true := by decide +kernel
theorem at40930p2 : part 40930 2 = true := by decide +kernel
theorem at40930p3 : part 40930 3 = true := by decide +kernel
theorem tested40930 : Done 40930 40931 := one (join at40930p0 at40930p1 at40930p2 at40930p3)
theorem at40931 : job kept 40931 = true := by decide +kernel
theorem tested40931 : Done 40931 40932 := one at40931
theorem at40932 : job kept 40932 = true := by decide +kernel
theorem tested40932 : Done 40932 40933 := one at40932
theorem at40933 : batch kept 40933 2 = true := by decide +kernel
theorem tested40933 : Done 40933 40935 := lane at40933
theorem at40935 : job kept 40935 = true := by decide +kernel
theorem tested40935 : Done 40935 40936 := one at40935
theorem at40936p0 : part 40936 0 = true := by decide +kernel
theorem at40936p1 : part 40936 1 = true := by decide +kernel
theorem at40936p2 : part 40936 2 = true := by decide +kernel
theorem at40936p3 : part 40936 3 = true := by decide +kernel
theorem tested40936 : Done 40936 40937 := one (join at40936p0 at40936p1 at40936p2 at40936p3)
theorem at40937 : job kept 40937 = true := by decide +kernel
theorem tested40937 : Done 40937 40938 := one at40937
theorem at40938 : job kept 40938 = true := by decide +kernel
theorem tested40938 : Done 40938 40939 := one at40938
theorem at40939 : job kept 40939 = true := by decide +kernel
theorem tested40939 : Done 40939 40940 := one at40939
theorem at40940 : batch kept 40940 2 = true := by decide +kernel
theorem tested40940 : Done 40940 40942 := lane at40940
theorem at40942 : job kept 40942 = true := by decide +kernel
theorem tested40942 : Done 40942 40943 := one at40942
theorem at40943 : job kept 40943 = true := by decide +kernel
theorem tested40943 : Done 40943 40944 := one at40943
theorem at40944p0 : part 40944 0 = true := by decide +kernel
theorem at40944p1 : part 40944 1 = true := by decide +kernel
theorem at40944p2 : part 40944 2 = true := by decide +kernel
theorem at40944p3 : part 40944 3 = true := by decide +kernel
theorem tested40944 : Done 40944 40945 := one (join at40944p0 at40944p1 at40944p2 at40944p3)
theorem at40945p0 : part 40945 0 = true := by decide +kernel
theorem at40945p1 : part 40945 1 = true := by decide +kernel
theorem at40945p2 : part 40945 2 = true := by decide +kernel
theorem at40945p3 : part 40945 3 = true := by decide +kernel
theorem tested40945 : Done 40945 40946 := one (join at40945p0 at40945p1 at40945p2 at40945p3)
theorem at40946 : batch kept 40946 2 = true := by decide +kernel
theorem tested40946 : Done 40946 40948 := lane at40946
theorem at40948 : job kept 40948 = true := by decide +kernel
theorem tested40948 : Done 40948 40949 := one at40948
theorem at40949 : job kept 40949 = true := by decide +kernel
theorem tested40949 : Done 40949 40950 := one at40949
theorem at40950 : job kept 40950 = true := by decide +kernel
theorem tested40950 : Done 40950 40951 := one at40950
theorem at40951 : job kept 40951 = true := by decide +kernel
theorem tested40951 : Done 40951 40952 := one at40951
theorem at40952 : job kept 40952 = true := by decide +kernel
theorem tested40952 : Done 40952 40953 := one at40952
theorem at40953 : job kept 40953 = true := by decide +kernel
theorem tested40953 : Done 40953 40954 := one at40953
theorem at40954p0 : part 40954 0 = true := by decide +kernel
theorem at40954p1 : part 40954 1 = true := by decide +kernel
theorem at40954p2 : part 40954 2 = true := by decide +kernel
theorem at40954p3 : part 40954 3 = true := by decide +kernel
theorem tested40954 : Done 40954 40955 := one (join at40954p0 at40954p1 at40954p2 at40954p3)
theorem at40955 : job kept 40955 = true := by decide +kernel
theorem tested40955 : Done 40955 40956 := one at40955
theorem at40956p0 : part 40956 0 = true := by decide +kernel
theorem at40956p1 : part 40956 1 = true := by decide +kernel
theorem at40956p2 : part 40956 2 = true := by decide +kernel
theorem at40956p3 : part 40956 3 = true := by decide +kernel
theorem tested40956 : Done 40956 40957 := one (join at40956p0 at40956p1 at40956p2 at40956p3)
theorem at40957 : batch kept 40957 2 = true := by decide +kernel
theorem tested40957 : Done 40957 40959 := lane at40957
theorem at40959 : job kept 40959 = true := by decide +kernel
theorem tested40959 : Done 40959 40960 := one at40959
theorem at40960p0 : part 40960 0 = true := by decide +kernel
theorem at40960p1 : part 40960 1 = true := by decide +kernel
theorem at40960p2 : part 40960 2 = true := by decide +kernel
theorem at40960p3 : part 40960 3 = true := by decide +kernel
theorem tested40960 : Done 40960 40961 := one (join at40960p0 at40960p1 at40960p2 at40960p3)
theorem at40961 : job kept 40961 = true := by decide +kernel
theorem tested40961 : Done 40961 40962 := one at40961
theorem at40962 : job kept 40962 = true := by decide +kernel
theorem tested40962 : Done 40962 40963 := one at40962
theorem at40963 : job kept 40963 = true := by decide +kernel
theorem tested40963 : Done 40963 40964 := one at40963
theorem at40964 : job kept 40964 = true := by decide +kernel
theorem tested40964 : Done 40964 40965 := one at40964
theorem at40965 : job kept 40965 = true := by decide +kernel
theorem tested40965 : Done 40965 40966 := one at40965
theorem at40966p0 : part 40966 0 = true := by decide +kernel
theorem at40966p1 : part 40966 1 = true := by decide +kernel
theorem at40966p2 : part 40966 2 = true := by decide +kernel
theorem at40966p3 : part 40966 3 = true := by decide +kernel
theorem tested40966 : Done 40966 40967 := one (join at40966p0 at40966p1 at40966p2 at40966p3)
theorem at40967 : batch kept 40967 2 = true := by decide +kernel
theorem tested40967 : Done 40967 40969 := lane at40967
theorem at40969p0 : part 40969 0 = true := by decide +kernel
theorem at40969p1 : part 40969 1 = true := by decide +kernel
theorem at40969p2 : part 40969 2 = true := by decide +kernel
theorem at40969p3 : part 40969 3 = true := by decide +kernel
theorem tested40969 : Done 40969 40970 := one (join at40969p0 at40969p1 at40969p2 at40969p3)
theorem at40970 : batch kept 40970 2 = true := by decide +kernel
theorem tested40970 : Done 40970 40972 := lane at40970
theorem at40972p0 : part 40972 0 = true := by decide +kernel
theorem at40972p1 : part 40972 1 = true := by decide +kernel
theorem at40972p2 : part 40972 2 = true := by decide +kernel
theorem at40972p3 : part 40972 3 = true := by decide +kernel
theorem tested40972 : Done 40972 40973 := one (join at40972p0 at40972p1 at40972p2 at40972p3)
theorem at40973 : job kept 40973 = true := by decide +kernel
theorem tested40973 : Done 40973 40974 := one at40973
theorem at40974 : job kept 40974 = true := by decide +kernel
theorem tested40974 : Done 40974 40975 := one at40974
theorem at40975 : job kept 40975 = true := by decide +kernel
theorem tested40975 : Done 40975 40976 := one at40975
theorem at40976 : job kept 40976 = true := by decide +kernel
theorem tested40976 : Done 40976 40977 := one at40976
theorem at40977 : job kept 40977 = true := by decide +kernel
theorem tested40977 : Done 40977 40978 := one at40977
theorem at40978 : job kept 40978 = true := by decide +kernel
theorem tested40978 : Done 40978 40979 := one at40978
theorem at40979 : job kept 40979 = true := by decide +kernel
theorem tested40979 : Done 40979 40980 := one at40979
theorem at40980p0 : part 40980 0 = true := by decide +kernel
theorem at40980p1 : part 40980 1 = true := by decide +kernel
theorem at40980p2 : part 40980 2 = true := by decide +kernel
theorem at40980p3 : part 40980 3 = true := by decide +kernel
theorem tested40980 : Done 40980 40981 := one (join at40980p0 at40980p1 at40980p2 at40980p3)
theorem at40981 : job kept 40981 = true := by decide +kernel
theorem tested40981 : Done 40981 40982 := one at40981
theorem at40982 : batch kept 40982 2 = true := by decide +kernel
theorem tested40982 : Done 40982 40984 := lane at40982
theorem at40984p0 : part 40984 0 = true := by decide +kernel
theorem at40984p1 : part 40984 1 = true := by decide +kernel
theorem at40984p2 : part 40984 2 = true := by decide +kernel
theorem at40984p3 : part 40984 3 = true := by decide +kernel
theorem tested40984 : Done 40984 40985 := one (join at40984p0 at40984p1 at40984p2 at40984p3)
theorem at40985 : job kept 40985 = true := by decide +kernel
theorem tested40985 : Done 40985 40986 := one at40985
theorem at40986 : job kept 40986 = true := by decide +kernel
theorem tested40986 : Done 40986 40987 := one at40986
theorem at40987 : job kept 40987 = true := by decide +kernel
theorem tested40987 : Done 40987 40988 := one at40987
theorem at40988 : batch kept 40988 2 = true := by decide +kernel
theorem tested40988 : Done 40988 40990 := lane at40988
theorem at40990 : job kept 40990 = true := by decide +kernel
theorem tested40990 : Done 40990 40991 := one at40990
theorem at40991 : job kept 40991 = true := by decide +kernel
theorem tested40991 : Done 40991 40992 := one at40991
theorem at40992 : job kept 40992 = true := by decide +kernel
theorem tested40992 : Done 40992 40993 := one at40992
theorem at40993p0 : part 40993 0 = true := by decide +kernel
theorem at40993p1 : part 40993 1 = true := by decide +kernel
theorem at40993p2 : part 40993 2 = true := by decide +kernel
theorem at40993p3 : part 40993 3 = true := by decide +kernel
theorem tested40993 : Done 40993 40994 := one (join at40993p0 at40993p1 at40993p2 at40993p3)
theorem at40994 : batch kept 40994 2 = true := by decide +kernel
theorem tested40994 : Done 40994 40996 := lane at40994
theorem at40996p0 : part 40996 0 = true := by decide +kernel
theorem at40996p1 : part 40996 1 = true := by decide +kernel
theorem at40996p2 : part 40996 2 = true := by decide +kernel
theorem at40996p3 : part 40996 3 = true := by decide +kernel
theorem tested40996 : Done 40996 40997 := one (join at40996p0 at40996p1 at40996p2 at40996p3)
theorem at40997 : batch kept 40997 2 = true := by decide +kernel
theorem tested40997 : Done 40997 40999 := lane at40997
theorem at40999 : job kept 40999 = true := by decide +kernel
theorem tested40999 : Done 40999 41000 := one at40999
theorem at41000 : job kept 41000 = true := by decide +kernel
theorem tested41000 : Done 41000 41001 := one at41000
theorem at41001p0 : part 41001 0 = true := by decide +kernel
theorem at41001p1 : part 41001 1 = true := by decide +kernel
theorem at41001p2 : part 41001 2 = true := by decide +kernel
theorem at41001p3 : part 41001 3 = true := by decide +kernel
theorem tested41001 : Done 41001 41002 := one (join at41001p0 at41001p1 at41001p2 at41001p3)

theorem page40805 : Done 40805 41002 :=
  (pair (pair (pair (pair (pair (pair (pair tested40805 tested40806) (pair tested40807 (pair tested40809 tested40810))) (pair (pair tested40811 (pair tested40812 tested40813)) (pair tested40815 (pair tested40816 tested40817)))) (pair (pair (pair tested40818 tested40819) (pair tested40820 (pair tested40821 tested40822))) (pair (pair tested40823 (pair tested40824 tested40825)) (pair tested40826 (pair tested40828 tested40829))))) (pair (pair (pair (pair tested40830 tested40831) (pair tested40832 (pair tested40833 tested40834))) (pair (pair tested40835 (pair tested40836 tested40837)) (pair tested40838 (pair tested40839 tested40840)))) (pair (pair (pair tested40841 tested40842) (pair tested40843 (pair tested40844 tested40845))) (pair (pair tested40846 (pair tested40847 tested40848)) (pair tested40849 (pair tested40850 tested40851)))))) (pair (pair (pair (pair (pair tested40852 tested40853) (pair tested40854 (pair tested40855 tested40856))) (pair (pair tested40857 (pair tested40858 tested40859)) (pair tested40860 (pair tested40861 tested40862)))) (pair (pair (pair tested40864 tested40865) (pair tested40866 (pair tested40867 tested40868))) (pair (pair tested40869 (pair tested40870 tested40871)) (pair tested40872 (pair tested40873 tested40874))))) (pair (pair (pair (pair tested40875 tested40876) (pair tested40877 (pair tested40879 tested40880))) (pair (pair tested40881 (pair tested40882 tested40883)) (pair tested40884 (pair tested40885 tested40886)))) (pair (pair (pair tested40888 tested40889) (pair tested40890 (pair tested40891 tested40892))) (pair (pair tested40894 (pair tested40895 tested40896)) (pair tested40897 (pair tested40898 tested40900))))))) (pair (pair (pair (pair (pair (pair tested40901 tested40902) (pair tested40903 (pair tested40904 tested40905))) (pair (pair tested40906 (pair tested40907 tested40909)) (pair tested40910 (pair tested40911 tested40912)))) (pair (pair (pair tested40913 tested40914) (pair tested40915 (pair tested40916 tested40917))) (pair (pair tested40918 (pair tested40919 tested40920)) (pair tested40921 (pair tested40922 tested40924))))) (pair (pair (pair (pair tested40925 tested40926) (pair tested40927 (pair tested40929 tested40930))) (pair (pair tested40931 (pair tested40932 tested40933)) (pair tested40935 (pair tested40936 tested40937)))) (pair (pair (pair tested40938 tested40939) (pair tested40940 (pair tested40942 tested40943))) (pair (pair tested40944 (pair tested40945 tested40946)) (pair tested40948 (pair tested40949 tested40950)))))) (pair (pair (pair (pair (pair tested40951 tested40952) (pair tested40953 (pair tested40954 tested40955))) (pair (pair tested40956 (pair tested40957 tested40959)) (pair tested40960 (pair tested40961 tested40962)))) (pair (pair (pair tested40963 tested40964) (pair tested40965 (pair tested40966 tested40967))) (pair (pair tested40969 (pair tested40970 tested40972)) (pair tested40973 (pair tested40974 tested40975))))) (pair (pair (pair (pair tested40976 tested40977) (pair tested40978 (pair tested40979 tested40980))) (pair (pair tested40981 (pair tested40982 tested40984)) (pair tested40985 (pair tested40986 tested40987)))) (pair (pair (pair tested40988 tested40990) (pair tested40991 (pair tested40992 tested40993))) (pair (pair tested40994 (pair tested40996 tested40997)) (pair tested40999 (pair tested41000 tested41001))))))))

end A366724.Junco
#print axioms A366724.Junco.page40805
