set SynModuleInfo {
  {SRCNAME div10 MODELNAME div10 RTLNAME simple_calculator_div10
    SUBMODULES {
      {MODELNAME simple_calculator_mul_6ns_8ns_13_1_1 RTLNAME simple_calculator_mul_6ns_8ns_13_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME simple_calculator MODELNAME simple_calculator RTLNAME simple_calculator IS_TOP 1
    SUBMODULES {
      {MODELNAME simple_calculator_sparsemux_19_8_6_1_1 RTLNAME simple_calculator_sparsemux_19_8_6_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME simple_calculator_sparsemux_33_32_8_1_1 RTLNAME simple_calculator_sparsemux_33_32_8_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_realdef}
      {MODELNAME simple_calculator_sparsemux_9_32_8_1_1 RTLNAME simple_calculator_sparsemux_9_32_8_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_realdef}
    }
  }
}
