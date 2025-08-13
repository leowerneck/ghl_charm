// main.C
#include "Hello.decl.h"

// Make sure the C headers are seen with C linkage from C++
extern "C" {
  #include "ghl.h"
}

class Main : public CBase_Main {
public:
  Main(CkArgMsg* m) {
    // Your original logic
    ghl_info("Hello, world!\n");

    double rho_ppoly   = 1.0;
    double Gamma_ppoly = 1.0;

    ghl_eos_parameters eos;
    ghl_initialize_hybrid_eos_functions_and_params(
      1e-12, 1e-12, 1e-3,
      1, &rho_ppoly, &Gamma_ppoly, 1.0, 1.0,
      &eos
    );

    ghl_info("Ending\n");

    delete m;
    CkExit();
  }
};

#include "Hello.def.h"
