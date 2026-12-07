Järgmine diagramm annab ülevaate vajalikest sammudest patsiendi otsinguks:

```mermaid
flowchart TD
    A[[Patsiendi\notsing]] -->|Otsing täpse\nidentifikaatori järgi PÜT-is| B(<a href='dev.html#otsing'>GET /Patient?identifier=identifier1</a>)
    B --> |Leitud 0 eestimaalast| RR(Rahvastiku Register päring\nAutomaatne lisamine PÜT-i)
    RR --> MPIList1

    style RR stroke:#f66,stroke-width:2px,stroke-dasharray: 5 5
    B --> |Leitud vähemalt 1 eestimaalane\nvõi 0 kuni n välismaalast\nvõi tundmatut patsienti| MPIList1{Nimekiri\npatsientidest}
    MPIList1 -.-> |Ei ole leitud\nUus otsing| A

    
    A --> |Välismaalase otsing PÜT-is\nparameetrite järgi| C(Otsing operatsiooni abil\n<a href='operations.html#välismaalaste-otsing'>GET /Patient/$foreign?param1=value1</a>)
    C --> MPIList1

    MPIList1 --> |Välismaalane ei ole leitud\nLisame uut| NewPatient(Patsiendi lisamine\n<a href='uc.html#uc-02-patsient-teiese-riigi-dokumendiga'>POST /Patient</a>)
    MPIList1 --> |Tundmatu ei ole leitud\nLisame uut| NewPatient   
    MPIList1 --> |Surnultsündinu\nlisamine| NewPatient    
```

### Otsingu komponent
**NB:** Tegemist on otsingu realiseerimise näidistega.


Paljudes tarkvarades on kasutusel patsiendi otsing ühe otsingu väljaga (Google stiilis). Et vältida liigsete andmete pärimist,
soovitame ühtlustada ühe väljaga otsingut vastavalt allpoolt toodud kirjeldusele, sest PÜT lisab kõik leitu
patsiendid auditlogisse. 

Allpool toodud pilt visualiseerib mõned otsingunäited: 
1) otsing Eesti isikukoodiga; 
2) välismaalase otsing, kus riigiks on määratud Portugal, perekonnanimi on
Ronaldo, eesnimi on Cristiano ja sünnikuupäev on 05.02.1985; 
3) tundmatu isiku otsing.

![Otsingu komponendi näited](otsingu-komponent.svg)

Liigsete andmete pärimise vältimiseks soovitame lisada otsingukomponendi sisse
täiendava filtri.

Lihtsama implementatatsiooni puhul võib olla valik riikidest, PÜT tundmatu patsiendi identifikaator ja oma asutuse patsiendi identifikaator. 

