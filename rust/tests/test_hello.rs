fn greeting() -> &'static str {
    "Hello World!"
}

fn main() {
    if greeting() != "Hello World!" {
        eprintln!("FAIL: unexpected greeting: {}", greeting());
        std::process::exit(1);
    }
    println!("ok");
}
