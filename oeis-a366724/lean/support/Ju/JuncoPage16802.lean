import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at16802 : batch kept 16802 2 = true := by decide +kernel
theorem tested16802 : Done 16802 16804 := lane at16802
theorem at16804p0 : part 16804 0 = true := by decide +kernel
theorem at16804p1 : part 16804 1 = true := by decide +kernel
theorem at16804p2 : part 16804 2 = true := by decide +kernel
theorem at16804p3 : part 16804 3 = true := by decide +kernel
theorem tested16804 : Done 16804 16805 := one (join at16804p0 at16804p1 at16804p2 at16804p3)
theorem at16805 : job kept 16805 = true := by decide +kernel
theorem tested16805 : Done 16805 16806 := one at16805
theorem at16806 : job kept 16806 = true := by decide +kernel
theorem tested16806 : Done 16806 16807 := one at16806
theorem at16807 : job kept 16807 = true := by decide +kernel
theorem tested16807 : Done 16807 16808 := one at16807
theorem at16808 : job kept 16808 = true := by decide +kernel
theorem tested16808 : Done 16808 16809 := one at16808
theorem at16809p0 : part 16809 0 = true := by decide +kernel
theorem at16809p1 : part 16809 1 = true := by decide +kernel
theorem at16809p2 : part 16809 2 = true := by decide +kernel
theorem at16809p3 : part 16809 3 = true := by decide +kernel
theorem tested16809 : Done 16809 16810 := one (join at16809p0 at16809p1 at16809p2 at16809p3)
theorem at16810 : job kept 16810 = true := by decide +kernel
theorem tested16810 : Done 16810 16811 := one at16810
theorem at16811 : job kept 16811 = true := by decide +kernel
theorem tested16811 : Done 16811 16812 := one at16811
theorem at16812 : job kept 16812 = true := by decide +kernel
theorem tested16812 : Done 16812 16813 := one at16812
theorem at16813 : job kept 16813 = true := by decide +kernel
theorem tested16813 : Done 16813 16814 := one at16813
theorem at16814 : job kept 16814 = true := by decide +kernel
theorem tested16814 : Done 16814 16815 := one at16814
theorem at16815 : job kept 16815 = true := by decide +kernel
theorem tested16815 : Done 16815 16816 := one at16815
theorem at16816p0 : part 16816 0 = true := by decide +kernel
theorem at16816p1 : part 16816 1 = true := by decide +kernel
theorem at16816p2 : part 16816 2 = true := by decide +kernel
theorem at16816p3 : part 16816 3 = true := by decide +kernel
theorem tested16816 : Done 16816 16817 := one (join at16816p0 at16816p1 at16816p2 at16816p3)
theorem at16817 : job kept 16817 = true := by decide +kernel
theorem tested16817 : Done 16817 16818 := one at16817
theorem at16818 : job kept 16818 = true := by decide +kernel
theorem tested16818 : Done 16818 16819 := one at16818
theorem at16819 : job kept 16819 = true := by decide +kernel
theorem tested16819 : Done 16819 16820 := one at16819
theorem at16820 : job kept 16820 = true := by decide +kernel
theorem tested16820 : Done 16820 16821 := one at16820
theorem at16821 : job kept 16821 = true := by decide +kernel
theorem tested16821 : Done 16821 16822 := one at16821
theorem at16822 : job kept 16822 = true := by decide +kernel
theorem tested16822 : Done 16822 16823 := one at16822
theorem at16823 : job kept 16823 = true := by decide +kernel
theorem tested16823 : Done 16823 16824 := one at16823
theorem at16824 : job kept 16824 = true := by decide +kernel
theorem tested16824 : Done 16824 16825 := one at16824
theorem at16825p0 : part 16825 0 = true := by decide +kernel
theorem at16825p1 : part 16825 1 = true := by decide +kernel
theorem at16825p2 : part 16825 2 = true := by decide +kernel
theorem at16825p3 : part 16825 3 = true := by decide +kernel
theorem tested16825 : Done 16825 16826 := one (join at16825p0 at16825p1 at16825p2 at16825p3)
theorem at16826 : job kept 16826 = true := by decide +kernel
theorem tested16826 : Done 16826 16827 := one at16826
theorem at16827 : job kept 16827 = true := by decide +kernel
theorem tested16827 : Done 16827 16828 := one at16827
theorem at16828 : job kept 16828 = true := by decide +kernel
theorem tested16828 : Done 16828 16829 := one at16828
theorem at16829 : job kept 16829 = true := by decide +kernel
theorem tested16829 : Done 16829 16830 := one at16829
theorem at16830 : job kept 16830 = true := by decide +kernel
theorem tested16830 : Done 16830 16831 := one at16830
theorem at16831 : job kept 16831 = true := by decide +kernel
theorem tested16831 : Done 16831 16832 := one at16831
theorem at16832 : job kept 16832 = true := by decide +kernel
theorem tested16832 : Done 16832 16833 := one at16832
theorem at16833 : job kept 16833 = true := by decide +kernel
theorem tested16833 : Done 16833 16834 := one at16833
theorem at16834p0 : part 16834 0 = true := by decide +kernel
theorem at16834p1 : part 16834 1 = true := by decide +kernel
theorem at16834p2 : part 16834 2 = true := by decide +kernel
theorem at16834p3 : part 16834 3 = true := by decide +kernel
theorem tested16834 : Done 16834 16835 := one (join at16834p0 at16834p1 at16834p2 at16834p3)
theorem at16835 : job kept 16835 = true := by decide +kernel
theorem tested16835 : Done 16835 16836 := one at16835
theorem at16836p0 : part 16836 0 = true := by decide +kernel
theorem at16836p1 : part 16836 1 = true := by decide +kernel
theorem at16836p2 : part 16836 2 = true := by decide +kernel
theorem at16836p3 : part 16836 3 = true := by decide +kernel
theorem tested16836 : Done 16836 16837 := one (join at16836p0 at16836p1 at16836p2 at16836p3)
theorem at16837 : job kept 16837 = true := by decide +kernel
theorem tested16837 : Done 16837 16838 := one at16837
theorem at16838 : batch kept 16838 2 = true := by decide +kernel
theorem tested16838 : Done 16838 16840 := lane at16838
theorem at16840p0 : part 16840 0 = true := by decide +kernel
theorem at16840p1 : part 16840 1 = true := by decide +kernel
theorem at16840p2 : part 16840 2 = true := by decide +kernel
theorem at16840p3 : part 16840 3 = true := by decide +kernel
theorem tested16840 : Done 16840 16841 := one (join at16840p0 at16840p1 at16840p2 at16840p3)
theorem at16841 : job kept 16841 = true := by decide +kernel
theorem tested16841 : Done 16841 16842 := one at16841
theorem at16842 : job kept 16842 = true := by decide +kernel
theorem tested16842 : Done 16842 16843 := one at16842
theorem at16843 : job kept 16843 = true := by decide +kernel
theorem tested16843 : Done 16843 16844 := one at16843
theorem at16844 : job kept 16844 = true := by decide +kernel
theorem tested16844 : Done 16844 16845 := one at16844
theorem at16845 : job kept 16845 = true := by decide +kernel
theorem tested16845 : Done 16845 16846 := one at16845
theorem at16846p0 : part 16846 0 = true := by decide +kernel
theorem at16846p1 : part 16846 1 = true := by decide +kernel
theorem at16846p2 : part 16846 2 = true := by decide +kernel
theorem at16846p3 : part 16846 3 = true := by decide +kernel
theorem tested16846 : Done 16846 16847 := one (join at16846p0 at16846p1 at16846p2 at16846p3)
theorem at16847 : job kept 16847 = true := by decide +kernel
theorem tested16847 : Done 16847 16848 := one at16847
theorem at16848 : job kept 16848 = true := by decide +kernel
theorem tested16848 : Done 16848 16849 := one at16848
theorem at16849p0 : part 16849 0 = true := by decide +kernel
theorem at16849p1 : part 16849 1 = true := by decide +kernel
theorem at16849p2 : part 16849 2 = true := by decide +kernel
theorem at16849p3 : part 16849 3 = true := by decide +kernel
theorem tested16849 : Done 16849 16850 := one (join at16849p0 at16849p1 at16849p2 at16849p3)
theorem at16850 : job kept 16850 = true := by decide +kernel
theorem tested16850 : Done 16850 16851 := one at16850
theorem at16851 : job kept 16851 = true := by decide +kernel
theorem tested16851 : Done 16851 16852 := one at16851
theorem at16852p0 : part 16852 0 = true := by decide +kernel
theorem at16852p1 : part 16852 1 = true := by decide +kernel
theorem at16852p2 : part 16852 2 = true := by decide +kernel
theorem at16852p3 : part 16852 3 = true := by decide +kernel
theorem tested16852 : Done 16852 16853 := one (join at16852p0 at16852p1 at16852p2 at16852p3)
theorem at16853 : job kept 16853 = true := by decide +kernel
theorem tested16853 : Done 16853 16854 := one at16853
theorem at16854 : job kept 16854 = true := by decide +kernel
theorem tested16854 : Done 16854 16855 := one at16854
theorem at16855 : job kept 16855 = true := by decide +kernel
theorem tested16855 : Done 16855 16856 := one at16855
theorem at16856 : job kept 16856 = true := by decide +kernel
theorem tested16856 : Done 16856 16857 := one at16856
theorem at16857p0 : part 16857 0 = true := by decide +kernel
theorem at16857p1 : part 16857 1 = true := by decide +kernel
theorem at16857p2 : part 16857 2 = true := by decide +kernel
theorem at16857p3 : part 16857 3 = true := by decide +kernel
theorem tested16857 : Done 16857 16858 := one (join at16857p0 at16857p1 at16857p2 at16857p3)
theorem at16858 : job kept 16858 = true := by decide +kernel
theorem tested16858 : Done 16858 16859 := one at16858
theorem at16859 : job kept 16859 = true := by decide +kernel
theorem tested16859 : Done 16859 16860 := one at16859
theorem at16860 : job kept 16860 = true := by decide +kernel
theorem tested16860 : Done 16860 16861 := one at16860
theorem at16861 : job kept 16861 = true := by decide +kernel
theorem tested16861 : Done 16861 16862 := one at16861
theorem at16862 : batch kept 16862 2 = true := by decide +kernel
theorem tested16862 : Done 16862 16864 := lane at16862
theorem at16864p0 : part 16864 0 = true := by decide +kernel
theorem at16864p1 : part 16864 1 = true := by decide +kernel
theorem at16864p2 : part 16864 2 = true := by decide +kernel
theorem at16864p3 : part 16864 3 = true := by decide +kernel
theorem tested16864 : Done 16864 16865 := one (join at16864p0 at16864p1 at16864p2 at16864p3)
theorem at16865 : job kept 16865 = true := by decide +kernel
theorem tested16865 : Done 16865 16866 := one at16865
theorem at16866 : job kept 16866 = true := by decide +kernel
theorem tested16866 : Done 16866 16867 := one at16866
theorem at16867 : batch kept 16867 2 = true := by decide +kernel
theorem tested16867 : Done 16867 16869 := lane at16867
theorem at16869 : job kept 16869 = true := by decide +kernel
theorem tested16869 : Done 16869 16870 := one at16869
theorem at16870 : job kept 16870 = true := by decide +kernel
theorem tested16870 : Done 16870 16871 := one at16870
theorem at16871 : job kept 16871 = true := by decide +kernel
theorem tested16871 : Done 16871 16872 := one at16871
theorem at16872 : job kept 16872 = true := by decide +kernel
theorem tested16872 : Done 16872 16873 := one at16872
theorem at16873p0 : part 16873 0 = true := by decide +kernel
theorem at16873p1 : part 16873 1 = true := by decide +kernel
theorem at16873p2 : part 16873 2 = true := by decide +kernel
theorem at16873p3 : part 16873 3 = true := by decide +kernel
theorem tested16873 : Done 16873 16874 := one (join at16873p0 at16873p1 at16873p2 at16873p3)
theorem at16874 : batch kept 16874 2 = true := by decide +kernel
theorem tested16874 : Done 16874 16876 := lane at16874
theorem at16876p0 : part 16876 0 = true := by decide +kernel
theorem at16876p1 : part 16876 1 = true := by decide +kernel
theorem at16876p2 : part 16876 2 = true := by decide +kernel
theorem at16876p3 : part 16876 3 = true := by decide +kernel
theorem tested16876 : Done 16876 16877 := one (join at16876p0 at16876p1 at16876p2 at16876p3)
theorem at16877 : job kept 16877 = true := by decide +kernel
theorem tested16877 : Done 16877 16878 := one at16877
theorem at16878 : job kept 16878 = true := by decide +kernel
theorem tested16878 : Done 16878 16879 := one at16878
theorem at16879 : job kept 16879 = true := by decide +kernel
theorem tested16879 : Done 16879 16880 := one at16879
theorem at16880 : job kept 16880 = true := by decide +kernel
theorem tested16880 : Done 16880 16881 := one at16880
theorem at16881p0 : part 16881 0 = true := by decide +kernel
theorem at16881p1 : part 16881 1 = true := by decide +kernel
theorem at16881p2 : part 16881 2 = true := by decide +kernel
theorem at16881p3 : part 16881 3 = true := by decide +kernel
theorem tested16881 : Done 16881 16882 := one (join at16881p0 at16881p1 at16881p2 at16881p3)
theorem at16882 : job kept 16882 = true := by decide +kernel
theorem tested16882 : Done 16882 16883 := one at16882
theorem at16883 : job kept 16883 = true := by decide +kernel
theorem tested16883 : Done 16883 16884 := one at16883
theorem at16884p0 : part 16884 0 = true := by decide +kernel
theorem at16884p1 : part 16884 1 = true := by decide +kernel
theorem at16884p2 : part 16884 2 = true := by decide +kernel
theorem at16884p3 : part 16884 3 = true := by decide +kernel
theorem tested16884 : Done 16884 16885 := one (join at16884p0 at16884p1 at16884p2 at16884p3)
theorem at16885 : job kept 16885 = true := by decide +kernel
theorem tested16885 : Done 16885 16886 := one at16885
theorem at16886 : batch kept 16886 2 = true := by decide +kernel
theorem tested16886 : Done 16886 16888 := lane at16886
theorem at16888 : job kept 16888 = true := by decide +kernel
theorem tested16888 : Done 16888 16889 := one at16888
theorem at16889 : job kept 16889 = true := by decide +kernel
theorem tested16889 : Done 16889 16890 := one at16889
theorem at16890 : job kept 16890 = true := by decide +kernel
theorem tested16890 : Done 16890 16891 := one at16890
theorem at16891 : job kept 16891 = true := by decide +kernel
theorem tested16891 : Done 16891 16892 := one at16891
theorem at16892 : job kept 16892 = true := by decide +kernel
theorem tested16892 : Done 16892 16893 := one at16892
theorem at16893 : job kept 16893 = true := by decide +kernel
theorem tested16893 : Done 16893 16894 := one at16893
theorem at16894p0 : part 16894 0 = true := by decide +kernel
theorem at16894p1 : part 16894 1 = true := by decide +kernel
theorem at16894p2 : part 16894 2 = true := by decide +kernel
theorem at16894p3 : part 16894 3 = true := by decide +kernel
theorem tested16894 : Done 16894 16895 := one (join at16894p0 at16894p1 at16894p2 at16894p3)
theorem at16895 : job kept 16895 = true := by decide +kernel
theorem tested16895 : Done 16895 16896 := one at16895
theorem at16896 : job kept 16896 = true := by decide +kernel
theorem tested16896 : Done 16896 16897 := one at16896
theorem at16897p0 : part 16897 0 = true := by decide +kernel
theorem at16897p1 : part 16897 1 = true := by decide +kernel
theorem at16897p2 : part 16897 2 = true := by decide +kernel
theorem at16897p3 : part 16897 3 = true := by decide +kernel
theorem tested16897 : Done 16897 16898 := one (join at16897p0 at16897p1 at16897p2 at16897p3)
theorem at16898 : job kept 16898 = true := by decide +kernel
theorem tested16898 : Done 16898 16899 := one at16898
theorem at16899 : job kept 16899 = true := by decide +kernel
theorem tested16899 : Done 16899 16900 := one at16899
theorem at16900p0 : part 16900 0 = true := by decide +kernel
theorem at16900p1 : part 16900 1 = true := by decide +kernel
theorem at16900p2 : part 16900 2 = true := by decide +kernel
theorem at16900p3 : part 16900 3 = true := by decide +kernel
theorem tested16900 : Done 16900 16901 := one (join at16900p0 at16900p1 at16900p2 at16900p3)
theorem at16901 : batch kept 16901 2 = true := by decide +kernel
theorem tested16901 : Done 16901 16903 := lane at16901
theorem at16903 : job kept 16903 = true := by decide +kernel
theorem tested16903 : Done 16903 16904 := one at16903
theorem at16904 : job kept 16904 = true := by decide +kernel
theorem tested16904 : Done 16904 16905 := one at16904
theorem at16905 : job kept 16905 = true := by decide +kernel
theorem tested16905 : Done 16905 16906 := one at16905
theorem at16906p0 : part 16906 0 = true := by decide +kernel
theorem at16906p1 : part 16906 1 = true := by decide +kernel
theorem at16906p2 : part 16906 2 = true := by decide +kernel
theorem at16906p3 : part 16906 3 = true := by decide +kernel
theorem tested16906 : Done 16906 16907 := one (join at16906p0 at16906p1 at16906p2 at16906p3)
theorem at16907 : job kept 16907 = true := by decide +kernel
theorem tested16907 : Done 16907 16908 := one at16907
theorem at16908 : job kept 16908 = true := by decide +kernel
theorem tested16908 : Done 16908 16909 := one at16908
theorem at16909 : job kept 16909 = true := by decide +kernel
theorem tested16909 : Done 16909 16910 := one at16909
theorem at16910 : job kept 16910 = true := by decide +kernel
theorem tested16910 : Done 16910 16911 := one at16910
theorem at16911 : job kept 16911 = true := by decide +kernel
theorem tested16911 : Done 16911 16912 := one at16911
theorem at16912 : job kept 16912 = true := by decide +kernel
theorem tested16912 : Done 16912 16913 := one at16912
theorem at16913 : job kept 16913 = true := by decide +kernel
theorem tested16913 : Done 16913 16914 := one at16913
theorem at16914 : job kept 16914 = true := by decide +kernel
theorem tested16914 : Done 16914 16915 := one at16914
theorem at16915 : job kept 16915 = true := by decide +kernel
theorem tested16915 : Done 16915 16916 := one at16915
theorem at16916 : job kept 16916 = true := by decide +kernel
theorem tested16916 : Done 16916 16917 := one at16916
theorem at16917 : job kept 16917 = true := by decide +kernel
theorem tested16917 : Done 16917 16918 := one at16917
theorem at16918 : job kept 16918 = true := by decide +kernel
theorem tested16918 : Done 16918 16919 := one at16918
theorem at16919 : job kept 16919 = true := by decide +kernel
theorem tested16919 : Done 16919 16920 := one at16919
theorem at16920p0 : part 16920 0 = true := by decide +kernel
theorem at16920p1 : part 16920 1 = true := by decide +kernel
theorem at16920p2 : part 16920 2 = true := by decide +kernel
theorem at16920p3 : part 16920 3 = true := by decide +kernel
theorem tested16920 : Done 16920 16921 := one (join at16920p0 at16920p1 at16920p2 at16920p3)
theorem at16921p0 : part 16921 0 = true := by decide +kernel
theorem at16921p1 : part 16921 1 = true := by decide +kernel
theorem at16921p2 : part 16921 2 = true := by decide +kernel
theorem at16921p3 : part 16921 3 = true := by decide +kernel
theorem tested16921 : Done 16921 16922 := one (join at16921p0 at16921p1 at16921p2 at16921p3)
theorem at16922 : batch kept 16922 2 = true := by decide +kernel
theorem tested16922 : Done 16922 16924 := lane at16922
theorem at16924p0 : part 16924 0 = true := by decide +kernel
theorem at16924p1 : part 16924 1 = true := by decide +kernel
theorem at16924p2 : part 16924 2 = true := by decide +kernel
theorem at16924p3 : part 16924 3 = true := by decide +kernel
theorem tested16924 : Done 16924 16925 := one (join at16924p0 at16924p1 at16924p2 at16924p3)
theorem at16925 : job kept 16925 = true := by decide +kernel
theorem tested16925 : Done 16925 16926 := one at16925
theorem at16926 : job kept 16926 = true := by decide +kernel
theorem tested16926 : Done 16926 16927 := one at16926
theorem at16927 : job kept 16927 = true := by decide +kernel
theorem tested16927 : Done 16927 16928 := one at16927
theorem at16928 : job kept 16928 = true := by decide +kernel
theorem tested16928 : Done 16928 16929 := one at16928
theorem at16929p0 : part 16929 0 = true := by decide +kernel
theorem at16929p1 : part 16929 1 = true := by decide +kernel
theorem at16929p2 : part 16929 2 = true := by decide +kernel
theorem at16929p3 : part 16929 3 = true := by decide +kernel
theorem tested16929 : Done 16929 16930 := one (join at16929p0 at16929p1 at16929p2 at16929p3)
theorem at16930 : job kept 16930 = true := by decide +kernel
theorem tested16930 : Done 16930 16931 := one at16930
theorem at16931 : job kept 16931 = true := by decide +kernel
theorem tested16931 : Done 16931 16932 := one at16931
theorem at16932 : job kept 16932 = true := by decide +kernel
theorem tested16932 : Done 16932 16933 := one at16932
theorem at16933 : job kept 16933 = true := by decide +kernel
theorem tested16933 : Done 16933 16934 := one at16933
theorem at16934 : job kept 16934 = true := by decide +kernel
theorem tested16934 : Done 16934 16935 := one at16934
theorem at16935 : job kept 16935 = true := by decide +kernel
theorem tested16935 : Done 16935 16936 := one at16935
theorem at16936p0 : part 16936 0 = true := by decide +kernel
theorem at16936p1 : part 16936 1 = true := by decide +kernel
theorem at16936p2 : part 16936 2 = true := by decide +kernel
theorem at16936p3 : part 16936 3 = true := by decide +kernel
theorem tested16936 : Done 16936 16937 := one (join at16936p0 at16936p1 at16936p2 at16936p3)
theorem at16937 : job kept 16937 = true := by decide +kernel
theorem tested16937 : Done 16937 16938 := one at16937
theorem at16938 : job kept 16938 = true := by decide +kernel
theorem tested16938 : Done 16938 16939 := one at16938
theorem at16939 : job kept 16939 = true := by decide +kernel
theorem tested16939 : Done 16939 16940 := one at16939
theorem at16940 : job kept 16940 = true := by decide +kernel
theorem tested16940 : Done 16940 16941 := one at16940
theorem at16941 : job kept 16941 = true := by decide +kernel
theorem tested16941 : Done 16941 16942 := one at16941
theorem at16942 : job kept 16942 = true := by decide +kernel
theorem tested16942 : Done 16942 16943 := one at16942
theorem at16943 : job kept 16943 = true := by decide +kernel
theorem tested16943 : Done 16943 16944 := one at16943
theorem at16944p0 : part 16944 0 = true := by decide +kernel
theorem at16944p1 : part 16944 1 = true := by decide +kernel
theorem at16944p2 : part 16944 2 = true := by decide +kernel
theorem at16944p3 : part 16944 3 = true := by decide +kernel
theorem tested16944 : Done 16944 16945 := one (join at16944p0 at16944p1 at16944p2 at16944p3)
theorem at16945p0 : part 16945 0 = true := by decide +kernel
theorem at16945p1 : part 16945 1 = true := by decide +kernel
theorem at16945p2 : part 16945 2 = true := by decide +kernel
theorem at16945p3 : part 16945 3 = true := by decide +kernel
theorem tested16945 : Done 16945 16946 := one (join at16945p0 at16945p1 at16945p2 at16945p3)
theorem at16946 : batch kept 16946 2 = true := by decide +kernel
theorem tested16946 : Done 16946 16948 := lane at16946
theorem at16948p0 : part 16948 0 = true := by decide +kernel
theorem at16948p1 : part 16948 1 = true := by decide +kernel
theorem at16948p2 : part 16948 2 = true := by decide +kernel
theorem at16948p3 : part 16948 3 = true := by decide +kernel
theorem tested16948 : Done 16948 16949 := one (join at16948p0 at16948p1 at16948p2 at16948p3)
theorem at16949 : job kept 16949 = true := by decide +kernel
theorem tested16949 : Done 16949 16950 := one at16949
theorem at16950 : job kept 16950 = true := by decide +kernel
theorem tested16950 : Done 16950 16951 := one at16950
theorem at16951 : job kept 16951 = true := by decide +kernel
theorem tested16951 : Done 16951 16952 := one at16951
theorem at16952 : job kept 16952 = true := by decide +kernel
theorem tested16952 : Done 16952 16953 := one at16952
theorem at16953p0 : part 16953 0 = true := by decide +kernel
theorem at16953p1 : part 16953 1 = true := by decide +kernel
theorem at16953p2 : part 16953 2 = true := by decide +kernel
theorem at16953p3 : part 16953 3 = true := by decide +kernel
theorem tested16953 : Done 16953 16954 := one (join at16953p0 at16953p1 at16953p2 at16953p3)
theorem at16954p0 : part 16954 0 = true := by decide +kernel
theorem at16954p1 : part 16954 1 = true := by decide +kernel
theorem at16954p2 : part 16954 2 = true := by decide +kernel
theorem at16954p3 : part 16954 3 = true := by decide +kernel
theorem tested16954 : Done 16954 16955 := one (join at16954p0 at16954p1 at16954p2 at16954p3)
theorem at16955 : job kept 16955 = true := by decide +kernel
theorem tested16955 : Done 16955 16956 := one at16955
theorem at16956p0 : part 16956 0 = true := by decide +kernel
theorem at16956p1 : part 16956 1 = true := by decide +kernel
theorem at16956p2 : part 16956 2 = true := by decide +kernel
theorem at16956p3 : part 16956 3 = true := by decide +kernel
theorem tested16956 : Done 16956 16957 := one (join at16956p0 at16956p1 at16956p2 at16956p3)
theorem at16957 : batch kept 16957 2 = true := by decide +kernel
theorem tested16957 : Done 16957 16959 := lane at16957
theorem at16959 : job kept 16959 = true := by decide +kernel
theorem tested16959 : Done 16959 16960 := one at16959
theorem at16960p0 : part 16960 0 = true := by decide +kernel
theorem at16960p1 : part 16960 1 = true := by decide +kernel
theorem at16960p2 : part 16960 2 = true := by decide +kernel
theorem at16960p3 : part 16960 3 = true := by decide +kernel
theorem tested16960 : Done 16960 16961 := one (join at16960p0 at16960p1 at16960p2 at16960p3)
theorem at16961 : job kept 16961 = true := by decide +kernel
theorem tested16961 : Done 16961 16962 := one at16961
theorem at16962 : job kept 16962 = true := by decide +kernel
theorem tested16962 : Done 16962 16963 := one at16962
theorem at16963 : job kept 16963 = true := by decide +kernel
theorem tested16963 : Done 16963 16964 := one at16963
theorem at16964 : job kept 16964 = true := by decide +kernel
theorem tested16964 : Done 16964 16965 := one at16964
theorem at16965 : job kept 16965 = true := by decide +kernel
theorem tested16965 : Done 16965 16966 := one at16965
theorem at16966p0 : part 16966 0 = true := by decide +kernel
theorem at16966p1 : part 16966 1 = true := by decide +kernel
theorem at16966p2 : part 16966 2 = true := by decide +kernel
theorem at16966p3 : part 16966 3 = true := by decide +kernel
theorem tested16966 : Done 16966 16967 := one (join at16966p0 at16966p1 at16966p2 at16966p3)
theorem at16967 : job kept 16967 = true := by decide +kernel
theorem tested16967 : Done 16967 16968 := one at16967
theorem at16968 : job kept 16968 = true := by decide +kernel
theorem tested16968 : Done 16968 16969 := one at16968
theorem at16969p0 : part 16969 0 = true := by decide +kernel
theorem at16969p1 : part 16969 1 = true := by decide +kernel
theorem at16969p2 : part 16969 2 = true := by decide +kernel
theorem at16969p3 : part 16969 3 = true := by decide +kernel
theorem tested16969 : Done 16969 16970 := one (join at16969p0 at16969p1 at16969p2 at16969p3)

