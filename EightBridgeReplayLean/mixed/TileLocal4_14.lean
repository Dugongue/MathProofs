import TileLocal4_13

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S1820 : Prefix := ⟨[254,250,218,210,214,150,148,132,4],[252,236,237,239,175,171,139,11],255⟩
theorem node4P1820 : check case4 (knownBool case4) 41 node4S1820 = true :=
  acceptNode (p := [4,132,148,150,214,210,218,250,254,252,236,237,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefedecfcfefadad2d696948404,35,10,5⟩) (by decide +kernel) rfl)

def node4S1821 : Prefix := ⟨[250,218,210,214,150,148,132,4],[252,236,237,239,175,171,139,11],255⟩
theorem node4P1821 : check case4 (knownBool case4) 42 node4S1821 = true :=
  branchNode (fuel := 41) (xs := [254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1820 (.nil))

def node4S1822 : Prefix := ⟨[250,218,210,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1822 : check case4 (knownBool case4) 43 node4S1822 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1819 (.cons node4P1821 (.nil)))

def node4S1823 : Prefix := ⟨[218,210,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1823 : check case4 (knownBool case4) 44 node4S1823 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1818 (.cons node4P1822 (.nil)))

def node4S1824 : Prefix := ⟨[218,210,214,150,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1824 : check case4 (knownBool case4) 45 node4S1824 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1823 (.nil))

def node4S1825 : Prefix := ⟨[210,214,150,148,132,4],[237,239,175,171,139,11],246⟩
theorem node4P1825 : check case4 (knownBool case4) 46 node4S1825 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1824 (.nil))

def node4S1826 : Prefix := ⟨[218,210,214,150,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1826 : check case4 (knownBool case4) 45 node4S1826 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1827 : Prefix := ⟨[210,214,150,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1827 : check case4 (knownBool case4) 46 node4S1827 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1826 (.nil))

def node4S1828 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,254,255,239,175,171,139,11],255⟩
theorem node4P1828 : check case4 (knownBool case4) 42 node4S1828 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1829 : Prefix := ⟨[216,218,210,214,150,148,132,4],[254,255,239,175,171,139,11],255⟩
theorem node4P1829 : check case4 (knownBool case4) 43 node4S1829 = true :=
  branchNode (fuel := 42) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1828 (.nil))

def node4S1830 : Prefix := ⟨[250,218,210,214,150,148,132,4],[254,255,239,175,171,139,11],255⟩
theorem node4P1830 : check case4 (knownBool case4) 43 node4S1830 = true :=
  acceptNode (p := [4,132,148,150,214,210,218,250,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffefadad2d696948404,35,10,6⟩) (by decide +kernel) rfl)

def node4S1831 : Prefix := ⟨[218,210,214,150,148,132,4],[254,255,239,175,171,139,11],255⟩
theorem node4P1831 : check case4 (knownBool case4) 44 node4S1831 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1829 (.cons node4P1830 (.nil)))

def node4S1832 : Prefix := ⟨[216,218,210,214,150,148,132,4],[223,255,239,175,171,139,11],254⟩
theorem node4P1832 : check case4 (knownBool case4) 43 node4S1832 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1833 : Prefix := ⟨[250,218,210,214,150,148,132,4],[223,255,239,175,171,139,11],254⟩
theorem node4P1833 : check case4 (knownBool case4) 43 node4S1833 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1834 : Prefix := ⟨[218,210,214,150,148,132,4],[223,255,239,175,171,139,11],254⟩
theorem node4P1834 : check case4 (knownBool case4) 44 node4S1834 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1832 (.cons node4P1833 (.nil)))

def node4S1835 : Prefix := ⟨[218,210,214,150,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1835 : check case4 (knownBool case4) 45 node4S1835 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1831 (.cons node4P1834 (.nil)))

def node4S1836 : Prefix := ⟨[210,214,150,148,132,4],[255,239,175,171,139,11],246⟩
theorem node4P1836 : check case4 (knownBool case4) 46 node4S1836 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1835 (.nil))

def node4S1837 : Prefix := ⟨[210,214,150,148,132,4],[239,175,171,139,11],246⟩
theorem node4P1837 : check case4 (knownBool case4) 47 node4S1837 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1815 (.cons node4P1825 (.cons node4P1827 (.cons node4P1836 (.nil)))))

