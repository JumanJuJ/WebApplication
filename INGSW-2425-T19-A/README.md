# INGSW-2425-T19-A
Progetto 19 – Gestione del calendario esami



## Descrizione generale:
Si vuole gestire la calendarizzazione degli esami.
Per ogni insegnamento deve essere dato un numero di date di appello da volgersi durante l'anno accademico.
Per ogni appello si devono specificare almeno due date (e orari) possibili.
Per un appello scritto si può prevedere un annesso appello orale.
Si devono rispettare le regole date dai corsi di studi, in particolare non è possibile calendarizzare due appelli di insegnamenti dello stesso anno di un determinato corso di laurea.
Il calendario preferito è quello che massimizza la distanza tra tutti gli appelli, e rispettando il più possibile l’ordine di preferenza dei professori per le date. Date che deve comunque essere pescate tra quelle specificate dai professori. Inoltre il calendairo non deve mai vincolare la disponibilità della aule.
Il presidente del corso di studi, o un suo vicario, possono scegliere tra più soluzioni proposte e modificare manualmente il calendario.



## Requisiti minimi:
- Una Docker per il lato server
