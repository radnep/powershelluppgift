#frågar användaren för namn i terminalen
$huvudmappnamn = Read-Host "Vilket namn for huvudmapp?"

#variablar för datum och tid
$date = Get-Date -Format yyyy-MM-dd
$tid = Get-date -Format hh-mm-ss

#function som innehåller skapandet av huvudmappens namn från användarens input och en array av undermapparna som blir listade med hjälp av foreach
#try-catch som ger output i terminalen om huvudmappsnamnet istället för error om huvudmapps namnet är redan taget 
function Skapa-Projektmapp {
    param (
        $huvudmappnamn
    )

    #array
   $filer = 'logs', 'scripts', 'temp'

   #foreach
   foreach ($mappar in $filer){ try {
    
    #denna gör mappen med input namn och är i for each loop som räknar upp dom namnen som är i array och är även i en 
    #try-catch som gör så att den inte bryter scriptet om det finns dublicate huvudnamn utan skrivar i terminal : Mappen finns redan
    New-Item -Itemtype Directory -Path "$huvudmappnamn/$mappar" -ErrorAction Stop

    }

    catch {

    Write-host "Mappen finns redan"

    }

   } 

}

#uppropar functionen (executer) med parametrarna 
Skapa-Projektmapp -huvudmappnamn $huvudmappnamn

#Skriver logg i en av filerna med log- nuvarande datum . txt och text inuti med när den skapade och vilken tid
#använder av date och tid variablarna som är på line 5 och 6 
Add-Content -Path "$huvudmappnamn/logs/log-$date.txt" -Value "Struktur skapad: datum $date tid $tid"


