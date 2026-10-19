#!/usr/bin/env python3
"""Helpers that add TEST schematics (icon instances + named nets + a SPICE-card note that .include's a .ctl file) to a .jelib.
Named nets: every icon port gets a short stub wire whose ARC NAME is the net name; arcs with the same name are the same net,
so the exported .spi uses exactly these node names (A, B, Cin, out, ...) and the .ctl files can refer to them."""
import re

STAMP = "1788800100001"

def cells_of(text):
    """{ 'name;1{view}' : [lines] }"""
    out, cur = {}, None
    for l in text.split("\n"):
        if l.startswith("# Cell "): cur = l[7:]; out[cur] = []
        elif cur is not None: out[cur].append(l)
    return out

def icon_ports(text, icon):
    """port -> (dx, dy) of the exported Bus_Pin in the {ic} cell `icon` (e.g. 'inverter;1{ic}')"""
    ls = cells_of(text)[icon]
    nodes = {l.split("|")[1]: (float(l.split("|")[3]), float(l.split("|")[4])) for l in ls if l.startswith("N")}
    ports = {}
    for l in ls:
        if l.startswith("E"):
            p = l.split("|"); ports[p[0][1:]] = nodes[p[3]]
    return ports

class TB:
    """one test schematic"""
    def __init__(self, libtext, name, ctl):
        self.lib, self.name, self.ctl = libtext, name, ctl
        self.nodes, self.arcs = [], []
        self.n = 0; self.k = 0
        self.ports = {}                                  # icon proto -> ports
        self.inst = {}                                   # inst name -> (proto, x, y)
    def _icon(self, proto):
        if proto not in self.ports:
            self.ports[proto] = icon_ports(self.lib, proto.split(":")[-1])
        return self.ports[proto]
    def add(self, proto, iname, x, y, **nets):
        """proto like 'inverter' (cell inverter;1{ic}); nets: port=netname  (unlisted ports stay unconnected)"""
        full = proto + ";1{ic}"
        pts = self._icon(full)
        self.nodes.append(f"I{full}|{iname}||{x:g}|{y:g}|||D5G4;")
        self.inst[iname] = (proto, x, y)
        for port, net in nets.items():
            dx, dy = pts[port]
            px, py = x + dx, y + dy
            d = -3.0 if dx < 0 else 3.0
            if net == "vdd" and getattr(self, "power_symbols", False):            # real Power symbol (layout generators tie these to the vdd rail)
                self.n += 1; self.k += 1; pn = f"pwr@{self.n}"
                self.nodes.append(f"NPower|{pn}||{px + d:g}|{py:g}||||")
                self.arcs.append(f"Awire|net@{self.k + 9000}|||{1800 if d < 0 else 0}|{iname}|{port}|{px:g}|{py:g}|{pn}||{px + d:g}|{py:g}")
                continue
            if net == "gnd" and getattr(self, "power_symbols", False):            # real Ground symbol below a wire pin
                self.n += 1; self.k += 2; pn = f"pin@{self.n}"; gn = f"gnd@{self.n}"
                self.nodes += [f"NWire_Pin|{pn}||{px + d:g}|{py:g}||||", f"NGround|{gn}||{px + d:g}|{py - 4:g}||||"]
                self.arcs.append(f"Awire|net@{self.k + 9000}|||{1800 if d < 0 else 0}|{iname}|{port}|{px:g}|{py:g}|{pn}||{px + d:g}|{py:g}")
                self.arcs.append(f"Awire|net@{self.k + 9001}|||900|{pn}||{px + d:g}|{py:g}|{gn}||{px + d:g}|{py - 2:g}")
                continue
            self.n += 1; pn = f"pin@{self.n}"
            self.nodes.append(f"NWire_Pin|{pn}||{px + d:g}|{py:g}||||")
            self.k += 1
            ang = 1800 if d < 0 else 0                    # head -> tail direction (first end = instance port)
            self.arcs.append(f"Awire|{net}|D5G1;||{ang}|{iname}|{port}|{px:g}|{py:g}|{pn}||{px + d:g}|{py:g}")
    def text(self, ctl_xy=(0, -12)):
        self.n += 1
        card = [f"Ngeneric:Invisible-Pin|pin@{self.n}||{ctl_xy[0]:g}|{ctl_xy[1]:g}|||||SIM_spice_card(D5G1;)S.include {self.ctl}"] if self.ctl else []   # ctl=None: library cell, no SPICE card
        return "\n".join([f"# Cell {self.name};1{{sch}}", f"C{self.name};1{{sch}}||schematic|{STAMP}|{STAMP}|",
                          "Ngeneric:Facet-Center|art@0||0|0||||AV", *self.nodes, *self.arcs, *card, "X", ""])

def put_cell(libtext, cell_text, name):
    """insert / replace `# Cell name;1{sch}` (keeps everything else); cell_text ends with 'X\\n'"""
    marker = f"# Cell {name};1{{sch}}"
    if marker in libtext:
        i = libtext.index(marker); j = libtext.index("\n# Cell ", i + 5) + 1 if "\n# Cell " in libtext[i + 5:] else len(libtext)
        libtext = libtext[:i] + libtext[j:]
    if not libtext.endswith("\n"): libtext += "\n"
    return libtext.rstrip("\n") + "\n\n" + cell_text
