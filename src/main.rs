use std::env;

fn buat_sapaan(nama: &str) -> String {
    format!("Halo, {nama}!")
}

fn main() {
    let nama = env::args()
        .nth(1)
        .unwrap_or_else(|| String::from("Rolling Fun"));

    println!("{}", buat_sapaan(&nama));
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn sapaan_berisi_nama() {
        assert_eq!(buat_sapaan("Rajgul"), "Halo, Rajgul!");
    }
}
