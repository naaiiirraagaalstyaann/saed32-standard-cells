# PDK (not included)

The testbenches load the SAED32/28 HSPICE model library from this folder:

```
pdk/saed32nm.lib
```

The Synopsys SAED_PDK_32_28 educational kit is licensed by Synopsys and cannot be redistributed, so it is not part of this repository. Copy or link `saed32nm.lib` here from your own PDK installation, for example:

```bash
ln -s /path/to/your/saed32nm.lib pdk/saed32nm.lib
```

Everything in this folder except this README is ignored by git.
