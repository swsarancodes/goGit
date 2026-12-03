use std::sync::LazyLock;

use rune::{Color, El, Pixels, el, row};

pub const ICON_PNG: &[u8] = include_bytes!("../assets/gogit-icon.png");
static ICON: LazyLock<Pixels> = LazyLock::new(|| decode(ICON_PNG));
static LOGO: LazyLock<Pixels> = LazyLock::new(|| decode(include_bytes!("../assets/goml-logo.png")));

fn decode(bytes: &[u8]) -> Pixels {
    let rgba = image::load_from_memory(bytes)
        .expect("embedded goML PNG")
        .into_rgba8();
    let pixels = Pixels::new();
    pixels.set(rgba.width(), rgba.height(), rgba.into_raw());
    pixels
}

pub fn icon(size: f32) -> El {
    el().size(size, size).pixels(&ICON)
}

pub fn wordmark() -> El {
    // Give the dark lettering a light background in both appearances.
    row().px(12.0).py(8.0).radius(8.0).fill(Color::WHITE).child(
        el().size(120.0, 39.6)
            .pixels(&LOGO)
            .role("img")
            .label("goML"),
    )
}
