import re
def replace_cell(libtext,cellhdr,newlines):
    """replace body of cell whose header line starts with cellhdr (e.g. 'Ccsm_row0;1{lay}') by newlines (list), keeping header"""
    L=libtext.split("\n"); i=[k for k,l in enumerate(L) if l.startswith(cellhdr+"|")][0]
    j=i+1
    while L[j]!="X": j+=1
    return "\n".join(L[:i+1]+newlines+L[j:])