def node4S1838 : Prefix := ⟨[221,223,222,214,150,148,132,4],[232,236,238,239,175,171,139,11],255⟩
theorem node4P1838 : check case4 (knownBool case4) 42 node4S1838 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1839 : Prefix := ⟨[221,223,222,214,150,148,132,4],[252,236,238,239,175,171,139,11],255⟩
theorem node4P1839 : check case4 (knownBool case4) 42 node4S1839 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1840 : Prefix := ⟨[221,223,222,214,150,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1840 : check case4 (knownBool case4) 43 node4S1840 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1838 (.cons node4P1839 (.nil)))

def node4S1841 : Prefix := ⟨[223,222,214,150,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1841 : check case4 (knownBool case4) 44 node4S1841 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1840 (.nil))

def node4S1842 : Prefix := ⟨[223,222,214,150,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1842 : check case4 (knownBool case4) 45 node4S1842 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1841 (.nil))

def node4S1843 : Prefix := ⟨[216,218,222,214,150,148,132,4],[232,236,238,239,175,171,139,11],255⟩
theorem node4P1843 : check case4 (knownBool case4) 42 node4S1843 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1844 : Prefix := ⟨[216,218,222,214,150,148,132,4],[252,236,238,239,175,171,139,11],255⟩
theorem node4P1844 : check case4 (knownBool case4) 42 node4S1844 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1845 : Prefix := ⟨[216,218,222,214,150,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1845 : check case4 (knownBool case4) 43 node4S1845 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1843 (.cons node4P1844 (.nil)))

def node4S1846 : Prefix := ⟨[250,218,222,214,150,148,132,4],[232,236,238,239,175,171,139,11],255⟩
theorem node4P1846 : check case4 (knownBool case4) 42 node4S1846 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1847 : Prefix := ⟨[250,218,222,214,150,148,132,4],[252,236,238,239,175,171,139,11],255⟩
theorem node4P1847 : check case4 (knownBool case4) 42 node4S1847 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1848 : Prefix := ⟨[250,218,222,214,150,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1848 : check case4 (knownBool case4) 43 node4S1848 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1846 (.cons node4P1847 (.nil)))

def node4S1849 : Prefix := ⟨[218,222,214,150,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1849 : check case4 (knownBool case4) 44 node4S1849 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1845 (.cons node4P1848 (.nil)))

def node4S1850 : Prefix := ⟨[218,222,214,150,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1850 : check case4 (knownBool case4) 45 node4S1850 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1849 (.nil))

def node4S1851 : Prefix := ⟨[254,222,214,150,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1851 : check case4 (knownBool case4) 45 node4S1851 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefeded696948404,35,11,9⟩) (by decide +kernel) rfl)

def node4S1852 : Prefix := ⟨[222,214,150,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1852 : check case4 (knownBool case4) 46 node4S1852 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1842 (.cons node4P1850 (.cons node4P1851 (.nil))))

def node4S1853 : Prefix := ⟨[221,223,222,214,150,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1853 : check case4 (knownBool case4) 42 node4S1853 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1854 : Prefix := ⟨[221,223,222,214,150,148,132,4],[252,236,237,239,175,171,139,11],255⟩
theorem node4P1854 : check case4 (knownBool case4) 42 node4S1854 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1855 : Prefix := ⟨[221,223,222,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1855 : check case4 (knownBool case4) 43 node4S1855 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1853 (.cons node4P1854 (.nil)))

def node4S1856 : Prefix := ⟨[223,222,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1856 : check case4 (knownBool case4) 44 node4S1856 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1855 (.nil))

def node4S1857 : Prefix := ⟨[223,222,214,150,148,132,4],[237,239,175,171,139,11],255⟩
theorem node4P1857 : check case4 (knownBool case4) 45 node4S1857 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1856 (.nil))

