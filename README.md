# NI-DAQmx-Sys

This crate provides direct bindings for the DAQmx C API.

These are generated using the bindgen CLI. Use `generate-bindings.ps1` on
Windows with NI-DAQmx C support installed, or `generate-bindings-linux.sh` on
Linux with the NI-DAQmx development headers installed. On Linux, set
`NIDAQMX_INCLUDE_DIR` if `NIDAQmx.h` is not in `/usr/include`.

The checked-in bindings should be regenerated from the target platform's
installed NI header instead of edited manually. NI's C typedefs are
platform-specific; for example, Linux x86_64 uses 32-bit `int32`/`uInt32`
aliases while Windows headers may expand through different C compiler types.

## Versioning

I'm concerned about how to do this without too much confusion.

The policy is:

1. Use the same version as the DAQmx version used to generate the bindings. For the Q releases use the Q number e.g. 2026 Q2 is 26.2.
2. If they need other updates, use the bugfix version.

The Linux bindings in this fork were regenerated from `/usr/include/NIDAQmx.h`
with the installed `libnidaqmx.so.26.3.1`. A Windows 26.5 online installer has
been identified, but Windows support should be regenerated and checked against
the installed Windows header before publishing a 26.5 binding update.

Older version should be compatible if NI do not introduced breaking changes. However they do not follow a semver policy so this may be difficult to follow.
