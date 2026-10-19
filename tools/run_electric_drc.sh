#!/bin/bash
# Runs Electric's own DRC headless.  usage: run_electric_drc.sh <lib.jelib> <cell e.g. CSM{lay}> [out.txt]
# needs: Electric jar (below) and a BeanShell jar (bsh-2.0b6.jar) on the classpath -- Electric's -s scripts need it.
LIB="$1"; CELL="$2"; OUT="${3:-/tmp/electric_drc.txt}"
J=/Users/bandarusrimanirishit/Documents/Electric/electric-9.08.1.jar
BSH=${BSH_JAR:-"$(cd "$(dirname "$0")" && pwd)/bsh-2.0b6.jar"}
[ -f "$BSH" ] || curl -sS -m 60 -o "$BSH" https://repo1.maven.org/maven2/org/apache-extras/beanshell/bsh/2.0b6/bsh-2.0b6.jar
SCRIPT=$(mktemp /tmp/drcXXXX).bsh
cat > "$SCRIPT" <<EOF
import java.io.*; import java.util.*; import java.net.*;
import com.sun.electric.database.*; import com.sun.electric.database.hierarchy.*; import com.sun.electric.tool.io.*;
import com.sun.electric.tool.io.input.*; import com.sun.electric.tool.drc.*; import com.sun.electric.tool.user.*;
PrintWriter pw = new PrintWriter(new FileWriter("$OUT"));
try {
  EditingPreferences ep = EditingPreferences.getInstance();
  Library lib = LibraryFiles.readLibrary(ep, new File("$LIB").toURI().toURL(), null, FileType.JELIB, true);
  try {
    java.lang.reflect.Field f = Class.forName("com.sun.electric.tool.io.input.Input").getDeclaredField("errorLogger");
    f.setAccessible(true); ErrorLogger rl = (ErrorLogger) f.get(null);
    pw.println("READ-ERRORS " + rl.getNumErrors() + " READ-WARNINGS " + rl.getNumWarnings());
    for (Iterator it = rl.getLogs(); it.hasNext();) { Object m = it.next(); pw.println("READ-ERR " + m.getMessageString()); }
  } catch (Throwable t2) { pw.println("read-log unavailable: " + t2); }
  Cell cell = lib.findNodeProto("$CELL");
  pw.println("CELL " + cell);
  DRC.DRCPreferences dp = new DRC.DRCPreferences(false);
  ErrorLogger log = Quick.checkDesignRules(dp, cell, null, null);
  log.termLogging(true);
  log.exportErrorLogger("$OUT.xml");
  pw.println("ERRORS " + log.getNumErrors() + " WARNINGS " + log.getNumWarnings());
  for (Iterator it = log.getLogs(); it.hasNext();) {
    Object m = it.next();
    StringBuffer sb = new StringBuffer(m.getMessageString());
    for (Iterator h = m.getHighlights(); h.hasNext();) { sb.append(" | " + h.next()); }
    pw.println("ERR " + sb);
  }
} catch (Throwable t) { t.printStackTrace(pw); }
pw.println("DONE"); pw.close();
System.exit(0);
EOF
java -cp "$J:$BSH" com.sun.electric.Main -batch -s "$SCRIPT" > /tmp/electric_stdout.txt 2>&1
rm -f "$SCRIPT"; head -3 "$OUT"; grep -c '^ERR ' "$OUT"
