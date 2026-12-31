# Lazarus 4.8.0 + Free Pascal 3.2.2 Installer

Self-contained installer for Debian-based Linux distributions (such as **Linux Mint** and **Ubuntu**),
packaged with `makeself`.

## linux mint app installer[MAI]:
![mintappinstaller](assets/mai.png)

### Download mci file(AMD64):

> MAI: MINT APP INSTALLER:
```
MINT APP INSTALLER: File *.mci.

*.mci: mint app installer console type.
resume: install with terminal status.
```
> file: *.mci(lazarus console complete installer)
```
content *.mci
install lazarus *.deb files.

lazarus-project_4.8.0-0_amd64.deb
fpc-laz_3.2.2-210709_amd64.deb
fpc-src_3.2.2-210709_amd64.deb
```

### easy installation guide(Lazarus):
🔗 [https://mai-ecru.vercel.app/catalog/lazarus4800fp322/](https://mai-ecru.vercel.app/catalog/lazarus4800fp322/)

### Capability Pack (recommended)

Installs the system packages needed to build and debug programs.

```sh
wget -O capability-pack.sh https://raw.githubusercontent.com/codebabel-appbag/Lazarus/main/installers/capability-pack.sh && bash capability-pack.sh
```

### install mci mimetypes on Linux Mint: 

```sh
wget -O mci-filetype.sh https://raw.githubusercontent.com/codebabel-appbag/Lazarus/main/installers/linuxmint_mimetype_mci/mci-filetype.sh && bash mci-filetype.sh
```

🔗 [Download the installer : lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci](https://github.com/codebabel-appbag/Lazarus/releases/download/installer/linuxmint_similar/lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci)

📂 [Release repository overview](https://github.com/codebabel-appbag/Lazarus/releases/tag/installer/linuxmint_similar)

### Quick Install

```sh
F=lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci &&
wget -O "$F" "https://github.com/codebabel-appbag/Lazarus/releases/download/installer/linuxmint_similar/$F" &&
echo "aef672a22c15e9d44e0995d588d5b2a77e8eba45bbde6477f5d463eb4442daa8  $F" | sha256sum -c - &&
chmod +x "$F" &&
./"$F"
```


#### Included Packages

* **lazarus-project** (`4.8.0-0` | `amd64`): Lazarus IDE
* **fpc-laz** (`3.2.2-210709`): Free Pascal Compiler
* **fpc-src** (`3.2.2-210709`): Free Pascal source code / dependencies

---

## Mint Console Installer Instructions

> **mci:** install by file

```sh
# on terminal

chmod +x ./lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci
./lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci
```

*(Note: If the installer is configured to request elevated privileges internally via `sudo` or `pkexec`, you can also run `./lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci` directly.)*

---

## Reference Table

```sh
cksum(CRC32):
789932462 226885982

md5sum(MD5):
f75be180ddfdd951b9f578405f10c562

sha256sum(SHA256):
aef672a22c15e9d44e0995d588d5b2a77e8eba45bbde6477f5d463eb4442daa8

sha384sum(SHA384):
3cdd4f4da2dd0b519f547a0e9447cbbc64a0c897af064821f5b3d436f0f3900346fdedca2b073100d8feb868e273bffe

sha512sum(SHA512):
82268230d09abda635eee55b729b0fff3ca66f5231ba99162cf514199a23333289b8307b2e085d066f961b0ccfe9509c069e535d07275dff63697c429dd68f0c
```
---

## Verify Integrity

### 1. Direct view (Manual)
Run the command below and compare the output against the values listed in the **Integrity** section above:

```sh
# CRC32:
cksum ./lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci

# MD5:
md5sum ./lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci

# SHA256:
sha256sum ./lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci

# SHA384:
sha384sum ./lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci

# SHA512:
sha512sum ./lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci
```

### 2. Automatic Verification (using `-c`)
Because the `-c` flag reads a checksum **text list** rather than the binary installer itself, use the commands below to validate automatically in the terminal:

```sh
# MD5:
echo "f75be180ddfdd951b9f578405f10c562  ./lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci" | md5sum -c -

# SHA256:
echo "aef672a22c15e9d44e0995d588d5b2a77e8eba45bbde6477f5d463eb4442daa8  ./lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci" | sha256sum -c -

# SHA384:
echo "3cdd4f4da2dd0b519f547a0e9447cbbc64a0c897af064821f5b3d436f0f3900346fdedca2b073100d8feb868e273bffe  ./lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci" | sha384sum -c -

# SHA512:
echo "82268230d09abda635eee55b729b0fff3ca66f5231ba99162cf514199a23333289b8307b2e085d066f961b0ccfe9509c069e535d07275dff63697c429dd68f0c  ./lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci" | sha512sum -c -
```

*Expected output for each command:* `./lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci: OK`

---

## Signature Verification (GnuPG)

Download the installer, the signature file (`.asc`), and the public key (`public-key.asc`).

🔗 [Download the public-key.asc ](https://github.com/codebabel-appbag/Lazarus/releases/download/installer/linuxmint_similar/public-key.asc)

🔗 [Download the lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci.asc](https://github.com/codebabel-appbag/Lazarus/releases/download/installer/linuxmint_similar/lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci.asc)


```sh
gpg --import public-key.asc
gpg --verify lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci.asc lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci
```

Key fingerprint:
`2BF5 1B6C 5E5F 4735 F690  A466 DD3B 6A22 9A8B F897`

The output should show "Good signature" and the same fingerprint as above.

## Troubleshooting

* **`Permission denied`:** Make sure you ran `chmod +x ./lazarus-4.8.0-0_fpc-laz-src_3.2.2_deb.amd64.cinstall.mci` before executing it.
* **Broken dependencies in `apt`:** If the installation is interrupted, run `sudo apt --fix-broken install` and execute the installer again.
