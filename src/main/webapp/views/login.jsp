<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Connexion</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="login-container">
        <div class="login-card">
            <div class="login-header">
                <div class="login-logo">🎓</div>
                <h1 class="login-title">Bienvenue</h1>
                <p class="login-subtitle">Connectez-vous à votre compte</p>
            </div>

            <% if(request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <span>⚠️</span>
                    <span><%= request.getAttribute("error") %></span>
                </div>
            <% } %>

            <% if(request.getAttribute("success") != null) { %>
                <div class="alert alert-success">
                    <span>✓</span>
                    <span><%= request.getAttribute("success") %></span>
                </div>
            <% } %>

            <form method="post" action="${pageContext.request.contextPath}/login">
                <div class="form-group">
                    <label class="form-label">📧 Email</label>
                    <input type="email" name="email" class="form-input" required>
                </div>

                <div class="form-group">
                    <label class="form-label">🔒 Mot de passe</label>
                    <input type="password" name="password" class="form-input" required>
                </div>

                <button type="submit" class="btn btn-primary">
                    <span>Se connecter</span>
                    <span>→</span>
                </button>
            </form>

            <div style="text-align: center; margin-top: 1.5rem;">
                <p>Pas de compte ? 
                    <a href="${pageContext.request.contextPath}/register" style="color: var(--primary); font-weight: 600;">
                        Inscrivez-vous
                    </a>
                </p>
            </div>
        </div>
    </div>
</body>
</html>

