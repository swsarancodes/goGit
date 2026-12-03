fn main() {
    #[cfg(windows)]
    {
        println!("cargo:rerun-if-changed=assets/gogit.ico");
        winresource::WindowsResource::new()
            .set_icon("assets/gogit.ico")
            .set("ProductName", "goGit")
            .set("FileDescription", "goGit desktop Git client")
            .compile()
            .expect("embed the goGit application icon");
    }
}
