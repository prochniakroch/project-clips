import clips

env = clips.Environment()
env.load("knowledge_base.clp")
env.reset()
env.run()

while True:
    # 0. Najpierw sprawdzamy, czy jest już wynik (rekomendacja)
    rec_fact = None
    for fact in env.facts():
        if fact.template.name == "recommendation":
            rec_fact = fact
            break

    if rec_fact is not None:
        print(f"\n>>> POLECANA GRA: {rec_fact['game']} <<<")
        break

    # 1. Szukamy aktualnego pytania w pamięci CLIPS-a
    q_fact = None
    for fact in env.facts():
        if fact.template.name == "current-question":
            q_fact = fact
            break

    # Jeśli nie ma już pytań, kończymy pętlę
    if q_fact is None:
        print("Koniec pytań (brak kolejnych reguł).")
        break

    # 2. Wyświetlamy pytanie i opcje
    q_id = str(q_fact["id"])
    options = [str(opt) for opt in q_fact["options"]]
    print(f"\nPytanie: {q_id}")
    print(f"Opcje: {options}")

    # 3. Pobieramy odpowiedź, usuwamy pytanie i wrzucamy fakt z odpowiedzią
    ans = input("Twoja odpowiedź: ").strip()
    q_fact.retract()
    env.assert_string(f"(answer (question {q_id}) (value {ans}))")

    # 4. Wnioskujemy dalej
    env.run()