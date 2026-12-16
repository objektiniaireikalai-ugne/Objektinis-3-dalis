# Studentų pažymių skaičiavimo programa (v3.0)

Programa skirta studentų namų darbų ir egzamino pažymiams apdoroti, galutiniam balui (pagal vidurkį ir medianą) skaičiuoti bei skirstymui į grupes. Ši versija parengta platinimui – su programos diegimo failu `setup.exe` (programos pagrindas – v1.5 versija).

Ankstesnių versijų istorija ir efektyvumo tyrimai pateikti pagrindinėje repozitorijoje:  
[Objektinis-2-dalis (v1.5 / v2.0)](https://github.com/objektiniaireikalai-ugne/Objektinis-2-dalis)

## Turinys

- [Diegimas](#diegimas)
- [Naudojimasis](#naudojimasis)
- [Išdiegimas](#išdiegimas)
- [Diegiklio paruošimas (Inno Setup)](#diegiklio-paruošimas-inno-setup)

## Diegimas

1. Atsisiųskite `setup.exe` iš aplanko [`installer`](installer/setup.exe).
2. Paleiskite `setup.exe` (Windows paprašys administratoriaus teisių).
3. Programa automatiškai įdiegiama į:
   `C:\Program Files\VU\Ugne-Segzdaviciute\`
4. Įdiegimo metu sukuriamos nuorodos:
   * **Darbalaukyje:** `Studentu programa`
   * **Start meniu:** `VU -> Ugne-Segzdaviciute -> Studentu programa`

## Naudojimasis

Programą galima paleisti iš darbalaukio nuorodos, Start meniu arba tiesiogiai paleidus `programa.exe`. Kadangi programoje įterptas manifestas (`requireAdministrator`), ji automatiškai prašo administratoriaus teisių.

Paleidus programą atsiveria šis meniu:

| Punktas | Funkcija |
|:-------:|----------|
| **1** | Įvesti studentus ranka |
| **2** | Generuoti failą su atsitiktiniais studentais |
| **3** | Sugeneruoti visus 5 testavimo failus |
| **4** | Nuskaityti studentus iš failo |
| **5** | Padalinti į grupes (vargšiukai / kietiakai) |
| **6** | Išvesti grupes į failus |
| **7** | Spausdinti studentus į ekraną |
| **8** | Automatinis testavimas (`vector` ir `list`) |
| **9** | Testuoti dalijimo strategijas |
| **10** | Demonstruoti Rule of Three |
| **11** | Demonstruoti abstrakčią klasę (`Zmogus`) |
| **0** | Baigti programą |

Išsamus meniu punktų aprašymas ir testo rezultatai pateikti pagrindinio projekto README faile:  
[Meniu ir naudojimosi instrukcija (v1.5 / v2.0)](https://github.com/objektiniaireikalai-ugne/Objektinis-2-dalis)

## Išdiegimas

Programą galima pašalinti:
* Per **Settings -> Apps -> Installed apps** (arba **Control Panel -> Programs and Features**) pasirinkus **Studentu Pazymiu Programa** ir paspaudus **Uninstall**.

Išdiegimo metu pašalinami programos failai ir sukurtos nuorodos.

## Diegiklio paruošimas (Inno Setup)

Diegiklis sukurtas naudojant **Inno Setup** ir scenarijų `setup.iss`. Pagrindiniai nustatymai:
* `DefaultDirName={commonpf}\VU\Ugne-Segzdaviciute` – diegiama į `C:\Program Files\VU\Ugne-Segzdaviciute`
* `DefaultGroupName=VU\Ugne-Segzdaviciute` – Start meniu aplanko struktūra
* `PrivilegesRequired=admin` – diegimas reikalauja administratoriaus teisių
* `ArchitecturesInstallIn64BitMode=x64compatible` – diegiama į 64-bit `Program Files`
* `[Icons]` – sukuriamos nuorodos darbalaukyje ir Start meniu
* `UninstallDisplayName` – įrašas Windows programų sąraše išdiegimui

---
*Projekto autorė: Ugnė Segždavičiūtė. Programa paruošta diegimui ir naudojimui.*
