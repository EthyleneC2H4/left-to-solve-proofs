import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at65762 : batch kept 65762 2 = true := by decide +kernel
theorem tested65762 : Done 65762 65764 := lane at65762
theorem at65764p0 : part 65764 0 = true := by decide +kernel
theorem at65764p1 : part 65764 1 = true := by decide +kernel
theorem at65764p2 : part 65764 2 = true := by decide +kernel
theorem at65764p3 : part 65764 3 = true := by decide +kernel
theorem tested65764 : Done 65764 65765 := one (join at65764p0 at65764p1 at65764p2 at65764p3)
theorem at65765 : job kept 65765 = true := by decide +kernel
theorem tested65765 : Done 65765 65766 := one at65765
theorem at65766 : job kept 65766 = true := by decide +kernel
theorem tested65766 : Done 65766 65767 := one at65766
theorem at65767 : batch kept 65767 2 = true := by decide +kernel
theorem tested65767 : Done 65767 65769 := lane at65767
theorem at65769 : job kept 65769 = true := by decide +kernel
theorem tested65769 : Done 65769 65770 := one at65769
theorem at65770 : job kept 65770 = true := by decide +kernel
theorem tested65770 : Done 65770 65771 := one at65770
theorem at65771 : batch kept 65771 2 = true := by decide +kernel
theorem tested65771 : Done 65771 65773 := lane at65771
theorem at65773 : batch kept 65773 2 = true := by decide +kernel
theorem tested65773 : Done 65773 65775 := lane at65773
theorem at65775 : job kept 65775 = true := by decide +kernel
theorem tested65775 : Done 65775 65776 := one at65775
theorem at65776p0 : part 65776 0 = true := by decide +kernel
theorem at65776p1 : part 65776 1 = true := by decide +kernel
theorem at65776p2 : part 65776 2 = true := by decide +kernel
theorem at65776p3 : part 65776 3 = true := by decide +kernel
theorem tested65776 : Done 65776 65777 := one (join at65776p0 at65776p1 at65776p2 at65776p3)
theorem at65777 : job kept 65777 = true := by decide +kernel
theorem tested65777 : Done 65777 65778 := one at65777
theorem at65778 : job kept 65778 = true := by decide +kernel
theorem tested65778 : Done 65778 65779 := one at65778
theorem at65779 : job kept 65779 = true := by decide +kernel
theorem tested65779 : Done 65779 65780 := one at65779
theorem at65780 : job kept 65780 = true := by decide +kernel
theorem tested65780 : Done 65780 65781 := one at65780
theorem at65781 : job kept 65781 = true := by decide +kernel
theorem tested65781 : Done 65781 65782 := one at65781
theorem at65782 : batch kept 65782 2 = true := by decide +kernel
theorem tested65782 : Done 65782 65784 := lane at65782
theorem at65784 : job kept 65784 = true := by decide +kernel
theorem tested65784 : Done 65784 65785 := one at65784
theorem at65785p0 : part 65785 0 = true := by decide +kernel
theorem at65785p1 : part 65785 1 = true := by decide +kernel
theorem at65785p2 : part 65785 2 = true := by decide +kernel
theorem at65785p3 : part 65785 3 = true := by decide +kernel
theorem tested65785 : Done 65785 65786 := one (join at65785p0 at65785p1 at65785p2 at65785p3)
theorem at65786 : batch kept 65786 2 = true := by decide +kernel
theorem tested65786 : Done 65786 65788 := lane at65786
theorem at65788 : job kept 65788 = true := by decide +kernel
theorem tested65788 : Done 65788 65789 := one at65788
theorem at65789 : batch kept 65789 2 = true := by decide +kernel
theorem tested65789 : Done 65789 65791 := lane at65789
theorem at65791 : job kept 65791 = true := by decide +kernel
theorem tested65791 : Done 65791 65792 := one at65791
theorem at65792 : job kept 65792 = true := by decide +kernel
theorem tested65792 : Done 65792 65793 := one at65792
theorem at65793 : job kept 65793 = true := by decide +kernel
theorem tested65793 : Done 65793 65794 := one at65793
theorem at65794p0 : part 65794 0 = true := by decide +kernel
theorem at65794p1 : part 65794 1 = true := by decide +kernel
theorem at65794p2 : part 65794 2 = true := by decide +kernel
theorem at65794p3 : part 65794 3 = true := by decide +kernel
theorem tested65794 : Done 65794 65795 := one (join at65794p0 at65794p1 at65794p2 at65794p3)
theorem at65795 : job kept 65795 = true := by decide +kernel
theorem tested65795 : Done 65795 65796 := one at65795
theorem at65796 : job kept 65796 = true := by decide +kernel
theorem tested65796 : Done 65796 65797 := one at65796
theorem at65797 : batch kept 65797 2 = true := by decide +kernel
theorem tested65797 : Done 65797 65799 := lane at65797
theorem at65799 : job kept 65799 = true := by decide +kernel
theorem tested65799 : Done 65799 65800 := one at65799
theorem at65800 : job kept 65800 = true := by decide +kernel
theorem tested65800 : Done 65800 65801 := one at65800
theorem at65801 : job kept 65801 = true := by decide +kernel
theorem tested65801 : Done 65801 65802 := one at65801
theorem at65802 : batch kept 65802 2 = true := by decide +kernel
theorem tested65802 : Done 65802 65804 := lane at65802
theorem at65804 : batch kept 65804 2 = true := by decide +kernel
theorem tested65804 : Done 65804 65806 := lane at65804
theorem at65806p0 : part 65806 0 = true := by decide +kernel
theorem at65806p1 : part 65806 1 = true := by decide +kernel
theorem at65806p2 : part 65806 2 = true := by decide +kernel
theorem at65806p3 : part 65806 3 = true := by decide +kernel
theorem tested65806 : Done 65806 65807 := one (join at65806p0 at65806p1 at65806p2 at65806p3)
theorem at65807 : batch kept 65807 2 = true := by decide +kernel
theorem tested65807 : Done 65807 65809 := lane at65807
theorem at65809p0 : part 65809 0 = true := by decide +kernel
theorem at65809p1 : part 65809 1 = true := by decide +kernel
theorem at65809p2 : part 65809 2 = true := by decide +kernel
theorem at65809p3 : part 65809 3 = true := by decide +kernel
theorem tested65809 : Done 65809 65810 := one (join at65809p0 at65809p1 at65809p2 at65809p3)
theorem at65810 : batch kept 65810 2 = true := by decide +kernel
theorem tested65810 : Done 65810 65812 := lane at65810
theorem at65812 : job kept 65812 = true := by decide +kernel
theorem tested65812 : Done 65812 65813 := one at65812
theorem at65813 : job kept 65813 = true := by decide +kernel
theorem tested65813 : Done 65813 65814 := one at65813
theorem at65814 : job kept 65814 = true := by decide +kernel
theorem tested65814 : Done 65814 65815 := one at65814
theorem at65815 : job kept 65815 = true := by decide +kernel
theorem tested65815 : Done 65815 65816 := one at65815
theorem at65816 : job kept 65816 = true := by decide +kernel
theorem tested65816 : Done 65816 65817 := one at65816
theorem at65817 : job kept 65817 = true := by decide +kernel
theorem tested65817 : Done 65817 65818 := one at65817
theorem at65818 : batch kept 65818 2 = true := by decide +kernel
theorem tested65818 : Done 65818 65820 := lane at65818
theorem at65820 : job kept 65820 = true := by decide +kernel
theorem tested65820 : Done 65820 65821 := one at65820
theorem at65821 : batch kept 65821 2 = true := by decide +kernel
theorem tested65821 : Done 65821 65823 := lane at65821
theorem at65823 : job kept 65823 = true := by decide +kernel
theorem tested65823 : Done 65823 65824 := one at65823
theorem at65824p0 : part 65824 0 = true := by decide +kernel
theorem at65824p1 : part 65824 1 = true := by decide +kernel
theorem at65824p2 : part 65824 2 = true := by decide +kernel
theorem at65824p3 : part 65824 3 = true := by decide +kernel
theorem tested65824 : Done 65824 65825 := one (join at65824p0 at65824p1 at65824p2 at65824p3)
theorem at65825 : job kept 65825 = true := by decide +kernel
theorem tested65825 : Done 65825 65826 := one at65825
theorem at65826 : job kept 65826 = true := by decide +kernel
theorem tested65826 : Done 65826 65827 := one at65826
theorem at65827 : batch kept 65827 2 = true := by decide +kernel
theorem tested65827 : Done 65827 65829 := lane at65827
theorem at65829 : job kept 65829 = true := by decide +kernel
theorem tested65829 : Done 65829 65830 := one at65829
theorem at65830 : job kept 65830 = true := by decide +kernel
theorem tested65830 : Done 65830 65831 := one at65830
theorem at65831 : batch kept 65831 2 = true := by decide +kernel
theorem tested65831 : Done 65831 65833 := lane at65831
theorem at65833 : job kept 65833 = true := by decide +kernel
theorem tested65833 : Done 65833 65834 := one at65833
theorem at65834 : batch kept 65834 2 = true := by decide +kernel
theorem tested65834 : Done 65834 65836 := lane at65834
theorem at65836p0 : part 65836 0 = true := by decide +kernel
theorem at65836p1 : part 65836 1 = true := by decide +kernel
theorem at65836p2 : part 65836 2 = true := by decide +kernel
theorem at65836p3 : part 65836 3 = true := by decide +kernel
theorem tested65836 : Done 65836 65837 := one (join at65836p0 at65836p1 at65836p2 at65836p3)
theorem at65837 : batch kept 65837 2 = true := by decide +kernel
theorem tested65837 : Done 65837 65839 := lane at65837
theorem at65839 : batch kept 65839 2 = true := by decide +kernel
theorem tested65839 : Done 65839 65841 := lane at65839
theorem at65841p0 : part 65841 0 = true := by decide +kernel
theorem at65841p1 : part 65841 1 = true := by decide +kernel
theorem at65841p2 : part 65841 2 = true := by decide +kernel
theorem at65841p3 : part 65841 3 = true := by decide +kernel
theorem tested65841 : Done 65841 65842 := one (join at65841p0 at65841p1 at65841p2 at65841p3)
theorem at65842 : batch kept 65842 2 = true := by decide +kernel
theorem tested65842 : Done 65842 65844 := lane at65842
theorem at65844p0 : part 65844 0 = true := by decide +kernel
theorem at65844p1 : part 65844 1 = true := by decide +kernel
theorem at65844p2 : part 65844 2 = true := by decide +kernel
theorem at65844p3 : part 65844 3 = true := by decide +kernel
theorem tested65844 : Done 65844 65845 := one (join at65844p0 at65844p1 at65844p2 at65844p3)
theorem at65845 : batch kept 65845 3 = true := by decide +kernel
theorem tested65845 : Done 65845 65848 := lane at65845
theorem at65848 : job kept 65848 = true := by decide +kernel
theorem tested65848 : Done 65848 65849 := one at65848
theorem at65849 : job kept 65849 = true := by decide +kernel
theorem tested65849 : Done 65849 65850 := one at65849
theorem at65850 : job kept 65850 = true := by decide +kernel
theorem tested65850 : Done 65850 65851 := one at65850
theorem at65851 : job kept 65851 = true := by decide +kernel
theorem tested65851 : Done 65851 65852 := one at65851
theorem at65852 : batch kept 65852 2 = true := by decide +kernel
theorem tested65852 : Done 65852 65854 := lane at65852
theorem at65854 : job kept 65854 = true := by decide +kernel
theorem tested65854 : Done 65854 65855 := one at65854
theorem at65855 : job kept 65855 = true := by decide +kernel
theorem tested65855 : Done 65855 65856 := one at65855
theorem at65856 : job kept 65856 = true := by decide +kernel
theorem tested65856 : Done 65856 65857 := one at65856
theorem at65857p0 : part 65857 0 = true := by decide +kernel
theorem at65857p1 : part 65857 1 = true := by decide +kernel
theorem at65857p2 : part 65857 2 = true := by decide +kernel
theorem at65857p3 : part 65857 3 = true := by decide +kernel
theorem tested65857 : Done 65857 65858 := one (join at65857p0 at65857p1 at65857p2 at65857p3)
theorem at65858 : batch kept 65858 2 = true := by decide +kernel
theorem tested65858 : Done 65858 65860 := lane at65858
theorem at65860 : job kept 65860 = true := by decide +kernel
theorem tested65860 : Done 65860 65861 := one at65860
theorem at65861 : batch kept 65861 2 = true := by decide +kernel
theorem tested65861 : Done 65861 65863 := lane at65861
theorem at65863 : batch kept 65863 2 = true := by decide +kernel
theorem tested65863 : Done 65863 65865 := lane at65863
theorem at65865 : job kept 65865 = true := by decide +kernel
theorem tested65865 : Done 65865 65866 := one at65865
theorem at65866 : job kept 65866 = true := by decide +kernel
theorem tested65866 : Done 65866 65867 := one at65866
theorem at65867 : batch kept 65867 2 = true := by decide +kernel
theorem tested65867 : Done 65867 65869 := lane at65867
theorem at65869 : job kept 65869 = true := by decide +kernel
theorem tested65869 : Done 65869 65870 := one at65869
theorem at65870 : batch kept 65870 2 = true := by decide +kernel
theorem tested65870 : Done 65870 65872 := lane at65870
theorem at65872 : job kept 65872 = true := by decide +kernel
theorem tested65872 : Done 65872 65873 := one at65872
theorem at65873 : batch kept 65873 2 = true := by decide +kernel
theorem tested65873 : Done 65873 65875 := lane at65873
theorem at65875 : job kept 65875 = true := by decide +kernel
theorem tested65875 : Done 65875 65876 := one at65875
theorem at65876 : batch kept 65876 2 = true := by decide +kernel
theorem tested65876 : Done 65876 65878 := lane at65876
theorem at65878 : job kept 65878 = true := by decide +kernel
theorem tested65878 : Done 65878 65879 := one at65878
theorem at65879 : job kept 65879 = true := by decide +kernel
theorem tested65879 : Done 65879 65880 := one at65879
theorem at65880 : job kept 65880 = true := by decide +kernel
theorem tested65880 : Done 65880 65881 := one at65880
theorem at65881p0 : part 65881 0 = true := by decide +kernel
theorem at65881p1 : part 65881 1 = true := by decide +kernel
theorem at65881p2 : part 65881 2 = true := by decide +kernel
theorem at65881p3 : part 65881 3 = true := by decide +kernel
theorem tested65881 : Done 65881 65882 := one (join at65881p0 at65881p1 at65881p2 at65881p3)
theorem at65882 : batch kept 65882 2 = true := by decide +kernel
theorem tested65882 : Done 65882 65884 := lane at65882
theorem at65884p0 : part 65884 0 = true := by decide +kernel
theorem at65884p1 : part 65884 1 = true := by decide +kernel
theorem at65884p2 : part 65884 2 = true := by decide +kernel
theorem at65884p3 : part 65884 3 = true := by decide +kernel
theorem tested65884 : Done 65884 65885 := one (join at65884p0 at65884p1 at65884p2 at65884p3)
theorem at65885 : job kept 65885 = true := by decide +kernel
theorem tested65885 : Done 65885 65886 := one at65885
theorem at65886 : job kept 65886 = true := by decide +kernel
theorem tested65886 : Done 65886 65887 := one at65886
theorem at65887 : batch kept 65887 2 = true := by decide +kernel
theorem tested65887 : Done 65887 65889 := lane at65887
theorem at65889 : job kept 65889 = true := by decide +kernel
theorem tested65889 : Done 65889 65890 := one at65889
theorem at65890 : job kept 65890 = true := by decide +kernel
theorem tested65890 : Done 65890 65891 := one at65890
theorem at65891 : job kept 65891 = true := by decide +kernel
theorem tested65891 : Done 65891 65892 := one at65891
theorem at65892 : job kept 65892 = true := by decide +kernel
theorem tested65892 : Done 65892 65893 := one at65892
theorem at65893 : batch kept 65893 2 = true := by decide +kernel
theorem tested65893 : Done 65893 65895 := lane at65893
theorem at65895 : job kept 65895 = true := by decide +kernel
theorem tested65895 : Done 65895 65896 := one at65895
theorem at65896p0 : part 65896 0 = true := by decide +kernel
theorem at65896p1 : part 65896 1 = true := by decide +kernel
theorem at65896p2 : part 65896 2 = true := by decide +kernel
theorem at65896p3 : part 65896 3 = true := by decide +kernel
theorem tested65896 : Done 65896 65897 := one (join at65896p0 at65896p1 at65896p2 at65896p3)
theorem at65897 : batch kept 65897 2 = true := by decide +kernel
theorem tested65897 : Done 65897 65899 := lane at65897
theorem at65899 : job kept 65899 = true := by decide +kernel
theorem tested65899 : Done 65899 65900 := one at65899
theorem at65900 : batch kept 65900 2 = true := by decide +kernel
theorem tested65900 : Done 65900 65902 := lane at65900
theorem at65902 : batch kept 65902 2 = true := by decide +kernel
theorem tested65902 : Done 65902 65904 := lane at65902
theorem at65904p0 : part 65904 0 = true := by decide +kernel
theorem at65904p1 : part 65904 1 = true := by decide +kernel
theorem at65904p2 : part 65904 2 = true := by decide +kernel
theorem at65904p3 : part 65904 3 = true := by decide +kernel
theorem tested65904 : Done 65904 65905 := one (join at65904p0 at65904p1 at65904p2 at65904p3)
theorem at65905p0 : part 65905 0 = true := by decide +kernel
theorem at65905p1 : part 65905 1 = true := by decide +kernel
theorem at65905p2 : part 65905 2 = true := by decide +kernel
theorem at65905p3 : part 65905 3 = true := by decide +kernel
theorem tested65905 : Done 65905 65906 := one (join at65905p0 at65905p1 at65905p2 at65905p3)
theorem at65906 : batch kept 65906 2 = true := by decide +kernel
theorem tested65906 : Done 65906 65908 := lane at65906
theorem at65908 : job kept 65908 = true := by decide +kernel
theorem tested65908 : Done 65908 65909 := one at65908
theorem at65909 : batch kept 65909 2 = true := by decide +kernel
theorem tested65909 : Done 65909 65911 := lane at65909
theorem at65911 : job kept 65911 = true := by decide +kernel
theorem tested65911 : Done 65911 65912 := one at65911
theorem at65912 : job kept 65912 = true := by decide +kernel
theorem tested65912 : Done 65912 65913 := one at65912
theorem at65913 : job kept 65913 = true := by decide +kernel
theorem tested65913 : Done 65913 65914 := one at65913
theorem at65914p0 : part 65914 0 = true := by decide +kernel
theorem at65914p1 : part 65914 1 = true := by decide +kernel
theorem at65914p2 : part 65914 2 = true := by decide +kernel
theorem at65914p3 : part 65914 3 = true := by decide +kernel
theorem tested65914 : Done 65914 65915 := one (join at65914p0 at65914p1 at65914p2 at65914p3)
theorem at65915 : job kept 65915 = true := by decide +kernel
theorem tested65915 : Done 65915 65916 := one at65915
theorem at65916 : job kept 65916 = true := by decide +kernel
theorem tested65916 : Done 65916 65917 := one at65916
theorem at65917 : batch kept 65917 3 = true := by decide +kernel
theorem tested65917 : Done 65917 65920 := lane at65917
theorem at65920p0 : part 65920 0 = true := by decide +kernel
theorem at65920p1 : part 65920 1 = true := by decide +kernel
theorem at65920p2 : part 65920 2 = true := by decide +kernel
theorem at65920p3 : part 65920 3 = true := by decide +kernel
theorem tested65920 : Done 65920 65921 := one (join at65920p0 at65920p1 at65920p2 at65920p3)
theorem at65921 : job kept 65921 = true := by decide +kernel
theorem tested65921 : Done 65921 65922 := one at65921
theorem at65922 : batch kept 65922 2 = true := by decide +kernel
theorem tested65922 : Done 65922 65924 := lane at65922
theorem at65924 : batch kept 65924 2 = true := by decide +kernel
theorem tested65924 : Done 65924 65926 := lane at65924
theorem at65926 : job kept 65926 = true := by decide +kernel
theorem tested65926 : Done 65926 65927 := one at65926
theorem at65927 : batch kept 65927 2 = true := by decide +kernel
theorem tested65927 : Done 65927 65929 := lane at65927
theorem at65929p0 : part 65929 0 = true := by decide +kernel
theorem at65929p1 : part 65929 1 = true := by decide +kernel
theorem at65929p2 : part 65929 2 = true := by decide +kernel
theorem at65929p3 : part 65929 3 = true := by decide +kernel
theorem tested65929 : Done 65929 65930 := one (join at65929p0 at65929p1 at65929p2 at65929p3)
theorem at65930 : batch kept 65930 2 = true := by decide +kernel
theorem tested65930 : Done 65930 65932 := lane at65930
theorem at65932 : job kept 65932 = true := by decide +kernel
theorem tested65932 : Done 65932 65933 := one at65932
theorem at65933 : job kept 65933 = true := by decide +kernel
theorem tested65933 : Done 65933 65934 := one at65933
theorem at65934 : job kept 65934 = true := by decide +kernel
theorem tested65934 : Done 65934 65935 := one at65934
theorem at65935 : job kept 65935 = true := by decide +kernel
theorem tested65935 : Done 65935 65936 := one at65935
theorem at65936 : job kept 65936 = true := by decide +kernel
theorem tested65936 : Done 65936 65937 := one at65936
theorem at65937 : job kept 65937 = true := by decide +kernel
theorem tested65937 : Done 65937 65938 := one at65937
theorem at65938 : batch kept 65938 2 = true := by decide +kernel
theorem tested65938 : Done 65938 65940 := lane at65938
theorem at65940 : job kept 65940 = true := by decide +kernel
theorem tested65940 : Done 65940 65941 := one at65940
theorem at65941 : job kept 65941 = true := by decide +kernel
theorem tested65941 : Done 65941 65942 := one at65941
theorem at65942 : batch kept 65942 2 = true := by decide +kernel
theorem tested65942 : Done 65942 65944 := lane at65942
theorem at65944p0 : part 65944 0 = true := by decide +kernel
theorem at65944p1 : part 65944 1 = true := by decide +kernel
theorem at65944p2 : part 65944 2 = true := by decide +kernel
theorem at65944p3 : part 65944 3 = true := by decide +kernel
theorem tested65944 : Done 65944 65945 := one (join at65944p0 at65944p1 at65944p2 at65944p3)
theorem at65945 : job kept 65945 = true := by decide +kernel
theorem tested65945 : Done 65945 65946 := one at65945
theorem at65946 : job kept 65946 = true := by decide +kernel
theorem tested65946 : Done 65946 65947 := one at65946
theorem at65947 : batch kept 65947 2 = true := by decide +kernel
theorem tested65947 : Done 65947 65949 := lane at65947
theorem at65949 : job kept 65949 = true := by decide +kernel
theorem tested65949 : Done 65949 65950 := one at65949
theorem at65950 : job kept 65950 = true := by decide +kernel
theorem tested65950 : Done 65950 65951 := one at65950
theorem at65951 : batch kept 65951 2 = true := by decide +kernel
theorem tested65951 : Done 65951 65953 := lane at65951
theorem at65953p0 : part 65953 0 = true := by decide +kernel
theorem at65953p1 : part 65953 1 = true := by decide +kernel
theorem at65953p2 : part 65953 2 = true := by decide +kernel
theorem at65953p3 : part 65953 3 = true := by decide +kernel
theorem tested65953 : Done 65953 65954 := one (join at65953p0 at65953p1 at65953p2 at65953p3)
theorem at65954 : batch kept 65954 2 = true := by decide +kernel
theorem tested65954 : Done 65954 65956 := lane at65954
theorem at65956p0 : part 65956 0 = true := by decide +kernel
theorem at65956p1 : part 65956 1 = true := by decide +kernel
theorem at65956p2 : part 65956 2 = true := by decide +kernel
theorem at65956p3 : part 65956 3 = true := by decide +kernel
theorem tested65956 : Done 65956 65957 := one (join at65956p0 at65956p1 at65956p2 at65956p3)
theorem at65957 : batch kept 65957 2 = true := by decide +kernel
theorem tested65957 : Done 65957 65959 := lane at65957
theorem at65959 : job kept 65959 = true := by decide +kernel
theorem tested65959 : Done 65959 65960 := one at65959
theorem at65960 : job kept 65960 = true := by decide +kernel
theorem tested65960 : Done 65960 65961 := one at65960
theorem at65961 : job kept 65961 = true := by decide +kernel
theorem tested65961 : Done 65961 65962 := one at65961
theorem at65962 : job kept 65962 = true := by decide +kernel
theorem tested65962 : Done 65962 65963 := one at65962
theorem at65963 : job kept 65963 = true := by decide +kernel
theorem tested65963 : Done 65963 65964 := one at65963
theorem at65964 : job kept 65964 = true := by decide +kernel
theorem tested65964 : Done 65964 65965 := one at65964
theorem at65965 : batch kept 65965 2 = true := by decide +kernel
theorem tested65965 : Done 65965 65967 := lane at65965
theorem at65967 : job kept 65967 = true := by decide +kernel
theorem tested65967 : Done 65967 65968 := one at65967
theorem at65968 : job kept 65968 = true := by decide +kernel
theorem tested65968 : Done 65968 65969 := one at65968
theorem at65969 : job kept 65969 = true := by decide +kernel
theorem tested65969 : Done 65969 65970 := one at65969
theorem at65970 : job kept 65970 = true := by decide +kernel
theorem tested65970 : Done 65970 65971 := one at65970
theorem at65971 : batch kept 65971 2 = true := by decide +kernel
theorem tested65971 : Done 65971 65973 := lane at65971
theorem at65973 : job kept 65973 = true := by decide +kernel
theorem tested65973 : Done 65973 65974 := one at65973
theorem at65974p0 : part 65974 0 = true := by decide +kernel
theorem at65974p1 : part 65974 1 = true := by decide +kernel
theorem at65974p2 : part 65974 2 = true := by decide +kernel
theorem at65974p3 : part 65974 3 = true := by decide +kernel
theorem tested65974 : Done 65974 65975 := one (join at65974p0 at65974p1 at65974p2 at65974p3)
theorem at65975 : job kept 65975 = true := by decide +kernel
theorem tested65975 : Done 65975 65976 := one at65975
theorem at65976p0 : part 65976 0 = true := by decide +kernel
theorem at65976p1 : part 65976 1 = true := by decide +kernel
theorem at65976p2 : part 65976 2 = true := by decide +kernel
theorem at65976p3 : part 65976 3 = true := by decide +kernel
theorem tested65976 : Done 65976 65977 := one (join at65976p0 at65976p1 at65976p2 at65976p3)
theorem at65977p0 : part 65977 0 = true := by decide +kernel
theorem at65977p1 : part 65977 1 = true := by decide +kernel
theorem at65977p2 : part 65977 2 = true := by decide +kernel
theorem at65977p3 : part 65977 3 = true := by decide +kernel
theorem tested65977 : Done 65977 65978 := one (join at65977p0 at65977p1 at65977p2 at65977p3)
theorem at65978 : batch kept 65978 2 = true := by decide +kernel
theorem tested65978 : Done 65978 65980 := lane at65978
theorem at65980 : job kept 65980 = true := by decide +kernel
theorem tested65980 : Done 65980 65981 := one at65980
theorem at65981 : batch kept 65981 2 = true := by decide +kernel
theorem tested65981 : Done 65981 65983 := lane at65981
theorem at65983 : job kept 65983 = true := by decide +kernel
theorem tested65983 : Done 65983 65984 := one at65983
theorem at65984 : job kept 65984 = true := by decide +kernel
theorem tested65984 : Done 65984 65985 := one at65984
theorem at65985 : job kept 65985 = true := by decide +kernel
theorem tested65985 : Done 65985 65986 := one at65985
theorem at65986 : job kept 65986 = true := by decide +kernel
theorem tested65986 : Done 65986 65987 := one at65986
theorem at65987 : job kept 65987 = true := by decide +kernel
theorem tested65987 : Done 65987 65988 := one at65987
theorem at65988 : job kept 65988 = true := by decide +kernel
theorem tested65988 : Done 65988 65989 := one at65988
theorem at65989 : job kept 65989 = true := by decide +kernel
theorem tested65989 : Done 65989 65990 := one at65989
theorem at65990 : batch kept 65990 2 = true := by decide +kernel
theorem tested65990 : Done 65990 65992 := lane at65990
theorem at65992 : job kept 65992 = true := by decide +kernel
theorem tested65992 : Done 65992 65993 := one at65992
theorem at65993 : job kept 65993 = true := by decide +kernel
theorem tested65993 : Done 65993 65994 := one at65993
theorem at65994 : job kept 65994 = true := by decide +kernel
theorem tested65994 : Done 65994 65995 := one at65994
theorem at65995 : job kept 65995 = true := by decide +kernel
theorem tested65995 : Done 65995 65996 := one at65995
theorem at65996 : batch kept 65996 2 = true := by decide +kernel
theorem tested65996 : Done 65996 65998 := lane at65996
theorem at65998 : job kept 65998 = true := by decide +kernel
theorem tested65998 : Done 65998 65999 := one at65998
theorem at65999 : batch kept 65999 2 = true := by decide +kernel
theorem tested65999 : Done 65999 66001 := lane at65999
theorem at66001p0 : part 66001 0 = true := by decide +kernel
theorem at66001p1 : part 66001 1 = true := by decide +kernel
theorem at66001p2 : part 66001 2 = true := by decide +kernel
theorem at66001p3 : part 66001 3 = true := by decide +kernel
theorem tested66001 : Done 66001 66002 := one (join at66001p0 at66001p1 at66001p2 at66001p3)
theorem at66002 : batch kept 66002 2 = true := by decide +kernel
theorem tested66002 : Done 66002 66004 := lane at66002
theorem at66004p0 : part 66004 0 = true := by decide +kernel
theorem at66004p1 : part 66004 1 = true := by decide +kernel
theorem at66004p2 : part 66004 2 = true := by decide +kernel
theorem at66004p3 : part 66004 3 = true := by decide +kernel
theorem tested66004 : Done 66004 66005 := one (join at66004p0 at66004p1 at66004p2 at66004p3)
theorem at66005 : batch kept 66005 2 = true := by decide +kernel
theorem tested66005 : Done 66005 66007 := lane at66005
theorem at66007 : batch kept 66007 2 = true := by decide +kernel
theorem tested66007 : Done 66007 66009 := lane at66007
theorem at66009p0 : part 66009 0 = true := by decide +kernel
theorem at66009p1 : part 66009 1 = true := by decide +kernel
theorem at66009p2 : part 66009 2 = true := by decide +kernel
theorem at66009p3 : part 66009 3 = true := by decide +kernel
theorem tested66009 : Done 66009 66010 := one (join at66009p0 at66009p1 at66009p2 at66009p3)
theorem at66010 : job kept 66010 = true := by decide +kernel
theorem tested66010 : Done 66010 66011 := one at66010
theorem at66011 : job kept 66011 = true := by decide +kernel
theorem tested66011 : Done 66011 66012 := one at66011
theorem at66012 : job kept 66012 = true := by decide +kernel
theorem tested66012 : Done 66012 66013 := one at66012
theorem at66013 : batch kept 66013 3 = true := by decide +kernel
theorem tested66013 : Done 66013 66016 := lane at66013
theorem at66016p0 : part 66016 0 = true := by decide +kernel
theorem at66016p1 : part 66016 1 = true := by decide +kernel
theorem at66016p2 : part 66016 2 = true := by decide +kernel
theorem at66016p3 : part 66016 3 = true := by decide +kernel
theorem tested66016 : Done 66016 66017 := one (join at66016p0 at66016p1 at66016p2 at66016p3)
theorem at66017 : batch kept 66017 2 = true := by decide +kernel
theorem tested66017 : Done 66017 66019 := lane at66017
theorem at66019 : job kept 66019 = true := by decide +kernel
theorem tested66019 : Done 66019 66020 := one at66019
theorem at66020 : batch kept 66020 2 = true := by decide +kernel
theorem tested66020 : Done 66020 66022 := lane at66020
theorem at66022 : batch kept 66022 2 = true := by decide +kernel
theorem tested66022 : Done 66022 66024 := lane at66022
theorem at66024 : job kept 66024 = true := by decide +kernel
theorem tested66024 : Done 66024 66025 := one at66024
theorem at66025p0 : part 66025 0 = true := by decide +kernel
theorem at66025p1 : part 66025 1 = true := by decide +kernel
theorem at66025p2 : part 66025 2 = true := by decide +kernel
theorem at66025p3 : part 66025 3 = true := by decide +kernel
theorem tested66025 : Done 66025 66026 := one (join at66025p0 at66025p1 at66025p2 at66025p3)
theorem at66026 : batch kept 66026 2 = true := by decide +kernel
theorem tested66026 : Done 66026 66028 := lane at66026
theorem at66028 : job kept 66028 = true := by decide +kernel
theorem tested66028 : Done 66028 66029 := one at66028
theorem at66029 : job kept 66029 = true := by decide +kernel
theorem tested66029 : Done 66029 66030 := one at66029
theorem at66030 : job kept 66030 = true := by decide +kernel
theorem tested66030 : Done 66030 66031 := one at66030
theorem at66031 : job kept 66031 = true := by decide +kernel
theorem tested66031 : Done 66031 66032 := one at66031
theorem at66032 : job kept 66032 = true := by decide +kernel
theorem tested66032 : Done 66032 66033 := one at66032
theorem at66033 : job kept 66033 = true := by decide +kernel
theorem tested66033 : Done 66033 66034 := one at66033
theorem at66034 : job kept 66034 = true := by decide +kernel
theorem tested66034 : Done 66034 66035 := one at66034
theorem at66035 : job kept 66035 = true := by decide +kernel
theorem tested66035 : Done 66035 66036 := one at66035
theorem at66036 : job kept 66036 = true := by decide +kernel
theorem tested66036 : Done 66036 66037 := one at66036
theorem at66037 : batch kept 66037 2 = true := by decide +kernel
theorem tested66037 : Done 66037 66039 := lane at66037
theorem at66039 : job kept 66039 = true := by decide +kernel
theorem tested66039 : Done 66039 66040 := one at66039
theorem at66040p0 : part 66040 0 = true := by decide +kernel
theorem at66040p1 : part 66040 1 = true := by decide +kernel
theorem at66040p2 : part 66040 2 = true := by decide +kernel
theorem at66040p3 : part 66040 3 = true := by decide +kernel
theorem tested66040 : Done 66040 66041 := one (join at66040p0 at66040p1 at66040p2 at66040p3)
theorem at66041 : batch kept 66041 2 = true := by decide +kernel
theorem tested66041 : Done 66041 66043 := lane at66041
theorem at66043 : batch kept 66043 2 = true := by decide +kernel
theorem tested66043 : Done 66043 66045 := lane at66043
theorem at66045 : job kept 66045 = true := by decide +kernel
theorem tested66045 : Done 66045 66046 := one at66045
theorem at66046p0 : part 66046 0 = true := by decide +kernel
theorem at66046p1 : part 66046 1 = true := by decide +kernel
theorem at66046p2 : part 66046 2 = true := by decide +kernel
theorem at66046p3 : part 66046 3 = true := by decide +kernel
theorem tested66046 : Done 66046 66047 := one (join at66046p0 at66046p1 at66046p2 at66046p3)
theorem at66047 : batch kept 66047 2 = true := by decide +kernel
theorem tested66047 : Done 66047 66049 := lane at66047
theorem at66049p0 : part 66049 0 = true := by decide +kernel
theorem at66049p1 : part 66049 1 = true := by decide +kernel
theorem at66049p2 : part 66049 2 = true := by decide +kernel
theorem at66049p3 : part 66049 3 = true := by decide +kernel
theorem tested66049 : Done 66049 66050 := one (join at66049p0 at66049p1 at66049p2 at66049p3)

