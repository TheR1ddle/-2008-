#
# Borland C++ IDE generated makefile
# Generated 29.07.2006 at 12:28:34 
#
.AUTODEPEND


#
# Borland C++ tools
#
IMPLIB  = Implib
BCC32   = Bcc32 +BccW32.cfg 
TLINK32 = TLink32
TLIB    = TLib
BRC32   = Brc32
TASM32  = Tasm32
#
# IDE macros
#


#
# Options
#
IDE_LinkFLAGS32 =  -LD:\SOFT\ ŒÃœ»Àﬂ“Œ–€\C++ 5.0\BC5\LIB
IDE_ResFLAGS32 = 
LinkerLocalOptsAtW32_rsardlib =  -Tpd -aa -V4.0 -c
ResLocalOptsAtW32_rsardlib = 
BLocalOptsAtW32_rsardlib = 
CompInheritOptsAt_rsardlib = -ID:\SOFT\ ŒÃœ»Àﬂ“Œ–€\C++ 5.0\BC5\INCLUDE -DINC_OLE2;_RTLDLL;_BIDSDLL;__DEBUG=2;__TRACE=1;__WARN=1;
LinkerInheritOptsAt_rsardlib = -x
LinkerOptsAt_rsardlib = $(LinkerLocalOptsAtW32_rsardlib)
ResOptsAt_rsardlib = $(ResLocalOptsAtW32_rsardlib)
BOptsAt_rsardlib = $(BLocalOptsAtW32_rsardlib)

#
# Dependency List
#
Dep_RSAR = \
   rsar.lib

RSAR : BccW32.cfg $(Dep_RSAR)
  echo MakeNode

rsar.lib : rsar.dll
  $(IMPLIB) $@ rsar.dll


Dep_rsarddll = \
   rsar.obj\
   rsar.def\
   rsar.res

rsar.dll : $(Dep_rsarddll)
  $(TLINK32) @&&|
 /v $(IDE_LinkFLAGS32) $(LinkerOptsAt_rsardlib) $(LinkerInheritOptsAt_rsardlib) +
D:\SOFT\ ŒÃœ»Àﬂ“Œ–€\C++ 5.0\BC5\LIB\c0d32.obj+
rsar.obj
$<,$*
bidsdti.lib+
D:\SOFT\ ŒÃœ»Àﬂ“Œ–€\C++ 5.0\BC5\LIB\bwcc32.lib+
D:\SOFT\ ŒÃœ»Àﬂ“Œ–€\C++ 5.0\BC5\LIB\ole2w32.lib+
D:\SOFT\ ŒÃœ»Àﬂ“Œ–€\C++ 5.0\BC5\LIB\import32.lib+
D:\SOFT\ ŒÃœ»Àﬂ“Œ–€\C++ 5.0\BC5\LIB\cw32mti.lib
rsar.def
|
   $(BRC32) rsar.res $<

rsar.obj :  rsar.cpp
  $(BCC32) -c @&&|
 $(CompOptsAt_rsardlib) $(CompInheritOptsAt_rsardlib) -o$@ rsar.cpp
|

rsar.res :  rsar.rc
  $(BRC32) -R @&&|
 $(IDE_ResFLAGS32) $(ROptsAt_rsardlib) $(CompInheritOptsAt_rsardlib)  -FO$@ rsar.rc
|
# Compiler configuration file
BccW32.cfg : 
   Copy &&|
-w
-R
-v
-vi
-H
-H=RSAR.csm
-WM
-WD
| $@


