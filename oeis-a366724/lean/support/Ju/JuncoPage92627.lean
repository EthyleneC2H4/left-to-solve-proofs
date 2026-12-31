import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at92627 : batch kept 92627 5 = true := by decide +kernel
theorem tested92627 : Done 92627 92632 := lane at92627
theorem at92632 : batch kept 92632 2 = true := by decide +kernel
theorem tested92632 : Done 92632 92634 := lane at92632
theorem at92634 : batch kept 92634 4 = true := by decide +kernel
theorem tested92634 : Done 92634 92638 := lane at92634
theorem at92638 : batch kept 92638 3 = true := by decide +kernel
theorem tested92638 : Done 92638 92641 := lane at92638
theorem at92641 : job kept 92641 = true := by decide +kernel
theorem tested92641 : Done 92641 92642 := one at92641
theorem at92642 : batch kept 92642 2 = true := by decide +kernel
theorem tested92642 : Done 92642 92644 := lane at92642
theorem at92644 : job kept 92644 = true := by decide +kernel
theorem tested92644 : Done 92644 92645 := one at92644
theorem at92645 : batch kept 92645 4 = true := by decide +kernel
theorem tested92645 : Done 92645 92649 := lane at92645
theorem at92649 : job kept 92649 = true := by decide +kernel
theorem tested92649 : Done 92649 92650 := one at92649
theorem at92650 : batch kept 92650 3 = true := by decide +kernel
theorem tested92650 : Done 92650 92653 := lane at92650
theorem at92653 : batch kept 92653 3 = true := by decide +kernel
theorem tested92653 : Done 92653 92656 := lane at92653
theorem at92656 : batch kept 92656 2 = true := by decide +kernel
theorem tested92656 : Done 92656 92658 := lane at92656
theorem at92658 : batch kept 92658 3 = true := by decide +kernel
theorem tested92658 : Done 92658 92661 := lane at92658
theorem at92661 : batch kept 92661 3 = true := by decide +kernel
theorem tested92661 : Done 92661 92664 := lane at92661
theorem at92664 : job kept 92664 = true := by decide +kernel
theorem tested92664 : Done 92664 92665 := one at92664
theorem at92665 : job kept 92665 = true := by decide +kernel
theorem tested92665 : Done 92665 92666 := one at92665
theorem at92666 : batch kept 92666 3 = true := by decide +kernel
theorem tested92666 : Done 92666 92669 := lane at92666
theorem at92669 : batch kept 92669 4 = true := by decide +kernel
theorem tested92669 : Done 92669 92673 := lane at92669
theorem at92673 : job kept 92673 = true := by decide +kernel
theorem tested92673 : Done 92673 92674 := one at92673
theorem at92674 : job kept 92674 = true := by decide +kernel
theorem tested92674 : Done 92674 92675 := one at92674
theorem at92675 : batch kept 92675 4 = true := by decide +kernel
theorem tested92675 : Done 92675 92679 := lane at92675
theorem at92679 : batch kept 92679 2 = true := by decide +kernel
theorem tested92679 : Done 92679 92681 := lane at92679
theorem at92681 : batch kept 92681 4 = true := by decide +kernel
theorem tested92681 : Done 92681 92685 := lane at92681
theorem at92685 : job kept 92685 = true := by decide +kernel
theorem tested92685 : Done 92685 92686 := one at92685
theorem at92686 : job kept 92686 = true := by decide +kernel
theorem tested92686 : Done 92686 92687 := one at92686
theorem at92687 : batch kept 92687 2 = true := by decide +kernel
theorem tested92687 : Done 92687 92689 := lane at92687
theorem at92689p0 : part 92689 0 = true := by decide +kernel
theorem at92689p1 : part 92689 1 = true := by decide +kernel
theorem at92689p2 : part 92689 2 = true := by decide +kernel
theorem at92689p3 : part 92689 3 = true := by decide +kernel
theorem tested92689 : Done 92689 92690 := one (join at92689p0 at92689p1 at92689p2 at92689p3)
theorem at92690 : batch kept 92690 4 = true := by decide +kernel
theorem tested92690 : Done 92690 92694 := lane at92690
theorem at92694 : batch kept 92694 3 = true := by decide +kernel
theorem tested92694 : Done 92694 92697 := lane at92694
theorem at92697 : batch kept 92697 3 = true := by decide +kernel
theorem tested92697 : Done 92697 92700 := lane at92697
theorem at92700 : batch kept 92700 3 = true := by decide +kernel
theorem tested92700 : Done 92700 92703 := lane at92700
theorem at92703 : job kept 92703 = true := by decide +kernel
theorem tested92703 : Done 92703 92704 := one at92703
theorem at92704 : job kept 92704 = true := by decide +kernel
theorem tested92704 : Done 92704 92705 := one at92704
theorem at92705 : batch kept 92705 4 = true := by decide +kernel
theorem tested92705 : Done 92705 92709 := lane at92705
theorem at92709 : batch kept 92709 2 = true := by decide +kernel
theorem tested92709 : Done 92709 92711 := lane at92709
theorem at92711 : batch kept 92711 3 = true := by decide +kernel
theorem tested92711 : Done 92711 92714 := lane at92711
theorem at92714 : batch kept 92714 2 = true := by decide +kernel
theorem tested92714 : Done 92714 92716 := lane at92714
theorem at92716 : job kept 92716 = true := by decide +kernel
theorem tested92716 : Done 92716 92717 := one at92716
theorem at92717 : batch kept 92717 4 = true := by decide +kernel
theorem tested92717 : Done 92717 92721 := lane at92717
theorem at92721 : job kept 92721 = true := by decide +kernel
theorem tested92721 : Done 92721 92722 := one at92721
theorem at92722 : batch kept 92722 2 = true := by decide +kernel
theorem tested92722 : Done 92722 92724 := lane at92722
theorem at92724 : job kept 92724 = true := by decide +kernel
theorem tested92724 : Done 92724 92725 := one at92724
theorem at92725 : batch kept 92725 3 = true := by decide +kernel
theorem tested92725 : Done 92725 92728 := lane at92725
theorem at92728 : batch kept 92728 2 = true := by decide +kernel
theorem tested92728 : Done 92728 92730 := lane at92728
theorem at92730 : batch kept 92730 3 = true := by decide +kernel
theorem tested92730 : Done 92730 92733 := lane at92730
theorem at92733 : batch kept 92733 3 = true := by decide +kernel
theorem tested92733 : Done 92733 92736 := lane at92733
theorem at92736 : job kept 92736 = true := by decide +kernel
theorem tested92736 : Done 92736 92737 := one at92736
theorem at92737 : job kept 92737 = true := by decide +kernel
theorem tested92737 : Done 92737 92738 := one at92737
theorem at92738 : batch kept 92738 2 = true := by decide +kernel
theorem tested92738 : Done 92738 92740 := lane at92738
theorem at92740 : batch kept 92740 2 = true := by decide +kernel
theorem tested92740 : Done 92740 92742 := lane at92740
theorem at92742 : batch kept 92742 3 = true := by decide +kernel
theorem tested92742 : Done 92742 92745 := lane at92742
theorem at92745 : job kept 92745 = true := by decide +kernel
theorem tested92745 : Done 92745 92746 := one at92745
theorem at92746 : batch kept 92746 3 = true := by decide +kernel
theorem tested92746 : Done 92746 92749 := lane at92746
theorem at92749 : batch kept 92749 3 = true := by decide +kernel
theorem tested92749 : Done 92749 92752 := lane at92749
theorem at92752 : batch kept 92752 2 = true := by decide +kernel
theorem tested92752 : Done 92752 92754 := lane at92752
theorem at92754 : batch kept 92754 4 = true := by decide +kernel
theorem tested92754 : Done 92754 92758 := lane at92754
theorem at92758 : batch kept 92758 2 = true := by decide +kernel
theorem tested92758 : Done 92758 92760 := lane at92758
theorem at92760 : job kept 92760 = true := by decide +kernel
theorem tested92760 : Done 92760 92761 := one at92760
theorem at92761 : job kept 92761 = true := by decide +kernel
theorem tested92761 : Done 92761 92762 := one at92761
theorem at92762 : batch kept 92762 2 = true := by decide +kernel
theorem tested92762 : Done 92762 92764 := lane at92762
theorem at92764 : batch kept 92764 2 = true := by decide +kernel
theorem tested92764 : Done 92764 92766 := lane at92764
theorem at92766 : batch kept 92766 3 = true := by decide +kernel
theorem tested92766 : Done 92766 92769 := lane at92766
theorem at92769 : job kept 92769 = true := by decide +kernel
theorem tested92769 : Done 92769 92770 := one at92769
theorem at92770 : batch kept 92770 2 = true := by decide +kernel
theorem tested92770 : Done 92770 92772 := lane at92770
theorem at92772 : batch kept 92772 4 = true := by decide +kernel
theorem tested92772 : Done 92772 92776 := lane at92772
theorem at92776 : job kept 92776 = true := by decide +kernel
theorem tested92776 : Done 92776 92777 := one at92776
theorem at92777 : batch kept 92777 3 = true := by decide +kernel
theorem tested92777 : Done 92777 92780 := lane at92777
theorem at92780 : batch kept 92780 4 = true := by decide +kernel
theorem tested92780 : Done 92780 92784 := lane at92780
theorem at92784 : job kept 92784 = true := by decide +kernel
theorem tested92784 : Done 92784 92785 := one at92784
theorem at92785 : job kept 92785 = true := by decide +kernel
theorem tested92785 : Done 92785 92786 := one at92785
theorem at92786 : batch kept 92786 4 = true := by decide +kernel
theorem tested92786 : Done 92786 92790 := lane at92786
theorem at92790 : batch kept 92790 3 = true := by decide +kernel
theorem tested92790 : Done 92790 92793 := lane at92790
theorem at92793 : job kept 92793 = true := by decide +kernel
theorem tested92793 : Done 92793 92794 := one at92793
theorem at92794 : job kept 92794 = true := by decide +kernel
theorem tested92794 : Done 92794 92795 := one at92794
theorem at92795 : batch kept 92795 5 = true := by decide +kernel
theorem tested92795 : Done 92795 92800 := lane at92795
theorem at92800 : job kept 92800 = true := by decide +kernel
theorem tested92800 : Done 92800 92801 := one at92800
theorem at92801 : batch kept 92801 4 = true := by decide +kernel
theorem tested92801 : Done 92801 92805 := lane at92801
theorem at92805 : batch kept 92805 3 = true := by decide +kernel
theorem tested92805 : Done 92805 92808 := lane at92805
theorem at92808 : job kept 92808 = true := by decide +kernel
theorem tested92808 : Done 92808 92809 := one at92808
theorem at92809 : job kept 92809 = true := by decide +kernel
theorem tested92809 : Done 92809 92810 := one at92809
theorem at92810 : batch kept 92810 4 = true := by decide +kernel
theorem tested92810 : Done 92810 92814 := lane at92810
theorem at92814 : job kept 92814 = true := by decide +kernel
theorem tested92814 : Done 92814 92815 := one at92814
theorem at92815 : batch kept 92815 3 = true := by decide +kernel
theorem tested92815 : Done 92815 92818 := lane at92815
theorem at92818 : batch kept 92818 3 = true := by decide +kernel
theorem tested92818 : Done 92818 92821 := lane at92818
theorem at92821 : batch kept 92821 3 = true := by decide +kernel
theorem tested92821 : Done 92821 92824 := lane at92821
theorem at92824 : job kept 92824 = true := by decide +kernel
theorem tested92824 : Done 92824 92825 := one at92824
theorem at92825 : batch kept 92825 4 = true := by decide +kernel
theorem tested92825 : Done 92825 92829 := lane at92825
theorem at92829 : batch kept 92829 3 = true := by decide +kernel
theorem tested92829 : Done 92829 92832 := lane at92829
theorem at92832 : job kept 92832 = true := by decide +kernel
theorem tested92832 : Done 92832 92833 := one at92832
theorem at92833 : job kept 92833 = true := by decide +kernel
theorem tested92833 : Done 92833 92834 := one at92833
theorem at92834 : batch kept 92834 2 = true := by decide +kernel
theorem tested92834 : Done 92834 92836 := lane at92834
theorem at92836 : job kept 92836 = true := by decide +kernel
theorem tested92836 : Done 92836 92837 := one at92836
theorem at92837 : batch kept 92837 4 = true := by decide +kernel
theorem tested92837 : Done 92837 92841 := lane at92837
theorem at92841 : job kept 92841 = true := by decide +kernel
theorem tested92841 : Done 92841 92842 := one at92841
theorem at92842 : batch kept 92842 3 = true := by decide +kernel
theorem tested92842 : Done 92842 92845 := lane at92842
theorem at92845 : batch kept 92845 4 = true := by decide +kernel
theorem tested92845 : Done 92845 92849 := lane at92845
theorem at92849 : batch kept 92849 2 = true := by decide +kernel
theorem tested92849 : Done 92849 92851 := lane at92849
theorem at92851 : batch kept 92851 3 = true := by decide +kernel
theorem tested92851 : Done 92851 92854 := lane at92851
theorem at92854 : job kept 92854 = true := by decide +kernel
theorem tested92854 : Done 92854 92855 := one at92854
theorem at92855 : batch kept 92855 2 = true := by decide +kernel
theorem tested92855 : Done 92855 92857 := lane at92855
theorem at92857 : job kept 92857 = true := by decide +kernel
theorem tested92857 : Done 92857 92858 := one at92857
theorem at92858 : batch kept 92858 4 = true := by decide +kernel
theorem tested92858 : Done 92858 92862 := lane at92858
theorem at92862 : batch kept 92862 3 = true := by decide +kernel
theorem tested92862 : Done 92862 92865 := lane at92862
theorem at92865 : job kept 92865 = true := by decide +kernel
theorem tested92865 : Done 92865 92866 := one at92865
theorem at92866 : batch kept 92866 2 = true := by decide +kernel
theorem tested92866 : Done 92866 92868 := lane at92866
theorem at92868 : batch kept 92868 3 = true := by decide +kernel
theorem tested92868 : Done 92868 92871 := lane at92868
theorem at92871 : batch kept 92871 3 = true := by decide +kernel
theorem tested92871 : Done 92871 92874 := lane at92871
theorem at92874 : batch kept 92874 4 = true := by decide +kernel
theorem tested92874 : Done 92874 92878 := lane at92874
theorem at92878 : batch kept 92878 3 = true := by decide +kernel
theorem tested92878 : Done 92878 92881 := lane at92878
theorem at92881 : job kept 92881 = true := by decide +kernel
theorem tested92881 : Done 92881 92882 := one at92881
theorem at92882 : batch kept 92882 2 = true := by decide +kernel
theorem tested92882 : Done 92882 92884 := lane at92882
theorem at92884 : job kept 92884 = true := by decide +kernel
theorem tested92884 : Done 92884 92885 := one at92884
theorem at92885 : batch kept 92885 4 = true := by decide +kernel
theorem tested92885 : Done 92885 92889 := lane at92885
theorem at92889 : job kept 92889 = true := by decide +kernel
theorem tested92889 : Done 92889 92890 := one at92889
theorem at92890 : batch kept 92890 3 = true := by decide +kernel
theorem tested92890 : Done 92890 92893 := lane at92890
theorem at92893 : batch kept 92893 3 = true := by decide +kernel
theorem tested92893 : Done 92893 92896 := lane at92893
theorem at92896 : job kept 92896 = true := by decide +kernel
theorem tested92896 : Done 92896 92897 := one at92896
theorem at92897 : batch kept 92897 4 = true := by decide +kernel
theorem tested92897 : Done 92897 92901 := lane at92897
theorem at92901 : batch kept 92901 3 = true := by decide +kernel
theorem tested92901 : Done 92901 92904 := lane at92901
theorem at92904 : job kept 92904 = true := by decide +kernel
theorem tested92904 : Done 92904 92905 := one at92904
theorem at92905 : job kept 92905 = true := by decide +kernel
theorem tested92905 : Done 92905 92906 := one at92905
theorem at92906 : batch kept 92906 4 = true := by decide +kernel
theorem tested92906 : Done 92906 92910 := lane at92906
theorem at92910 : batch kept 92910 3 = true := by decide +kernel
theorem tested92910 : Done 92910 92913 := lane at92910
theorem at92913 : job kept 92913 = true := by decide +kernel
theorem tested92913 : Done 92913 92914 := one at92913
theorem at92914 : batch kept 92914 2 = true := by decide +kernel
theorem tested92914 : Done 92914 92916 := lane at92914
theorem at92916 : batch kept 92916 3 = true := by decide +kernel
theorem tested92916 : Done 92916 92919 := lane at92916
theorem at92919 : job kept 92919 = true := by decide +kernel
theorem tested92919 : Done 92919 92920 := one at92919
theorem at92920 : job kept 92920 = true := by decide +kernel
theorem tested92920 : Done 92920 92921 := one at92920
theorem at92921 : batch kept 92921 5 = true := by decide +kernel
theorem tested92921 : Done 92921 92926 := lane at92921
theorem at92926 : job kept 92926 = true := by decide +kernel
theorem tested92926 : Done 92926 92927 := one at92926
theorem at92927 : batch kept 92927 2 = true := by decide +kernel
theorem tested92927 : Done 92927 92929 := lane at92927
theorem at92929 : job kept 92929 = true := by decide +kernel
theorem tested92929 : Done 92929 92930 := one at92929
theorem at92930 : batch kept 92930 4 = true := by decide +kernel
theorem tested92930 : Done 92930 92934 := lane at92930
theorem at92934 : batch kept 92934 3 = true := by decide +kernel
theorem tested92934 : Done 92934 92937 := lane at92934
theorem at92937 : batch kept 92937 3 = true := by decide +kernel
theorem tested92937 : Done 92937 92940 := lane at92937
theorem at92940 : job kept 92940 = true := by decide +kernel
theorem tested92940 : Done 92940 92941 := one at92940
theorem at92941 : batch kept 92941 3 = true := by decide +kernel
theorem tested92941 : Done 92941 92944 := lane at92941
theorem at92944 : job kept 92944 = true := by decide +kernel
theorem tested92944 : Done 92944 92945 := one at92944
theorem at92945 : batch kept 92945 4 = true := by decide +kernel
theorem tested92945 : Done 92945 92949 := lane at92945
theorem at92949 : batch kept 92949 3 = true := by decide +kernel
theorem tested92949 : Done 92949 92952 := lane at92949
theorem at92952 : batch kept 92952 2 = true := by decide +kernel
theorem tested92952 : Done 92952 92954 := lane at92952
theorem at92954 : batch kept 92954 2 = true := by decide +kernel
theorem tested92954 : Done 92954 92956 := lane at92954
theorem at92956 : batch kept 92956 2 = true := by decide +kernel
theorem tested92956 : Done 92956 92958 := lane at92956
theorem at92958 : batch kept 92958 3 = true := by decide +kernel
theorem tested92958 : Done 92958 92961 := lane at92958
theorem at92961 : job kept 92961 = true := by decide +kernel
theorem tested92961 : Done 92961 92962 := one at92961
theorem at92962 : batch kept 92962 2 = true := by decide +kernel
theorem tested92962 : Done 92962 92964 := lane at92962
theorem at92964 : batch kept 92964 4 = true := by decide +kernel
theorem tested92964 : Done 92964 92968 := lane at92964
theorem at92968 : job kept 92968 = true := by decide +kernel
theorem tested92968 : Done 92968 92969 := one at92968
theorem at92969 : batch kept 92969 4 = true := by decide +kernel
theorem tested92969 : Done 92969 92973 := lane at92969
theorem at92973 : batch kept 92973 3 = true := by decide +kernel
theorem tested92973 : Done 92973 92976 := lane at92973
theorem at92976 : job kept 92976 = true := by decide +kernel
theorem tested92976 : Done 92976 92977 := one at92976
theorem at92977 : batch kept 92977 3 = true := by decide +kernel
theorem tested92977 : Done 92977 92980 := lane at92977
theorem at92980 : job kept 92980 = true := by decide +kernel
theorem tested92980 : Done 92980 92981 := one at92980
theorem at92981 : batch kept 92981 4 = true := by decide +kernel
theorem tested92981 : Done 92981 92985 := lane at92981
theorem at92985 : job kept 92985 = true := by decide +kernel
theorem tested92985 : Done 92985 92986 := one at92985
theorem at92986 : batch kept 92986 3 = true := by decide +kernel
theorem tested92986 : Done 92986 92989 := lane at92986
theorem at92989 : batch kept 92989 3 = true := by decide +kernel
theorem tested92989 : Done 92989 92992 := lane at92989
theorem at92992 : batch kept 92992 2 = true := by decide +kernel
theorem tested92992 : Done 92992 92994 := lane at92992
theorem at92994 : batch kept 92994 2 = true := by decide +kernel
theorem tested92994 : Done 92994 92996 := lane at92994
theorem at92996 : batch kept 92996 4 = true := by decide +kernel
theorem tested92996 : Done 92996 93000 := lane at92996
theorem at93000 : job kept 93000 = true := by decide +kernel
theorem tested93000 : Done 93000 93001 := one at93000
theorem at93001 : job kept 93001 = true := by decide +kernel
theorem tested93001 : Done 93001 93002 := one at93001
theorem at93002 : batch kept 93002 2 = true := by decide +kernel
theorem tested93002 : Done 93002 93004 := lane at93002
theorem at93004 : job kept 93004 = true := by decide +kernel
theorem tested93004 : Done 93004 93005 := one at93004
theorem at93005 : batch kept 93005 4 = true := by decide +kernel
theorem tested93005 : Done 93005 93009 := lane at93005
theorem at93009 : job kept 93009 = true := by decide +kernel
theorem tested93009 : Done 93009 93010 := one at93009
theorem at93010 : batch kept 93010 2 = true := by decide +kernel
theorem tested93010 : Done 93010 93012 := lane at93010
theorem at93012 : batch kept 93012 4 = true := by decide +kernel
theorem tested93012 : Done 93012 93016 := lane at93012
theorem at93016 : job kept 93016 = true := by decide +kernel
theorem tested93016 : Done 93016 93017 := one at93016
theorem at93017 : batch kept 93017 4 = true := by decide +kernel
theorem tested93017 : Done 93017 93021 := lane at93017
theorem at93021 : batch kept 93021 3 = true := by decide +kernel
theorem tested93021 : Done 93021 93024 := lane at93021
theorem at93024 : job kept 93024 = true := by decide +kernel
theorem tested93024 : Done 93024 93025 := one at93024
theorem at93025 : job kept 93025 = true := by decide +kernel
theorem tested93025 : Done 93025 93026 := one at93025
theorem at93026 : batch kept 93026 4 = true := by decide +kernel
theorem tested93026 : Done 93026 93030 := lane at93026
theorem at93030 : batch kept 93030 3 = true := by decide +kernel
theorem tested93030 : Done 93030 93033 := lane at93030
theorem at93033 : batch kept 93033 3 = true := by decide +kernel
theorem tested93033 : Done 93033 93036 := lane at93033
theorem at93036 : batch kept 93036 3 = true := by decide +kernel
theorem tested93036 : Done 93036 93039 := lane at93036
theorem at93039 : batch kept 93039 2 = true := by decide +kernel
theorem tested93039 : Done 93039 93041 := lane at93039
theorem at93041 : batch kept 93041 5 = true := by decide +kernel
theorem tested93041 : Done 93041 93046 := lane at93041
theorem at93046 : batch kept 93046 2 = true := by decide +kernel
theorem tested93046 : Done 93046 93048 := lane at93046
theorem at93048 : job kept 93048 = true := by decide +kernel
theorem tested93048 : Done 93048 93049 := one at93048
theorem at93049 : job kept 93049 = true := by decide +kernel
theorem tested93049 : Done 93049 93050 := one at93049
theorem at93050 : batch kept 93050 3 = true := by decide +kernel
theorem tested93050 : Done 93050 93053 := lane at93050
theorem at93053 : batch kept 93053 4 = true := by decide +kernel
theorem tested93053 : Done 93053 93057 := lane at93053
theorem at93057 : batch kept 93057 2 = true := by decide +kernel
theorem tested93057 : Done 93057 93059 := lane at93057
theorem at93059 : batch kept 93059 2 = true := by decide +kernel
theorem tested93059 : Done 93059 93061 := lane at93059
theorem at93061 : batch kept 93061 3 = true := by decide +kernel
theorem tested93061 : Done 93061 93064 := lane at93061
theorem at93064 : job kept 93064 = true := by decide +kernel
theorem tested93064 : Done 93064 93065 := one at93064
theorem at93065 : batch kept 93065 2 = true := by decide +kernel
theorem tested93065 : Done 93065 93067 := lane at93065
theorem at93067 : batch kept 93067 5 = true := by decide +kernel
theorem tested93067 : Done 93067 93072 := lane at93067
theorem at93072 : job kept 93072 = true := by decide +kernel
theorem tested93072 : Done 93072 93073 := one at93072
theorem at93073 : job kept 93073 = true := by decide +kernel
theorem tested93073 : Done 93073 93074 := one at93073
theorem at93074 : batch kept 93074 2 = true := by decide +kernel
theorem tested93074 : Done 93074 93076 := lane at93074
theorem at93076 : job kept 93076 = true := by decide +kernel
theorem tested93076 : Done 93076 93077 := one at93076
theorem at93077 : batch kept 93077 4 = true := by decide +kernel
theorem tested93077 : Done 93077 93081 := lane at93077
theorem at93081 : job kept 93081 = true := by decide +kernel
theorem tested93081 : Done 93081 93082 := one at93081
theorem at93082 : batch kept 93082 3 = true := by decide +kernel
theorem tested93082 : Done 93082 93085 := lane at93082
theorem at93085 : batch kept 93085 3 = true := by decide +kernel
theorem tested93085 : Done 93085 93088 := lane at93085
theorem at93088 : batch kept 93088 2 = true := by decide +kernel
theorem tested93088 : Done 93088 93090 := lane at93088
theorem at93090 : batch kept 93090 4 = true := by decide +kernel
theorem tested93090 : Done 93090 93094 := lane at93090
theorem at93094 : job kept 93094 = true := by decide +kernel
theorem tested93094 : Done 93094 93095 := one at93094
theorem at93095 : batch kept 93095 2 = true := by decide +kernel
theorem tested93095 : Done 93095 93097 := lane at93095
theorem at93097 : batch kept 93097 3 = true := by decide +kernel
theorem tested93097 : Done 93097 93100 := lane at93097
theorem at93100 : batch kept 93100 2 = true := by decide +kernel
theorem tested93100 : Done 93100 93102 := lane at93100
theorem at93102 : batch kept 93102 3 = true := by decide +kernel
theorem tested93102 : Done 93102 93105 := lane at93102
theorem at93105 : job kept 93105 = true := by decide +kernel
theorem tested93105 : Done 93105 93106 := one at93105
theorem at93106 : job kept 93106 = true := by decide +kernel
theorem tested93106 : Done 93106 93107 := one at93106