def node4S1858 : Prefix := ⟨[216,218,222,214,150,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1858 : check case4 (knownBool case4) 42 node4S1858 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1859 : Prefix := ⟨[216,218,222,214,150,148,132,4],[252,236,237,239,175,171,139,11],255⟩
theorem node4P1859 : check case4 (knownBool case4) 42 node4S1859 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1860 : Prefix := ⟨[216,218,222,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1860 : check case4 (knownBool case4) 43 node4S1860 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1858 (.cons node4P1859 (.nil)))

def node4S1861 : Prefix := ⟨[250,218,222,214,150,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1861 : check case4 (knownBool case4) 42 node4S1861 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1862 : Prefix := ⟨[250,218,222,214,150,148,132,4],[252,236,237,239,175,171,139,11],255⟩
theorem node4P1862 : check case4 (knownBool case4) 42 node4S1862 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1863 : Prefix := ⟨[250,218,222,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1863 : check case4 (knownBool case4) 43 node4S1863 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1861 (.cons node4P1862 (.nil)))

def node4S1864 : Prefix := ⟨[218,222,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1864 : check case4 (knownBool case4) 44 node4S1864 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1860 (.cons node4P1863 (.nil)))

def node4S1865 : Prefix := ⟨[218,222,214,150,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1865 : check case4 (knownBool case4) 45 node4S1865 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1864 (.nil))

def node4S1866 : Prefix := ⟨[252,254,222,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1866 : check case4 (knownBool case4) 43 node4S1866 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,252,236,237,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefedecfcfeded696948404,34,13,3⟩) (by decide +kernel) rfl)

def node4S1867 : Prefix := ⟨[250,254,222,214,150,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1867 : check case4 (knownBool case4) 42 node4S1867 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1868 : Prefix := ⟨[250,254,222,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1868 : check case4 (knownBool case4) 43 node4S1868 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1867 (.nil))

def node4S1869 : Prefix := ⟨[254,222,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1869 : check case4 (knownBool case4) 44 node4S1869 = true :=
  branchNode (fuel := 43) (xs := [252,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1866 (.cons node4P1868 (.nil)))

def node4S1870 : Prefix := ⟨[254,222,214,150,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1870 : check case4 (knownBool case4) 45 node4S1870 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1869 (.nil))

def node4S1871 : Prefix := ⟨[222,214,150,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1871 : check case4 (knownBool case4) 46 node4S1871 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1857 (.cons node4P1865 (.cons node4P1870 (.nil))))

def node4S1872 : Prefix := ⟨[223,222,214,150,148,132,4],[231,239,175,171,139,11],255⟩
theorem node4P1872 : check case4 (knownBool case4) 45 node4S1872 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1873 : Prefix := ⟨[218,222,214,150,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1873 : check case4 (knownBool case4) 45 node4S1873 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1874 : Prefix := ⟨[252,254,222,214,150,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P1874 : check case4 (knownBool case4) 42 node4S1874 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1875 : Prefix := ⟨[252,254,222,214,150,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1875 : check case4 (knownBool case4) 43 node4S1875 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1874 (.nil))

def node4S1876 : Prefix := ⟨[250,254,222,214,150,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P1876 : check case4 (knownBool case4) 42 node4S1876 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1877 : Prefix := ⟨[250,254,222,214,150,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1877 : check case4 (knownBool case4) 43 node4S1877 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1876 (.nil))

def node4S1878 : Prefix := ⟨[254,222,214,150,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1878 : check case4 (knownBool case4) 44 node4S1878 = true :=
  branchNode (fuel := 43) (xs := [252,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1875 (.cons node4P1877 (.nil)))

def node4S1879 : Prefix := ⟨[254,222,214,150,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1879 : check case4 (knownBool case4) 45 node4S1879 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1878 (.nil))

def node4S1880 : Prefix := ⟨[222,214,150,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1880 : check case4 (knownBool case4) 46 node4S1880 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1872 (.cons node4P1873 (.cons node4P1879 (.nil))))

def node4S1881 : Prefix := ⟨[223,222,214,150,148,132,4],[255,239,175,171,139,11],255⟩
theorem node4P1881 : check case4 (knownBool case4) 45 node4S1881 = true :=
  acceptNode (p := [4,132,148,150,214,222,223,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefffdfded696948404,35,11,10⟩) (by decide +kernel) rfl)

def node4S1882 : Prefix := ⟨[218,222,214,150,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1882 : check case4 (knownBool case4) 45 node4S1882 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1883 : Prefix := ⟨[254,222,214,150,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1883 : check case4 (knownBool case4) 45 node4S1883 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffeded696948404,35,11,11⟩) (by decide +kernel) rfl)

def node4S1884 : Prefix := ⟨[222,214,150,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1884 : check case4 (knownBool case4) 46 node4S1884 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1881 (.cons node4P1882 (.cons node4P1883 (.nil))))

def node4S1885 : Prefix := ⟨[222,214,150,148,132,4],[239,175,171,139,11],254⟩
theorem node4P1885 : check case4 (knownBool case4) 47 node4S1885 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1852 (.cons node4P1871 (.cons node4P1880 (.cons node4P1884 (.nil)))))

def node4S1886 : Prefix := ⟨[254,246,214,150,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1886 : check case4 (knownBool case4) 45 node4S1886 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefef6d696948404,35,8,16⟩) (by decide +kernel) rfl)

def node4S1887 : Prefix := ⟨[230,246,214,150,148,132,4],[238,239,175,171,139,11],247⟩
theorem node4P1887 : check case4 (knownBool case4) 45 node4S1887 = true :=
  acceptNode (p := [4,132,148,150,214,246,230,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeee6f6d696948404,35,8,17⟩) (by decide +kernel) rfl)

def node4S1888 : Prefix := ⟨[246,214,150,148,132,4],[238,239,175,171,139,11],247⟩
theorem node4P1888 : check case4 (knownBool case4) 46 node4S1888 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1886 (.cons node4P1887 (.nil)))

def node4S1889 : Prefix := ⟨[252,254,246,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1889 : check case4 (knownBool case4) 43 node4S1889 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,252,236,237,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefedecfcfef6d696948404,34,0,7⟩) (by decide +kernel) rfl)

def node4S1890 : Prefix := ⟨[218,250,254,246,214,150,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1890 : check case4 (knownBool case4) 41 node4S1890 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1891 : Prefix := ⟨[250,254,246,214,150,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1891 : check case4 (knownBool case4) 42 node4S1891 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1890 (.nil))

def node4S1892 : Prefix := ⟨[250,254,246,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1892 : check case4 (knownBool case4) 43 node4S1892 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1891 (.nil))

def node4S1893 : Prefix := ⟨[254,246,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1893 : check case4 (knownBool case4) 44 node4S1893 = true :=
  branchNode (fuel := 43) (xs := [252,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1889 (.cons node4P1892 (.nil)))

def node4S1894 : Prefix := ⟨[254,246,214,150,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1894 : check case4 (knownBool case4) 45 node4S1894 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1893 (.nil))

def node4S1895 : Prefix := ⟨[230,246,214,150,148,132,4],[236,237,239,175,171,139,11],247⟩
theorem node4P1895 : check case4 (knownBool case4) 44 node4S1895 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1896 : Prefix := ⟨[230,246,214,150,148,132,4],[237,239,175,171,139,11],246⟩
theorem node4P1896 : check case4 (knownBool case4) 45 node4S1896 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1895 (.nil))

def node4S1897 : Prefix := ⟨[246,214,150,148,132,4],[237,239,175,171,139,11],246⟩
theorem node4P1897 : check case4 (knownBool case4) 46 node4S1897 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1894 (.cons node4P1896 (.nil)))

def node4S1898 : Prefix := ⟨[254,246,214,150,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1898 : check case4 (knownBool case4) 45 node4S1898 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1899 : Prefix := ⟨[230,246,214,150,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1899 : check case4 (knownBool case4) 45 node4S1899 = true :=
  acceptNode (p := [4,132,148,150,214,246,230,231,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefe7e6f6d696948404,35,8,18⟩) (by decide +kernel) rfl)

def node4S1900 : Prefix := ⟨[246,214,150,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1900 : check case4 (knownBool case4) 46 node4S1900 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1898 (.cons node4P1899 (.nil)))

def node4S1901 : Prefix := ⟨[254,246,214,150,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1901 : check case4 (knownBool case4) 45 node4S1901 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffef6d696948404,35,8,19⟩) (by decide +kernel) rfl)

def node4S1902 : Prefix := ⟨[230,246,214,150,148,132,4],[255,239,175,171,139,11],246⟩
theorem node4P1902 : check case4 (knownBool case4) 45 node4S1902 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1903 : Prefix := ⟨[246,214,150,148,132,4],[255,239,175,171,139,11],246⟩
theorem node4P1903 : check case4 (knownBool case4) 46 node4S1903 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1901 (.cons node4P1902 (.nil)))

def node4S1904 : Prefix := ⟨[246,214,150,148,132,4],[239,175,171,139,11],246⟩
theorem node4P1904 : check case4 (knownBool case4) 47 node4S1904 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1888 (.cons node4P1897 (.cons node4P1900 (.cons node4P1903 (.nil)))))

def node4S1905 : Prefix := ⟨[214,150,148,132,4],[239,175,171,139,11],246⟩
theorem node4P1905 : check case4 (knownBool case4) 48 node4S1905 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1802 (.cons node4P1837 (.cons node4P1885 (.cons node4P1904 (.nil)))))

def node4S1906 : Prefix := ⟨[214,150,148,132,4],[175,171,139,11],246⟩
theorem node4P1906 : check case4 (knownBool case4) 49 node4S1906 = true :=
  branchNode (fuel := 48) (xs := [191,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P1781 (.cons node4P1905 (.nil)))

def node4S1907 : Prefix := ⟨[150,148,132,4],[175,171,139,11],182⟩
theorem node4P1907 : check case4 (knownBool case4) 50 node4S1907 = true :=
  branchNode (fuel := 49) (xs := [182,214])
    (by decide +kernel) (by decide +kernel) (.cons node4P1757 (.cons node4P1906 (.nil)))

def node4S1908 : Prefix := ⟨[150,148,132,4],[171,139,11],178⟩
theorem node4P1908 : check case4 (knownBool case4) 51 node4S1908 = true :=
  branchNode (fuel := 50) (xs := [187,235,170,175])
    (by decide +kernel) (by decide +kernel) (.cons node4P1294 (.cons node4P1545 (.cons node4P1726 (.cons node4P1907 (.nil)))))

def node4S1909 : Prefix := ⟨[254,252,188,156,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P1909 : check case4 (knownBool case4) 45 node4S1909 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafefcbc9c948404,36,0,0⟩) (by decide +kernel) rfl)

def node4S1910 : Prefix := ⟨[236,252,188,156,148,132,4],[218,250,186,187,171,139,11],249⟩
theorem node4P1910 : check case4 (knownBool case4) 44 node4S1910 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1911 : Prefix := ⟨[236,252,188,156,148,132,4],[250,186,187,171,139,11],249⟩
theorem node4P1911 : check case4 (knownBool case4) 45 node4S1911 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1910 (.nil))

def node4S1912 : Prefix := ⟨[252,188,156,148,132,4],[250,186,187,171,139,11],249⟩
theorem node4P1912 : check case4 (knownBool case4) 46 node4S1912 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1909 (.cons node4P1911 (.nil)))

def node4S1913 : Prefix := ⟨[252,188,156,148,132,4],[186,187,171,139,11],249⟩
theorem node4P1913 : check case4 (knownBool case4) 47 node4S1913 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1912 (.nil))

def node4S1914 : Prefix := ⟨[188,156,148,132,4],[186,187,171,139,11],185⟩
theorem node4P1914 : check case4 (knownBool case4) 48 node4S1914 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1913 (.nil))

