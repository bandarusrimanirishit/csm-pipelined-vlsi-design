#!/bin/bash
# Runs Electric's own NCC (layout vs schematic) headless.  usage: run_electric_ncc.sh <lib.jelib> <cellname e.g. CSM> [out.txt]
# schematic = CELL{sch}, layout = CELL{lay}; uses the settings from electricPrefs.xml (sizes checked, 5 % tolerance)
LIB="$1"; CELL="$2"; OUT="${3:-/tmp/electric_ncc.txt}"
J=/Users/bandarusrimanirishit/Documents/Electric/electric-9.08.1.jar
BSH=${BSH_JAR:-"$(cd "$(dirname "$0")" && pwd)/bsh-2.0b6.jar"}
[ -f "$BSH" ] || curl -sS -m 60 -o "$BSH" https://repo1.maven.org/maven2/org/apache-extras/beanshell/bsh/2.0b6/bsh-2.0b6.jar
SCRIPT=$(mktemp /tmp/nccXXXX).bsh
cat > "$SCRIPT" <<EOF
import java.io.*; import java.util.*;
import com.sun.electric.database.*; import com.sun.electric.database.hierarchy.*; import com.sun.electric.database.variable.*;
import com.sun.electric.tool.io.*; import com.sun.electric.tool.io.input.*; import com.sun.electric.tool.ncc.*; import com.sun.electric.tool.ncc.result.*;
PrintWriter pw = new PrintWriter(new FileWriter("$OUT"));
try {
  EditingPreferences ep = EditingPreferences.getInstance();
  Library lib = LibraryFiles.readLibrary(ep, new File("$LIB").toURI().toURL(), null, FileType.JELIB, true);
  Cell sch = lib.findNodeProto("$CELL{sch}"); Cell lay = lib.findNodeProto("$CELL{lay}");
  NccOptions opt = new NccOptions();
  opt.operation = NccOptions.FLAT_TOP_CELL; opt.checkSizes = true; opt.relativeSizeTolerance = 5.0; opt.howMuchStatus = 2;
  NccResults res = Ncc.compare(sch, VarContext.globalContext, lay, VarContext.globalContext, opt);
  pw.println("NCC match=" + res.match() + " topologyMatch=" + res.topologyMatch() + " exportMatch=" + res.exportMatch());
  List mm = res.getAllComparisonMismatches();
  pw.println("mismatch groups: " + (mm == null ? 0 : mm.size()));
} catch (Throwable t) { t.printStackTrace(pw); }
pw.println("DONE"); pw.close(); System.exit(0);
EOF
java -cp "$J:$BSH" com.sun.electric.Main -batch -s "$SCRIPT" > /tmp/electric_ncc_stdout.txt 2>&1
rm -f "$SCRIPT"; cat "$OUT" | head -8; grep -i 'ncc\|mismatch\|match' /tmp/electric_ncc_stdout.txt | head -12
