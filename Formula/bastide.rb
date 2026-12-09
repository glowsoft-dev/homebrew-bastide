# La ligne de commande de Bastide, installée depuis son paquet npm (aucun binaire à héberger).
# Pour une version neuve : changer url et sha256 (shasum -a 256 du .tgz du registre npm).
class Bastide < Formula
  desc "Ligne de commande de Bastide : se connecter, déployer, suivre"
  homepage "https://bastide.app"
  url "https://registry.npmjs.org/bastide/-/bastide-0.4.1.tgz"
  sha256 "07286d69b3b7d71a89a608bc90ad828cfbef600841d3aaaee0df5c4ca793ed93"
  license :cannot_represent

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    # Seul « bastide » est lié (« gs » est le nom de Ghostscript).
    bin.install_symlink libexec/"bin/bastide"
  end

  test do
    assert_match "0.4.1", shell_output("#{bin}/bastide version")
  end
end
