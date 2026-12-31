import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at7783 : job kept 7783 = true := by decide +kernel
theorem tested7783 : Done 7783 7784 := one at7783
theorem at7784 : job kept 7784 = true := by decide +kernel
theorem tested7784 : Done 7784 7785 := one at7784
theorem at7785p0 : part 7785 0 = true := by decide +kernel
theorem at7785p1 : part 7785 1 = true := by decide +kernel
theorem at7785p2 : part 7785 2 = true := by decide +kernel
theorem at7785p3 : part 7785 3 = true := by decide +kernel
theorem tested7785 : Done 7785 7786 := one (join at7785p0 at7785p1 at7785p2 at7785p3)
theorem at7786p0 : part 7786 0 = true := by decide +kernel
theorem at7786p1 : part 7786 1 = true := by decide +kernel
theorem at7786p2 : part 7786 2 = true := by decide +kernel
theorem at7786p3 : part 7786 3 = true := by decide +kernel
theorem tested7786 : Done 7786 7787 := one (join at7786p0 at7786p1 at7786p2 at7786p3)
theorem at7787 : batch kept 7787 2 = true := by decide +kernel
theorem tested7787 : Done 7787 7789 := lane at7787
theorem at7789 : job kept 7789 = true := by decide +kernel
theorem tested7789 : Done 7789 7790 := one at7789
theorem at7790 : job kept 7790 = true := by decide +kernel
theorem tested7790 : Done 7790 7791 := one at7790
theorem at7791 : job kept 7791 = true := by decide +kernel
theorem tested7791 : Done 7791 7792 := one at7791
theorem at7792p0 : part 7792 0 = true := by decide +kernel
theorem at7792p1 : part 7792 1 = true := by decide +kernel
theorem at7792p2 : part 7792 2 = true := by decide +kernel
theorem at7792p3 : part 7792 3 = true := by decide +kernel
theorem tested7792 : Done 7792 7793 := one (join at7792p0 at7792p1 at7792p2 at7792p3)
theorem at7793 : job kept 7793 = true := by decide +kernel
theorem tested7793 : Done 7793 7794 := one at7793
theorem at7794 : job kept 7794 = true := by decide +kernel
theorem tested7794 : Done 7794 7795 := one at7794
theorem at7795 : job kept 7795 = true := by decide +kernel
theorem tested7795 : Done 7795 7796 := one at7795
theorem at7796 : job kept 7796 = true := by decide +kernel
theorem tested7796 : Done 7796 7797 := one at7796
theorem at7797 : job kept 7797 = true := by decide +kernel
theorem tested7797 : Done 7797 7798 := one at7797
theorem at7798 : job kept 7798 = true := by decide +kernel
theorem tested7798 : Done 7798 7799 := one at7798
theorem at7799 : job kept 7799 = true := by decide +kernel
theorem tested7799 : Done 7799 7800 := one at7799
theorem at7800p0 : part 7800 0 = true := by decide +kernel
theorem at7800p1 : part 7800 1 = true := by decide +kernel
theorem at7800p2 : part 7800 2 = true := by decide +kernel
theorem at7800p3 : part 7800 3 = true := by decide +kernel
theorem tested7800 : Done 7800 7801 := one (join at7800p0 at7800p1 at7800p2 at7800p3)
theorem at7801p0 : part 7801 0 = true := by decide +kernel
theorem at7801p1 : part 7801 1 = true := by decide +kernel
theorem at7801p2 : part 7801 2 = true := by decide +kernel
theorem at7801p3 : part 7801 3 = true := by decide +kernel
theorem tested7801 : Done 7801 7802 := one (join at7801p0 at7801p1 at7801p2 at7801p3)
theorem at7802 : batch kept 7802 2 = true := by decide +kernel
theorem tested7802 : Done 7802 7804 := lane at7802
theorem at7804p0 : part 7804 0 = true := by decide +kernel
theorem at7804p1 : part 7804 1 = true := by decide +kernel
theorem at7804p2 : part 7804 2 = true := by decide +kernel
theorem at7804p3 : part 7804 3 = true := by decide +kernel
theorem tested7804 : Done 7804 7805 := one (join at7804p0 at7804p1 at7804p2 at7804p3)
theorem at7805 : job kept 7805 = true := by decide +kernel
theorem tested7805 : Done 7805 7806 := one at7805
theorem at7806 : job kept 7806 = true := by decide +kernel
theorem tested7806 : Done 7806 7807 := one at7806
theorem at7807 : job kept 7807 = true := by decide +kernel
theorem tested7807 : Done 7807 7808 := one at7807
theorem at7808 : job kept 7808 = true := by decide +kernel
theorem tested7808 : Done 7808 7809 := one at7808
theorem at7809p0 : part 7809 0 = true := by decide +kernel
theorem at7809p1 : part 7809 1 = true := by decide +kernel
theorem at7809p2 : part 7809 2 = true := by decide +kernel
theorem at7809p3 : part 7809 3 = true := by decide +kernel
theorem tested7809 : Done 7809 7810 := one (join at7809p0 at7809p1 at7809p2 at7809p3)
theorem at7810 : job kept 7810 = true := by decide +kernel
theorem tested7810 : Done 7810 7811 := one at7810
theorem at7811 : job kept 7811 = true := by decide +kernel
theorem tested7811 : Done 7811 7812 := one at7811
theorem at7812 : job kept 7812 = true := by decide +kernel
theorem tested7812 : Done 7812 7813 := one at7812
theorem at7813 : job kept 7813 = true := by decide +kernel
theorem tested7813 : Done 7813 7814 := one at7813
theorem at7814 : job kept 7814 = true := by decide +kernel
theorem tested7814 : Done 7814 7815 := one at7814
theorem at7815 : job kept 7815 = true := by decide +kernel
theorem tested7815 : Done 7815 7816 := one at7815
theorem at7816p0 : part 7816 0 = true := by decide +kernel
theorem at7816p1 : part 7816 1 = true := by decide +kernel
theorem at7816p2 : part 7816 2 = true := by decide +kernel
theorem at7816p3 : part 7816 3 = true := by decide +kernel
theorem tested7816 : Done 7816 7817 := one (join at7816p0 at7816p1 at7816p2 at7816p3)
theorem at7817 : job kept 7817 = true := by decide +kernel
theorem tested7817 : Done 7817 7818 := one at7817
theorem at7818 : job kept 7818 = true := by decide +kernel
theorem tested7818 : Done 7818 7819 := one at7818
theorem at7819 : job kept 7819 = true := by decide +kernel
theorem tested7819 : Done 7819 7820 := one at7819
theorem at7820 : job kept 7820 = true := by decide +kernel
theorem tested7820 : Done 7820 7821 := one at7820
theorem at7821 : job kept 7821 = true := by decide +kernel
theorem tested7821 : Done 7821 7822 := one at7821
theorem at7822 : job kept 7822 = true := by decide +kernel
theorem tested7822 : Done 7822 7823 := one at7822
theorem at7823 : job kept 7823 = true := by decide +kernel
theorem tested7823 : Done 7823 7824 := one at7823
theorem at7824 : job kept 7824 = true := by decide +kernel
theorem tested7824 : Done 7824 7825 := one at7824
theorem at7825p0 : part 7825 0 = true := by decide +kernel
theorem at7825p1 : part 7825 1 = true := by decide +kernel
theorem at7825p2 : part 7825 2 = true := by decide +kernel
theorem at7825p3 : part 7825 3 = true := by decide +kernel
theorem tested7825 : Done 7825 7826 := one (join at7825p0 at7825p1 at7825p2 at7825p3)
theorem at7826 : batch kept 7826 2 = true := by decide +kernel
theorem tested7826 : Done 7826 7828 := lane at7826
theorem at7828p0 : part 7828 0 = true := by decide +kernel
theorem at7828p1 : part 7828 1 = true := by decide +kernel
theorem at7828p2 : part 7828 2 = true := by decide +kernel
theorem at7828p3 : part 7828 3 = true := by decide +kernel
theorem tested7828 : Done 7828 7829 := one (join at7828p0 at7828p1 at7828p2 at7828p3)
theorem at7829 : job kept 7829 = true := by decide +kernel
theorem tested7829 : Done 7829 7830 := one at7829
theorem at7830 : job kept 7830 = true := by decide +kernel
theorem tested7830 : Done 7830 7831 := one at7830
theorem at7831 : job kept 7831 = true := by decide +kernel
theorem tested7831 : Done 7831 7832 := one at7831
theorem at7832 : job kept 7832 = true := by decide +kernel
theorem tested7832 : Done 7832 7833 := one at7832
theorem at7833 : job kept 7833 = true := by decide +kernel
theorem tested7833 : Done 7833 7834 := one at7833
theorem at7834p0 : part 7834 0 = true := by decide +kernel
theorem at7834p1 : part 7834 1 = true := by decide +kernel
theorem at7834p2 : part 7834 2 = true := by decide +kernel
theorem at7834p3 : part 7834 3 = true := by decide +kernel
theorem tested7834 : Done 7834 7835 := one (join at7834p0 at7834p1 at7834p2 at7834p3)
theorem at7835 : job kept 7835 = true := by decide +kernel
theorem tested7835 : Done 7835 7836 := one at7835
theorem at7836p0 : part 7836 0 = true := by decide +kernel
theorem at7836p1 : part 7836 1 = true := by decide +kernel
theorem at7836p2 : part 7836 2 = true := by decide +kernel
theorem at7836p3 : part 7836 3 = true := by decide +kernel
theorem tested7836 : Done 7836 7837 := one (join at7836p0 at7836p1 at7836p2 at7836p3)
theorem at7837 : batch kept 7837 2 = true := by decide +kernel
theorem tested7837 : Done 7837 7839 := lane at7837
theorem at7839 : job kept 7839 = true := by decide +kernel
theorem tested7839 : Done 7839 7840 := one at7839
theorem at7840p0 : part 7840 0 = true := by decide +kernel
theorem at7840p1 : part 7840 1 = true := by decide +kernel
theorem at7840p2 : part 7840 2 = true := by decide +kernel
theorem at7840p3 : part 7840 3 = true := by decide +kernel
theorem tested7840 : Done 7840 7841 := one (join at7840p0 at7840p1 at7840p2 at7840p3)
theorem at7841 : job kept 7841 = true := by decide +kernel
theorem tested7841 : Done 7841 7842 := one at7841
theorem at7842 : job kept 7842 = true := by decide +kernel
theorem tested7842 : Done 7842 7843 := one at7842
theorem at7843 : job kept 7843 = true := by decide +kernel
theorem tested7843 : Done 7843 7844 := one at7843
theorem at7844 : job kept 7844 = true := by decide +kernel
theorem tested7844 : Done 7844 7845 := one at7844
theorem at7845 : job kept 7845 = true := by decide +kernel
theorem tested7845 : Done 7845 7846 := one at7845
theorem at7846p0 : part 7846 0 = true := by decide +kernel
theorem at7846p1 : part 7846 1 = true := by decide +kernel
theorem at7846p2 : part 7846 2 = true := by decide +kernel
theorem at7846p3 : part 7846 3 = true := by decide +kernel
theorem tested7846 : Done 7846 7847 := one (join at7846p0 at7846p1 at7846p2 at7846p3)
theorem at7847 : job kept 7847 = true := by decide +kernel
theorem tested7847 : Done 7847 7848 := one at7847
theorem at7848 : job kept 7848 = true := by decide +kernel
theorem tested7848 : Done 7848 7849 := one at7848
theorem at7849p0 : part 7849 0 = true := by decide +kernel
theorem at7849p1 : part 7849 1 = true := by decide +kernel
theorem at7849p2 : part 7849 2 = true := by decide +kernel
theorem at7849p3 : part 7849 3 = true := by decide +kernel
theorem tested7849 : Done 7849 7850 := one (join at7849p0 at7849p1 at7849p2 at7849p3)
theorem at7850 : batch kept 7850 2 = true := by decide +kernel
theorem tested7850 : Done 7850 7852 := lane at7850
theorem at7852 : job kept 7852 = true := by decide +kernel
theorem tested7852 : Done 7852 7853 := one at7852
theorem at7853 : job kept 7853 = true := by decide +kernel
theorem tested7853 : Done 7853 7854 := one at7853
theorem at7854 : job kept 7854 = true := by decide +kernel
theorem tested7854 : Done 7854 7855 := one at7854
theorem at7855 : job kept 7855 = true := by decide +kernel
theorem tested7855 : Done 7855 7856 := one at7855
theorem at7856 : job kept 7856 = true := by decide +kernel
theorem tested7856 : Done 7856 7857 := one at7856
theorem at7857 : job kept 7857 = true := by decide +kernel
theorem tested7857 : Done 7857 7858 := one at7857
theorem at7858 : job kept 7858 = true := by decide +kernel
theorem tested7858 : Done 7858 7859 := one at7858
theorem at7859 : job kept 7859 = true := by decide +kernel
theorem tested7859 : Done 7859 7860 := one at7859
theorem at7860p0 : part 7860 0 = true := by decide +kernel
theorem at7860p1 : part 7860 1 = true := by decide +kernel
theorem at7860p2 : part 7860 2 = true := by decide +kernel
theorem at7860p3 : part 7860 3 = true := by decide +kernel
theorem tested7860 : Done 7860 7861 := one (join at7860p0 at7860p1 at7860p2 at7860p3)
theorem at7861 : job kept 7861 = true := by decide +kernel
theorem tested7861 : Done 7861 7862 := one at7861
theorem at7862 : batch kept 7862 2 = true := by decide +kernel
theorem tested7862 : Done 7862 7864 := lane at7862
theorem at7864p0 : part 7864 0 = true := by decide +kernel
theorem at7864p1 : part 7864 1 = true := by decide +kernel
theorem at7864p2 : part 7864 2 = true := by decide +kernel
theorem at7864p3 : part 7864 3 = true := by decide +kernel
theorem tested7864 : Done 7864 7865 := one (join at7864p0 at7864p1 at7864p2 at7864p3)
theorem at7865 : job kept 7865 = true := by decide +kernel
theorem tested7865 : Done 7865 7866 := one at7865
theorem at7866 : job kept 7866 = true := by decide +kernel
theorem tested7866 : Done 7866 7867 := one at7866
theorem at7867 : job kept 7867 = true := by decide +kernel
theorem tested7867 : Done 7867 7868 := one at7867
theorem at7868 : job kept 7868 = true := by decide +kernel
theorem tested7868 : Done 7868 7869 := one at7868
theorem at7869 : job kept 7869 = true := by decide +kernel
theorem tested7869 : Done 7869 7870 := one at7869
theorem at7870p0 : part 7870 0 = true := by decide +kernel
theorem at7870p1 : part 7870 1 = true := by decide +kernel
theorem at7870p2 : part 7870 2 = true := by decide +kernel
theorem at7870p3 : part 7870 3 = true := by decide +kernel
theorem tested7870 : Done 7870 7871 := one (join at7870p0 at7870p1 at7870p2 at7870p3)
theorem at7871 : job kept 7871 = true := by decide +kernel
theorem tested7871 : Done 7871 7872 := one at7871
theorem at7872 : job kept 7872 = true := by decide +kernel
theorem tested7872 : Done 7872 7873 := one at7872
theorem at7873p0 : part 7873 0 = true := by decide +kernel
theorem at7873p1 : part 7873 1 = true := by decide +kernel
theorem at7873p2 : part 7873 2 = true := by decide +kernel
theorem at7873p3 : part 7873 3 = true := by decide +kernel
theorem tested7873 : Done 7873 7874 := one (join at7873p0 at7873p1 at7873p2 at7873p3)
theorem at7874 : job kept 7874 = true := by decide +kernel
theorem tested7874 : Done 7874 7875 := one at7874
theorem at7875 : job kept 7875 = true := by decide +kernel
theorem tested7875 : Done 7875 7876 := one at7875
theorem at7876p0 : part 7876 0 = true := by decide +kernel
theorem at7876p1 : part 7876 1 = true := by decide +kernel
theorem at7876p2 : part 7876 2 = true := by decide +kernel
theorem at7876p3 : part 7876 3 = true := by decide +kernel
theorem tested7876 : Done 7876 7877 := one (join at7876p0 at7876p1 at7876p2 at7876p3)
theorem at7877 : batch kept 7877 2 = true := by decide +kernel
theorem tested7877 : Done 7877 7879 := lane at7877
theorem at7879 : job kept 7879 = true := by decide +kernel
theorem tested7879 : Done 7879 7880 := one at7879
theorem at7880 : job kept 7880 = true := by decide +kernel
theorem tested7880 : Done 7880 7881 := one at7880
theorem at7881p0 : part 7881 0 = true := by decide +kernel
theorem at7881p1 : part 7881 1 = true := by decide +kernel
theorem at7881p2 : part 7881 2 = true := by decide +kernel
theorem at7881p3 : part 7881 3 = true := by decide +kernel
theorem tested7881 : Done 7881 7882 := one (join at7881p0 at7881p1 at7881p2 at7881p3)
theorem at7882 : job kept 7882 = true := by decide +kernel
theorem tested7882 : Done 7882 7883 := one at7882
theorem at7883 : job kept 7883 = true := by decide +kernel
theorem tested7883 : Done 7883 7884 := one at7883
theorem at7884p0 : part 7884 0 = true := by decide +kernel
theorem at7884p1 : part 7884 1 = true := by decide +kernel
theorem at7884p2 : part 7884 2 = true := by decide +kernel
theorem at7884p3 : part 7884 3 = true := by decide +kernel
theorem tested7884 : Done 7884 7885 := one (join at7884p0 at7884p1 at7884p2 at7884p3)
theorem at7885 : job kept 7885 = true := by decide +kernel
theorem tested7885 : Done 7885 7886 := one at7885
theorem at7886 : batch kept 7886 2 = true := by decide +kernel
theorem tested7886 : Done 7886 7888 := lane at7886
theorem at7888p0 : part 7888 0 = true := by decide +kernel
theorem at7888p1 : part 7888 1 = true := by decide +kernel
theorem at7888p2 : part 7888 2 = true := by decide +kernel
theorem at7888p3 : part 7888 3 = true := by decide +kernel
theorem tested7888 : Done 7888 7889 := one (join at7888p0 at7888p1 at7888p2 at7888p3)
theorem at7889 : job kept 7889 = true := by decide +kernel
theorem tested7889 : Done 7889 7890 := one at7889
theorem at7890 : job kept 7890 = true := by decide +kernel
theorem tested7890 : Done 7890 7891 := one at7890
theorem at7891 : job kept 7891 = true := by decide +kernel
theorem tested7891 : Done 7891 7892 := one at7891
theorem at7892 : batch kept 7892 2 = true := by decide +kernel
theorem tested7892 : Done 7892 7894 := lane at7892
theorem at7894p0 : part 7894 0 = true := by decide +kernel
theorem at7894p1 : part 7894 1 = true := by decide +kernel
theorem at7894p2 : part 7894 2 = true := by decide +kernel
theorem at7894p3 : part 7894 3 = true := by decide +kernel
theorem tested7894 : Done 7894 7895 := one (join at7894p0 at7894p1 at7894p2 at7894p3)
theorem at7895 : job kept 7895 = true := by decide +kernel
theorem tested7895 : Done 7895 7896 := one at7895
theorem at7896 : job kept 7896 = true := by decide +kernel
theorem tested7896 : Done 7896 7897 := one at7896
theorem at7897p0 : part 7897 0 = true := by decide +kernel
theorem at7897p1 : part 7897 1 = true := by decide +kernel
theorem at7897p2 : part 7897 2 = true := by decide +kernel
theorem at7897p3 : part 7897 3 = true := by decide +kernel
theorem tested7897 : Done 7897 7898 := one (join at7897p0 at7897p1 at7897p2 at7897p3)
theorem at7898 : job kept 7898 = true := by decide +kernel
theorem tested7898 : Done 7898 7899 := one at7898
theorem at7899 : job kept 7899 = true := by decide +kernel
theorem tested7899 : Done 7899 7900 := one at7899
theorem at7900p0 : part 7900 0 = true := by decide +kernel
theorem at7900p1 : part 7900 1 = true := by decide +kernel
theorem at7900p2 : part 7900 2 = true := by decide +kernel
theorem at7900p3 : part 7900 3 = true := by decide +kernel
theorem tested7900 : Done 7900 7901 := one (join at7900p0 at7900p1 at7900p2 at7900p3)
theorem at7901 : job kept 7901 = true := by decide +kernel
theorem tested7901 : Done 7901 7902 := one at7901
theorem at7902 : job kept 7902 = true := by decide +kernel
theorem tested7902 : Done 7902 7903 := one at7902
theorem at7903 : job kept 7903 = true := by decide +kernel
theorem tested7903 : Done 7903 7904 := one at7903
theorem at7904 : job kept 7904 = true := by decide +kernel
theorem tested7904 : Done 7904 7905 := one at7904
theorem at7905p0 : part 7905 0 = true := by decide +kernel
theorem at7905p1 : part 7905 1 = true := by decide +kernel
theorem at7905p2 : part 7905 2 = true := by decide +kernel
theorem at7905p3 : part 7905 3 = true := by decide +kernel
theorem tested7905 : Done 7905 7906 := one (join at7905p0 at7905p1 at7905p2 at7905p3)
theorem at7906p0 : part 7906 0 = true := by decide +kernel
theorem at7906p1 : part 7906 1 = true := by decide +kernel
theorem at7906p2 : part 7906 2 = true := by decide +kernel
theorem at7906p3 : part 7906 3 = true := by decide +kernel
theorem tested7906 : Done 7906 7907 := one (join at7906p0 at7906p1 at7906p2 at7906p3)
theorem at7907 : job kept 7907 = true := by decide +kernel
theorem tested7907 : Done 7907 7908 := one at7907
theorem at7908 : job kept 7908 = true := by decide +kernel
theorem tested7908 : Done 7908 7909 := one at7908
theorem at7909 : job kept 7909 = true := by decide +kernel
theorem tested7909 : Done 7909 7910 := one at7909
theorem at7910 : job kept 7910 = true := by decide +kernel
theorem tested7910 : Done 7910 7911 := one at7910
theorem at7911 : job kept 7911 = true := by decide +kernel
theorem tested7911 : Done 7911 7912 := one at7911
theorem at7912p0 : part 7912 0 = true := by decide +kernel
theorem at7912p1 : part 7912 1 = true := by decide +kernel
theorem at7912p2 : part 7912 2 = true := by decide +kernel
theorem at7912p3 : part 7912 3 = true := by decide +kernel
theorem tested7912 : Done 7912 7913 := one (join at7912p0 at7912p1 at7912p2 at7912p3)
theorem at7913 : job kept 7913 = true := by decide +kernel
theorem tested7913 : Done 7913 7914 := one at7913
theorem at7914 : job kept 7914 = true := by decide +kernel
theorem tested7914 : Done 7914 7915 := one at7914
theorem at7915 : job kept 7915 = true := by decide +kernel
theorem tested7915 : Done 7915 7916 := one at7915
theorem at7916 : job kept 7916 = true := by decide +kernel
theorem tested7916 : Done 7916 7917 := one at7916
theorem at7917 : job kept 7917 = true := by decide +kernel
theorem tested7917 : Done 7917 7918 := one at7917
theorem at7918 : job kept 7918 = true := by decide +kernel
theorem tested7918 : Done 7918 7919 := one at7918
theorem at7919 : job kept 7919 = true := by decide +kernel
theorem tested7919 : Done 7919 7920 := one at7919
theorem at7920 : job kept 7920 = true := by decide +kernel
theorem tested7920 : Done 7920 7921 := one at7920
theorem at7921p0 : part 7921 0 = true := by decide +kernel
theorem at7921p1 : part 7921 1 = true := by decide +kernel
theorem at7921p2 : part 7921 2 = true := by decide +kernel
theorem at7921p3 : part 7921 3 = true := by decide +kernel
theorem tested7921 : Done 7921 7922 := one (join at7921p0 at7921p1 at7921p2 at7921p3)
theorem at7922 : batch kept 7922 2 = true := by decide +kernel
theorem tested7922 : Done 7922 7924 := lane at7922
theorem at7924p0 : part 7924 0 = true := by decide +kernel
theorem at7924p1 : part 7924 1 = true := by decide +kernel
theorem at7924p2 : part 7924 2 = true := by decide +kernel
theorem at7924p3 : part 7924 3 = true := by decide +kernel
theorem tested7924 : Done 7924 7925 := one (join at7924p0 at7924p1 at7924p2 at7924p3)
theorem at7925 : job kept 7925 = true := by decide +kernel
theorem tested7925 : Done 7925 7926 := one at7925
theorem at7926p0 : part 7926 0 = true := by decide +kernel
theorem at7926p1 : part 7926 1 = true := by decide +kernel
theorem at7926p2 : part 7926 2 = true := by decide +kernel
theorem at7926p3 : part 7926 3 = true := by decide +kernel
theorem tested7926 : Done 7926 7927 := one (join at7926p0 at7926p1 at7926p2 at7926p3)
theorem at7927 : batch kept 7927 2 = true := by decide +kernel
theorem tested7927 : Done 7927 7929 := lane at7927
theorem at7929p0 : part 7929 0 = true := by decide +kernel
theorem at7929p1 : part 7929 1 = true := by decide +kernel
theorem at7929p2 : part 7929 2 = true := by decide +kernel
theorem at7929p3 : part 7929 3 = true := by decide +kernel
theorem tested7929 : Done 7929 7930 := one (join at7929p0 at7929p1 at7929p2 at7929p3)
theorem at7930p0 : part 7930 0 = true := by decide +kernel
theorem at7930p1 : part 7930 1 = true := by decide +kernel
theorem at7930p2 : part 7930 2 = true := by decide +kernel
theorem at7930p3 : part 7930 3 = true := by decide +kernel
theorem tested7930 : Done 7930 7931 := one (join at7930p0 at7930p1 at7930p2 at7930p3)
theorem at7931 : job kept 7931 = true := by decide +kernel
theorem tested7931 : Done 7931 7932 := one at7931
theorem at7932 : job kept 7932 = true := by decide +kernel
theorem tested7932 : Done 7932 7933 := one at7932
theorem at7933 : job kept 7933 = true := by decide +kernel
theorem tested7933 : Done 7933 7934 := one at7933
theorem at7934 : batch kept 7934 2 = true := by decide +kernel
theorem tested7934 : Done 7934 7936 := lane at7934
theorem at7936p0 : part 7936 0 = true := by decide +kernel
theorem at7936p1 : part 7936 1 = true := by decide +kernel
theorem at7936p2 : part 7936 2 = true := by decide +kernel
theorem at7936p3 : part 7936 3 = true := by decide +kernel
theorem tested7936 : Done 7936 7937 := one (join at7936p0 at7936p1 at7936p2 at7936p3)
theorem at7937 : job kept 7937 = true := by decide +kernel
theorem tested7937 : Done 7937 7938 := one at7937
theorem at7938 : job kept 7938 = true := by decide +kernel
theorem tested7938 : Done 7938 7939 := one at7938
theorem at7939 : job kept 7939 = true := by decide +kernel
theorem tested7939 : Done 7939 7940 := one at7939
theorem at7940 : job kept 7940 = true := by decide +kernel
theorem tested7940 : Done 7940 7941 := one at7940
theorem at7941 : job kept 7941 = true := by decide +kernel
theorem tested7941 : Done 7941 7942 := one at7941
theorem at7942 : job kept 7942 = true := by decide +kernel
theorem tested7942 : Done 7942 7943 := one at7942
theorem at7943 : job kept 7943 = true := by decide +kernel
theorem tested7943 : Done 7943 7944 := one at7943
theorem at7944p0 : part 7944 0 = true := by decide +kernel
theorem at7944p1 : part 7944 1 = true := by decide +kernel
theorem at7944p2 : part 7944 2 = true := by decide +kernel
theorem at7944p3 : part 7944 3 = true := by decide +kernel
theorem tested7944 : Done 7944 7945 := one (join at7944p0 at7944p1 at7944p2 at7944p3)
theorem at7945p0 : part 7945 0 = true := by decide +kernel
theorem at7945p1 : part 7945 1 = true := by decide +kernel
theorem at7945p2 : part 7945 2 = true := by decide +kernel
theorem at7945p3 : part 7945 3 = true := by decide +kernel
theorem tested7945 : Done 7945 7946 := one (join at7945p0 at7945p1 at7945p2 at7945p3)
theorem at7946 : job kept 7946 = true := by decide +kernel
theorem tested7946 : Done 7946 7947 := one at7946
theorem at7947 : job kept 7947 = true := by decide +kernel
theorem tested7947 : Done 7947 7948 := one at7947
theorem at7948 : job kept 7948 = true := by decide +kernel
theorem tested7948 : Done 7948 7949 := one at7948
theorem at7949 : job kept 7949 = true := by decide +kernel
theorem tested7949 : Done 7949 7950 := one at7949
theorem at7950 : job kept 7950 = true := by decide +kernel
theorem tested7950 : Done 7950 7951 := one at7950
theorem at7951 : job kept 7951 = true := by decide +kernel
theorem tested7951 : Done 7951 7952 := one at7951
theorem at7952 : job kept 7952 = true := by decide +kernel
theorem tested7952 : Done 7952 7953 := one at7952
theorem at7953p0 : part 7953 0 = true := by decide +kernel
theorem at7953p1 : part 7953 1 = true := by decide +kernel
theorem at7953p2 : part 7953 2 = true := by decide +kernel
theorem at7953p3 : part 7953 3 = true := by decide +kernel
theorem tested7953 : Done 7953 7954 := one (join at7953p0 at7953p1 at7953p2 at7953p3)
theorem at7954p0 : part 7954 0 = true := by decide +kernel
theorem at7954p1 : part 7954 1 = true := by decide +kernel
theorem at7954p2 : part 7954 2 = true := by decide +kernel
theorem at7954p3 : part 7954 3 = true := by decide +kernel
theorem tested7954 : Done 7954 7955 := one (join at7954p0 at7954p1 at7954p2 at7954p3)
theorem at7955 : job kept 7955 = true := by decide +kernel
theorem tested7955 : Done 7955 7956 := one at7955
theorem at7956 : job kept 7956 = true := by decide +kernel
theorem tested7956 : Done 7956 7957 := one at7956
theorem at7957 : batch kept 7957 2 = true := by decide +kernel
theorem tested7957 : Done 7957 7959 := lane at7957
theorem at7959 : job kept 7959 = true := by decide +kernel
theorem tested7959 : Done 7959 7960 := one at7959
theorem at7960p0 : part 7960 0 = true := by decide +kernel
theorem at7960p1 : part 7960 1 = true := by decide +kernel
theorem at7960p2 : part 7960 2 = true := by decide +kernel
theorem at7960p3 : part 7960 3 = true := by decide +kernel
theorem tested7960 : Done 7960 7961 := one (join at7960p0 at7960p1 at7960p2 at7960p3)
theorem at7961 : job kept 7961 = true := by decide +kernel
theorem tested7961 : Done 7961 7962 := one at7961
theorem at7962 : job kept 7962 = true := by decide +kernel
theorem tested7962 : Done 7962 7963 := one at7962
theorem at7963 : job kept 7963 = true := by decide +kernel
theorem tested7963 : Done 7963 7964 := one at7963
theorem at7964 : job kept 7964 = true := by decide +kernel
theorem tested7964 : Done 7964 7965 := one at7964
theorem at7965 : job kept 7965 = true := by decide +kernel
theorem tested7965 : Done 7965 7966 := one at7965
theorem at7966p0 : part 7966 0 = true := by decide +kernel
theorem at7966p1 : part 7966 1 = true := by decide +kernel
theorem at7966p2 : part 7966 2 = true := by decide +kernel
theorem at7966p3 : part 7966 3 = true := by decide +kernel
theorem tested7966 : Done 7966 7967 := one (join at7966p0 at7966p1 at7966p2 at7966p3)
theorem at7967 : job kept 7967 = true := by decide +kernel
theorem tested7967 : Done 7967 7968 := one at7967
theorem at7968 : job kept 7968 = true := by decide +kernel
theorem tested7968 : Done 7968 7969 := one at7968
theorem at7969p0 : part 7969 0 = true := by decide +kernel
theorem at7969p1 : part 7969 1 = true := by decide +kernel
theorem at7969p2 : part 7969 2 = true := by decide +kernel
theorem at7969p3 : part 7969 3 = true := by decide +kernel
theorem tested7969 : Done 7969 7970 := one (join at7969p0 at7969p1 at7969p2 at7969p3)

