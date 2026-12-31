import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at49787 : batch kept 49787 2 = true := by decide +kernel
theorem tested49787 : Done 49787 49789 := lane at49787
theorem at49789 : job kept 49789 = true := by decide +kernel
theorem tested49789 : Done 49789 49790 := one at49789
theorem at49790 : batch kept 49790 2 = true := by decide +kernel
theorem tested49790 : Done 49790 49792 := lane at49790
theorem at49792p0 : part 49792 0 = true := by decide +kernel
theorem at49792p1 : part 49792 1 = true := by decide +kernel
theorem at49792p2 : part 49792 2 = true := by decide +kernel
theorem at49792p3 : part 49792 3 = true := by decide +kernel
theorem tested49792 : Done 49792 49793 := one (join at49792p0 at49792p1 at49792p2 at49792p3)
theorem at49793 : job kept 49793 = true := by decide +kernel
theorem tested49793 : Done 49793 49794 := one at49793
theorem at49794 : job kept 49794 = true := by decide +kernel
theorem tested49794 : Done 49794 49795 := one at49794
theorem at49795 : job kept 49795 = true := by decide +kernel
theorem tested49795 : Done 49795 49796 := one at49795
theorem at49796 : batch kept 49796 2 = true := by decide +kernel
theorem tested49796 : Done 49796 49798 := lane at49796
theorem at49798 : job kept 49798 = true := by decide +kernel
theorem tested49798 : Done 49798 49799 := one at49798
theorem at49799 : job kept 49799 = true := by decide +kernel
theorem tested49799 : Done 49799 49800 := one at49799
theorem at49800 : job kept 49800 = true := by decide +kernel
theorem tested49800 : Done 49800 49801 := one at49800
theorem at49801p0 : part 49801 0 = true := by decide +kernel
theorem at49801p1 : part 49801 1 = true := by decide +kernel
theorem at49801p2 : part 49801 2 = true := by decide +kernel
theorem at49801p3 : part 49801 3 = true := by decide +kernel
theorem tested49801 : Done 49801 49802 := one (join at49801p0 at49801p1 at49801p2 at49801p3)
theorem at49802 : batch kept 49802 2 = true := by decide +kernel
theorem tested49802 : Done 49802 49804 := lane at49802
theorem at49804p0 : part 49804 0 = true := by decide +kernel
theorem at49804p1 : part 49804 1 = true := by decide +kernel
theorem at49804p2 : part 49804 2 = true := by decide +kernel
theorem at49804p3 : part 49804 3 = true := by decide +kernel
theorem tested49804 : Done 49804 49805 := one (join at49804p0 at49804p1 at49804p2 at49804p3)
theorem at49805 : job kept 49805 = true := by decide +kernel
theorem tested49805 : Done 49805 49806 := one at49805
theorem at49806 : job kept 49806 = true := by decide +kernel
theorem tested49806 : Done 49806 49807 := one at49806
theorem at49807 : job kept 49807 = true := by decide +kernel
theorem tested49807 : Done 49807 49808 := one at49807
theorem at49808 : job kept 49808 = true := by decide +kernel
theorem tested49808 : Done 49808 49809 := one at49808
theorem at49809 : job kept 49809 = true := by decide +kernel
theorem tested49809 : Done 49809 49810 := one at49809
theorem at49810 : job kept 49810 = true := by decide +kernel
theorem tested49810 : Done 49810 49811 := one at49810
theorem at49811 : job kept 49811 = true := by decide +kernel
theorem tested49811 : Done 49811 49812 := one at49811
theorem at49812 : job kept 49812 = true := by decide +kernel
theorem tested49812 : Done 49812 49813 := one at49812
theorem at49813 : job kept 49813 = true := by decide +kernel
theorem tested49813 : Done 49813 49814 := one at49813
theorem at49814 : batch kept 49814 2 = true := by decide +kernel
theorem tested49814 : Done 49814 49816 := lane at49814
theorem at49816p0 : part 49816 0 = true := by decide +kernel
theorem at49816p1 : part 49816 1 = true := by decide +kernel
theorem at49816p2 : part 49816 2 = true := by decide +kernel
theorem at49816p3 : part 49816 3 = true := by decide +kernel
theorem tested49816 : Done 49816 49817 := one (join at49816p0 at49816p1 at49816p2 at49816p3)
theorem at49817 : job kept 49817 = true := by decide +kernel
theorem tested49817 : Done 49817 49818 := one at49817
theorem at49818 : job kept 49818 = true := by decide +kernel
theorem tested49818 : Done 49818 49819 := one at49818
theorem at49819 : job kept 49819 = true := by decide +kernel
theorem tested49819 : Done 49819 49820 := one at49819
theorem at49820 : job kept 49820 = true := by decide +kernel
theorem tested49820 : Done 49820 49821 := one at49820
theorem at49821 : job kept 49821 = true := by decide +kernel
theorem tested49821 : Done 49821 49822 := one at49821
theorem at49822 : job kept 49822 = true := by decide +kernel
theorem tested49822 : Done 49822 49823 := one at49822
theorem at49823 : job kept 49823 = true := by decide +kernel
theorem tested49823 : Done 49823 49824 := one at49823
theorem at49824 : job kept 49824 = true := by decide +kernel
theorem tested49824 : Done 49824 49825 := one at49824
theorem at49825p0 : part 49825 0 = true := by decide +kernel
theorem at49825p1 : part 49825 1 = true := by decide +kernel
theorem at49825p2 : part 49825 2 = true := by decide +kernel
theorem at49825p3 : part 49825 3 = true := by decide +kernel
theorem tested49825 : Done 49825 49826 := one (join at49825p0 at49825p1 at49825p2 at49825p3)
theorem at49826 : batch kept 49826 2 = true := by decide +kernel
theorem tested49826 : Done 49826 49828 := lane at49826
theorem at49828p0 : part 49828 0 = true := by decide +kernel
theorem at49828p1 : part 49828 1 = true := by decide +kernel
theorem at49828p2 : part 49828 2 = true := by decide +kernel
theorem at49828p3 : part 49828 3 = true := by decide +kernel
theorem tested49828 : Done 49828 49829 := one (join at49828p0 at49828p1 at49828p2 at49828p3)
theorem at49829 : job kept 49829 = true := by decide +kernel
theorem tested49829 : Done 49829 49830 := one at49829
theorem at49830 : job kept 49830 = true := by decide +kernel
theorem tested49830 : Done 49830 49831 := one at49830
theorem at49831 : job kept 49831 = true := by decide +kernel
theorem tested49831 : Done 49831 49832 := one at49831
theorem at49832 : job kept 49832 = true := by decide +kernel
theorem tested49832 : Done 49832 49833 := one at49832
theorem at49833 : job kept 49833 = true := by decide +kernel
theorem tested49833 : Done 49833 49834 := one at49833
theorem at49834p0 : part 49834 0 = true := by decide +kernel
theorem at49834p1 : part 49834 1 = true := by decide +kernel
theorem at49834p2 : part 49834 2 = true := by decide +kernel
theorem at49834p3 : part 49834 3 = true := by decide +kernel
theorem tested49834 : Done 49834 49835 := one (join at49834p0 at49834p1 at49834p2 at49834p3)
theorem at49835 : job kept 49835 = true := by decide +kernel
theorem tested49835 : Done 49835 49836 := one at49835
theorem at49836 : job kept 49836 = true := by decide +kernel
theorem tested49836 : Done 49836 49837 := one at49836
theorem at49837 : batch kept 49837 2 = true := by decide +kernel
theorem tested49837 : Done 49837 49839 := lane at49837
theorem at49839 : job kept 49839 = true := by decide +kernel
theorem tested49839 : Done 49839 49840 := one at49839
theorem at49840p0 : part 49840 0 = true := by decide +kernel
theorem at49840p1 : part 49840 1 = true := by decide +kernel
theorem at49840p2 : part 49840 2 = true := by decide +kernel
theorem at49840p3 : part 49840 3 = true := by decide +kernel
theorem tested49840 : Done 49840 49841 := one (join at49840p0 at49840p1 at49840p2 at49840p3)
theorem at49841 : job kept 49841 = true := by decide +kernel
theorem tested49841 : Done 49841 49842 := one at49841
theorem at49842 : job kept 49842 = true := by decide +kernel
theorem tested49842 : Done 49842 49843 := one at49842
theorem at49843 : job kept 49843 = true := by decide +kernel
theorem tested49843 : Done 49843 49844 := one at49843
theorem at49844 : batch kept 49844 2 = true := by decide +kernel
theorem tested49844 : Done 49844 49846 := lane at49844
theorem at49846p0 : part 49846 0 = true := by decide +kernel
theorem at49846p1 : part 49846 1 = true := by decide +kernel
theorem at49846p2 : part 49846 2 = true := by decide +kernel
theorem at49846p3 : part 49846 3 = true := by decide +kernel
theorem tested49846 : Done 49846 49847 := one (join at49846p0 at49846p1 at49846p2 at49846p3)
theorem at49847 : job kept 49847 = true := by decide +kernel
theorem tested49847 : Done 49847 49848 := one at49847
theorem at49848 : job kept 49848 = true := by decide +kernel
theorem tested49848 : Done 49848 49849 := one at49848
theorem at49849p0 : part 49849 0 = true := by decide +kernel
theorem at49849p1 : part 49849 1 = true := by decide +kernel
theorem at49849p2 : part 49849 2 = true := by decide +kernel
theorem at49849p3 : part 49849 3 = true := by decide +kernel
theorem tested49849 : Done 49849 49850 := one (join at49849p0 at49849p1 at49849p2 at49849p3)
theorem at49850 : batch kept 49850 2 = true := by decide +kernel
theorem tested49850 : Done 49850 49852 := lane at49850
theorem at49852 : job kept 49852 = true := by decide +kernel
theorem tested49852 : Done 49852 49853 := one at49852
theorem at49853 : job kept 49853 = true := by decide +kernel
theorem tested49853 : Done 49853 49854 := one at49853
theorem at49854 : job kept 49854 = true := by decide +kernel
theorem tested49854 : Done 49854 49855 := one at49854
theorem at49855 : job kept 49855 = true := by decide +kernel
theorem tested49855 : Done 49855 49856 := one at49855
theorem at49856 : job kept 49856 = true := by decide +kernel
theorem tested49856 : Done 49856 49857 := one at49856
theorem at49857 : job kept 49857 = true := by decide +kernel
theorem tested49857 : Done 49857 49858 := one at49857
theorem at49858 : job kept 49858 = true := by decide +kernel
theorem tested49858 : Done 49858 49859 := one at49858
theorem at49859 : job kept 49859 = true := by decide +kernel
theorem tested49859 : Done 49859 49860 := one at49859
theorem at49860 : job kept 49860 = true := by decide +kernel
theorem tested49860 : Done 49860 49861 := one at49860
theorem at49861 : job kept 49861 = true := by decide +kernel
theorem tested49861 : Done 49861 49862 := one at49861
theorem at49862 : batch kept 49862 2 = true := by decide +kernel
theorem tested49862 : Done 49862 49864 := lane at49862
theorem at49864p0 : part 49864 0 = true := by decide +kernel
theorem at49864p1 : part 49864 1 = true := by decide +kernel
theorem at49864p2 : part 49864 2 = true := by decide +kernel
theorem at49864p3 : part 49864 3 = true := by decide +kernel
theorem tested49864 : Done 49864 49865 := one (join at49864p0 at49864p1 at49864p2 at49864p3)
theorem at49865 : job kept 49865 = true := by decide +kernel
theorem tested49865 : Done 49865 49866 := one at49865
theorem at49866 : job kept 49866 = true := by decide +kernel
theorem tested49866 : Done 49866 49867 := one at49866
theorem at49867 : job kept 49867 = true := by decide +kernel
theorem tested49867 : Done 49867 49868 := one at49867
theorem at49868 : job kept 49868 = true := by decide +kernel
theorem tested49868 : Done 49868 49869 := one at49868
theorem at49869 : job kept 49869 = true := by decide +kernel
theorem tested49869 : Done 49869 49870 := one at49869
theorem at49870p0 : part 49870 0 = true := by decide +kernel
theorem at49870p1 : part 49870 1 = true := by decide +kernel
theorem at49870p2 : part 49870 2 = true := by decide +kernel
theorem at49870p3 : part 49870 3 = true := by decide +kernel
theorem tested49870 : Done 49870 49871 := one (join at49870p0 at49870p1 at49870p2 at49870p3)
theorem at49871 : batch kept 49871 2 = true := by decide +kernel
theorem tested49871 : Done 49871 49873 := lane at49871
theorem at49873 : job kept 49873 = true := by decide +kernel
theorem tested49873 : Done 49873 49874 := one at49873
theorem at49874 : batch kept 49874 2 = true := by decide +kernel
theorem tested49874 : Done 49874 49876 := lane at49874
theorem at49876p0 : part 49876 0 = true := by decide +kernel
theorem at49876p1 : part 49876 1 = true := by decide +kernel
theorem at49876p2 : part 49876 2 = true := by decide +kernel
theorem at49876p3 : part 49876 3 = true := by decide +kernel
theorem tested49876 : Done 49876 49877 := one (join at49876p0 at49876p1 at49876p2 at49876p3)
theorem at49877 : batch kept 49877 2 = true := by decide +kernel
theorem tested49877 : Done 49877 49879 := lane at49877
theorem at49879 : job kept 49879 = true := by decide +kernel
theorem tested49879 : Done 49879 49880 := one at49879
theorem at49880 : job kept 49880 = true := by decide +kernel
theorem tested49880 : Done 49880 49881 := one at49880
theorem at49881p0 : part 49881 0 = true := by decide +kernel
theorem at49881p1 : part 49881 1 = true := by decide +kernel
theorem at49881p2 : part 49881 2 = true := by decide +kernel
theorem at49881p3 : part 49881 3 = true := by decide +kernel
theorem tested49881 : Done 49881 49882 := one (join at49881p0 at49881p1 at49881p2 at49881p3)
theorem at49882 : job kept 49882 = true := by decide +kernel
theorem tested49882 : Done 49882 49883 := one at49882
theorem at49883 : job kept 49883 = true := by decide +kernel
theorem tested49883 : Done 49883 49884 := one at49883
theorem at49884p0 : part 49884 0 = true := by decide +kernel
theorem at49884p1 : part 49884 1 = true := by decide +kernel
theorem at49884p2 : part 49884 2 = true := by decide +kernel
theorem at49884p3 : part 49884 3 = true := by decide +kernel
theorem tested49884 : Done 49884 49885 := one (join at49884p0 at49884p1 at49884p2 at49884p3)
theorem at49885 : job kept 49885 = true := by decide +kernel
theorem tested49885 : Done 49885 49886 := one at49885
theorem at49886 : batch kept 49886 2 = true := by decide +kernel
theorem tested49886 : Done 49886 49888 := lane at49886
theorem at49888p0 : part 49888 0 = true := by decide +kernel
theorem at49888p1 : part 49888 1 = true := by decide +kernel
theorem at49888p2 : part 49888 2 = true := by decide +kernel
theorem at49888p3 : part 49888 3 = true := by decide +kernel
theorem tested49888 : Done 49888 49889 := one (join at49888p0 at49888p1 at49888p2 at49888p3)
theorem at49889 : job kept 49889 = true := by decide +kernel
theorem tested49889 : Done 49889 49890 := one at49889
theorem at49890 : job kept 49890 = true := by decide +kernel
theorem tested49890 : Done 49890 49891 := one at49890
theorem at49891 : job kept 49891 = true := by decide +kernel
theorem tested49891 : Done 49891 49892 := one at49891
theorem at49892 : batch kept 49892 2 = true := by decide +kernel
theorem tested49892 : Done 49892 49894 := lane at49892
theorem at49894 : job kept 49894 = true := by decide +kernel
theorem tested49894 : Done 49894 49895 := one at49894
theorem at49895 : job kept 49895 = true := by decide +kernel
theorem tested49895 : Done 49895 49896 := one at49895
theorem at49896 : job kept 49896 = true := by decide +kernel
theorem tested49896 : Done 49896 49897 := one at49896
theorem at49897p0 : part 49897 0 = true := by decide +kernel
theorem at49897p1 : part 49897 1 = true := by decide +kernel
theorem at49897p2 : part 49897 2 = true := by decide +kernel
theorem at49897p3 : part 49897 3 = true := by decide +kernel
theorem tested49897 : Done 49897 49898 := one (join at49897p0 at49897p1 at49897p2 at49897p3)
theorem at49898 : batch kept 49898 2 = true := by decide +kernel
theorem tested49898 : Done 49898 49900 := lane at49898
theorem at49900p0 : part 49900 0 = true := by decide +kernel
theorem at49900p1 : part 49900 1 = true := by decide +kernel
theorem at49900p2 : part 49900 2 = true := by decide +kernel
theorem at49900p3 : part 49900 3 = true := by decide +kernel
theorem tested49900 : Done 49900 49901 := one (join at49900p0 at49900p1 at49900p2 at49900p3)
theorem at49901 : job kept 49901 = true := by decide +kernel
theorem tested49901 : Done 49901 49902 := one at49901
theorem at49902 : job kept 49902 = true := by decide +kernel
theorem tested49902 : Done 49902 49903 := one at49902
theorem at49903 : job kept 49903 = true := by decide +kernel
theorem tested49903 : Done 49903 49904 := one at49903
theorem at49904 : job kept 49904 = true := by decide +kernel
theorem tested49904 : Done 49904 49905 := one at49904
theorem at49905p0 : part 49905 0 = true := by decide +kernel
theorem at49905p1 : part 49905 1 = true := by decide +kernel
theorem at49905p2 : part 49905 2 = true := by decide +kernel
theorem at49905p3 : part 49905 3 = true := by decide +kernel
theorem tested49905 : Done 49905 49906 := one (join at49905p0 at49905p1 at49905p2 at49905p3)
theorem at49906 : job kept 49906 = true := by decide +kernel
theorem tested49906 : Done 49906 49907 := one at49906
theorem at49907 : batch kept 49907 2 = true := by decide +kernel
theorem tested49907 : Done 49907 49909 := lane at49907
theorem at49909 : job kept 49909 = true := by decide +kernel
theorem tested49909 : Done 49909 49910 := one at49909
theorem at49910 : job kept 49910 = true := by decide +kernel
theorem tested49910 : Done 49910 49911 := one at49910
theorem at49911 : job kept 49911 = true := by decide +kernel
theorem tested49911 : Done 49911 49912 := one at49911
theorem at49912p0 : part 49912 0 = true := by decide +kernel
theorem at49912p1 : part 49912 1 = true := by decide +kernel
theorem at49912p2 : part 49912 2 = true := by decide +kernel
theorem at49912p3 : part 49912 3 = true := by decide +kernel
theorem tested49912 : Done 49912 49913 := one (join at49912p0 at49912p1 at49912p2 at49912p3)
theorem at49913 : job kept 49913 = true := by decide +kernel
theorem tested49913 : Done 49913 49914 := one at49913
theorem at49914 : job kept 49914 = true := by decide +kernel
theorem tested49914 : Done 49914 49915 := one at49914
theorem at49915 : job kept 49915 = true := by decide +kernel
theorem tested49915 : Done 49915 49916 := one at49915
theorem at49916 : job kept 49916 = true := by decide +kernel
theorem tested49916 : Done 49916 49917 := one at49916
theorem at49917 : job kept 49917 = true := by decide +kernel
theorem tested49917 : Done 49917 49918 := one at49917
theorem at49918 : job kept 49918 = true := by decide +kernel
theorem tested49918 : Done 49918 49919 := one at49918
theorem at49919 : job kept 49919 = true := by decide +kernel
theorem tested49919 : Done 49919 49920 := one at49919
theorem at49920 : job kept 49920 = true := by decide +kernel
theorem tested49920 : Done 49920 49921 := one at49920
theorem at49921p0 : part 49921 0 = true := by decide +kernel
theorem at49921p1 : part 49921 1 = true := by decide +kernel
theorem at49921p2 : part 49921 2 = true := by decide +kernel
theorem at49921p3 : part 49921 3 = true := by decide +kernel
theorem tested49921 : Done 49921 49922 := one (join at49921p0 at49921p1 at49921p2 at49921p3)
theorem at49922 : batch kept 49922 2 = true := by decide +kernel
theorem tested49922 : Done 49922 49924 := lane at49922
theorem at49924p0 : part 49924 0 = true := by decide +kernel
theorem at49924p1 : part 49924 1 = true := by decide +kernel
theorem at49924p2 : part 49924 2 = true := by decide +kernel
theorem at49924p3 : part 49924 3 = true := by decide +kernel
theorem tested49924 : Done 49924 49925 := one (join at49924p0 at49924p1 at49924p2 at49924p3)
theorem at49925 : job kept 49925 = true := by decide +kernel
theorem tested49925 : Done 49925 49926 := one at49925
theorem at49926 : job kept 49926 = true := by decide +kernel
theorem tested49926 : Done 49926 49927 := one at49926
theorem at49927 : batch kept 49927 2 = true := by decide +kernel
theorem tested49927 : Done 49927 49929 := lane at49927
theorem at49929p0 : part 49929 0 = true := by decide +kernel
theorem at49929p1 : part 49929 1 = true := by decide +kernel
theorem at49929p2 : part 49929 2 = true := by decide +kernel
theorem at49929p3 : part 49929 3 = true := by decide +kernel
theorem tested49929 : Done 49929 49930 := one (join at49929p0 at49929p1 at49929p2 at49929p3)
theorem at49930p0 : part 49930 0 = true := by decide +kernel
theorem at49930p1 : part 49930 1 = true := by decide +kernel
theorem at49930p2 : part 49930 2 = true := by decide +kernel
theorem at49930p3 : part 49930 3 = true := by decide +kernel
theorem tested49930 : Done 49930 49931 := one (join at49930p0 at49930p1 at49930p2 at49930p3)
theorem at49931 : job kept 49931 = true := by decide +kernel
theorem tested49931 : Done 49931 49932 := one at49931
theorem at49932 : job kept 49932 = true := by decide +kernel
theorem tested49932 : Done 49932 49933 := one at49932
theorem at49933 : job kept 49933 = true := by decide +kernel
theorem tested49933 : Done 49933 49934 := one at49933
theorem at49934 : batch kept 49934 2 = true := by decide +kernel
theorem tested49934 : Done 49934 49936 := lane at49934
theorem at49936p0 : part 49936 0 = true := by decide +kernel
theorem at49936p1 : part 49936 1 = true := by decide +kernel
theorem at49936p2 : part 49936 2 = true := by decide +kernel
theorem at49936p3 : part 49936 3 = true := by decide +kernel
theorem tested49936 : Done 49936 49937 := one (join at49936p0 at49936p1 at49936p2 at49936p3)
theorem at49937 : job kept 49937 = true := by decide +kernel
theorem tested49937 : Done 49937 49938 := one at49937
theorem at49938 : job kept 49938 = true := by decide +kernel
theorem tested49938 : Done 49938 49939 := one at49938
theorem at49939 : job kept 49939 = true := by decide +kernel
theorem tested49939 : Done 49939 49940 := one at49939
theorem at49940 : job kept 49940 = true := by decide +kernel
theorem tested49940 : Done 49940 49941 := one at49940
theorem at49941 : job kept 49941 = true := by decide +kernel
theorem tested49941 : Done 49941 49942 := one at49941
theorem at49942 : job kept 49942 = true := by decide +kernel
theorem tested49942 : Done 49942 49943 := one at49942
theorem at49943 : job kept 49943 = true := by decide +kernel
theorem tested49943 : Done 49943 49944 := one at49943
theorem at49944p0 : part 49944 0 = true := by decide +kernel
theorem at49944p1 : part 49944 1 = true := by decide +kernel
theorem at49944p2 : part 49944 2 = true := by decide +kernel
theorem at49944p3 : part 49944 3 = true := by decide +kernel
theorem tested49944 : Done 49944 49945 := one (join at49944p0 at49944p1 at49944p2 at49944p3)
theorem at49945p0 : part 49945 0 = true := by decide +kernel
theorem at49945p1 : part 49945 1 = true := by decide +kernel
theorem at49945p2 : part 49945 2 = true := by decide +kernel
theorem at49945p3 : part 49945 3 = true := by decide +kernel
theorem tested49945 : Done 49945 49946 := one (join at49945p0 at49945p1 at49945p2 at49945p3)
theorem at49946 : job kept 49946 = true := by decide +kernel
theorem tested49946 : Done 49946 49947 := one at49946
theorem at49947 : job kept 49947 = true := by decide +kernel
theorem tested49947 : Done 49947 49948 := one at49947
theorem at49948 : job kept 49948 = true := by decide +kernel
theorem tested49948 : Done 49948 49949 := one at49948
theorem at49949 : batch kept 49949 2 = true := by decide +kernel
theorem tested49949 : Done 49949 49951 := lane at49949
theorem at49951 : job kept 49951 = true := by decide +kernel
theorem tested49951 : Done 49951 49952 := one at49951
theorem at49952 : job kept 49952 = true := by decide +kernel
theorem tested49952 : Done 49952 49953 := one at49952
theorem at49953 : job kept 49953 = true := by decide +kernel
theorem tested49953 : Done 49953 49954 := one at49953
theorem at49954p0 : part 49954 0 = true := by decide +kernel
theorem at49954p1 : part 49954 1 = true := by decide +kernel
theorem at49954p2 : part 49954 2 = true := by decide +kernel
theorem at49954p3 : part 49954 3 = true := by decide +kernel
theorem tested49954 : Done 49954 49955 := one (join at49954p0 at49954p1 at49954p2 at49954p3)
theorem at49955 : job kept 49955 = true := by decide +kernel
theorem tested49955 : Done 49955 49956 := one at49955
theorem at49956p0 : part 49956 0 = true := by decide +kernel
theorem at49956p1 : part 49956 1 = true := by decide +kernel
theorem at49956p2 : part 49956 2 = true := by decide +kernel
theorem at49956p3 : part 49956 3 = true := by decide +kernel
theorem tested49956 : Done 49956 49957 := one (join at49956p0 at49956p1 at49956p2 at49956p3)
theorem at49957 : batch kept 49957 2 = true := by decide +kernel
theorem tested49957 : Done 49957 49959 := lane at49957
theorem at49959 : job kept 49959 = true := by decide +kernel
theorem tested49959 : Done 49959 49960 := one at49959
theorem at49960p0 : part 49960 0 = true := by decide +kernel
theorem at49960p1 : part 49960 1 = true := by decide +kernel
theorem at49960p2 : part 49960 2 = true := by decide +kernel
theorem at49960p3 : part 49960 3 = true := by decide +kernel
theorem tested49960 : Done 49960 49961 := one (join at49960p0 at49960p1 at49960p2 at49960p3)
theorem at49961 : job kept 49961 = true := by decide +kernel
theorem tested49961 : Done 49961 49962 := one at49961
theorem at49962 : batch kept 49962 2 = true := by decide +kernel
theorem tested49962 : Done 49962 49964 := lane at49962
theorem at49964 : job kept 49964 = true := by decide +kernel
theorem tested49964 : Done 49964 49965 := one at49964
theorem at49965 : job kept 49965 = true := by decide +kernel
theorem tested49965 : Done 49965 49966 := one at49965
theorem at49966 : job kept 49966 = true := by decide +kernel
theorem tested49966 : Done 49966 49967 := one at49966
theorem at49967 : job kept 49967 = true := by decide +kernel
theorem tested49967 : Done 49967 49968 := one at49967
theorem at49968 : job kept 49968 = true := by decide +kernel
theorem tested49968 : Done 49968 49969 := one at49968
theorem at49969p0 : part 49969 0 = true := by decide +kernel
theorem at49969p1 : part 49969 1 = true := by decide +kernel
theorem at49969p2 : part 49969 2 = true := by decide +kernel
theorem at49969p3 : part 49969 3 = true := by decide +kernel
theorem tested49969 : Done 49969 49970 := one (join at49969p0 at49969p1 at49969p2 at49969p3)
theorem at49970 : batch kept 49970 2 = true := by decide +kernel
theorem tested49970 : Done 49970 49972 := lane at49970
theorem at49972p0 : part 49972 0 = true := by decide +kernel
theorem at49972p1 : part 49972 1 = true := by decide +kernel
theorem at49972p2 : part 49972 2 = true := by decide +kernel
theorem at49972p3 : part 49972 3 = true := by decide +kernel
theorem tested49972 : Done 49972 49973 := one (join at49972p0 at49972p1 at49972p2 at49972p3)
theorem at49973 : job kept 49973 = true := by decide +kernel
theorem tested49973 : Done 49973 49974 := one at49973
theorem at49974 : job kept 49974 = true := by decide +kernel
theorem tested49974 : Done 49974 49975 := one at49974
theorem at49975 : job kept 49975 = true := by decide +kernel
theorem tested49975 : Done 49975 49976 := one at49975
theorem at49976 : job kept 49976 = true := by decide +kernel
theorem tested49976 : Done 49976 49977 := one at49976
theorem at49977 : job kept 49977 = true := by decide +kernel
theorem tested49977 : Done 49977 49978 := one at49977
theorem at49978 : job kept 49978 = true := by decide +kernel
theorem tested49978 : Done 49978 49979 := one at49978
theorem at49979 : job kept 49979 = true := by decide +kernel
theorem tested49979 : Done 49979 49980 := one at49979
theorem at49980 : job kept 49980 = true := by decide +kernel
theorem tested49980 : Done 49980 49981 := one at49980
theorem at49981 : job kept 49981 = true := by decide +kernel
theorem tested49981 : Done 49981 49982 := one at49981
theorem at49982 : batch kept 49982 2 = true := by decide +kernel
theorem tested49982 : Done 49982 49984 := lane at49982
theorem at49984p0 : part 49984 0 = true := by decide +kernel
theorem at49984p1 : part 49984 1 = true := by decide +kernel
theorem at49984p2 : part 49984 2 = true := by decide +kernel
theorem at49984p3 : part 49984 3 = true := by decide +kernel
theorem tested49984 : Done 49984 49985 := one (join at49984p0 at49984p1 at49984p2 at49984p3)
theorem at49985 : job kept 49985 = true := by decide +kernel
theorem tested49985 : Done 49985 49986 := one at49985
theorem at49986 : job kept 49986 = true := by decide +kernel
theorem tested49986 : Done 49986 49987 := one at49986
theorem at49987 : batch kept 49987 2 = true := by decide +kernel
theorem tested49987 : Done 49987 49989 := lane at49987
theorem at49989 : job kept 49989 = true := by decide +kernel
theorem tested49989 : Done 49989 49990 := one at49989
theorem at49990 : job kept 49990 = true := by decide +kernel
theorem tested49990 : Done 49990 49991 := one at49990
theorem at49991 : job kept 49991 = true := by decide +kernel
theorem tested49991 : Done 49991 49992 := one at49991
theorem at49992 : job kept 49992 = true := by decide +kernel
theorem tested49992 : Done 49992 49993 := one at49992
theorem at49993p0 : part 49993 0 = true := by decide +kernel
theorem at49993p1 : part 49993 1 = true := by decide +kernel
theorem at49993p2 : part 49993 2 = true := by decide +kernel
theorem at49993p3 : part 49993 3 = true := by decide +kernel
theorem tested49993 : Done 49993 49994 := one (join at49993p0 at49993p1 at49993p2 at49993p3)
theorem at49994 : batch kept 49994 2 = true := by decide +kernel
theorem tested49994 : Done 49994 49996 := lane at49994
theorem at49996p0 : part 49996 0 = true := by decide +kernel
theorem at49996p1 : part 49996 1 = true := by decide +kernel
theorem at49996p2 : part 49996 2 = true := by decide +kernel
theorem at49996p3 : part 49996 3 = true := by decide +kernel
theorem tested49996 : Done 49996 49997 := one (join at49996p0 at49996p1 at49996p2 at49996p3)
theorem at49997 : batch kept 49997 2 = true := by decide +kernel
theorem tested49997 : Done 49997 49999 := lane at49997
theorem at49999 : job kept 49999 = true := by decide +kernel
theorem tested49999 : Done 49999 50000 := one at49999
theorem at50000 : job kept 50000 = true := by decide +kernel
theorem tested50000 : Done 50000 50001 := one at50000
theorem at50001p0 : part 50001 0 = true := by decide +kernel
theorem at50001p1 : part 50001 1 = true := by decide +kernel
theorem at50001p2 : part 50001 2 = true := by decide +kernel
theorem at50001p3 : part 50001 3 = true := by decide +kernel
theorem tested50001 : Done 50001 50002 := one (join at50001p0 at50001p1 at50001p2 at50001p3)
theorem at50002 : job kept 50002 = true := by decide +kernel
theorem tested50002 : Done 50002 50003 := one at50002
theorem at50003 : job kept 50003 = true := by decide +kernel
theorem tested50003 : Done 50003 50004 := one at50003
theorem at50004 : job kept 50004 = true := by decide +kernel
theorem tested50004 : Done 50004 50005 := one at50004
theorem at50005 : job kept 50005 = true := by decide +kernel
theorem tested50005 : Done 50005 50006 := one at50005
theorem at50006 : batch kept 50006 2 = true := by decide +kernel
theorem tested50006 : Done 50006 50008 := lane at50006
theorem at50008 : job kept 50008 = true := by decide +kernel
theorem tested50008 : Done 50008 50009 := one at50008
theorem at50009 : job kept 50009 = true := by decide +kernel
theorem tested50009 : Done 50009 50010 := one at50009
theorem at50010 : job kept 50010 = true := by decide +kernel
theorem tested50010 : Done 50010 50011 := one at50010

