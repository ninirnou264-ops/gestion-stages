<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, models.Candidature, java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="navbar-container">
            <div class="navbar-brand">
                <span>👨‍💼</span>
                <span>Admin - Plateforme de Stages</span>
            </div>
            <div class="navbar-menu">
                <a href="${pageContext.request.contextPath}/admin/dashboard" style="background: var(--light); color: var(--primary);">
                    📊 Dashboard
                </a>
                <a href="#" style="color: var(--primary);">
                    👋 ${sessionScope.userName}
                </a>
                <a href="${pageContext.request.contextPath}/logout" class="btn-logout">
                    🚪 Déconnexion
                </a>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="main-container">
        <!-- Stats Cards -->
        <%
        List<Candidature> allCand = (List<Candidature>) request.getAttribute("candidatures");
        int total = allCand != null ? allCand.size() : 0;
        long enAttente = 0;
        long acceptees = 0;
        
        if(allCand != null) {
            for(Candidature c : allCand) {
                if("en_attente".equals(c.getStatut())) enAttente++;
                if("acceptee".equals(c.getStatut())) acceptees++;
            }
        }
        %>
        
        <div class="stats-grid fade-in">
            <div class="stat-card">
                <div class="stat-icon primary">
                    📋
                </div>
                <div class="stat-content">
                    <h3><%= total %></h3>
                    <p>Total candidatures</p>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon warning">
                    ⏳
                </div>
                <div class="stat-content">
                    <h3><%= enAttente %></h3>
                    <p>En attente</p>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon success">
                    ✓
                </div>
                <div class="stat-content">
                    <h3><%= acceptees %></h3>
                    <p>Acceptées</p>
                </div>
            </div>
        </div>

        <!-- Candidatures Table -->
        <div class="card slide-in">
            <div class="card-header">
                <h1 class="card-title">
                    <span>📋</span>
                    <span>Toutes les Candidatures</span>
                </h1>
            </div>

            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>Étudiant</th>
                            <th>Email</th>
                            <th>Offre</th>
                            <th>Entreprise</th>
                            <th>Date</th>
                            <th>Statut</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                        SimpleDateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy");
                        
                        if(allCand != null && !allCand.isEmpty()) {
                            for(Candidature cand : allCand) {
                                String badgeClass = "";
                                String icon = "";
                                String statutText = "";
                                
                                switch(cand.getStatut()) {
                                    case "acceptee":
                                        badgeClass = "badge-success";
                                        icon = "✓";
                                        statutText = "Acceptée";
                                        break;
                                    case "refusee":
                                        badgeClass = "badge-danger";
                                        icon = "✕";
                                        statutText = "Refusée";
                                        break;
                                    default:
                                        badgeClass = "badge-warning";
                                        icon = "⏳";
                                        statutText = "En attente";
                                }
                        %>
                            <tr>
                                <td style="font-weight: 600;">
                                    👤 <%= cand.getNomEtudiant() %>
                                </td>
                                <td>
                                    <%= cand.getEmailEtudiant() %>
                                </td>
                                <td>
                                    💼 <%= cand.getTitreOffre() %>
                                </td>
                                <td>
                                    🏢 <%= cand.getEntreprise() %>
                                </td>
                                <td>
                                    <%= dateFormat.format(cand.getDateCandidature()) %>
                                </td>
                                <td>
                                    <span class="badge <%= badgeClass %>">
                                        <%= icon %> <%= statutText %>
                                    </span>
                                </td>
                                <td>
                                    <div style="display: flex; gap: 0.5rem;">
                                        <% if("en_attente".equals(cand.getStatut())) { %>
                                            <form method="post" action="${pageContext.request.contextPath}/admin/update-candidature" style="display: inline;">
                                                <input type="hidden" name="candidatureId" value="<%= cand.getId() %>">
                                                <input type="hidden" name="statut" value="acceptee">
                                                <button type="submit" class="btn btn-success btn-small" title="Accepter">
                                                    ✓
                                                </button>
                                            </form>
                                            <form method="post" action="${pageContext.request.contextPath}/admin/update-candidature" style="display: inline;">
                                                <input type="hidden" name="candidatureId" value="<%= cand.getId() %>">
                                                <input type="hidden" name="statut" value="refusee">
                                                <button type="submit" class="btn btn-danger btn-small" title="Refuser">
                                                    ✕
                                                </button>
                                            </form>
                                        <% } %>
                                        <button onclick="viewLetter(`<%= cand.getLettreMotivation().replace("`", "\\`").replace("\n", "\\n").replace("\r", "") %>`)" 
                                                class="btn btn-outline btn-small" title="Voir lettre">
                                            👁️
                                        </button>
                                    </div>
                                </td>
                            </tr>
                        <% 
                            }
                        } else {
                        %>
                            <tr>
                                <td colspan="7" style="text-align: center; padding: 3rem; color: var(--gray);">
                                    <div style="font-size: 3rem; margin-bottom: 1rem;">📭</div>
                                    <p>Aucune candidature pour le moment</p>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Modal -->
    <div id="letterModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h2 style="color: var(--primary); margin: 0;">
                    📝 Lettre de motivation
                </h2>
                <button onclick="closeLetter()" class="modal-close">✕</button>
            </div>
            <div style="background: var(--light); padding: 1.5rem; border-radius: 8px; white-space: pre-wrap; line-height: 1.8; max-height: 400px; overflow-y: auto;">
                <p id="letterContent"></p>
            </div>
        </div>
    </div>

    <script>
        function viewLetter(text) {
            document.getElementById('letterContent').textContent = text;
            document.getElementById('letterModal').classList.add('active');
        }
        
        function closeLetter() {
            document.getElementById('letterModal').classList.remove('active');
        }
        
        document.getElementById('letterModal').addEventListener('click', function(e) {
            if(e.target === this) closeLetter();
        });
    </script>
</body>
</html>
