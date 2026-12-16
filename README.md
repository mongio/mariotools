# MarioTools

Ambienti di compilazione e verifica per i progetti musicali di mongio.

## ARM Cortex-M7 · NTS-1 mkII

Su Linux con Python 3.12 e venv, eseguire `sh arm.sh`. Lo script installa versioni fissate in `.venv-arm`, compila una funzione C per Thumb e la esegue in Unicorn. L'esito atteso è `60 + 12 = 72`. Il compilatore e le librerie vengono scaricati da PyPI. Per usare l'ambiente in altre cartelle eseguire `. .venv-arm/bin/activate` dalla radice di questo repository.

Il controllo si può ripetere su GitHub dalla scheda Actions, scegliendo ARM e Run workflow. Non richiede dispositivi o firmware. Le patch e i test musicali stanno nel [laboratorio NTS-1](https://github.com/mongio/nts1-mkii-firmware-lab/tree/rev4-lab/firmware/rev4).

Non inserire in questa cartella firmware proprietari, credenziali o installer di terze parti. Per Ghidra e Jieli occorrono ambienti distinti. Questa prima configurazione copre ARM.
