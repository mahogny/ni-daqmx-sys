use std::env;
use std::path::PathBuf;

fn main() {
    let mut include_dir = env::var("NIDAQMX_INCLUDE_DIR").unwrap_or_else(|_| "/usr/include".into());
    let mut output = PathBuf::from("src/bindings.rs");

    let mut args = env::args().skip(1);
    while let Some(arg) = args.next() {
        match arg.as_str() {
            "--include-dir" => {
                include_dir = args
                    .next()
                    .unwrap_or_else(|| panic!("--include-dir requires a value"));
            }
            "--output" => {
                output = PathBuf::from(
                    args.next()
                        .unwrap_or_else(|| panic!("--output requires a value")),
                );
            }
            "--help" | "-h" => {
                print_usage();
                return;
            }
            other => panic!("unknown argument: {other}"),
        }
    }

    let allow_pattern = "DAQmx.*";
    let bindings = bindgen::Builder::default()
        .header("include/wrapper.h")
        .clang_arg(format!("-I{include_dir}"))
        .allowlist_type(allow_pattern)
        .allowlist_function(allow_pattern)
        .allowlist_var(allow_pattern)
        .default_macro_constant_type(bindgen::MacroTypeVariation::Signed)
        .generate()
        .expect("failed to generate NI-DAQmx bindings");

    bindings
        .write_to_file(&output)
        .unwrap_or_else(|error| panic!("failed to write {}: {error}", output.display()));
}

fn print_usage() {
    println!(
        "usage: cargo run --example generate_bindings -- [--include-dir <dir>] [--output <path>]"
    );
}
