<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Đăng nhập hệ thống</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: Arial, sans-serif;
            background: linear-gradient(
                135deg,
                #dff3ff,
                #f2ffff
            );
        }

        .login-card {
            width: 550px;
            max-width: calc(100% - 30px);
            padding: 42px 44px;
            background: #ffffff;
            border-radius: 18px;
            box-shadow: 0 18px 45px rgba(0, 72, 120, 0.18);
        }

        .login-title {
            margin: 0;
            text-align: center;
            color: #243f8f;
            font-size: 34px;
            font-weight: 700;
        }

        .login-subtitle {
            margin: 12px 0 32px;
            text-align: center;
            color: #777;
            font-size: 18px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 9px;
            color: #333;
            font-size: 17px;
            font-weight: bold;
        }

        .input-box {
            position: relative;
        }

        .input-box input {
            width: 100%;
            height: 56px;
            padding: 0 16px;
            border: 1px solid #cfcfcf;
            border-radius: 9px;
            outline: none;
            font-size: 17px;
            transition: 0.2s;
        }

        .input-box input:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
        }

        .password-input {
            padding-right: 70px !important;
        }

        .toggle-password {
            position: absolute;
            top: 50%;
            right: 16px;
            transform: translateY(-50%);
            border: none;
            background: transparent;
            color: #2454a6;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        .login-button {
            width: 100%;
            height: 54px;
            margin-top: 2px;
            border: none;
            border-radius: 9px;
            background: #2563eb;
            color: white;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.2s;
        }

        .login-button:hover {
            background: #1d4ed8;
        }

        .error-message {
            margin-bottom: 20px;
            padding: 12px;
            border: 1px solid #f5a5a5;
            border-radius: 8px;
            background: #fff0f0;
            color: #c62828;
            text-align: center;
        }

        @media (max-width: 600px) {
            .login-card {
                padding: 32px 24px;
            }

            .login-title {
                font-size: 28px;
            }

            .login-subtitle {
                font-size: 16px;
            }
        }
    </style>
</head>

<body>

<div class="login-card">

    <h1 class="login-title">
        Đăng nhập hệ thống
    </h1>

    <p class="login-subtitle">
        Hệ thống quản lý sản phẩm
    </p>

    <% if (request.getAttribute("error") != null) { %>
        <div class="error-message">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form
        action="<%= request.getContextPath() %>/login"
        method="post">

        <div class="form-group">
            <label for="username">
                Tên đăng nhập
            </label>

            <div class="input-box">
                <input
                    id="username"
                    type="text"
                    name="username"
                    placeholder="Nhập tên đăng nhập"
                    required
                    autofocus>
            </div>
        </div>

        <div class="form-group">
            <label for="password">
                Mật khẩu
            </label>

            <div class="input-box">
                <input
                    id="password"
                    class="password-input"
                    type="password"
                    name="password"
                    placeholder="Nhập mật khẩu"
                    required>

                <button
                    id="togglePassword"
                    class="toggle-password"
                    type="button"
                    onclick="togglePasswordVisibility()">

                    Hiện
                </button>
            </div>
        </div>

        <button
            class="login-button"
            type="submit">

            Đăng nhập
        </button>

    </form>

</div>

<script>
    function togglePasswordVisibility() {
        const passwordInput =
            document.getElementById("password");

        const toggleButton =
            document.getElementById("togglePassword");

        if (passwordInput.type === "password") {
            passwordInput.type = "text";
            toggleButton.textContent = "Ẩn";
        } else {
            passwordInput.type = "password";
            toggleButton.textContent = "Hiện";
        }
    }
</script>

</body>
</html>