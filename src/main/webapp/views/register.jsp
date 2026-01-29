<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription - Plateforme de Stages</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="login-container">
        <div class="login-card fade-in">
            <div class="login-header">
                <div class="login-logo">✨</div>
                <h1 class="login-title">Créer un compte</h1>
                <p class="login-subtitle">Rejoignez notre plateforme de stages</p>
            </div>

            <% if(request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <span>⚠️</span>
                    <span><%= request.getAttribute("error") %></span>
                </div>
            <% } %>

            <form method="post" action="${pageContext.request.contextPath}/register">
                <div class="grid grid-2" style="gap: 1rem;">
                    <div class="form-group">
                        <label class="form-label">👤 Nom</label>
                        <input type="text" name="nom" class="form-input" placeholder="Votre nom" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label">👤 Prénom</label>
                        <input type="text" name="prenom" class="form-input" placeholder="Votre prénom" required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label">📧 Email</label>
                    <input type="email" name="email" class="form-input" placeholder="votre.email@exemple.dz" required>
                </div>

                <div class="form-group">
                    <label class="form-label">🔒 Mot de passe</label>
                    <input type="password" name="password" class="form-input" placeholder="••••••••" required>
                </div>

                <div class="form-group">
                    <label class="form-label">🔒 Confirmer le mot de passe</label>
                    <input type="password" name="confirmPassword" class="form-input" placeholder="••••••••" required>
                </div>

                <button type="submit" class="btn btn-primary">
                    <span>S'inscrire</span>
                    <span>→</span>
                </button>
            </form>

            <div style="text-align: center; margin-top: 1.5rem; color: var(--gray);">
                <p>Vous avez déjà un compte ? 
                    <a href="${pageContext.request.contextPath}/login" 
                       style="color: var(--primary); font-weight: 600; text-decoration: none;">
                        Connectez-vous
                    </a>
                </p>
            </div>
        </div>
    </div>
</body>
</html>