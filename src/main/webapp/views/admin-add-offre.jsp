<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session == null || !"admin".equals(session.getAttribute("userRole"))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ajouter une Offre</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="navbar-container">
            <div class="navbar-brand">🎓 Admin - Plateforme de Stages</div>
            <div class="navbar-menu">
                <a href="${pageContext.request.contextPath}/offres">📋 Offres</a>
                <a href="${pageContext.request.contextPath}/admin/dashboard">📊 Dashboard</a>
                <a href="${pageContext.request.contextPath}/admin/add-offre">➕ Ajouter Offre</a>
                <span>👤 <%= session.getAttribute("userName") %></span>
                <a href="${pageContext.request.contextPath}/logout" class="btn-logout">🚪 Déconnexion</a>
            </div>
        </div>
    </nav>

    <div class="main-container">
        <div class="card">
            <div class="card-header">
                <h2 class="card-title">➕ Ajouter une Nouvelle Offre de Stage</h2>
            </div>

            <% if (session.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    ⚠️ <%= session.getAttribute("error") %>
                </div>
                <% session.removeAttribute("error"); %>
            <% } %>

            <form method="post" action="${pageContext.request.contextPath}/admin/add-offre">
                <div class="form-group">
                    <label class="form-label">📌 Titre du stage</label>
                    <input type="text" name="titre" class="form-input" required 
                           placeholder="Ex: Stage Développement Web">
                </div>

                <div class="form-group">
                    <label class="form-label">🏢 Entreprise</label>
                    <input type="text" name="entreprise" class="form-input" required 
                           placeholder="Ex: TechAlgeria">
                </div>

                <div class="form-group">
                    <label class="form-label">📝 Description</label>
                    <textarea name="description" class="form-input form-textarea" required
                              placeholder="Décrivez les missions du stage..."></textarea>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                    <div class="form-group">
                        <label class="form-label">⏱️ Durée</label>
                        <input type="text" name="duree" class="form-input" required 
                               placeholder="Ex: 6 mois">
                    </div>

                    <div class="form-group">
                        <label class="form-label">📍 Lieu</label>
                        <input type="text" name="lieu" class="form-input" required 
                               placeholder="Ex: Alger">
                    </div>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                    <div class="form-group">
                        <label class="form-label">💼 Domaine</label>
                        <select name="domaine" class="form-input" required>
                            <option value="">Sélectionner...</option>
                            <option value="Informatique">Informatique</option>
                            <option value="Data Science">Data Science</option>
                            <option value="Marketing">Marketing</option>
                            <option value="Design">Design</option>
                            <option value="Finance">Finance</option>
                            <option value="Autre">Autre</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label class="form-label">📅 Date Limite</label>
                        <input type="date" name="dateLimite" class="form-input" required>
                    </div>
                </div>

                <div style="display: flex; gap: 1rem; margin-top: 1.5rem;">
                    <button type="submit" class="btn btn-success" style="flex: 1;">
                        ✅ Ajouter l'offre
                    </button>
                    <a href="${pageContext.request.contextPath}/offres" 
                       class="btn btn-outline" style="flex: 1; text-align: center;">
                        ❌ Annuler
                    </a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>