def node4S1915 : Prefix := ⟨[254,252,188,156,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P1915 : check case4 (knownBool case4) 45 node4S1915 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffefcbc9c948404,36,1,0⟩) (by decide +kernel) rfl)

def node4S1916 : Prefix := ⟨[236,252,188,156,148,132,4],[223,255,191,187,171,139,11],252⟩
theorem node4P1916 : check case4 (knownBool case4) 44 node4S1916 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1917 : Prefix := ⟨[236,252,188,156,148,132,4],[255,191,187,171,139,11],252⟩
theorem node4P1917 : check case4 (knownBool case4) 45 node4S1917 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1916 (.nil))

def node4S1918 : Prefix := ⟨[252,188,156,148,132,4],[255,191,187,171,139,11],252⟩
theorem node4P1918 : check case4 (knownBool case4) 46 node4S1918 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1915 (.cons node4P1917 (.nil)))

def node4S1919 : Prefix := ⟨[252,188,156,148,132,4],[191,187,171,139,11],252⟩
theorem node4P1919 : check case4 (knownBool case4) 47 node4S1919 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1918 (.nil))

def node4S1920 : Prefix := ⟨[188,156,148,132,4],[191,187,171,139,11],188⟩
theorem node4P1920 : check case4 (knownBool case4) 48 node4S1920 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1919 (.nil))

