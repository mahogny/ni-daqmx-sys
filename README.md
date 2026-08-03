# NI-DAQmx-Sys

This crate provides direct bindings for the DAQmx C API.

These are generated using bindgen. Use `generate-bindings.ps1` on Windows with
NI-DAQmx C support installed, or `generate-bindings-linux.sh` on Linux with the
NI-DAQmx development headers installed. The scripts use the `bindgen` CLI when
it is installed and otherwise fall back to `cargo run --example
generate_bindings`, which uses the same checked-in `bindgen` crate version. On
Linux, set `NIDAQMX_INCLUDE_DIR` if `NIDAQmx.h` is not in `/usr/include`.

The checked-in bindings should be regenerated from the target platform's
installed NI header instead of edited manually. NI's C typedefs are
platform-specific; for example, Linux x86_64 uses 32-bit `int32`/`uInt32`
aliases while Windows headers may expand through different C compiler types.

## Platform Boundary

This fork is intended for Windows and audited Linux x86_64 builds only. The
Linux library path is behind a Linux-specific cfg. macOS and other non-Windows,
non-Linux targets are rejected unless NI provides a target SDK/runtime and a
separate binding/link audit is recorded for that platform.

## Versioning

I'm concerned about how to do this without too much confusion.

The policy is:

1. Use the same version as the DAQmx version used to generate the bindings. For the Q releases use the Q number e.g. 2026 Q2 is 26.2.
2. If they need other updates, use the bugfix version.

The Linux bindings in this fork were regenerated from `/usr/include/NIDAQmx.h`
from Debian package `libnidaqmx-devel 26.3.1.49158-0+f6` with the installed
`libnidaqmx.so.26.3.1` runtime. The Linux 2026 Q3 device-driver ZIP only enables
NI package repositories; install and audit the resulting `libnidaqmx-devel`
package before regenerating bindings. A Windows 26.5 online installer has been
identified, but Windows support should be regenerated and checked against the
installed Windows header before publishing a 26.5 binding update.

Older version should be compatible if NI do not introduced breaking changes. However they do not follow a semver policy so this may be difficult to follow.