Keerulisem lahendus peab arvestama [Patsiendi identifikaatorite domeen](https://akk.tehik.ee/classifier/resources/value-sets/patsiendi-identifikaatorite-domeen/summary) loendiga
  ja [Isikute ja asutuste identifikaatorite domeen](https://akk.tehik.ee/classifier/resources/code-systems/identifikaatorite-domeen/summary) koodisüsteemi ülesehitusega. Iga mõiste, mis kuulub loendisse, omab tunnust `country` (riik) 
ning kõik kasutamiseks lubatud mõisted (`notSelectable`=false) omavad `idtype` (identifitseerimise viis). 
Riigiti võib olla erinev arv võimalikke aktsepteeritud identifitseerimise viise. 
Näiteks Saksamaalt pärit patsientide korral on lubatud neid identifitseerida ainult passinumbri järgi, samas Soome patsiente saab
  identifitseerida isikliku identifikaatori, passinumbri või ID-kaardi numbri alusel. 

Arendajal on vaba voli kasutada, kas hierarhiat, kahte valikut (riik ja
  identifitseerimisviis) või oma lahendust, kuid oluline on, et päring PÜT-ile tehakse koos identifitseerimissüsteemiga (nt Soome
  isikukoodiga `https://fhir.ee/sid/pid/fin/ni`).

> NB! Oluline on meeles pidada, et on olemas riigid, kus kõik dokumendid sisaldavad riiklikku isiklikku
> identifikaatorit (süsteemiga https://fhir.ee/sid/pid/***/ni). Vastava riigi patsiendi lisamisel on riikliku personaalse identifikaatori kasutamine kohustuslik.”

### Erinevad otsingukomponendi päringud

Kui otsingutekst koosneb ühest sõnest ja selles esinevad numbrid, siis on tegemist identifikaatori või dokumendi numbriga. Sel juhul tuleb teostada päring
   täpse identifikaatori järgi.

#### Otsing Eesti isikukoodi järgi

```
Otsingu tekst: EST | 49403136515
FHIR päring: GET /Patient?identifier=https://fhir.ee/sid/pid/est/ni|49403136515
```

#### Otsing juhusliku USA dokumendi numbri järgi

```
Otsingu tekst: USA | E00007734
FHIR päring: GET /Patient?identifier=https://fhir.ee/sid/pid/usa|E00007734
```

#### Otsing USA passinumbri järgi

```
Otsingu tekst: USA | E00007734
FHIR päring: GET /Patient?identifier=https://fhir.ee/sid/pid/usa/ppn|E00007734
```

#### Välismaalase otsing 
Kui otsingutekst koosneb ainult tähtedest või sisaldab eraldajaid (koma või tühik), siis on tegemist tekstiga, mis sisaldab nime. Antud tekst võib sisaldada
   komponente nagu *perekonnanimi*, *eesnimi* ja *sünnikuupäev* (kõik toetatud otsinguparameetrid on toodud [siin](operations.html#välismaalaste-otsing))


```
Otsingu tekst: PRT | RONALDO, CRISTIANO, 05.02.1985
FHIR päring: GET /Patient/$foreign?identifier_country=PRT&family=RONALDO&given=CRISTIANO&birthdate=1985-02-05
```

```
Otsingu tekst: PRT | RONALDO, CRISTIANO
FHIR päring: GET /Patient/$foreign?identifier_country=PRT&family=RONALDO&given=CRISTIANO
```

```
Otsingu tekst: PRT | RONALDO
FHIR päring: GET /Patient/$foreign?identifier_country=PRT&family=RONALDO
```

```
Otsingu tekst: PRT | RONALDO,, 05.02.1985
FHIR päring: GET /Patient/$foreign?identifier_country=PRT&family=RONALDO&birthdate=1985-02-05
```

#### Tundmatu, anonüümse või tuvastamata patsiendi otsing

Tundmatu, anonüümsete või tuvastamata patsientide käsitlemiseks peaks loend riikidest  sisaldama väärtust PÜT (või MPI) ja haigla lühendit.

PÜT-i poolt genereeritud identifikaator koosneb sidekriipsuga ühendatud numbritest ja tähtedest ([UUID](https://www.javatpoint.com/java-uuid) vormingus)

#### Otsing tundmatu patsiendi identifikaatori järgi

```
Otsingu tekst: PÜT | 237e9877-e79b-12d4-a765-321741963000
FHIR päring: GET /Patient?identifier=https://fhir.ee/sid/pid/est/mr|237e9877-e79b-12d4-a765-321741963000
```

TTO võib genereerida oma tundmatu numbri enda valitud vormingus. Sellise numbri saatmiseks või pärimiseks tuleb kasutada oma nimeruumi.

**NB!** Soovitame kasutada ainult PÜT-i poolt genereeritud tundmatu identifikaatorit.

#### Otsing PERHi tundmatu patsiendi identifikaatori järgi

```
Otsingu tekst: PERH | 1234567
FHIR päring: GET /Patient?identifier=https://fhir.ee/sid/pid/est/prn/90006399|1234567
```