def node4S1921 : Prefix := ⟨[188,156,148,132,4],[187,171,139,11],184⟩
theorem node4P1921 : check case4 (knownBool case4) 49 node4S1921 = true :=
  branchNode (fuel := 48) (xs := [186,191])
    (by decide +kernel) (by decide +kernel) (.cons node4P1914 (.cons node4P1920 (.nil)))

def node4S1922 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,254,250,186,187,171,139,11],255⟩
theorem node4P1922 : check case4 (knownBool case4) 42 node4S1922 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1923 : Prefix := ⟨[215,223,221,220,156,148,132,4],[238,254,250,186,187,171,139,11],255⟩
theorem node4P1923 : check case4 (knownBool case4) 42 node4S1923 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1924 : Prefix := ⟨[215,223,221,220,156,148,132,4],[254,250,186,187,171,139,11],255⟩
theorem node4P1924 : check case4 (knownBool case4) 43 node4S1924 = true :=
  branchNode (fuel := 42) (xs := [246,238])
    (by decide +kernel) (by decide +kernel) (.cons node4P1922 (.cons node4P1923 (.nil)))

def node4S1925 : Prefix := ⟨[255,223,221,220,156,148,132,4],[254,250,186,187,171,139,11],255⟩
theorem node4P1925 : check case4 (knownBool case4) 43 node4S1925 = true :=
  acceptNode (p := [4,132,148,156,220,221,223,255,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafeffdfdddc9c948404,36,2,0⟩) (by decide +kernel) rfl)

