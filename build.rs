fn main() {
    // Keep the 8-byte LINKEDIT string pool alignment required by Xcode 27.
    // Remove local and debug symbols while ld still controls the layout.
    if std::env::var("PROFILE").as_deref() == Ok("release") {
        println!("cargo:rustc-cdylib-link-arg=-Wl,-x,-S");
    }
    if let Ok(path) = std::env::var("IOS_SYSTEM_FRAMEWORK_PATH") {
        println!("cargo:rustc-cdylib-link-arg=-F{path}");
    }
    println!("cargo:rustc-cdylib-link-arg=-framework");
    println!("cargo:rustc-cdylib-link-arg=ios_system");
    println!("cargo:rerun-if-env-changed=IOS_SYSTEM_FRAMEWORK_PATH");
}
