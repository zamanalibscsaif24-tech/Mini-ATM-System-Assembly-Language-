# 🏧 Mini ATM System (8086 Assembly Language Project)

A **Mini ATM System** built using **8086 Assembly Language**, simulating real-world banking operations with a console-based interface.  
The project also includes a **web-based GUI simulation (HTML, CSS, JavaScript)** to visually represent the same ATM logic.

---

## 📌 Project Overview

This system simulates basic ATM functionality using low-level assembly programming concepts.  
It demonstrates how real-world applications manage memory, control flow, and user interaction at the hardware level.

In addition, a modern GUI version is included to visualize the same logic using a clean, interactive interface.

---

## ⚙️ Features

### 💳 Banking Operations
- PIN authentication system (4-digit secure login)
- Check account balance
- Deposit money
- Withdraw money with balance validation
- Mini statement (last deposit, withdrawal, balance)
- Change PIN functionality
- Secure logout / exit system

---

## 🧠 Key Concepts Implemented (Assembly)

- Segment Registers (DATA, CODE)
- Interrupts (INT 21H DOS services)
- Conditional Jumps (JE, JNE, JG, JLE)
- Looping constructs (LOOP instruction)
- Stack operations (PUSH / POP)
- Procedures (PROC / CALL / RET)
- Direct memory access using registers (SI, DI)

---

## 💻 Technologies Used

### Assembly Version
- 8086 Assembly Language
- DOS Interrupts (INT 21H)

### GUI Version
- HTML
- CSS (Glassmorphism UI design)
- JavaScript (ATM logic simulation)

---

## 🖥️ System Architecture


User Input → PIN Validation → Main Menu → Transaction Module → Memory Update → Output Display


---

## 📷 GUI Preview (Optional Section)

> Add screenshots here after uploading your project UI

Example:
- Login Screen
- ATM Dashboard
- Transaction Screen

---

## 📂 Project Structure


Mini-ATM-System/
│
├── assembly_code.asm
├── report.docx
├── gui/
│ ├── index.html
│ ├── style.css
│ └── script.js
├── README.md


---

## 🚀 How to Run

### 🧾 Assembly Version
1. Use an 8086 emulator (like DOSBox / EMU8086)
2. Load `assembly_code.asm`
3. Assemble and run

### 🌐 GUI Version
1. Open `index.html` in any browser
2. Interact with ATM simulation

---

## 🎯 Learning Outcomes

- Understanding low-level programming structure
- Working with CPU registers and memory
- Implementing logic without high-level abstractions
- Simulating real-world systems using assembly
- Combining low-level backend logic with modern UI concepts

---

## 👨‍💻 Author

- **Zaman Ali**
- Computer Science Student
- Sukkur IBA University

---

## 📌 License

This project is created for academic purposes.
Feel free to use for learning and reference.
