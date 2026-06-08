const app = (() => {
    // ATM State (Ported from Assembly)
    let correctPIN = "1234";
    let balance = 15000;
    let lastDeposit = 0;
    let lastWithdraw = 0;
    let attempts = 3;

    // UI State
    let currentInputPIN = "";

    // DOM Elements
    const elements = {
        toast: document.getElementById('toast'),
        loginError: document.getElementById('login-error'),
        pinDots: document.querySelectorAll('.pin-dot'),
        balanceAmount: document.getElementById('balance-amount'),
        depositInput: document.getElementById('deposit-input'),
        withdrawInput: document.getElementById('withdraw-input'),
        stmtDeposit: document.getElementById('stmt-deposit'),
        stmtWithdraw: document.getElementById('stmt-withdraw'),
        stmtBalance: document.getElementById('stmt-balance'),
        currentPinInput: document.getElementById('current-pin-input'),
        newPinInput: document.getElementById('new-pin-input')
    };

    // Navigation Helper
    function showScreen(screenId) {
        document.querySelectorAll('.screen').forEach(el => {
            el.classList.remove('active');
            setTimeout(() => el.classList.add('hidden'), 300); // Wait for fade out
        });
        
        setTimeout(() => {
            const screen = document.getElementById(screenId);
            screen.classList.remove('hidden');
            // Trigger reflow
            void screen.offsetWidth;
            screen.classList.add('active');

            // Screen specific initialization
            if (screenId === 'screen-login') {
                clearPin();
                elements.loginError.innerText = "";
            } else if (screenId === 'screen-balance') {
                elements.balanceAmount.innerText = balance.toLocaleString();
            } else if (screenId === 'screen-statement') {
                elements.stmtDeposit.innerText = lastDeposit.toLocaleString();
                elements.stmtWithdraw.innerText = lastWithdraw.toLocaleString();
                elements.stmtBalance.innerText = balance.toLocaleString();
            } else if (screenId === 'screen-deposit') {
                elements.depositInput.value = '';
            } else if (screenId === 'screen-withdraw') {
                elements.withdrawInput.value = '';
            } else if (screenId === 'screen-changepin') {
                elements.currentPinInput.value = '';
                elements.newPinInput.value = '';
            }
        }, 300);
    }

    // Toast Notification
    function showToast(message, isError = false) {
        elements.toast.innerText = message;
        if (isError) {
            elements.toast.classList.add('error');
        } else {
            elements.toast.classList.remove('error');
        }
        
        elements.toast.classList.add('show');
        setTimeout(() => {
            elements.toast.classList.remove('show');
        }, 3000);
    }

    // --- PIN Entry Logic ---
    function updatePinDots() {
        elements.pinDots.forEach((dot, index) => {
            if (index < currentInputPIN.length) {
                dot.classList.add('filled');
            } else {
                dot.classList.remove('filled');
            }
        });
    }

    function pressKey(num) {
        if (currentInputPIN.length < 4) {
            currentInputPIN += num;
            updatePinDots();
        }
    }

    function clearPin() {
        currentInputPIN = "";
        updatePinDots();
    }

    function submitPin() {
        if (currentInputPIN.length !== 4) {
            elements.loginError.innerText = "Please enter 4 digits.";
            return;
        }

        if (currentInputPIN === correctPIN) {
            attempts = 3; // Reset attempts on success
            showScreen('screen-menu');
            showToast("Login Successful!");
        } else {
            attempts--;
            if (attempts <= 0) {
                showScreen('screen-locked');
            } else {
                elements.loginError.innerText = `Invalid PIN. ${attempts} attempts left.`;
                clearPin();
            }
        }
    }

    // --- Transactions ---
    function depositMoney() {
        const amountStr = elements.depositInput.value;
        const amount = parseInt(amountStr);

        if (isNaN(amount) || amount <= 0) {
            showToast("Enter a valid amount.", true);
            return;
        }

        balance += amount;
        lastDeposit = amount;
        
        showToast(`Successfully deposited Rs. ${amount}`);
        showScreen('screen-balance');
    }

    function withdrawMoney() {
        const amountStr = elements.withdrawInput.value;
        const amount = parseInt(amountStr);

        if (isNaN(amount) || amount <= 0) {
            showToast("Enter a valid amount.", true);
            return;
        }

        if (amount > balance) {
            showToast("Insufficient Balance!", true);
            return;
        }

        balance -= amount;
        lastWithdraw = amount;

        showToast(`Successfully withdrew Rs. ${amount}`);
        showScreen('screen-balance');
    }

    function changePin() {
        const current = elements.currentPinInput.value;
        const newPin = elements.newPinInput.value;

        if (current !== correctPIN) {
            showToast("Current PIN is incorrect.", true);
            return;
        }

        if (newPin.length !== 4 || isNaN(parseInt(newPin))) {
            showToast("New PIN must be 4 digits.", true);
            return;
        }

        correctPIN = newPin;
        showToast("PIN changed successfully!");
        showScreen('screen-menu');
    }

    function logout() {
        showScreen('screen-welcome');
        showToast("Logged out successfully");
    }

    // Public API
    return {
        showScreen,
        pressKey,
        clearPin,
        submitPin,
        depositMoney,
        withdrawMoney,
        changePin,
        logout
    };
})();
