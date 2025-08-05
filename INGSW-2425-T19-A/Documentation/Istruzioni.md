# Istruzioni sul come lanciare il progetto in locale

---

1 - Copiare la repository in locale con ```git clone```

2 - Navigare nella directory in cui si trova il file compose.yml  
```cd <path in cui è stato clonato il progetto>/docker```

### Prima del passaggio successivo:

- Assicurarsi che il docker engine sia attivo

- Assicurarsi che le port locali 8080 e 8081 siano libere. All'occorrenza modificare i valori nel file compose.yml

- L'avvio dei container prevede l'uso di un volume di docker chiamato "mysql_data", verificare la possibile presenza di un volume con lo stesso nome sul sistema per evitare conflitti


3 - Usare il comando ```docker compose up --build``` per lanciare i container  

4 - Il sito dovrebbe essere disponibile su ```http://localhost:8080``` e un container phpmyadmin dovrebbe essere disponibile su ```http://localhost:8081```

5 - Accedere al sito con le credenziali di esempio  
    Sito web:  
        username: mario.rossi@docenti.unipr.it  
        password: Mariorossi1$  
    phpmyadmin:  
        username: root  
        password: root_password

6 - Una volta terminate le attività, spegnere i container con il comando ```docker compose down``` ed eventualmente eliminare il volume **mysql_data**