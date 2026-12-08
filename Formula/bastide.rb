# La ligne de commande de Bastide, installée depuis son paquet npm (aucun binaire à héberger).
# Pour une version neuve : changer url et sha256 (shasum -a 256 du .tgz du registre npm).
class Bastide < Formula
  desc "Ligne de commande de Bastide : se connecter, déployer, suivre"
  homepage "https://bastide.app"
  url "https://registry.npmjs.org/bastide/-/bastide-0.4.0.tgz"
  sha256 "c1107e70e7bcc94559d09b9b447d622f30070e6b1645d2c886fb780a0d540623"
  license :cannot_represent

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    # Seul « bastide » est lié (« gs » est le nom de Ghostscript).
    bin.install_symlink libexec/"bin/bastide"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/bastide version")
  end
end
