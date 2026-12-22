# Generado por scripts/publicar/cask.mjs. No lo edites a mano: vuelve a generarlo en cada versión.
cask "dbv-rust-course" do
  version "0.1.0"
  sha256 "ef8064d1b504fd44075a29814057fe65b6f91f8da7cd45c23e109738aef56024"

  url "https://github.com/davidbuenov/dbv-rust-course/releases/download/v#{version}/Curso.de.Rust_#{version}_universal.dmg"
  name "Curso de Rust"
  desc "Curso interactivo de Rust en español"
  homepage "https://github.com/davidbuenov/dbv-rust-course"

  depends_on macos: ">= :big_sur"

  app "Curso de Rust.app"

  # La app no está firmada con un certificado de Apple Developer ni notarizada: macOS la pondría en cuarentena
  # y Gatekeeper la bloquearía. Este cask de un tap propio quita la marca de cuarentena tras instalar.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Curso de Rust.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.davidbuenov.dbv-rust-course",
    "~/Library/WebKit/com.davidbuenov.dbv-rust-course",
    "~/Library/Caches/com.davidbuenov.dbv-rust-course",
  ]

  caveats <<~EOS
    Curso de Rust no está firmada ni notarizada por Apple. Si macOS la bloquea al abrirla:
      xattr -cr "#{appdir}/Curso de Rust.app"
  EOS
end
