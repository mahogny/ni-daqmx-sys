
$header_dir = 'C:\Program Files (x86)\National Instruments\Shared\ExternalCompilerSupport\C\include'
$llvm_inputs = '-I' + $header_dir;


$allow_pattern = 'DAQmx.*'
$allow_lists = '--allowlist-type', $allow_pattern, '--allowlist-function',$allow_pattern,'--allowlist-var', $allow_pattern

if (Get-Command bindgen -ErrorAction SilentlyContinue) {
    bindgen 'include/wrapper.h' -o 'src/bindings.rs' $allow_lists --default-macro-constant-type signed -- $llvm_inputs
} else {
    cargo run --example generate_bindings -- --include-dir $header_dir --output 'src/bindings.rs'
}