def node4S1926 : Prefix := ⟨[223,221,220,156,148,132,4],[254,250,186,187,171,139,11],255⟩
theorem node4P1926 : check case4 (knownBool case4) 44 node4S1926 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1924 (.cons node4P1925 (.nil)))

def node4S1927 : Prefix := ⟨[215,223,221,220,156,148,132,4],[218,250,186,187,171,139,11],251⟩
theorem node4P1927 : check case4 (knownBool case4) 43 node4S1927 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1928 : Prefix := ⟨[223,221,220,156,148,132,4],[218,250,186,187,171,139,11],251⟩
theorem node4P1928 : check case4 (knownBool case4) 44 node4S1928 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P1927 (.nil))

def node4S1929 : Prefix := ⟨[223,221,220,156,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P1929 : check case4 (knownBool case4) 45 node4S1929 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1926 (.cons node4P1928 (.nil)))

def node4S1930 : Prefix := ⟨[221,220,156,148,132,4],[250,186,187,171,139,11],249⟩
theorem node4P1930 : check case4 (knownBool case4) 46 node4S1930 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1929 (.nil))

def node4S1931 : Prefix := ⟨[221,220,156,148,132,4],[186,187,171,139,11],249⟩
theorem node4P1931 : check case4 (knownBool case4) 47 node4S1931 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1930 (.nil))

def node4S1932 : Prefix := ⟨[223,222,220,156,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P1932 : check case4 (knownBool case4) 45 node4S1932 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1933 : Prefix := ⟨[218,222,220,156,148,132,4],[250,186,187,171,139,11],255⟩
theorem node4P1933 : check case4 (knownBool case4) 45 node4S1933 = true :=
  acceptNode (p := [4,132,148,156,220,222,218,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafadadedc9c948404,36,3,0⟩) (by decide +kernel) rfl)

def node4S1934 : Prefix := ⟨[254,222,220,156,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P1934 : check case4 (knownBool case4) 45 node4S1934 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafededc9c948404,36,4,0⟩) (by decide +kernel) rfl)

def node4S1935 : Prefix := ⟨[222,220,156,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P1935 : check case4 (knownBool case4) 46 node4S1935 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1932 (.cons node4P1933 (.cons node4P1934 (.nil))))

def node4S1936 : Prefix := ⟨[222,220,156,148,132,4],[186,187,171,139,11],251⟩
theorem node4P1936 : check case4 (knownBool case4) 47 node4S1936 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1935 (.nil))

