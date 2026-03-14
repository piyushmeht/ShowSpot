<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Verify OTP</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <%
String message = request.getParameter("message");

if ("resend".equals(message)) {
%>
    <p style="color:green;">
        Email already exists but not verified.
        New OTP has been sent.
    </p>
<%
}
%>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: radial-gradient(circle at top left, #4f46e5, #0f172a);
            color: #0f172a;
        }

        .otp-wrapper {
            width: 100%;
            max-width: 420px;
            padding: 24px;
        }

        .otp-card {
            background: rgba(15, 23, 42, 0.94);
            border-radius: 20px;
            padding: 32px 28px 28px;
            box-shadow:
                0 24px 60px rgba(15, 23, 42, 0.7),
                0 0 0 1px rgba(148, 163, 184, 0.25);
            position: relative;
            overflow: hidden;
            animation: cardEntry 700ms ease-out both;
        }

        .otp-card::before {
            content: "";
            position: absolute;
            inset: -40%;
            background:
                radial-gradient(circle at 0 0, rgba(129, 140, 248, 0.24), transparent 55%),
                radial-gradient(circle at 100% 0, rgba(56, 189, 248, 0.2), transparent 55%);
            opacity: 0.8;
            pointer-events: none;
        }

        .otp-card-inner {
            position: relative;
            z-index: 1;
        }

        .otp-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 10px;
            border-radius: 999px;
            background: rgba(15, 23, 42, 0.85);
            border: 1px solid rgba(148, 163, 184, 0.4);
            color: #e5e7eb;
            font-size: 11px;
            letter-spacing: 0.08em;
            text-transform: uppercase;
            margin-bottom: 18px;
        }

        .otp-badge-dot {
            width: 6px;
            height: 6px;
            border-radius: 999px;
            background: #22c55e;
            box-shadow: 0 0 0 4px rgba(34, 197, 94, 0.3);
        }

        .otp-title {
            font-size: 24px;
            line-height: 1.2;
            color: #f9fafb;
            margin-bottom: 6px;
        }

        .otp-subtitle {
            font-size: 13px;
            color: #cbd5f5;
            margin-bottom: 22px;
        }

        .otp-form {
            display: flex;
            flex-direction: column;
            gap: 18px;
        }

        .otp-label-row {
            display: flex;
            justify-content: space-between;
            align-items: baseline;
            font-size: 12px;
            color: #e5e7eb;
        }

        .otp-input-group {
            display: grid;
            grid-template-columns: repeat(6, minmax(0, 1fr));
            gap: 10px;
            margin-top: 6px;
        }

        .otp-input {
            width: 100%;
            aspect-ratio: 1 / 1;
            border-radius: 12px;
            border: 1px solid rgba(148, 163, 184, 0.45);
            background: rgba(15, 23, 42, 0.9);
            color: #f9fafb;
            text-align: center;
            font-size: 18px;
            font-weight: 500;
            outline: none;
            transition:
                border-color 160ms ease,
                box-shadow 160ms ease,
                background 160ms ease,
                transform 120ms ease;
        }

        .otp-input:focus {
            border-color: #818cf8;
            box-shadow:
                0 0 0 1px rgba(129, 140, 248, 0.7),
                0 0 0 10px rgba(129, 140, 248, 0.18);
            background: rgba(15, 23, 42, 0.98);
            transform: translateY(-1px);
        }

        .otp-helper {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 12px;
            color: #9ca3af;
        }

        .otp-hidden {
            position: absolute;
            width: 1px;
            height: 1px;
            padding: 0;
            margin: -1px;
            overflow: hidden;
            clip: rect(0, 0, 0, 0);
            white-space: nowrap;
            border: 0;
        }

        .otp-actions {
            display: flex;
            flex-direction: column;
            gap: 10px;
            margin-top: 10px;
        }

        .otp-submit {
            border: none;
            border-radius: 999px;
            padding: 10px 16px;
            font-size: 14px;
            font-weight: 600;
            letter-spacing: 0.05em;
            text-transform: uppercase;
            background: linear-gradient(135deg, #4f46e5, #0ea5e9);
            color: #f9fafb;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            box-shadow:
                0 14px 30px rgba(37, 99, 235, 0.55),
                0 0 0 1px rgba(191, 219, 254, 0.4);
            transition:
                transform 140ms ease,
                box-shadow 140ms ease,
                filter 140ms ease;
        }

        .otp-submit:hover {
            transform: translateY(-1px) scale(1.01);
            box-shadow:
                0 18px 40px rgba(59, 130, 246, 0.7),
                0 0 0 1px rgba(191, 219, 254, 0.6);
            filter: brightness(1.03);
        }

        .otp-submit:active {
            transform: translateY(0) scale(0.99);
            box-shadow:
                0 10px 24px rgba(37, 99, 235, 0.6),
                0 0 0 1px rgba(191, 219, 254, 0.6);
        }

        .otp-submit-icon {
            width: 14px;
            height: 14px;
            border-radius: 999px;
            border: 1px solid rgba(219, 234, 254, 0.7);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 9px;
        }

        .otp-icon {
            width: 14px;
            height: 14px;
            display: block;
        }

        .otp-secondary {
            border: none;
            background: rgba(15, 23, 42, 0.9);
            color: #e5e7eb;
            border-radius: 999px;
            padding: 9px 14px;
            font-size: 12px;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            border: 1px solid rgba(148, 163, 184, 0.7);
            transition: background 160ms ease, border-color 160ms ease, color 160ms ease, transform 120ms ease;
        }

        .otp-secondary:hover {
            background: rgba(30, 64, 175, 0.9);
            border-color: rgba(191, 219, 254, 0.85);
            transform: translateY(-1px);
        }

        .otp-secondary span {
            font-size: 14px;
        }

        .otp-error {
            margin-top: 14px;
            padding: 10px 12px;
            border-radius: 12px;
            background: rgba(248, 113, 113, 0.08);
            border: 1px solid rgba(248, 113, 113, 0.8);
            color: #fecaca;
            font-size: 13px;
            display: flex;
            align-items: flex-start;
            gap: 8px;
            animation: errorPop 220ms ease-out, errorPulse 900ms ease-in-out 220ms 1;
        }

        .otp-error-icon {
            width: 16px;
            height: 16px;
            border-radius: 999px;
            border: 1px solid rgba(248, 113, 113, 0.8);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 10px;
            flex-shrink: 0;
        }

        .otp-footer {
            margin-top: 18px;
            font-size: 11px;
            color: #9ca3af;
            text-align: center;
        }

        .otp-footer span {
            color: #e5e7eb;
            font-weight: 500;
        }

        @keyframes cardEntry {
            0% {
                opacity: 0;
                transform: translateY(14px) scale(0.98);
            }
            60% {
                opacity: 1;
                transform: translateY(-2px) scale(1);
            }
            100% {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }

        @keyframes errorPop {
            0% {
                opacity: 0;
                transform: translateY(4px) scale(0.97);
            }
            100% {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }

        @keyframes errorPulse {
            0% {
                box-shadow: 0 0 0 0 rgba(248, 113, 113, 0.55);
            }
            100% {
                box-shadow: 0 0 0 12px rgba(248, 113, 113, 0);
            }
        }

        @media (max-width: 480px) {
            .otp-card {
                padding: 26px 22px 24px;
            }

            .otp-title {
                font-size: 21px;
            }

            .otp-input-group {
                gap: 8px;
            }
        }
    </style>
</head>
<body>
<div class="otp-wrapper">
    <div class="otp-card">
        <div class="otp-card-inner">
            <div class="otp-badge">
                <span class="otp-badge-dot"></span>
                <span>Secure Verification</span>
            </div>

            <h1 class="otp-title">Enter your verification code</h1>
            <p class="otp-subtitle">
                We sent a one-time password (OTP) to your registered contact.
                Please enter it below to continue.
            </p>

            <form class="otp-form" action="verifyOTP" method="post">
                <div>
                    <div class="otp-label-row">
                        <label for="otp-0">Verification code</label>
                        <span>6 digits</span>
                    </div>
                    <div class="otp-input-group">
                        <input id="otp-0" class="otp-input otp-digit" type="text" inputmode="numeric" autocomplete="one-time-code" pattern="[0-9]*" maxlength="1" required>
                        <input id="otp-1" class="otp-input otp-digit" type="text" inputmode="numeric" pattern="[0-9]*" maxlength="1" required>
                        <input id="otp-2" class="otp-input otp-digit" type="text" inputmode="numeric" pattern="[0-9]*" maxlength="1" required>
                        <input id="otp-3" class="otp-input otp-digit" type="text" inputmode="numeric" pattern="[0-9]*" maxlength="1" required>
                        <input id="otp-4" class="otp-input otp-digit" type="text" inputmode="numeric" pattern="[0-9]*" maxlength="1" required>
                        <input id="otp-5" class="otp-input otp-digit" type="text" inputmode="numeric" pattern="[0-9]*" maxlength="1" required>
                    </div>
                    <input id="otp" name="otp" type="hidden" class="otp-hidden">
                </div>

                <div class="otp-helper">
                    <span>Code expires in a few minutes.</span>
                    <span>Enter all 6 digits</span>
                </div>

                <div class="otp-actions">
                    <button type="submit" class="otp-submit">
                        Verify &amp; continue
                        <span class="otp-submit-icon" aria-hidden="true">
                            <svg class="otp-icon" viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <path d="M7.5 4.5H15.5V12.5" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/>
                                <path d="M15.25 4.75L4.5 15.5" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/>
                            </svg>
                        </span>
                    </button>
                    <button type="button" class="otp-secondary" onclick="window.history.back()">
                        <span aria-hidden="true">
                            <svg class="otp-icon" viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org/2000/svg">
                                <path d="M12.5 5L7.5 10L12.5 15" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/>
                            </svg>
                        </span>
                        <span>Go back</span>
                    </button>
                </div>
            </form>

            <%
                String error = request.getParameter("error");
                if ("invalid".equals(error)) {
            %>
            <div class="otp-error">
                <span class="otp-error-icon">!</span>
                <span>Invalid OTP. Please check the code and try again.</span>
            </div>
            <%
                } else if ("expired".equals(error)) {
            %>
            <div class="otp-error">
                <span class="otp-error-icon">!</span>
                <span>Your OTP has expired. Please request a new code and register again.</span>
            </div>
            <%
                }
            %>

            <div class="otp-footer">
                Powered by <span>ShowSpot</span> &middot; Your details are encrypted end-to-end.
            </div>
        </div>
    </div>
</div>

<script>
    const digits = Array.from(document.querySelectorAll(".otp-digit"));
    const hiddenOtp = document.getElementById("otp");

    function setHiddenOtp() {
        if (!hiddenOtp) return;
        hiddenOtp.value = digits.map(d => d.value).join("");
    }

    function focusAt(idx) {
        if (idx < 0 || idx >= digits.length) return;
        digits[idx].focus();
        digits[idx].select();
    }

    digits.forEach((input, idx) => {
        input.addEventListener("input", () => {
            input.value = (input.value || "").replace(/\D/g, "").slice(0, 1);
            setHiddenOtp();
            if (input.value && idx < digits.length - 1) focusAt(idx + 1);
        });

        input.addEventListener("keydown", (e) => {
            if (e.key === "Backspace" && !input.value && idx > 0) {
                focusAt(idx - 1);
            }
            if (e.key === "ArrowLeft" && idx > 0) {
                e.preventDefault();
                focusAt(idx - 1);
            }
            if (e.key === "ArrowRight" && idx < digits.length - 1) {
                e.preventDefault();
                focusAt(idx + 1);
            }
        });

        input.addEventListener("paste", (e) => {
            const text = (e.clipboardData || window.clipboardData).getData("text");
            const nums = (text || "").replace(/\D/g, "").slice(0, digits.length);
            if (!nums) return;
            e.preventDefault();
            nums.split("").forEach((ch, i) => {
                if (digits[i]) digits[i].value = ch;
            });
            setHiddenOtp();
            const next = Math.min(nums.length, digits.length - 1);
            focusAt(next);
        });
    });

    // Ensure hidden otp is set on load and focus first box
    setHiddenOtp();
    if (digits[0]) digits[0].focus();

    // Guard: if user submits quickly, ensure hidden input is up to date
    const form = document.querySelector("form.otp-form");
    if (form) {
        form.addEventListener("submit", () => setHiddenOtp());
    }
</script>
</body>
</html>
