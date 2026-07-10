
set TopModule "simple_calculator"
set ClockPeriod 80
set ClockList {}
set AxiliteClockList {}
set HasVivadoClockPeriod 0
set CombLogicFlag 1
set PipelineFlag 0
set DataflowTaskPipelineFlag 0
set TrivialPipelineFlag 0
set noPortSwitchingFlag 0
set FloatingPointFlag 0
set FftOrFirFlag 0
set NbRWValue 0
set intNbAccess 0
set NewDSPMapping 1
set HasDSPModule 0
set ResetLevelFlag 1
set ResetStyle control
set ResetSyncFlag 1
set ResetRegisterFlag 0
set ResetVariableFlag 0
set ResetRegisterNum 0
set FsmEncStyle onehot
set MaxFanout 0
set RtlPrefix {}
set RtlSubPrefix simple_calculator_
set ExtraCCFlags {}
set ExtraCLdFlags {}
set SynCheckOptions {}
set PresynOptions {}
set PreprocOptions {}
set RtlWriterOptions {}
set CbcGenFlag 0
set CasGenFlag 0
set CasMonitorFlag 0
set AutoSimOptions {}
set ExportMCPathFlag 0
set SCTraceFileName mytrace
set SCTraceFileFormat vcd
set SCTraceOption all
set TargetInfo xc7a35t:-cpg236:-1
set SourceFiles {sc {} c {../../display_digits.cpp ../../simple_calculator.cpp}}
set SourceFlags {sc {} c {{} {}}}
set DirectiveFile {}
set TBFiles {verilog {C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator_sw.cpp C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator-tb.h C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator-tb.cpp} bc {C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator_sw.cpp C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator-tb.h C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator-tb.cpp} vhdl {C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator_sw.cpp C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator-tb.h C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator-tb.cpp} sc {C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator_sw.cpp C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator-tb.h C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator-tb.cpp} cas {C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator_sw.cpp C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator-tb.h C:/Users/tolga/HLS_Learning/simple_calculator-vhls/simple_calculator-tb.cpp} c {}}
set SpecLanguage C
set TVInFiles {bc {} c {} sc {} cas {} vhdl {} verilog {}}
set TVOutFiles {bc {} c {} sc {} cas {} vhdl {} verilog {}}
set TBTops {verilog {} bc {} vhdl {} sc {} cas {} c {}}
set TBInstNames {verilog {} bc {} vhdl {} sc {} cas {} c {}}
set XDCFiles {}
set ExtraGlobalOptions {"area_timing" 1 "clock_gate" 1 "impl_flow" map "power_gate" 0}
set TBTVFileNotFound {}
set AppFile {}
set ApsFile hls.aps
set AvePath ../../.
set DefaultPlatform DefaultPlatform
set multiClockList {}
set SCPortClockMap {}
set intNbAccess 0
set PlatformFiles {{DefaultPlatform {xilinx/artix7/artix7}}}
set HPFPO 0