def node4S1937 : Prefix := ⟨[218,216,220,156,148,132,4],[250,186,187,171,139,11],255⟩
theorem node4P1937 : check case4 (knownBool case4) 45 node4S1937 = true :=
  acceptNode (p := [4,132,148,156,220,216,218,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafadad8dc9c948404,36,5,0⟩) (by decide +kernel) rfl)

def node4S1938 : Prefix := ⟨[216,220,156,148,132,4],[250,186,187,171,139,11],253⟩
theorem node4P1938 : check case4 (knownBool case4) 46 node4S1938 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1937 (.nil))

def node4S1939 : Prefix := ⟨[216,220,156,148,132,4],[186,187,171,139,11],253⟩
theorem node4P1939 : check case4 (knownBool case4) 47 node4S1939 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1938 (.nil))

def node4S1940 : Prefix := ⟨[254,252,220,156,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P1940 : check case4 (knownBool case4) 45 node4S1940 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafefcdc9c948404,36,6,0⟩) (by decide +kernel) rfl)

def node4S1941 : Prefix := ⟨[236,252,220,156,148,132,4],[250,186,187,171,139,11],249⟩
theorem node4P1941 : check case4 (knownBool case4) 45 node4S1941 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1942 : Prefix := ⟨[252,220,156,148,132,4],[250,186,187,171,139,11],249⟩
theorem node4P1942 : check case4 (knownBool case4) 46 node4S1942 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1940 (.cons node4P1941 (.nil)))

def node4S1943 : Prefix := ⟨[252,220,156,148,132,4],[186,187,171,139,11],249⟩
theorem node4P1943 : check case4 (knownBool case4) 47 node4S1943 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1942 (.nil))

def node4S1944 : Prefix := ⟨[220,156,148,132,4],[186,187,171,139,11],249⟩
theorem node4P1944 : check case4 (knownBool case4) 48 node4S1944 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1931 (.cons node4P1936 (.cons node4P1939 (.cons node4P1943 (.nil)))))

def node4S1945 : Prefix := ⟨[223,221,220,156,148,132,4],[255,191,187,171,139,11],255⟩
theorem node4P1945 : check case4 (knownBool case4) 45 node4S1945 = true :=
  acceptNode (p := [4,132,148,156,220,221,223,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbfffdfdddc9c948404,36,7,0⟩) (by decide +kernel) rfl)

def node4S1946 : Prefix := ⟨[221,220,156,148,132,4],[255,191,187,171,139,11],253⟩
theorem node4P1946 : check case4 (knownBool case4) 46 node4S1946 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1945 (.nil))

def node4S1947 : Prefix := ⟨[221,220,156,148,132,4],[191,187,171,139,11],253⟩
theorem node4P1947 : check case4 (knownBool case4) 47 node4S1947 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1946 (.nil))

def node4S1948 : Prefix := ⟨[223,222,220,156,148,132,4],[255,191,187,171,139,11],255⟩
theorem node4P1948 : check case4 (knownBool case4) 45 node4S1948 = true :=
  acceptNode (p := [4,132,148,156,220,222,223,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbfffdfdedc9c948404,36,8,0⟩) (by decide +kernel) rfl)

def node4S1949 : Prefix := ⟨[218,222,220,156,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P1949 : check case4 (knownBool case4) 45 node4S1949 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1950 : Prefix := ⟨[254,222,220,156,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P1950 : check case4 (knownBool case4) 45 node4S1950 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffededc9c948404,36,8,1⟩) (by decide +kernel) rfl)

def node4S1951 : Prefix := ⟨[222,220,156,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P1951 : check case4 (knownBool case4) 46 node4S1951 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1948 (.cons node4P1949 (.cons node4P1950 (.nil))))

def node4S1952 : Prefix := ⟨[222,220,156,148,132,4],[191,187,171,139,11],254⟩
theorem node4P1952 : check case4 (knownBool case4) 47 node4S1952 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1951 (.nil))

