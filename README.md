# Choose the Perfect Board Game - System Ekspercki

System ekspercki wspomagający wybór gry planszowej, zrealizowany z wykorzystaniem silnika wnioskowania **CLIPS** oraz interfejsu graficznego w języku **Python**.

## Autorzy
* Roch Próchniak 
* Dylan Serrarens

## Środowisko i wymagania
* **Python:** 3.14.5
* **Kluczowe biblioteki:**
  * `clipspy` - 1.0.6
  * `tkinter` - biblioteka standardowa Pythona (GUI)
* Pełna lista zależności znajduje się w pliku `requirements.txt`.

## Struktura projektu
* `knowledge_base.clp` - baza wiedzy dziedzinowej (szablony faktów i reguły wnioskowania w CLIPS).
* `resources.json` - zewnętrzny plik zasobowy z treściami pytań, opcji wyboru oraz nazwami gier.
* `app.py` - warstwa interfejsu użytkownika (GUI) komunikująca się z silnikiem CLIPS.
* `requirements.txt` - lista wymaganych pakietów Pythona.

## Uruchomienie ze źródeł
```bash
python -m venv venv
# Windows:
venv\Scripts\activate
# Linux/macOS:
source venv/bin/activate

pip install -r requirements.txt
python app.py
```