use std::{fs, path::Path};

fn main() {
    let path = if Path::new("input.txt").exists() { "input.txt" } else { "example.txt" };
    let text = fs::read_to_string(path).expect("could not read input");
    println!("Rust: read {} lines from {}", text.lines().count(), path);
    println!("Part 1: TODO");
    println!("Part 2: TODO");
}
