ParamMx_a = ParamMx;
indexx_a = indexx;

BinneryOutF_a = BinneryOutF;
BinneryOutI_a = BinneryOutI;
BinneryOutHW_a = BinneryOutHW;
BinneryOutAm_a = BinneryOutAm;
JujeOut_a = JujeOut;

VpksM_a = VpksM;
VlocsM_a = VlocsM;
VwidthsM_a = VwidthsM;
VpromsM_a = VpromsM;
IpksM_a = IpksM;
IlocsM_a = IlocsM;
IwidthsM_a = IwidthsM;
IpromsM_a = IpromsM;
V_ISI_M_a = V_ISI_M;
%__________________________________________________________________________
ParamMx_b = ParamMx;
indexx_b = indexx;

BinneryOutF_b = BinneryOutF;
BinneryOutI_b = BinneryOutI;
BinneryOutHW_b = BinneryOutHW;
BinneryOutAm_b = BinneryOutAm;
JujeOut_b = JujeOut;

VpksM_b = VpksM;
VlocsM_b = VlocsM;
VwidthsM_b = VwidthsM;
VpromsM_b = VpromsM;
IpksM_b = IpksM;
IlocsM_b = IlocsM;
IwidthsM_b = IwidthsM;
IpromsM_b = IpromsM;
V_ISI_M_b = V_ISI_M;

%__________________________________________________________________________
ParamMx = vertcat(ParamMx_a, ParamMx_b);
indexx = indexx_a + indexx_b;

BinneryOutF = vertcat(BinneryOutF_a, BinneryOutF_b);
BinneryOutI = vertcat(BinneryOutI_a, BinneryOutI_b);
BinneryOutHW = vertcat(BinneryOutHW_a, BinneryOutHW_b);
BinneryOutAm = vertcat(BinneryOutAm_a, BinneryOutAm_b);
JujeOut = vertcat(JujeOut_a, JujeOut_b);

VpksM = horzcat(VpksM_a, VpksM_b);
VlocsM = horzcat(VlocsM_a, VlocsM_b);
VwidthsM = horzcat(VwidthsM_a, VwidthsM_b);
VpromsM = horzcat(VpromsM_a, VpromsM_b);
IpksM = horzcat(IpksM_a, IpksM_b);
IlocsM = horzcat(IlocsM_a, IlocsM_b);
IwidthsM = horzcat(IwidthsM_a, IwidthsM_b);
IpromsM = horzcat(IpromsM_a, IpromsM_b);
V_ISI_M = horzcat(V_ISI_M_a, V_ISI_M_b);

    

