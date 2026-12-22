# Generado por scripts/publicar/cask.mjs. No lo edites a mano: vuelve a generarlo en cada versión.
cask "dbv-rust-course" do
  version "0.1.2"
  sha256 "e42fd8d9ff6f106391db062b2dabee4c349cd4d8cef79f94c500f7d2af7b0404"

  url "https://github.com/davidbuenov/dbv-rust-course/releases/download/v#{version}/DBV.Rust.desde.Cero_#{version}_universal.dmg"
  name "DBV Rust desde Cero"
  desc "Curso interactivo de Rust en español"
  homepage "https://github.com/davidbuenov/dbv-rust-course"

  depends_on macos: ">= :big_sur"

  app "DBV Rust desde Cero.app"

  # La app no está firmada con un certificado de Apple Developer ni notarizada: macOS la pondría en cuarentena
  # y Gatekeeper la bloquearía. Este cask de un tap propio quita la marca de cuarentena tras instalar.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/DBV Rust desde Cero.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.davidbuenov.dbv-rust-course",
    "~/Library/WebKit/com.davidbuenov.dbv-rust-course",
    "~/Library/Caches/com.davidbuenov.dbv-rust-course",
  ]

  caveats <<~EOS
    DBV Rust desde Cero no está firmada ni notarizada por Apple. Si macOS la bloquea al abrirla:
      xattr -cr "#{appdir}/DBV Rust desde Cero.app"
  EOS
end
