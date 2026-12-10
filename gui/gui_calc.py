import tkinter as tk
from tkinter import messagebox

def calculate():
    try:
        a = float(entry_a.get())
        b = float(entry_b.get())
        op = op_var.get()

        if op == "+":
            res = a + b
        elif op == "-":
            res = a - b
        elif op == "*":
            res = a * b
        elif op == "/":
            if b == 0:
                messagebox.showerror("Error", "Cannot divide by zero.")
                return
            res = a / b

        label_result.config(text=f"Result: {res:g}")
    except ValueError:
        messagebox.showerror("Error", "Please enter valid numbers.")

root = tk.Tk()
root.title("Linux Calculator")
root.geometry("300x180")

entry_a = tk.Entry(root)
entry_a.pack(pady=5)

op_var = tk.StringVar(value="+")
tk.OptionMenu(root, op_var, "+", "-", "*", "/").pack(pady=5)

entry_b = tk.Entry(root)
entry_b.pack(pady=5)

tk.Button(root, text="Calculate", command=calculate).pack(pady=8)
label_result = tk.Label(root, text="Result: ")
label_result.pack(pady=4)

root.mainloop()
