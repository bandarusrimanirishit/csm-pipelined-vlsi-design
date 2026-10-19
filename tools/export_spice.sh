#!/bin/bash
# Writes the SPICE deck of a schematic cell with Electric's own exporter (the same as File > Export > SPICE).
# usage: export_spice.sh <lib.jelib> <cell e.g. test_inverter{sch}> <out.spi>
LIB="$1"; CELL="$2"; OUT="$3"
J=/Users/bandarusrimanirishit/Documents/Electric/electric-9.08.1.jar
BSH=${BSH_JAR:-"$(cd "$(dirname "$0")" && pwd)/bsh-2.0b6.jar"}
[ -f "$BSH" ] || curl -sS -m 60 -o "$BSH" https://repo1.maven.org/maven2/org/apache-extras/beanshell/bsh/2.0b6/bsh-2.0b6.jar
SCRIPT=$(mktemp /tmp/spXXXX).bsh
cat > "$SCRIPT" <<EOF
import java.io.*; import java.util.*;
import com.sun.electric.database.*; import com.sun.electric.database.hierarchy.*; import com.sun.electric.tool.io.*; import com.sun.electric.tool.io.input.*;
import com.sun.electric.tool.io.output.*; import com.sun.electric.database.variable.*;
EditingPreferences ep = EditingPreferences.getInstance();
Library lib = LibraryFiles.readLibrary(ep, new File("$LIB").toURI().toURL(), null, FileType.JELIB, true);
Cell cell = lib.findNodeProto("$CELL");
PrintWriter pw = new PrintWriter(new FileWriter("$OUT.log"));
try { Spice.SpicePreferences sp = new Spice.SpicePreferences(true, false); sp.doOutput(cell, VarContext.globalContext, "$OUT", ep); pw.println("exported " + cell); }
catch (Throwable t) { t.printStackTrace(pw); }
pw.close();
System.exit(0);
EOF
java -cp "$J:$BSH" com.sun.electric.Main -batch -s "$SCRIPT" > /tmp/electric_sp_stdout.txt 2>&1
