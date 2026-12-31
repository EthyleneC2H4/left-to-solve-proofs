import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at68743 : batch kept 68743 2 = true := by decide +kernel
theorem tested68743 : Done 68743 68745 := lane at68743
theorem at68745 : job kept 68745 = true := by decide +kernel
theorem tested68745 : Done 68745 68746 := one at68745
theorem at68746p0 : part 68746 0 = true := by decide +kernel
theorem at68746p1 : part 68746 1 = true := by decide +kernel
theorem at68746p2 : part 68746 2 = true := by decide +kernel
theorem at68746p3 : part 68746 3 = true := by decide +kernel
theorem tested68746 : Done 68746 68747 := one (join at68746p0 at68746p1 at68746p2 at68746p3)
theorem at68747 : job kept 68747 = true := by decide +kernel
theorem tested68747 : Done 68747 68748 := one at68747
theorem at68748 : job kept 68748 = true := by decide +kernel
theorem tested68748 : Done 68748 68749 := one at68748
theorem at68749 : job kept 68749 = true := by decide +kernel
theorem tested68749 : Done 68749 68750 := one at68749
theorem at68750 : batch kept 68750 2 = true := by decide +kernel
theorem tested68750 : Done 68750 68752 := lane at68750
theorem at68752 : job kept 68752 = true := by decide +kernel
theorem tested68752 : Done 68752 68753 := one at68752
theorem at68753 : job kept 68753 = true := by decide +kernel
theorem tested68753 : Done 68753 68754 := one at68753
theorem at68754 : job kept 68754 = true := by decide +kernel
theorem tested68754 : Done 68754 68755 := one at68754
theorem at68755 : job kept 68755 = true := by decide +kernel
theorem tested68755 : Done 68755 68756 := one at68755
theorem at68756 : batch kept 68756 2 = true := by decide +kernel
theorem tested68756 : Done 68756 68758 := lane at68756
theorem at68758 : batch kept 68758 2 = true := by decide +kernel
theorem tested68758 : Done 68758 68760 := lane at68758
theorem at68760 : job kept 68760 = true := by decide +kernel
theorem tested68760 : Done 68760 68761 := one at68760
theorem at68761p0 : part 68761 0 = true := by decide +kernel
theorem at68761p1 : part 68761 1 = true := by decide +kernel
theorem at68761p2 : part 68761 2 = true := by decide +kernel
theorem at68761p3 : part 68761 3 = true := by decide +kernel
theorem tested68761 : Done 68761 68762 := one (join at68761p0 at68761p1 at68761p2 at68761p3)
theorem at68762 : batch kept 68762 2 = true := by decide +kernel
theorem tested68762 : Done 68762 68764 := lane at68762
theorem at68764 : job kept 68764 = true := by decide +kernel
theorem tested68764 : Done 68764 68765 := one at68764
theorem at68765 : batch kept 68765 2 = true := by decide +kernel
theorem tested68765 : Done 68765 68767 := lane at68765
theorem at68767 : batch kept 68767 2 = true := by decide +kernel
theorem tested68767 : Done 68767 68769 := lane at68767
theorem at68769p0 : part 68769 0 = true := by decide +kernel
theorem at68769p1 : part 68769 1 = true := by decide +kernel
theorem at68769p2 : part 68769 2 = true := by decide +kernel
theorem at68769p3 : part 68769 3 = true := by decide +kernel
theorem tested68769 : Done 68769 68770 := one (join at68769p0 at68769p1 at68769p2 at68769p3)
theorem at68770 : job kept 68770 = true := by decide +kernel
theorem tested68770 : Done 68770 68771 := one at68770
theorem at68771 : batch kept 68771 2 = true := by decide +kernel
theorem tested68771 : Done 68771 68773 := lane at68771
theorem at68773 : batch kept 68773 2 = true := by decide +kernel
theorem tested68773 : Done 68773 68775 := lane at68773
theorem at68775 : job kept 68775 = true := by decide +kernel
theorem tested68775 : Done 68775 68776 := one at68775
theorem at68776p0 : part 68776 0 = true := by decide +kernel
theorem at68776p1 : part 68776 1 = true := by decide +kernel
theorem at68776p2 : part 68776 2 = true := by decide +kernel
theorem at68776p3 : part 68776 3 = true := by decide +kernel
theorem tested68776 : Done 68776 68777 := one (join at68776p0 at68776p1 at68776p2 at68776p3)
theorem at68777 : batch kept 68777 2 = true := by decide +kernel
theorem tested68777 : Done 68777 68779 := lane at68777
theorem at68779 : batch kept 68779 2 = true := by decide +kernel
theorem tested68779 : Done 68779 68781 := lane at68779
theorem at68781 : job kept 68781 = true := by decide +kernel
theorem tested68781 : Done 68781 68782 := one at68781
theorem at68782 : batch kept 68782 2 = true := by decide +kernel
theorem tested68782 : Done 68782 68784 := lane at68782
theorem at68784p0 : part 68784 0 = true := by decide +kernel
theorem at68784p1 : part 68784 1 = true := by decide +kernel
theorem at68784p2 : part 68784 2 = true := by decide +kernel
theorem at68784p3 : part 68784 3 = true := by decide +kernel
theorem tested68784 : Done 68784 68785 := one (join at68784p0 at68784p1 at68784p2 at68784p3)
theorem at68785p0 : part 68785 0 = true := by decide +kernel
theorem at68785p1 : part 68785 1 = true := by decide +kernel
theorem at68785p2 : part 68785 2 = true := by decide +kernel
theorem at68785p3 : part 68785 3 = true := by decide +kernel
theorem tested68785 : Done 68785 68786 := one (join at68785p0 at68785p1 at68785p2 at68785p3)
theorem at68786 : batch kept 68786 2 = true := by decide +kernel
theorem tested68786 : Done 68786 68788 := lane at68786
theorem at68788 : job kept 68788 = true := by decide +kernel
theorem tested68788 : Done 68788 68789 := one at68788
theorem at68789 : batch kept 68789 2 = true := by decide +kernel
theorem tested68789 : Done 68789 68791 := lane at68789
theorem at68791 : job kept 68791 = true := by decide +kernel
theorem tested68791 : Done 68791 68792 := one at68791
theorem at68792 : job kept 68792 = true := by decide +kernel
theorem tested68792 : Done 68792 68793 := one at68792
theorem at68793 : job kept 68793 = true := by decide +kernel
theorem tested68793 : Done 68793 68794 := one at68793
theorem at68794 : job kept 68794 = true := by decide +kernel
theorem tested68794 : Done 68794 68795 := one at68794
theorem at68795 : job kept 68795 = true := by decide +kernel
theorem tested68795 : Done 68795 68796 := one at68795
theorem at68796 : job kept 68796 = true := by decide +kernel
theorem tested68796 : Done 68796 68797 := one at68796
theorem at68797 : batch kept 68797 2 = true := by decide +kernel
theorem tested68797 : Done 68797 68799 := lane at68797
theorem at68799 : job kept 68799 = true := by decide +kernel
theorem tested68799 : Done 68799 68800 := one at68799
theorem at68800 : job kept 68800 = true := by decide +kernel
theorem tested68800 : Done 68800 68801 := one at68800
theorem at68801 : job kept 68801 = true := by decide +kernel
theorem tested68801 : Done 68801 68802 := one at68801
theorem at68802 : job kept 68802 = true := by decide +kernel
theorem tested68802 : Done 68802 68803 := one at68802
theorem at68803 : batch kept 68803 2 = true := by decide +kernel
theorem tested68803 : Done 68803 68805 := lane at68803
theorem at68805 : job kept 68805 = true := by decide +kernel
theorem tested68805 : Done 68805 68806 := one at68805
theorem at68806 : job kept 68806 = true := by decide +kernel
theorem tested68806 : Done 68806 68807 := one at68806
theorem at68807 : batch kept 68807 2 = true := by decide +kernel
theorem tested68807 : Done 68807 68809 := lane at68807
theorem at68809p0 : part 68809 0 = true := by decide +kernel
theorem at68809p1 : part 68809 1 = true := by decide +kernel
theorem at68809p2 : part 68809 2 = true := by decide +kernel
theorem at68809p3 : part 68809 3 = true := by decide +kernel
theorem tested68809 : Done 68809 68810 := one (join at68809p0 at68809p1 at68809p2 at68809p3)
theorem at68810 : batch kept 68810 2 = true := by decide +kernel
theorem tested68810 : Done 68810 68812 := lane at68810
theorem at68812 : job kept 68812 = true := by decide +kernel
theorem tested68812 : Done 68812 68813 := one at68812
theorem at68813 : batch kept 68813 2 = true := by decide +kernel
theorem tested68813 : Done 68813 68815 := lane at68813
theorem at68815 : job kept 68815 = true := by decide +kernel
theorem tested68815 : Done 68815 68816 := one at68815
theorem at68816 : job kept 68816 = true := by decide +kernel
theorem tested68816 : Done 68816 68817 := one at68816
theorem at68817 : job kept 68817 = true := by decide +kernel
theorem tested68817 : Done 68817 68818 := one at68817
theorem at68818 : job kept 68818 = true := by decide +kernel
theorem tested68818 : Done 68818 68819 := one at68818
theorem at68819 : job kept 68819 = true := by decide +kernel
theorem tested68819 : Done 68819 68820 := one at68819
theorem at68820 : job kept 68820 = true := by decide +kernel
theorem tested68820 : Done 68820 68821 := one at68820
theorem at68821 : batch kept 68821 2 = true := by decide +kernel
theorem tested68821 : Done 68821 68823 := lane at68821
theorem at68823 : job kept 68823 = true := by decide +kernel
theorem tested68823 : Done 68823 68824 := one at68823
theorem at68824 : job kept 68824 = true := by decide +kernel
theorem tested68824 : Done 68824 68825 := one at68824
theorem at68825 : job kept 68825 = true := by decide +kernel
theorem tested68825 : Done 68825 68826 := one at68825
theorem at68826 : job kept 68826 = true := by decide +kernel
theorem tested68826 : Done 68826 68827 := one at68826
theorem at68827 : batch kept 68827 3 = true := by decide +kernel
theorem tested68827 : Done 68827 68830 := lane at68827
theorem at68830 : job kept 68830 = true := by decide +kernel
theorem tested68830 : Done 68830 68831 := one at68830
theorem at68831 : batch kept 68831 2 = true := by decide +kernel
theorem tested68831 : Done 68831 68833 := lane at68831
theorem at68833p0 : part 68833 0 = true := by decide +kernel
theorem at68833p1 : part 68833 1 = true := by decide +kernel
theorem at68833p2 : part 68833 2 = true := by decide +kernel
theorem at68833p3 : part 68833 3 = true := by decide +kernel
theorem tested68833 : Done 68833 68834 := one (join at68833p0 at68833p1 at68833p2 at68833p3)
theorem at68834 : batch kept 68834 2 = true := by decide +kernel
theorem tested68834 : Done 68834 68836 := lane at68834
theorem at68836p0 : part 68836 0 = true := by decide +kernel
theorem at68836p1 : part 68836 1 = true := by decide +kernel
theorem at68836p2 : part 68836 2 = true := by decide +kernel
theorem at68836p3 : part 68836 3 = true := by decide +kernel
theorem tested68836 : Done 68836 68837 := one (join at68836p0 at68836p1 at68836p2 at68836p3)
theorem at68837 : batch kept 68837 2 = true := by decide +kernel
theorem tested68837 : Done 68837 68839 := lane at68837
theorem at68839 : job kept 68839 = true := by decide +kernel
theorem tested68839 : Done 68839 68840 := one at68839
theorem at68840 : job kept 68840 = true := by decide +kernel
theorem tested68840 : Done 68840 68841 := one at68840
theorem at68841 : job kept 68841 = true := by decide +kernel
theorem tested68841 : Done 68841 68842 := one at68841
theorem at68842 : batch kept 68842 2 = true := by decide +kernel
theorem tested68842 : Done 68842 68844 := lane at68842
theorem at68844 : job kept 68844 = true := by decide +kernel
theorem tested68844 : Done 68844 68845 := one at68844
theorem at68845 : batch kept 68845 2 = true := by decide +kernel
theorem tested68845 : Done 68845 68847 := lane at68845
theorem at68847 : job kept 68847 = true := by decide +kernel
theorem tested68847 : Done 68847 68848 := one at68847
theorem at68848 : job kept 68848 = true := by decide +kernel
theorem tested68848 : Done 68848 68849 := one at68848
theorem at68849 : batch kept 68849 2 = true := by decide +kernel
theorem tested68849 : Done 68849 68851 := lane at68849
theorem at68851 : job kept 68851 = true := by decide +kernel
theorem tested68851 : Done 68851 68852 := one at68851
theorem at68852 : batch kept 68852 2 = true := by decide +kernel
theorem tested68852 : Done 68852 68854 := lane at68852
theorem at68854p0 : part 68854 0 = true := by decide +kernel
theorem at68854p1 : part 68854 1 = true := by decide +kernel
theorem at68854p2 : part 68854 2 = true := by decide +kernel
theorem at68854p3 : part 68854 3 = true := by decide +kernel
theorem tested68854 : Done 68854 68855 := one (join at68854p0 at68854p1 at68854p2 at68854p3)
theorem at68855 : job kept 68855 = true := by decide +kernel
theorem tested68855 : Done 68855 68856 := one at68855
theorem at68856 : job kept 68856 = true := by decide +kernel
theorem tested68856 : Done 68856 68857 := one at68856
theorem at68857 : job kept 68857 = true := by decide +kernel
theorem tested68857 : Done 68857 68858 := one at68857
theorem at68858 : batch kept 68858 2 = true := by decide +kernel
theorem tested68858 : Done 68858 68860 := lane at68858
theorem at68860p0 : part 68860 0 = true := by decide +kernel
theorem at68860p1 : part 68860 1 = true := by decide +kernel
theorem at68860p2 : part 68860 2 = true := by decide +kernel
theorem at68860p3 : part 68860 3 = true := by decide +kernel
theorem tested68860 : Done 68860 68861 := one (join at68860p0 at68860p1 at68860p2 at68860p3)
theorem at68861 : batch kept 68861 3 = true := by decide +kernel
theorem tested68861 : Done 68861 68864 := lane at68861
theorem at68864 : job kept 68864 = true := by decide +kernel
theorem tested68864 : Done 68864 68865 := one at68864
theorem at68865p0 : part 68865 0 = true := by decide +kernel
theorem at68865p1 : part 68865 1 = true := by decide +kernel
theorem at68865p2 : part 68865 2 = true := by decide +kernel
theorem at68865p3 : part 68865 3 = true := by decide +kernel
theorem tested68865 : Done 68865 68866 := one (join at68865p0 at68865p1 at68865p2 at68865p3)
theorem at68866 : job kept 68866 = true := by decide +kernel
theorem tested68866 : Done 68866 68867 := one at68866
theorem at68867 : job kept 68867 = true := by decide +kernel
theorem tested68867 : Done 68867 68868 := one at68867
theorem at68868 : job kept 68868 = true := by decide +kernel
theorem tested68868 : Done 68868 68869 := one at68868
theorem at68869 : batch kept 68869 2 = true := by decide +kernel
theorem tested68869 : Done 68869 68871 := lane at68869
theorem at68871 : job kept 68871 = true := by decide +kernel
theorem tested68871 : Done 68871 68872 := one at68871
theorem at68872 : job kept 68872 = true := by decide +kernel
theorem tested68872 : Done 68872 68873 := one at68872
theorem at68873 : job kept 68873 = true := by decide +kernel
theorem tested68873 : Done 68873 68874 := one at68873
theorem at68874 : job kept 68874 = true := by decide +kernel
theorem tested68874 : Done 68874 68875 := one at68874
theorem at68875 : job kept 68875 = true := by decide +kernel
theorem tested68875 : Done 68875 68876 := one at68875
theorem at68876 : batch kept 68876 2 = true := by decide +kernel
theorem tested68876 : Done 68876 68878 := lane at68876
theorem at68878 : batch kept 68878 2 = true := by decide +kernel
theorem tested68878 : Done 68878 68880 := lane at68878
theorem at68880 : job kept 68880 = true := by decide +kernel
theorem tested68880 : Done 68880 68881 := one at68880
theorem at68881p0 : part 68881 0 = true := by decide +kernel
theorem at68881p1 : part 68881 1 = true := by decide +kernel
theorem at68881p2 : part 68881 2 = true := by decide +kernel
theorem at68881p3 : part 68881 3 = true := by decide +kernel
theorem tested68881 : Done 68881 68882 := one (join at68881p0 at68881p1 at68881p2 at68881p3)
theorem at68882 : batch kept 68882 2 = true := by decide +kernel
theorem tested68882 : Done 68882 68884 := lane at68882
theorem at68884p0 : part 68884 0 = true := by decide +kernel
theorem at68884p1 : part 68884 1 = true := by decide +kernel
theorem at68884p2 : part 68884 2 = true := by decide +kernel
theorem at68884p3 : part 68884 3 = true := by decide +kernel
theorem tested68884 : Done 68884 68885 := one (join at68884p0 at68884p1 at68884p2 at68884p3)
theorem at68885 : job kept 68885 = true := by decide +kernel
theorem tested68885 : Done 68885 68886 := one at68885
theorem at68886 : job kept 68886 = true := by decide +kernel
theorem tested68886 : Done 68886 68887 := one at68886
theorem at68887 : batch kept 68887 2 = true := by decide +kernel
theorem tested68887 : Done 68887 68889 := lane at68887
theorem at68889p0 : part 68889 0 = true := by decide +kernel
theorem at68889p1 : part 68889 1 = true := by decide +kernel
theorem at68889p2 : part 68889 2 = true := by decide +kernel
theorem at68889p3 : part 68889 3 = true := by decide +kernel
theorem tested68889 : Done 68889 68890 := one (join at68889p0 at68889p1 at68889p2 at68889p3)
theorem at68890 : job kept 68890 = true := by decide +kernel
theorem tested68890 : Done 68890 68891 := one at68890
theorem at68891 : batch kept 68891 2 = true := by decide +kernel
theorem tested68891 : Done 68891 68893 := lane at68891
theorem at68893 : batch kept 68893 2 = true := by decide +kernel
theorem tested68893 : Done 68893 68895 := lane at68893
theorem at68895 : job kept 68895 = true := by decide +kernel
theorem tested68895 : Done 68895 68896 := one at68895
theorem at68896p0 : part 68896 0 = true := by decide +kernel
theorem at68896p1 : part 68896 1 = true := by decide +kernel
theorem at68896p2 : part 68896 2 = true := by decide +kernel
theorem at68896p3 : part 68896 3 = true := by decide +kernel
theorem tested68896 : Done 68896 68897 := one (join at68896p0 at68896p1 at68896p2 at68896p3)
theorem at68897 : batch kept 68897 2 = true := by decide +kernel
theorem tested68897 : Done 68897 68899 := lane at68897
theorem at68899 : job kept 68899 = true := by decide +kernel
theorem tested68899 : Done 68899 68900 := one at68899
theorem at68900 : batch kept 68900 2 = true := by decide +kernel
theorem tested68900 : Done 68900 68902 := lane at68900
theorem at68902 : job kept 68902 = true := by decide +kernel
theorem tested68902 : Done 68902 68903 := one at68902
theorem at68903 : job kept 68903 = true := by decide +kernel
theorem tested68903 : Done 68903 68904 := one at68903
theorem at68904 : job kept 68904 = true := by decide +kernel
theorem tested68904 : Done 68904 68905 := one at68904
theorem at68905p0 : part 68905 0 = true := by decide +kernel
theorem at68905p1 : part 68905 1 = true := by decide +kernel
theorem at68905p2 : part 68905 2 = true := by decide +kernel
theorem at68905p3 : part 68905 3 = true := by decide +kernel
theorem tested68905 : Done 68905 68906 := one (join at68905p0 at68905p1 at68905p2 at68905p3)
theorem at68906 : batch kept 68906 2 = true := by decide +kernel
theorem tested68906 : Done 68906 68908 := lane at68906
theorem at68908 : job kept 68908 = true := by decide +kernel
theorem tested68908 : Done 68908 68909 := one at68908
theorem at68909 : job kept 68909 = true := by decide +kernel
theorem tested68909 : Done 68909 68910 := one at68909
theorem at68910 : job kept 68910 = true := by decide +kernel
theorem tested68910 : Done 68910 68911 := one at68910
theorem at68911 : batch kept 68911 2 = true := by decide +kernel
theorem tested68911 : Done 68911 68913 := lane at68911
theorem at68913 : job kept 68913 = true := by decide +kernel
theorem tested68913 : Done 68913 68914 := one at68913
theorem at68914p0 : part 68914 0 = true := by decide +kernel
theorem at68914p1 : part 68914 1 = true := by decide +kernel
theorem at68914p2 : part 68914 2 = true := by decide +kernel
theorem at68914p3 : part 68914 3 = true := by decide +kernel
theorem tested68914 : Done 68914 68915 := one (join at68914p0 at68914p1 at68914p2 at68914p3)
theorem at68915 : job kept 68915 = true := by decide +kernel
theorem tested68915 : Done 68915 68916 := one at68915
theorem at68916 : job kept 68916 = true := by decide +kernel
theorem tested68916 : Done 68916 68917 := one at68916
theorem at68917 : batch kept 68917 2 = true := by decide +kernel
theorem tested68917 : Done 68917 68919 := lane at68917
theorem at68919 : job kept 68919 = true := by decide +kernel
theorem tested68919 : Done 68919 68920 := one at68919
theorem at68920 : job kept 68920 = true := by decide +kernel
theorem tested68920 : Done 68920 68921 := one at68920
theorem at68921 : job kept 68921 = true := by decide +kernel
theorem tested68921 : Done 68921 68922 := one at68921
theorem at68922 : batch kept 68922 2 = true := by decide +kernel
theorem tested68922 : Done 68922 68924 := lane at68922
theorem at68924 : batch kept 68924 2 = true := by decide +kernel
theorem tested68924 : Done 68924 68926 := lane at68924
theorem at68926 : job kept 68926 = true := by decide +kernel
theorem tested68926 : Done 68926 68927 := one at68926
theorem at68927 : job kept 68927 = true := by decide +kernel
theorem tested68927 : Done 68927 68928 := one at68927
theorem at68928 : job kept 68928 = true := by decide +kernel
theorem tested68928 : Done 68928 68929 := one at68928
theorem at68929p0 : part 68929 0 = true := by decide +kernel
theorem at68929p1 : part 68929 1 = true := by decide +kernel
theorem at68929p2 : part 68929 2 = true := by decide +kernel
theorem at68929p3 : part 68929 3 = true := by decide +kernel
theorem tested68929 : Done 68929 68930 := one (join at68929p0 at68929p1 at68929p2 at68929p3)
theorem at68930 : batch kept 68930 2 = true := by decide +kernel
theorem tested68930 : Done 68930 68932 := lane at68930
theorem at68932 : job kept 68932 = true := by decide +kernel
theorem tested68932 : Done 68932 68933 := one at68932
theorem at68933 : batch kept 68933 2 = true := by decide +kernel
theorem tested68933 : Done 68933 68935 := lane at68933
theorem at68935 : job kept 68935 = true := by decide +kernel
theorem tested68935 : Done 68935 68936 := one at68935
theorem at68936 : job kept 68936 = true := by decide +kernel
theorem tested68936 : Done 68936 68937 := one at68936
theorem at68937 : job kept 68937 = true := by decide +kernel
theorem tested68937 : Done 68937 68938 := one at68937
theorem at68938 : job kept 68938 = true := by decide +kernel
theorem tested68938 : Done 68938 68939 := one at68938
theorem at68939 : batch kept 68939 2 = true := by decide +kernel
theorem tested68939 : Done 68939 68941 := lane at68939
theorem at68941 : batch kept 68941 2 = true := by decide +kernel
theorem tested68941 : Done 68941 68943 := lane at68941
theorem at68943 : job kept 68943 = true := by decide +kernel
theorem tested68943 : Done 68943 68944 := one at68943
theorem at68944p0 : part 68944 0 = true := by decide +kernel
theorem at68944p1 : part 68944 1 = true := by decide +kernel
theorem at68944p2 : part 68944 2 = true := by decide +kernel
theorem at68944p3 : part 68944 3 = true := by decide +kernel
theorem tested68944 : Done 68944 68945 := one (join at68944p0 at68944p1 at68944p2 at68944p3)
theorem at68945 : job kept 68945 = true := by decide +kernel
theorem tested68945 : Done 68945 68946 := one at68945
theorem at68946 : job kept 68946 = true := by decide +kernel
theorem tested68946 : Done 68946 68947 := one at68946
theorem at68947 : batch kept 68947 2 = true := by decide +kernel
theorem tested68947 : Done 68947 68949 := lane at68947
theorem at68949 : job kept 68949 = true := by decide +kernel
theorem tested68949 : Done 68949 68950 := one at68949
theorem at68950 : job kept 68950 = true := by decide +kernel
theorem tested68950 : Done 68950 68951 := one at68950
theorem at68951 : job kept 68951 = true := by decide +kernel
theorem tested68951 : Done 68951 68952 := one at68951
theorem at68952 : job kept 68952 = true := by decide +kernel
theorem tested68952 : Done 68952 68953 := one at68952
theorem at68953 : job kept 68953 = true := by decide +kernel
theorem tested68953 : Done 68953 68954 := one at68953
theorem at68954 : batch kept 68954 2 = true := by decide +kernel
theorem tested68954 : Done 68954 68956 := lane at68954
theorem at68956p0 : part 68956 0 = true := by decide +kernel
theorem at68956p1 : part 68956 1 = true := by decide +kernel
theorem at68956p2 : part 68956 2 = true := by decide +kernel
theorem at68956p3 : part 68956 3 = true := by decide +kernel
theorem tested68956 : Done 68956 68957 := one (join at68956p0 at68956p1 at68956p2 at68956p3)
theorem at68957 : batch kept 68957 2 = true := by decide +kernel
theorem tested68957 : Done 68957 68959 := lane at68957
theorem at68959 : job kept 68959 = true := by decide +kernel
theorem tested68959 : Done 68959 68960 := one at68959
theorem at68960 : job kept 68960 = true := by decide +kernel
theorem tested68960 : Done 68960 68961 := one at68960
theorem at68961 : job kept 68961 = true := by decide +kernel
theorem tested68961 : Done 68961 68962 := one at68961
theorem at68962 : batch kept 68962 2 = true := by decide +kernel
theorem tested68962 : Done 68962 68964 := lane at68962
theorem at68964 : job kept 68964 = true := by decide +kernel
theorem tested68964 : Done 68964 68965 := one at68964
theorem at68965 : job kept 68965 = true := by decide +kernel
theorem tested68965 : Done 68965 68966 := one at68965
theorem at68966 : batch kept 68966 2 = true := by decide +kernel
theorem tested68966 : Done 68966 68968 := lane at68966
theorem at68968 : job kept 68968 = true := by decide +kernel
theorem tested68968 : Done 68968 68969 := one at68968
theorem at68969 : job kept 68969 = true := by decide +kernel
theorem tested68969 : Done 68969 68970 := one at68969
theorem at68970 : job kept 68970 = true := by decide +kernel
theorem tested68970 : Done 68970 68971 := one at68970
theorem at68971 : batch kept 68971 2 = true := by decide +kernel
theorem tested68971 : Done 68971 68973 := lane at68971
theorem at68973 : job kept 68973 = true := by decide +kernel
theorem tested68973 : Done 68973 68974 := one at68973
theorem at68974 : job kept 68974 = true := by decide +kernel
theorem tested68974 : Done 68974 68975 := one at68974
theorem at68975 : job kept 68975 = true := by decide +kernel
theorem tested68975 : Done 68975 68976 := one at68975
theorem at68976 : job kept 68976 = true := by decide +kernel
theorem tested68976 : Done 68976 68977 := one at68976
theorem at68977p0 : part 68977 0 = true := by decide +kernel
theorem at68977p1 : part 68977 1 = true := by decide +kernel
theorem at68977p2 : part 68977 2 = true := by decide +kernel
theorem at68977p3 : part 68977 3 = true := by decide +kernel
theorem tested68977 : Done 68977 68978 := one (join at68977p0 at68977p1 at68977p2 at68977p3)
theorem at68978 : batch kept 68978 2 = true := by decide +kernel
theorem tested68978 : Done 68978 68980 := lane at68978
theorem at68980p0 : part 68980 0 = true := by decide +kernel
theorem at68980p1 : part 68980 1 = true := by decide +kernel
theorem at68980p2 : part 68980 2 = true := by decide +kernel
theorem at68980p3 : part 68980 3 = true := by decide +kernel
theorem tested68980 : Done 68980 68981 := one (join at68980p0 at68980p1 at68980p2 at68980p3)
theorem at68981 : batch kept 68981 3 = true := by decide +kernel
theorem tested68981 : Done 68981 68984 := lane at68981
theorem at68984 : job kept 68984 = true := by decide +kernel
theorem tested68984 : Done 68984 68985 := one at68984
theorem at68985 : job kept 68985 = true := by decide +kernel
theorem tested68985 : Done 68985 68986 := one at68985
theorem at68986p0 : part 68986 0 = true := by decide +kernel
theorem at68986p1 : part 68986 1 = true := by decide +kernel
theorem at68986p2 : part 68986 2 = true := by decide +kernel
theorem at68986p3 : part 68986 3 = true := by decide +kernel
theorem tested68986 : Done 68986 68987 := one (join at68986p0 at68986p1 at68986p2 at68986p3)
theorem at68987 : batch kept 68987 2 = true := by decide +kernel
theorem tested68987 : Done 68987 68989 := lane at68987
theorem at68989 : batch kept 68989 2 = true := by decide +kernel
theorem tested68989 : Done 68989 68991 := lane at68989
theorem at68991 : job kept 68991 = true := by decide +kernel
theorem tested68991 : Done 68991 68992 := one at68991
theorem at68992 : job kept 68992 = true := by decide +kernel
theorem tested68992 : Done 68992 68993 := one at68992
theorem at68993 : job kept 68993 = true := by decide +kernel
theorem tested68993 : Done 68993 68994 := one at68993
theorem at68994 : job kept 68994 = true := by decide +kernel
theorem tested68994 : Done 68994 68995 := one at68994
theorem at68995 : batch kept 68995 2 = true := by decide +kernel
theorem tested68995 : Done 68995 68997 := lane at68995
theorem at68997 : job kept 68997 = true := by decide +kernel
theorem tested68997 : Done 68997 68998 := one at68997
theorem at68998 : job kept 68998 = true := by decide +kernel
theorem tested68998 : Done 68998 68999 := one at68998
theorem at68999 : job kept 68999 = true := by decide +kernel
theorem tested68999 : Done 68999 69000 := one at68999
theorem at69000 : job kept 69000 = true := by decide +kernel
theorem tested69000 : Done 69000 69001 := one at69000
theorem at69001p0 : part 69001 0 = true := by decide +kernel
theorem at69001p1 : part 69001 1 = true := by decide +kernel
theorem at69001p2 : part 69001 2 = true := by decide +kernel
theorem at69001p3 : part 69001 3 = true := by decide +kernel
theorem tested69001 : Done 69001 69002 := one (join at69001p0 at69001p1 at69001p2 at69001p3)
theorem at69002 : batch kept 69002 2 = true := by decide +kernel
theorem tested69002 : Done 69002 69004 := lane at69002
theorem at69004 : job kept 69004 = true := by decide +kernel
theorem tested69004 : Done 69004 69005 := one at69004
theorem at69005 : batch kept 69005 2 = true := by decide +kernel
theorem tested69005 : Done 69005 69007 := lane at69005
theorem at69007 : batch kept 69007 2 = true := by decide +kernel
theorem tested69007 : Done 69007 69009 := lane at69007
theorem at69009 : job kept 69009 = true := by decide +kernel
theorem tested69009 : Done 69009 69010 := one at69009
theorem at69010 : job kept 69010 = true := by decide +kernel
theorem tested69010 : Done 69010 69011 := one at69010
theorem at69011 : job kept 69011 = true := by decide +kernel
theorem tested69011 : Done 69011 69012 := one at69011
theorem at69012 : job kept 69012 = true := by decide +kernel
theorem tested69012 : Done 69012 69013 := one at69012
theorem at69013 : batch kept 69013 2 = true := by decide +kernel
theorem tested69013 : Done 69013 69015 := lane at69013
theorem at69015 : job kept 69015 = true := by decide +kernel
theorem tested69015 : Done 69015 69016 := one at69015
theorem at69016 : job kept 69016 = true := by decide +kernel
theorem tested69016 : Done 69016 69017 := one at69016
theorem at69017 : batch kept 69017 2 = true := by decide +kernel
theorem tested69017 : Done 69017 69019 := lane at69017
theorem at69019 : job kept 69019 = true := by decide +kernel
theorem tested69019 : Done 69019 69020 := one at69019
theorem at69020 : batch kept 69020 2 = true := by decide +kernel
theorem tested69020 : Done 69020 69022 := lane at69020
theorem at69022 : job kept 69022 = true := by decide +kernel
theorem tested69022 : Done 69022 69023 := one at69022
theorem at69023 : job kept 69023 = true := by decide +kernel
theorem tested69023 : Done 69023 69024 := one at69023
theorem at69024 : job kept 69024 = true := by decide +kernel
theorem tested69024 : Done 69024 69025 := one at69024
theorem at69025p0 : part 69025 0 = true := by decide +kernel
theorem at69025p1 : part 69025 1 = true := by decide +kernel
theorem at69025p2 : part 69025 2 = true := by decide +kernel
theorem at69025p3 : part 69025 3 = true := by decide +kernel
theorem tested69025 : Done 69025 69026 := one (join at69025p0 at69025p1 at69025p2 at69025p3)
theorem at69026 : batch kept 69026 2 = true := by decide +kernel
theorem tested69026 : Done 69026 69028 := lane at69026
theorem at69028 : job kept 69028 = true := by decide +kernel
theorem tested69028 : Done 69028 69029 := one at69028
theorem at69029 : batch kept 69029 2 = true := by decide +kernel
theorem tested69029 : Done 69029 69031 := lane at69029
theorem at69031 : batch kept 69031 2 = true := by decide +kernel
theorem tested69031 : Done 69031 69033 := lane at69031
theorem at69033 : job kept 69033 = true := by decide +kernel
theorem tested69033 : Done 69033 69034 := one at69033
theorem at69034 : job kept 69034 = true := by decide +kernel
theorem tested69034 : Done 69034 69035 := one at69034
theorem at69035 : job kept 69035 = true := by decide +kernel
theorem tested69035 : Done 69035 69036 := one at69035
theorem at69036p0 : part 69036 0 = true := by decide +kernel
theorem at69036p1 : part 69036 1 = true := by decide +kernel
theorem at69036p2 : part 69036 2 = true := by decide +kernel
theorem at69036p3 : part 69036 3 = true := by decide +kernel
theorem tested69036 : Done 69036 69037 := one (join at69036p0 at69036p1 at69036p2 at69036p3)
theorem at69037 : batch kept 69037 3 = true := by decide +kernel
theorem tested69037 : Done 69037 69040 := lane at69037
theorem at69040p0 : part 69040 0 = true := by decide +kernel
theorem at69040p1 : part 69040 1 = true := by decide +kernel
theorem at69040p2 : part 69040 2 = true := by decide +kernel
theorem at69040p3 : part 69040 3 = true := by decide +kernel
theorem tested69040 : Done 69040 69041 := one (join at69040p0 at69040p1 at69040p2 at69040p3)
theorem at69041 : job kept 69041 = true := by decide +kernel
theorem tested69041 : Done 69041 69042 := one at69041
theorem at69042 : job kept 69042 = true := by decide +kernel
theorem tested69042 : Done 69042 69043 := one at69042
theorem at69043 : batch kept 69043 2 = true := by decide +kernel
theorem tested69043 : Done 69043 69045 := lane at69043
theorem at69045 : job kept 69045 = true := by decide +kernel
theorem tested69045 : Done 69045 69046 := one at69045
theorem at69046 : job kept 69046 = true := by decide +kernel
theorem tested69046 : Done 69046 69047 := one at69046
theorem at69047 : batch kept 69047 2 = true := by decide +kernel
theorem tested69047 : Done 69047 69049 := lane at69047
theorem at69049p0 : part 69049 0 = true := by decide +kernel
theorem at69049p1 : part 69049 1 = true := by decide +kernel
theorem at69049p2 : part 69049 2 = true := by decide +kernel
theorem at69049p3 : part 69049 3 = true := by decide +kernel
theorem tested69049 : Done 69049 69050 := one (join at69049p0 at69049p1 at69049p2 at69049p3)

