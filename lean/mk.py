import sys, subprocess, json
from math import factorial as F
M=int(sys.argv[1]); CH=int(sys.argv[2]); name=sys.argv[3]
out=subprocess.run(['python3','gen.py',str(M),str(CH)],capture_output=True,text=True).stdout
tot,n,cs=out.split(' ',2); cs=json.loads(cs); tot=int(tot); N=F(M)
L=[f"module\npublic import Pem394.Cert\n\n/-! Kernel count of the certified residues modulo {M}! = {N}, in blocks of {CH}. -/\n\n@[expose] public section\nnamespace Pem394\n"]
los=list(range(0,N,CH))
for i,lo in enumerate(los):
    ln=min(CH,N-lo)
    L.append(f"theorem {name}_b{i} : cnt {M} {lo} {ln} = {cs[i]} := by decide +kernel\n")
acc=0; pre=0
L.append(f"theorem {name}_p0 : cnt {M} 0 0 = 0 := rfl\n")
for i,lo in enumerate(los):
    ln=min(CH,N-lo); new=lo+ln; acc2=acc+cs[i]
    L.append(f"theorem {name}_p{i+1} : cnt {M} 0 {new} = {acc2} := by\n  rw [show ({new} : ℕ) = {lo} + {ln} from rfl, cnt_add, {name}_p{i}, show (0 + {lo} : ℕ) = {lo} from rfl, {name}_b{i}]\n")
    acc=acc2
L.append(f"\n/-- **{tot} of the {N} residues modulo {M}! carry a certificate.** -/\ntheorem card_classes_{name} : (classes {M}).card = {tot} := by\n  rw [card_classes_eq_cnt, show Nat.factorial {M} = {N} from rfl, {name}_p{len(los)}]\n\nend Pem394\n")
open(f'/opt/e394/src/Pem394/{name.capitalize()}.lean','w').write(''.join(L)); print(tot,len(los))