theorem page49787 : Done 49787 50011 :=
  (pair (pair (pair (pair (pair (pair (pair tested49787 (pair tested49789 tested49790)) (pair tested49792 (pair tested49793 tested49794))) (pair (pair tested49795 (pair tested49796 tested49798)) (pair tested49799 (pair tested49800 tested49801)))) (pair (pair (pair tested49802 (pair tested49804 tested49805)) (pair tested49806 (pair tested49807 tested49808))) (pair (pair tested49809 (pair tested49810 tested49811)) (pair tested49812 (pair tested49813 tested49814))))) (pair (pair (pair (pair tested49816 (pair tested49817 tested49818)) (pair tested49819 (pair tested49820 tested49821))) (pair (pair tested49822 (pair tested49823 tested49824)) (pair tested49825 (pair tested49826 tested49828)))) (pair (pair (pair tested49829 (pair tested49830 tested49831)) (pair tested49832 (pair tested49833 tested49834))) (pair (pair tested49835 (pair tested49836 tested49837)) (pair tested49839 (pair tested49840 tested49841)))))) (pair (pair (pair (pair (pair tested49842 (pair tested49843 tested49844)) (pair tested49846 (pair tested49847 tested49848))) (pair (pair tested49849 (pair tested49850 tested49852)) (pair tested49853 (pair tested49854 tested49855)))) (pair (pair (pair tested49856 (pair tested49857 tested49858)) (pair tested49859 (pair tested49860 tested49861))) (pair (pair tested49862 (pair tested49864 tested49865)) (pair tested49866 (pair tested49867 tested49868))))) (pair (pair (pair (pair tested49869 (pair tested49870 tested49871)) (pair tested49873 (pair tested49874 tested49876))) (pair (pair tested49877 (pair tested49879 tested49880)) (pair tested49881 (pair tested49882 tested49883)))) (pair (pair (pair tested49884 (pair tested49885 tested49886)) (pair tested49888 (pair tested49889 tested49890))) (pair (pair tested49891 (pair tested49892 tested49894)) (pair (pair tested49895 tested49896) (pair tested49897 tested49898))))))) (pair (pair (pair (pair (pair (pair tested49900 (pair tested49901 tested49902)) (pair tested49903 (pair tested49904 tested49905))) (pair (pair tested49906 (pair tested49907 tested49909)) (pair tested49910 (pair tested49911 tested49912)))) (pair (pair (pair tested49913 (pair tested49914 tested49915)) (pair tested49916 (pair tested49917 tested49918))) (pair (pair tested49919 (pair tested49920 tested49921)) (pair tested49922 (pair tested49924 tested49925))))) (pair (pair (pair (pair tested49926 (pair tested49927 tested49929)) (pair tested49930 (pair tested49931 tested49932))) (pair (pair tested49933 (pair tested49934 tested49936)) (pair tested49937 (pair tested49938 tested49939)))) (pair (pair (pair tested49940 (pair tested49941 tested49942)) (pair tested49943 (pair tested49944 tested49945))) (pair (pair tested49946 (pair tested49947 tested49948)) (pair (pair tested49949 tested49951) (pair tested49952 tested49953)))))) (pair (pair (pair (pair (pair tested49954 (pair tested49955 tested49956)) (pair tested49957 (pair tested49959 tested49960))) (pair (pair tested49961 (pair tested49962 tested49964)) (pair tested49965 (pair tested49966 tested49967)))) (pair (pair (pair tested49968 (pair tested49969 tested49970)) (pair tested49972 (pair tested49973 tested49974))) (pair (pair tested49975 (pair tested49976 tested49977)) (pair tested49978 (pair tested49979 tested49980))))) (pair (pair (pair (pair tested49981 (pair tested49982 tested49984)) (pair tested49985 (pair tested49986 tested49987))) (pair (pair tested49989 (pair tested49990 tested49991)) (pair tested49992 (pair tested49993 tested49994)))) (pair (pair (pair tested49996 (pair tested49997 tested49999)) (pair tested50000 (pair tested50001 tested50002))) (pair (pair tested50003 (pair tested50004 tested50005)) (pair (pair tested50006 tested50008) (pair tested50009 tested50010))))))))

end A366724.Junco
#print axioms A366724.Junco.page49787