theorem page92627 : Done 92627 93107 :=
  (pair (pair (pair (pair (pair (pair (pair tested92627 (pair tested92632 tested92634)) (pair tested92638 (pair tested92641 tested92642))) (pair (pair tested92644 (pair tested92645 tested92649)) (pair tested92650 (pair tested92653 tested92656)))) (pair (pair (pair tested92658 (pair tested92661 tested92664)) (pair tested92665 (pair tested92666 tested92669))) (pair (pair tested92673 (pair tested92674 tested92675)) (pair (pair tested92679 tested92681) (pair tested92685 tested92686))))) (pair (pair (pair (pair tested92687 (pair tested92689 tested92690)) (pair tested92694 (pair tested92697 tested92700))) (pair (pair tested92703 (pair tested92704 tested92705)) (pair (pair tested92709 tested92711) (pair tested92714 tested92716)))) (pair (pair (pair tested92717 (pair tested92721 tested92722)) (pair tested92724 (pair tested92725 tested92728))) (pair (pair tested92730 (pair tested92733 tested92736)) (pair (pair tested92737 tested92738) (pair tested92740 tested92742)))))) (pair (pair (pair (pair (pair tested92745 (pair tested92746 tested92749)) (pair tested92752 (pair tested92754 tested92758))) (pair (pair tested92760 (pair tested92761 tested92762)) (pair (pair tested92764 tested92766) (pair tested92769 tested92770)))) (pair (pair (pair tested92772 (pair tested92776 tested92777)) (pair tested92780 (pair tested92784 tested92785))) (pair (pair tested92786 (pair tested92790 tested92793)) (pair (pair tested92794 tested92795) (pair tested92800 tested92801))))) (pair (pair (pair (pair tested92805 (pair tested92808 tested92809)) (pair tested92810 (pair tested92814 tested92815))) (pair (pair tested92818 (pair tested92821 tested92824)) (pair (pair tested92825 tested92829) (pair tested92832 tested92833)))) (pair (pair (pair tested92834 (pair tested92836 tested92837)) (pair tested92841 (pair tested92842 tested92845))) (pair (pair tested92849 (pair tested92851 tested92854)) (pair (pair tested92855 tested92857) (pair tested92858 tested92862))))))) (pair (pair (pair (pair (pair (pair tested92865 (pair tested92866 tested92868)) (pair tested92871 (pair tested92874 tested92878))) (pair (pair tested92881 (pair tested92882 tested92884)) (pair (pair tested92885 tested92889) (pair tested92890 tested92893)))) (pair (pair (pair tested92896 (pair tested92897 tested92901)) (pair tested92904 (pair tested92905 tested92906))) (pair (pair tested92910 (pair tested92913 tested92914)) (pair (pair tested92916 tested92919) (pair tested92920 tested92921))))) (pair (pair (pair (pair tested92926 (pair tested92927 tested92929)) (pair tested92930 (pair tested92934 tested92937))) (pair (pair tested92940 (pair tested92941 tested92944)) (pair (pair tested92945 tested92949) (pair tested92952 tested92954)))) (pair (pair (pair tested92956 (pair tested92958 tested92961)) (pair tested92962 (pair tested92964 tested92968))) (pair (pair tested92969 (pair tested92973 tested92976)) (pair (pair tested92977 tested92980) (pair tested92981 tested92985)))))) (pair (pair (pair (pair (pair tested92986 (pair tested92989 tested92992)) (pair tested92994 (pair tested92996 tested93000))) (pair (pair tested93001 (pair tested93002 tested93004)) (pair (pair tested93005 tested93009) (pair tested93010 tested93012)))) (pair (pair (pair tested93016 (pair tested93017 tested93021)) (pair tested93024 (pair tested93025 tested93026))) (pair (pair tested93030 (pair tested93033 tested93036)) (pair (pair tested93039 tested93041) (pair tested93046 tested93048))))) (pair (pair (pair (pair tested93049 (pair tested93050 tested93053)) (pair tested93057 (pair tested93059 tested93061))) (pair (pair tested93064 (pair tested93065 tested93067)) (pair (pair tested93072 tested93073) (pair tested93074 tested93076)))) (pair (pair (pair tested93077 (pair tested93081 tested93082)) (pair tested93085 (pair tested93088 tested93090))) (pair (pair tested93094 (pair tested93095 tested93097)) (pair (pair tested93100 tested93102) (pair tested93105 tested93106))))))))

end A366724.Junco
#print axioms A366724.Junco.page92627
