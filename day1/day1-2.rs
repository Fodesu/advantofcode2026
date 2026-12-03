use std::cmp::Reverse;
use std::collections::HashMap;
use std::fs::File;
use std::io::BufRead;
use std::io::BufReader;

fn main() -> std::io::Result<()> {
    let file: File = File::open("input.txt")?;
    let reader = BufReader::new(file);

    let mut map = HashMap::new();

    for line in reader.lines() {
        let line: String = line?;
        let key: u64 = line.trim().parse().expect("invalid u64 number");
        map.entry(key).and_modify(|val| *val += 1).or_insert(1);
    }

    let mut heap: std::collections::BinaryHeap<Reverse<(u64, u64)>> =
        map.iter().map(|(&k, &v)| Reverse((v, k))).collect();

    let mut ret = 1;
    for _ in 0..3 {
        if let Some(Reverse((_, k))) = heap.pop() {
            ret *= k;
            println!("* {}", k);
        }
    }

    println!("answer: {}", ret);
    Ok(())
}