theorem page16802 : Done 16802 16970 :=
  (pair (pair (pair (pair (pair (pair (pair tested16802 tested16804) (pair tested16805 tested16806)) (pair (pair tested16807 tested16808) (pair tested16809 (pair tested16810 tested16811)))) (pair (pair (pair tested16812 tested16813) (pair tested16814 (pair tested16815 tested16816))) (pair (pair tested16817 tested16818) (pair tested16819 (pair tested16820 tested16821))))) (pair (pair (pair (pair tested16822 tested16823) (pair tested16824 (pair tested16825 tested16826))) (pair (pair tested16827 tested16828) (pair tested16829 (pair tested16830 tested16831)))) (pair (pair (pair tested16832 tested16833) (pair tested16834 (pair tested16835 tested16836))) (pair (pair tested16837 tested16838) (pair tested16840 (pair tested16841 tested16842)))))) (pair (pair (pair (pair (pair tested16843 tested16844) (pair tested16845 (pair tested16846 tested16847))) (pair (pair tested16848 tested16849) (pair tested16850 (pair tested16851 tested16852)))) (pair (pair (pair tested16853 tested16854) (pair tested16855 (pair tested16856 tested16857))) (pair (pair tested16858 tested16859) (pair tested16860 (pair tested16861 tested16862))))) (pair (pair (pair (pair tested16864 tested16865) (pair tested16866 (pair tested16867 tested16869))) (pair (pair tested16870 tested16871) (pair tested16872 (pair tested16873 tested16874)))) (pair (pair (pair tested16876 tested16877) (pair tested16878 (pair tested16879 tested16880))) (pair (pair tested16881 tested16882) (pair tested16883 (pair tested16884 tested16885))))))) (pair (pair (pair (pair (pair (pair tested16886 tested16888) (pair tested16889 tested16890)) (pair (pair tested16891 tested16892) (pair tested16893 (pair tested16894 tested16895)))) (pair (pair (pair tested16896 tested16897) (pair tested16898 (pair tested16899 tested16900))) (pair (pair tested16901 tested16903) (pair tested16904 (pair tested16905 tested16906))))) (pair (pair (pair (pair tested16907 tested16908) (pair tested16909 (pair tested16910 tested16911))) (pair (pair tested16912 tested16913) (pair tested16914 (pair tested16915 tested16916)))) (pair (pair (pair tested16917 tested16918) (pair tested16919 (pair tested16920 tested16921))) (pair (pair tested16922 tested16924) (pair tested16925 (pair tested16926 tested16927)))))) (pair (pair (pair (pair (pair tested16928 tested16929) (pair tested16930 (pair tested16931 tested16932))) (pair (pair tested16933 tested16934) (pair tested16935 (pair tested16936 tested16937)))) (pair (pair (pair tested16938 tested16939) (pair tested16940 (pair tested16941 tested16942))) (pair (pair tested16943 tested16944) (pair tested16945 (pair tested16946 tested16948))))) (pair (pair (pair (pair tested16949 tested16950) (pair tested16951 (pair tested16952 tested16953))) (pair (pair tested16954 tested16955) (pair tested16956 (pair tested16957 tested16959)))) (pair (pair (pair tested16960 tested16961) (pair tested16962 (pair tested16963 tested16964))) (pair (pair tested16965 tested16966) (pair tested16967 (pair tested16968 tested16969))))))))

end A366724.Junco
#print axioms A366724.Junco.page16802