theorem page7783 : Done 7783 7970 :=
  (pair (pair (pair (pair (pair (pair (pair tested7783 tested7784) (pair tested7785 (pair tested7786 tested7787))) (pair (pair tested7789 tested7790) (pair tested7791 (pair tested7792 tested7793)))) (pair (pair (pair tested7794 tested7795) (pair tested7796 (pair tested7797 tested7798))) (pair (pair tested7799 (pair tested7800 tested7801)) (pair tested7802 (pair tested7804 tested7805))))) (pair (pair (pair (pair tested7806 tested7807) (pair tested7808 (pair tested7809 tested7810))) (pair (pair tested7811 (pair tested7812 tested7813)) (pair tested7814 (pair tested7815 tested7816)))) (pair (pair (pair tested7817 tested7818) (pair tested7819 (pair tested7820 tested7821))) (pair (pair tested7822 (pair tested7823 tested7824)) (pair tested7825 (pair tested7826 tested7828)))))) (pair (pair (pair (pair (pair tested7829 tested7830) (pair tested7831 (pair tested7832 tested7833))) (pair (pair tested7834 (pair tested7835 tested7836)) (pair tested7837 (pair tested7839 tested7840)))) (pair (pair (pair tested7841 tested7842) (pair tested7843 (pair tested7844 tested7845))) (pair (pair tested7846 (pair tested7847 tested7848)) (pair tested7849 (pair tested7850 tested7852))))) (pair (pair (pair (pair tested7853 tested7854) (pair tested7855 (pair tested7856 tested7857))) (pair (pair tested7858 (pair tested7859 tested7860)) (pair tested7861 (pair tested7862 tested7864)))) (pair (pair (pair tested7865 tested7866) (pair tested7867 (pair tested7868 tested7869))) (pair (pair tested7870 (pair tested7871 tested7872)) (pair tested7873 (pair tested7874 tested7875))))))) (pair (pair (pair (pair (pair (pair tested7876 tested7877) (pair tested7879 (pair tested7880 tested7881))) (pair (pair tested7882 tested7883) (pair tested7884 (pair tested7885 tested7886)))) (pair (pair (pair tested7888 tested7889) (pair tested7890 (pair tested7891 tested7892))) (pair (pair tested7894 (pair tested7895 tested7896)) (pair tested7897 (pair tested7898 tested7899))))) (pair (pair (pair (pair tested7900 tested7901) (pair tested7902 (pair tested7903 tested7904))) (pair (pair tested7905 (pair tested7906 tested7907)) (pair tested7908 (pair tested7909 tested7910)))) (pair (pair (pair tested7911 tested7912) (pair tested7913 (pair tested7914 tested7915))) (pair (pair tested7916 (pair tested7917 tested7918)) (pair tested7919 (pair tested7920 tested7921)))))) (pair (pair (pair (pair (pair tested7922 tested7924) (pair tested7925 (pair tested7926 tested7927))) (pair (pair tested7929 (pair tested7930 tested7931)) (pair tested7932 (pair tested7933 tested7934)))) (pair (pair (pair tested7936 tested7937) (pair tested7938 (pair tested7939 tested7940))) (pair (pair tested7941 (pair tested7942 tested7943)) (pair tested7944 (pair tested7945 tested7946))))) (pair (pair (pair (pair tested7947 tested7948) (pair tested7949 (pair tested7950 tested7951))) (pair (pair tested7952 (pair tested7953 tested7954)) (pair tested7955 (pair tested7956 tested7957)))) (pair (pair (pair tested7959 tested7960) (pair tested7961 (pair tested7962 tested7963))) (pair (pair tested7964 (pair tested7965 tested7966)) (pair tested7967 (pair tested7968 tested7969))))))))

end A366724.Junco
#print axioms A366724.Junco.page7783
