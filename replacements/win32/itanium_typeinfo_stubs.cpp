// Itanium typeinfo symbol stubs for the puzzlemaker probe DLL.
//
// The Linux build exports _ZTI12IPuzzleMaker/_ZTS12IPuzzleMaker as a side
// effect of GCC emitting typeinfo for the IPuzzleMaker interface. MSVC
// typeinfo uses a completely different naming scheme and no Windows
// consumer can meaningfully use Itanium typeinfo, so these are content
// stubs satisfying the export contract only: the name string carries the
// correct mangled type name, the typeinfo blob is inert.
extern "C" {
__declspec(dllexport) char _ZTS12IPuzzleMaker[] = "12IPuzzleMaker";
__declspec(dllexport) unsigned char _ZTI12IPuzzleMaker[16] = {};
}
