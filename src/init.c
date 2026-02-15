#include <R.h>
#include <Rinternals.h>
#include <R_ext/Rdynload.h>

// The routine is defined in Zig, but has C ABI.
extern SEXP zig_add(SEXP x, SEXP y);

static const R_CallMethodDef CallEntries[] = {
    {"zig_add", (DL_FUNC) &zig_add, 2},
    {NULL, NULL, 0}
};

void R_init_rzigpoc(DllInfo *dll) {
    R_registerRoutines(dll, NULL, CallEntries, NULL, NULL);
    R_useDynamicSymbols(dll, FALSE);
}
