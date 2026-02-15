const std = @import("std");

const c = @cImport({
    @cInclude("R.h");
    @cInclude("Rinternals.h");
});

export fn zig_add(x: c.SEXP, y: c.SEXP) callconv(.c) c.SEXP {
    if (c.TYPEOF(x) != c.REALSXP or c.LENGTH(x) < 1) {
        c.Rf_error("x must be a numeric (double) vector of length >= 1");
    }
    if (c.TYPEOF(y) != c.REALSXP or c.LENGTH(y) < 1) {
        c.Rf_error("y must be a numeric (double) vector of length >= 1");
    }

    const xp: [*]f64 = @ptrCast(c.REAL(x));
    const yp: [*]f64 = @ptrCast(c.REAL(y));

    return c.Rf_ScalarReal(xp[0] + yp[0]);
}
