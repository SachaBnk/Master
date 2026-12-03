def V(x) : return x*(x+3)*2

def dicho(inf, sup):
  x = (inf+sup)/2
  
  while abs(V(x)-25) > 10**(-4):
    if V(x) > 25:
      sup = x
    else:
      inf = x
    x = (inf+sup)/2

  return x
