# iosevka-custom-fixed-sans-extended

A custom iosevka font suitable for no-markup-markup documents.

To install the font using nix with flakes, run
```
nix profile add github:ericjohannesson/iosevka-custom-fixed-sans-extended
```
Once the font has compiled (which may take a while), you can find its location by running
```
iosevka-custom-path
```
You can also print the corresponding css @font-face rules by running
```
iosevka-custom-css [<font-family-value>]
```
Default font-family value is `IosevkaCustom`.