def node4S1953 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,254,255,191,187,171,139,11],255⟩
theorem node4P1953 : check case4 (knownBool case4) 42 node4S1953 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1954 : Prefix := ⟨[210,218,216,220,156,148,132,4],[238,254,255,191,187,171,139,11],255⟩
theorem node4P1954 : check case4 (knownBool case4) 42 node4S1954 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1955 : Prefix := ⟨[210,218,216,220,156,148,132,4],[254,255,191,187,171,139,11],255⟩
theorem node4P1955 : check case4 (knownBool case4) 43 node4S1955 = true :=
  branchNode (fuel := 42) (xs := [246,238])
    (by decide +kernel) (by decide +kernel) (.cons node4P1953 (.cons node4P1954 (.nil)))

def node4S1956 : Prefix := ⟨[250,218,216,220,156,148,132,4],[254,255,191,187,171,139,11],255⟩
theorem node4P1956 : check case4 (knownBool case4) 43 node4S1956 = true :=
  acceptNode (p := [4,132,148,156,220,216,218,250,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffefadad8dc9c948404,36,9,0⟩) (by decide +kernel) rfl)

def node4S1957 : Prefix := ⟨[218,216,220,156,148,132,4],[254,255,191,187,171,139,11],255⟩
theorem node4P1957 : check case4 (knownBool case4) 44 node4S1957 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1955 (.cons node4P1956 (.nil)))

def node4S1958 : Prefix := ⟨[210,218,216,220,156,148,132,4],[223,255,191,187,171,139,11],254⟩
theorem node4P1958 : check case4 (knownBool case4) 43 node4S1958 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1959 : Prefix := ⟨[218,216,220,156,148,132,4],[223,255,191,187,171,139,11],254⟩
theorem node4P1959 : check case4 (knownBool case4) 44 node4S1959 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P1958 (.nil))

def node4S1960 : Prefix := ⟨[218,216,220,156,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P1960 : check case4 (knownBool case4) 45 node4S1960 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1957 (.cons node4P1959 (.nil)))

def node4S1961 : Prefix := ⟨[216,220,156,148,132,4],[255,191,187,171,139,11],252⟩
theorem node4P1961 : check case4 (knownBool case4) 46 node4S1961 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1960 (.nil))

def node4S1962 : Prefix := ⟨[216,220,156,148,132,4],[191,187,171,139,11],252⟩
theorem node4P1962 : check case4 (knownBool case4) 47 node4S1962 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1961 (.nil))

def node4S1963 : Prefix := ⟨[254,252,220,156,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P1963 : check case4 (knownBool case4) 45 node4S1963 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffefcdc9c948404,36,6,1⟩) (by decide +kernel) rfl)

def node4S1964 : Prefix := ⟨[236,252,220,156,148,132,4],[255,191,187,171,139,11],252⟩
theorem node4P1964 : check case4 (knownBool case4) 45 node4S1964 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1965 : Prefix := ⟨[252,220,156,148,132,4],[255,191,187,171,139,11],252⟩
theorem node4P1965 : check case4 (knownBool case4) 46 node4S1965 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1963 (.cons node4P1964 (.nil)))

def node4S1966 : Prefix := ⟨[252,220,156,148,132,4],[191,187,171,139,11],252⟩
theorem node4P1966 : check case4 (knownBool case4) 47 node4S1966 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1965 (.nil))

def node4S1967 : Prefix := ⟨[220,156,148,132,4],[191,187,171,139,11],252⟩
theorem node4P1967 : check case4 (knownBool case4) 48 node4S1967 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1947 (.cons node4P1952 (.cons node4P1962 (.cons node4P1966 (.nil)))))

def node4S1968 : Prefix := ⟨[220,156,148,132,4],[187,171,139,11],248⟩
theorem node4P1968 : check case4 (knownBool case4) 49 node4S1968 = true :=
  branchNode (fuel := 48) (xs := [186,191])
    (by decide +kernel) (by decide +kernel) (.cons node4P1944 (.cons node4P1967 (.nil)))

def node4S1969 : Prefix := ⟨[156,148,132,4],[187,171,139,11],184⟩
theorem node4P1969 : check case4 (knownBool case4) 50 node4S1969 = true :=
  branchNode (fuel := 49) (xs := [188,220])
    (by decide +kernel) (by decide +kernel) (.cons node4P1921 (.cons node4P1968 (.nil)))

end CoreTileLean.Enumeration
