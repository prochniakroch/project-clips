import json
import tkinter as tk
from tkinter import messagebox
import clips


class BoardGameExpertGUI:
    def __init__(self, root):
        self.root = root

        with open("resources.json", "r", encoding="utf-8") as file:
            self.res = json.load(file)

        self.root.title(self.res["ui"]["title"])
        self.root.geometry("500x350")

        self.env = clips.Environment()
        self.env.load("knowledge_base.clp")

        self.question_label = tk.Label(
            root, 
            text="", 
            font=("Arial", 13, "bold"), 
            wraplength=440, 
            justify="center"
        )
        self.question_label.pack(pady=25)

        self.options_frame = tk.Frame(root)
        self.options_frame.pack(pady=10)

        self.selected_var = tk.StringVar()
        self.current_question_fact = None

        self.next_btn = tk.Button(
            root,
            text=self.res["ui"]["next_button"],
            font=("Arial", 11),
            width=18,
            command=self.on_click,
        )
        self.next_btn.pack(pady=20)

        self.restart()

    def restart(self):
        self.env.reset()
        self.env.run()
        self.update_ui()

    def update_ui(self):
        for widget in self.options_frame.winfo_children():
            widget.destroy()

        for fact in self.env.facts():
            if fact.template.name == "recommendation":
                game_id = str(fact["game"])
                game_name = self.res["games"].get(game_id, game_id)
                self.question_label.config(
                    text=f"{self.res['ui']['result_prefix']}\n\n{game_name}"
                )
                self.next_btn.config(
                    text=self.res["ui"]["restart_button"], command=self.restart
                )
                return

        self.current_question_fact = None
        for fact in self.env.facts():
            if fact.template.name == "current-question":
                self.current_question_fact = fact
                break

        if self.current_question_fact:
            q_id = str(self.current_question_fact["id"])

            options = []
            for opt in self.current_question_fact["options"]:
                options.append(str(opt))

            self.question_label.config(text=self.res["questions"].get(q_id, q_id))
            self.selected_var.set("__none__")

            for opt in options:
                label = self.res["options"].get(opt, opt)
                rb = tk.Radiobutton(
                    self.options_frame,
                    text=label,
                    variable=self.selected_var,
                    value=opt,
                    font=("Arial", 11),
                )
                rb.pack(anchor="w", pady=3)

            self.next_btn.config(
                text=self.res["ui"]["next_button"], command=self.on_click
            )

    def on_click(self):
        val = self.selected_var.get()
        if val == "__none__":
            messagebox.showwarning(self.res["ui"]["alert"], self.res["ui"]["alert-msg"])
            return

        question_id = str(self.current_question_fact["id"])
        self.current_question_fact.retract()
        self.env.assert_string(f"(answer (question {question_id}) (value {val}))")
        self.env.run()
        self.update_ui()


if __name__ == "__main__":
    root = tk.Tk()
    app = BoardGameExpertGUI(root)
    root.mainloop()