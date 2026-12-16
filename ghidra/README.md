# Ghidra

[Apri il controllo manuale Ghidra](https://github.com/mongio/mariotools/actions/workflows/ghidra.yml) e scegli **Run workflow**. Il controllo installa Ghidra 12.2 e il JDK Temurin 25 su un runner Linux x86-64, verifica SHA-256, versione e percorsi. Nessuna compilazione o analisi parte automaticamente.

Per usare Ghidra in un altro progetto, inserire questo passaggio nel job che dovrà eseguire l'analisi.

```yaml
- uses: mongio/mariotools/ghidra@main
```

I passaggi successivi dello stesso job ricevono `GHIDRA_HOME`, `GHIDRA_INSTALL_DIR`, `GHIDRA_HEADLESS` e `JAVA_HOME`. Il percorso di `analyzeHeadless` è in `GHIDRA_HEADLESS`. I runner ospitati da GitHub sono temporanei. Il controllo manuale verifica l'installazione e non lascia un server acceso. Per versioni riproducibili usare lo SHA del commit di mariotools al posto di `main`.

Gli archivi provengono dalle release ufficiali [Ghidra 12.2](https://github.com/NationalSecurityAgency/ghidra/releases/tag/Ghidra_12.2_build) e [Temurin 25](https://github.com/adoptium/temurin25-binaries/releases/tag/jdk-25.0.5.1%2B2). L'azione richiede solo accesso in lettura. Non legge altri repository e non comunica con dispositivi.