theorem page65762 : Done 65762 66050 :=
  (pair (pair (pair (pair (pair (pair (pair tested65762 (pair tested65764 tested65765)) (pair tested65766 (pair tested65767 tested65769))) (pair (pair tested65770 (pair tested65771 tested65773)) (pair (pair tested65775 tested65776) (pair tested65777 tested65778)))) (pair (pair (pair tested65779 (pair tested65780 tested65781)) (pair (pair tested65782 tested65784) (pair tested65785 tested65786))) (pair (pair tested65788 (pair tested65789 tested65791)) (pair (pair tested65792 tested65793) (pair tested65794 tested65795))))) (pair (pair (pair (pair tested65796 (pair tested65797 tested65799)) (pair tested65800 (pair tested65801 tested65802))) (pair (pair tested65804 (pair tested65806 tested65807)) (pair (pair tested65809 tested65810) (pair tested65812 tested65813)))) (pair (pair (pair tested65814 (pair tested65815 tested65816)) (pair (pair tested65817 tested65818) (pair tested65820 tested65821))) (pair (pair tested65823 (pair tested65824 tested65825)) (pair (pair tested65826 tested65827) (pair tested65829 tested65830)))))) (pair (pair (pair (pair (pair tested65831 (pair tested65833 tested65834)) (pair tested65836 (pair tested65837 tested65839))) (pair (pair tested65841 (pair tested65842 tested65844)) (pair (pair tested65845 tested65848) (pair tested65849 tested65850)))) (pair (pair (pair tested65851 (pair tested65852 tested65854)) (pair (pair tested65855 tested65856) (pair tested65857 tested65858))) (pair (pair tested65860 (pair tested65861 tested65863)) (pair (pair tested65865 tested65866) (pair tested65867 tested65869))))) (pair (pair (pair (pair tested65870 (pair tested65872 tested65873)) (pair (pair tested65875 tested65876) (pair tested65878 tested65879))) (pair (pair tested65880 (pair tested65881 tested65882)) (pair (pair tested65884 tested65885) (pair tested65886 tested65887)))) (pair (pair (pair tested65889 (pair tested65890 tested65891)) (pair (pair tested65892 tested65893) (pair tested65895 tested65896))) (pair (pair tested65897 (pair tested65899 tested65900)) (pair (pair tested65902 tested65904) (pair tested65905 tested65906))))))) (pair (pair (pair (pair (pair (pair tested65908 (pair tested65909 tested65911)) (pair tested65912 (pair tested65913 tested65914))) (pair (pair tested65915 (pair tested65916 tested65917)) (pair (pair tested65920 tested65921) (pair tested65922 tested65924)))) (pair (pair (pair tested65926 (pair tested65927 tested65929)) (pair (pair tested65930 tested65932) (pair tested65933 tested65934))) (pair (pair tested65935 (pair tested65936 tested65937)) (pair (pair tested65938 tested65940) (pair tested65941 tested65942))))) (pair (pair (pair (pair tested65944 (pair tested65945 tested65946)) (pair tested65947 (pair tested65949 tested65950))) (pair (pair tested65951 (pair tested65953 tested65954)) (pair (pair tested65956 tested65957) (pair tested65959 tested65960)))) (pair (pair (pair tested65961 (pair tested65962 tested65963)) (pair (pair tested65964 tested65965) (pair tested65967 tested65968))) (pair (pair tested65969 (pair tested65970 tested65971)) (pair (pair tested65973 tested65974) (pair tested65975 tested65976)))))) (pair (pair (pair (pair (pair tested65977 (pair tested65978 tested65980)) (pair tested65981 (pair tested65983 tested65984))) (pair (pair tested65985 (pair tested65986 tested65987)) (pair (pair tested65988 tested65989) (pair tested65990 tested65992)))) (pair (pair (pair tested65993 (pair tested65994 tested65995)) (pair (pair tested65996 tested65998) (pair tested65999 tested66001))) (pair (pair tested66002 (pair tested66004 tested66005)) (pair (pair tested66007 tested66009) (pair tested66010 tested66011))))) (pair (pair (pair (pair tested66012 (pair tested66013 tested66016)) (pair (pair tested66017 tested66019) (pair tested66020 tested66022))) (pair (pair tested66024 (pair tested66025 tested66026)) (pair (pair tested66028 tested66029) (pair tested66030 tested66031)))) (pair (pair (pair tested66032 (pair tested66033 tested66034)) (pair (pair tested66035 tested66036) (pair tested66037 tested66039))) (pair (pair tested66040 (pair tested66041 tested66043)) (pair (pair tested66045 tested66046) (pair tested66047 tested66049))))))))

end A366724.Junco
#print axioms A366724.Junco.page65762
