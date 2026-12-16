# JieLi per M-VAVE FM-1

[Apri il controllo manuale JieLi](https://github.com/mongio/mariotools/actions/workflows/jieli.yml) e scegli **Run workflow**. Il controllo installa e verifica la distribuzione Linux x86-64 di JieLi 20260730.1 e i tre componenti AC79 usati dai progetti FM-1 della famiglia Felucca. Nessun progetto viene compilato o pubblicato.

Per rendere gli strumenti disponibili in un altro repository, inserire questo passaggio nel job interessato.

```yaml
- uses: mongio/mariotools/jieli@main
```

Le variabili disponibili nei passaggi successivi dello stesso job sono

| Variabile | Contenuto |
| --- | --- |
| `JIELI_TOOLCHAIN` | Distribuzione JieLi con `pi32v2/bin/clang`, `pi32v2/bin/ld`, `common/bin/objcopy` e `common/bin/objdump` |
| `AC79_SDK` | Sottoinsieme WL82 con `uboot.boot`, `cfg_tool.bin` e `cfg/eq_cfg_hw.bin` in `cpu/wl82/tools` |

L'installazione appartiene al singolo job. Python, Pillow e le altre dipendenze specifiche del progetto restano a carico del relativo workflow. Per fissare la versione dell'azione usare lo SHA del commit di mariotools al posto di `main`.

Le fonti sono il [server JieLi](https://pkgman.jieliapp.com/s/linux-toolchain) e il tag [AC79NN_SDK_V1.2.1_2023-12-13](https://gitee.com/Jieli-Tech/fw-AC79_AIoT_SDK/tree/AC79NN_SDK_V1.2.1_2023-12-13). Il download privilegia l'archivio con versione esplicita. Ogni file deve corrispondere al relativo SHA-256. I binari e i firmware dei progetti restano fuori dal repository.
