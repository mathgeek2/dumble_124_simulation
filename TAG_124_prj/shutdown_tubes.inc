* 7025 and beam tetrode: Koren-style parameters from Qucs-S Tubes.lib.
* Soft positive-part used below in place of log(1+exp(x)) to avoid overflow.
.func soft(x) {max(x,0)+ln(1+exp(-abs(x)))}
.subckt AX7 p g k
Be e 0 V={max(v(p,k),0)/600*soft(600*(0.01+v(g,k)/sqrt(300+v(p,k)^2)))}
Bp p k I={(1-cutoff+cutoff*max(0,min(1,(60.001-time)/.001)))*max(v(e),0)^1.4/1060}
Rg g gi 2k
Vct gi gd 0.02
Dg gd k grid_d
Rp p k 1g
Cgk g k 2.3p
Cgp g p 2.4p
Cpk p k 0.9p
.ends
.subckt BEAM p g k s
Be e 0 V={max(v(s,k),0)/48*soft(48*(1/8.7+v(g,k)/sqrt(12+v(s,k)^2)))}
Bp p k I={(1-cutoff+cutoff*max(0,min(1,(60.001-time)/.001)))*max(v(e),0)^1.35/1460*atan(max(v(p,k),0)/12)}
Bs s k I={(1-cutoff+cutoff*max(0,min(1,(60.001-time)/.001)))*max(v(s,k)/8.7+v(g,k),0)^1.35/4500}
Rg g gd 1k
Dg gd k grid_power
Rp p k 1g
Cgk g k 14p
Cgp g p .85p
Cpk p k 12p
.ends
.model grid_d D(is=1n rs=1 cjo=1p tt=1n)
.model grid_power D(is=1n rs=1 cjo=10p tt=1n)
.model rect D(is=10n n=2 rs=.035 cjo=12p bv=1000)
.model fastrect D(is=8n n=1.8 rs=.04 cjo=16p tt=75n bv=1000)
.model pilot D(is=1e-16 n=1.9 rs=8)
.model fet4416 NJF(vto=-4.84432 beta=474.783u lambda=.0055 rd=1 rs=1 cgs=2.414p cgd=1.6p)
.model relay_sw SW(ron=.05 roff=1e10 vt=7 vh=.5)
.func contact(x) {x>0.5 ? .05 : 1e10}
