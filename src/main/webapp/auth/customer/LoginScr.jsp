<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Login - Cinema Portal</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --cinema-primary: #1a1a2e;
            --cinema-secondary: #e94560;
            --cinema-accent: #0f3460;
            --cinema-light: #f8f9fa;
        }

        body {
            background: linear-gradient(135deg, var(--cinema-primary) 0%, var(--cinema-accent) 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding: 20px;
        }

        .login-container {
            max-width: 450px;
            width: 100%;
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
            overflow: hidden;
        }

        .login-header {
            background: linear-gradient(135deg, var(--cinema-secondary) 0%, #d63447 100%);
            color: white;
            padding: 40px 30px;
            text-align: center;
        }

        .login-header h1 {
            font-size: 1.75rem;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .login-header p {
            font-size: 0.9rem;
            opacity: 0.95;
            margin: 0;
        }

        .login-form {
            padding: 40px 30px;
        }

        .form-group {
            margin-bottom: 24px;
        }

        .form-group label {
            display: block;
            font-weight: 600;
            color: var(--cinema-primary);
            margin-bottom: 8px;
            font-size: 0.95rem;
        }

        .form-group input {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e9ecef;
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: white;
        }

        .form-group input:focus {
            outline: none;
            border-color: var(--cinema-secondary);
            box-shadow: 0 0 0 3px rgba(233, 69, 96, 0.1);
        }

        .form-group input::placeholder {
            color: #adb5bd;
        }

        .submit-btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, var(--cinema-secondary) 0%, #d63447 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 8px;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(233, 69, 96, 0.3);
        }

        .submit-btn:active {
            transform: translateY(0);
        }

        .form-footer {
            text-align: center;
            margin-top: 24px;
            padding-top: 24px;
            border-top: 1px solid #e9ecef;
        }

        .form-footer p {
            color: #6c757d;
            font-size: 0.9rem;
            margin-bottom: 8px;
        }

        .register-link {
            color: var(--cinema-secondary);
            text-decoration: none;
            font-weight: 600;
            font-size: 0.95rem;
            transition: all 0.3s ease;
        }

        .register-link:hover {
            color: #d63447;
            text-decoration: underline;
        }

        .back-link {
            display: inline-block;
            color: white;
            text-decoration: none;
            font-size: 0.85rem;
            opacity: 0.9;
            margin-top: 12px;
            transition: opacity 0.3s ease;
        }

        .back-link:hover {
            opacity: 1;
            color: white;
        }

        /* Error/Success message styling */
        .alert {
            margin-bottom: 20px;
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 0.9rem;
        }

        @media (max-width: 576px) {
            .login-header {
                padding: 30px 20px;
            }

            .login-header h1 {
                font-size: 1.5rem;
            }

            .login-form {
                padding: 30px 20px;
            }

            .form-group input {
                padding: 10px 14px;
            }

            .submit-btn {
                padding: 12px;
            }
        }
    </style>
</head>
<body>
<div class="login-container">
    <div class="login-header">
        <h1>Customer Login</h1>
        <p>Welcome back! Please login to your account</p>
<%--        <a href="${pageContext.request.contextPath}/" class="back-link">← Back to Home</a>--%>
    </div>

    <form class="login-form" method="post" action="${pageContext.request.contextPath}/customer/login-submit">

        <!-- Error/Success Messages (if any) -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger" role="alert">
                    ${error}
            </div>
        </c:if>

        <!-- Phone Input -->
        <div class="form-group">
            <label for="phone">Phone Number</label>
            <input
                    type="tel"
                    id="phone"
                    name="phone"
                    placeholder="Enter your phone number"
                    required
                    autocomplete="tel"
                    pattern="[0-9]{10,11}"
                    title="Please enter a valid 10-11 digit phone number"
            />
        </div>

        <!-- Password Input -->
        <div class="form-group">
            <label for="password">Password</label>
            <input
                    type="password"
                    id="password"
                    name="password"
                    placeholder="Enter your password"
                    required
                    autocomplete="current-password"
                    minlength="6"
            />
        </div>

        <!-- Submit Button -->
        <button type="submit" class="submit-btn">Login</button>

        <!-- Register Link -->
        <div class="form-footer">
            <a href="${pageContext.request.contextPath}/" class="back-link">← Back to Home</a>
            <p>Don't have an account?</p>
            <a href="${pageContext.request.contextPath}/customer/register" class="register-link">
                Create Account
            </a>
        </div>
    </form>
</div>

<!-- Bootstrap 5 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
