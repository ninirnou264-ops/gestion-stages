<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, models.Candidature, java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mes Candidatures</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="navbar-container">
            <div class="navbar-brand">
                <span>🎓</span>
                <span>Plateforme de Stages</span>
            </div>
            <div class="navbar-menu">
                <a href="${pageContext.request.contextPath}/offres">
                    📚 Offres
                </a>
                <a href="${pageContext.request.contextPath}/mes-candidatures" style="background: var(--light); color: var(--primary);">
                    📋 Mes candidatures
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
        <div class="card fade-in">
            <div class="card-header">
                <h1 class="card-title">
                    <span>📋</span>
                    <span>Mes Candidatures</span>
                </h1>
            </div>

            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>Offre</th>
                            <th>Entreprise</th>
                            <th>Date</th>
                            <th>Statut</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                        List<Candidature> candidatures = (List<Candidature>) request.getAttribute("candidatures");
                        SimpleDateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy HH:mm");
                        
                        if(candidatures != null && !candidatures.isEmpty()) {
                            for(Candidature cand : candidatures) {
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
                                    <button onclick="viewLetter(`<%= cand.getLettreMotivation().replace("`", "\\`").replace("\n", "\\n").replace("\r", "") %>`)" 
                                            class="btn btn-outline btn-small">
                                        👁️ Voir lettre
                                    </button>
                                </td>
                            </tr>
                        <% 
                            }
                        } else {
                        %>
                            <tr>
                                <td colspan="5" style="text-align: center; padding: 3rem; color: var(--gray);">
                                    <div style="font-size: 3rem; margin-bottom: 1rem;">📭</div>
                                    <p style="font-size: 1.1rem; font-weight: 600;">Aucune candidature</p>
                                    <p>Vous n'avez pas encore postulé à des offres</p>
                                    <a href="${pageContext.request.contextPath}/offres" class="btn btn-primary" style="margin-top: 1rem; display: inline-flex;">
                                        Voir les offres
                                    </a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Modal lettre de motivation -->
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