# Inlämmning 1 powershell , Strukturverktyg

## Vad gör skriptet?
Skriptet frågar efter ett namn och skapar en huvudmapp efter det namnet
Sen skapar den tre undermappar inuti: logs, scripts och temp.
I logs mappen skapas också en loggil med dagens datum i namnet, typ log-2026-05-12.txt. 
I filen skrivs en rad med datum och tid när strukturen skapades.

Om man kör skriptet med ett namn som redan finns så krashar det inte utan då skriver den "Mappen finns redan" tack vare 
try/crach.


## Hur man använder skriptet
1. Lägg skriptet i en mapp
2. Öppna den mappen i VS Code
3. Installera powershell extension i VS Code
4. Tryck på ▶ play knappen högra hörnet i vscode
5. Svara på inputten i vscode powershell terminalen 

## Vad jag tyckte var svårt och intressant 
Tyckte det var intressant med hur mycket man kunde lägga i en function och hur lite man behövde skriva för att göra mycket.

De svåra var att förstå hur functioner fungerade och att man skulle lägga nästan allt i den var tvungen att kolla på exempel gick inte att komma på själv.