theorem page68743 : Done 68743 69050 :=
  (pair (pair (pair (pair (pair (pair (pair tested68743 (pair tested68745 tested68746)) (pair (pair tested68747 tested68748) (pair tested68749 tested68750))) (pair (pair tested68752 (pair tested68753 tested68754)) (pair (pair tested68755 tested68756) (pair tested68758 tested68760)))) (pair (pair (pair tested68761 (pair tested68762 tested68764)) (pair (pair tested68765 tested68767) (pair tested68769 tested68770))) (pair (pair (pair tested68771 tested68773) (pair tested68775 tested68776)) (pair (pair tested68777 tested68779) (pair tested68781 tested68782))))) (pair (pair (pair (pair tested68784 (pair tested68785 tested68786)) (pair (pair tested68788 tested68789) (pair tested68791 tested68792))) (pair (pair tested68793 (pair tested68794 tested68795)) (pair (pair tested68796 tested68797) (pair tested68799 tested68800)))) (pair (pair (pair tested68801 (pair tested68802 tested68803)) (pair (pair tested68805 tested68806) (pair tested68807 tested68809))) (pair (pair (pair tested68810 tested68812) (pair tested68813 tested68815)) (pair (pair tested68816 tested68817) (pair tested68818 tested68819)))))) (pair (pair (pair (pair (pair tested68820 (pair tested68821 tested68823)) (pair (pair tested68824 tested68825) (pair tested68826 tested68827))) (pair (pair tested68830 (pair tested68831 tested68833)) (pair (pair tested68834 tested68836) (pair tested68837 tested68839)))) (pair (pair (pair tested68840 (pair tested68841 tested68842)) (pair (pair tested68844 tested68845) (pair tested68847 tested68848))) (pair (pair (pair tested68849 tested68851) (pair tested68852 tested68854)) (pair (pair tested68855 tested68856) (pair tested68857 tested68858))))) (pair (pair (pair (pair tested68860 (pair tested68861 tested68864)) (pair (pair tested68865 tested68866) (pair tested68867 tested68868))) (pair (pair tested68869 (pair tested68871 tested68872)) (pair (pair tested68873 tested68874) (pair tested68875 tested68876)))) (pair (pair (pair tested68878 (pair tested68880 tested68881)) (pair (pair tested68882 tested68884) (pair tested68885 tested68886))) (pair (pair (pair tested68887 tested68889) (pair tested68890 tested68891)) (pair (pair tested68893 tested68895) (pair tested68896 tested68897))))))) (pair (pair (pair (pair (pair (pair tested68899 (pair tested68900 tested68902)) (pair (pair tested68903 tested68904) (pair tested68905 tested68906))) (pair (pair tested68908 (pair tested68909 tested68910)) (pair (pair tested68911 tested68913) (pair tested68914 tested68915)))) (pair (pair (pair tested68916 (pair tested68917 tested68919)) (pair (pair tested68920 tested68921) (pair tested68922 tested68924))) (pair (pair (pair tested68926 tested68927) (pair tested68928 tested68929)) (pair (pair tested68930 tested68932) (pair tested68933 tested68935))))) (pair (pair (pair (pair tested68936 (pair tested68937 tested68938)) (pair (pair tested68939 tested68941) (pair tested68943 tested68944))) (pair (pair tested68945 (pair tested68946 tested68947)) (pair (pair tested68949 tested68950) (pair tested68951 tested68952)))) (pair (pair (pair tested68953 (pair tested68954 tested68956)) (pair (pair tested68957 tested68959) (pair tested68960 tested68961))) (pair (pair (pair tested68962 tested68964) (pair tested68965 tested68966)) (pair (pair tested68968 tested68969) (pair tested68970 tested68971)))))) (pair (pair (pair (pair (pair tested68973 (pair tested68974 tested68975)) (pair (pair tested68976 tested68977) (pair tested68978 tested68980))) (pair (pair tested68981 (pair tested68984 tested68985)) (pair (pair tested68986 tested68987) (pair tested68989 tested68991)))) (pair (pair (pair tested68992 (pair tested68993 tested68994)) (pair (pair tested68995 tested68997) (pair tested68998 tested68999))) (pair (pair (pair tested69000 tested69001) (pair tested69002 tested69004)) (pair (pair tested69005 tested69007) (pair tested69009 tested69010))))) (pair (pair (pair (pair tested69011 (pair tested69012 tested69013)) (pair (pair tested69015 tested69016) (pair tested69017 tested69019))) (pair (pair tested69020 (pair tested69022 tested69023)) (pair (pair tested69024 tested69025) (pair tested69026 tested69028)))) (pair (pair (pair tested69029 (pair tested69031 tested69033)) (pair (pair tested69034 tested69035) (pair tested69036 tested69037))) (pair (pair (pair tested69040 tested69041) (pair tested69042 tested69043)) (pair (pair tested69045 tested69046) (pair tested69047 tested69049))))))))

end A366724.Junco
#print axioms A366724.Junco.page68743
