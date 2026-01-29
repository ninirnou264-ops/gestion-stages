<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, models.OffreStage" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Offres de Stage</title>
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
                <a href="${pageContext.request.contextPath}/offres" style="background: var(--light); color: var(--primary);">
                    📚 Offres
                </a>
                <a href="${pageContext.request.contextPath}/mes-candidatures">
                    📋 Mes candidatures
                </a>
                <!-- زر إضافة عرض للأدمن فقط -->
                <% if ("admin".equals(session.getAttribute("userRole"))) { %>
                    <a href="${pageContext.request.contextPath}/admin/add-offre">
                        ➕ Ajouter Offre
                    </a>
                <% } %>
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
        <!-- Search Bar -->
        <div class="search-container fade-in">
            <form method="get" action="${pageContext.request.contextPath}/offres">
                <div class="search-box">
                    <input type="text" 
                           name="search" 
                           class="search-input" 
                           placeholder="🔍 Rechercher par titre, entreprise ou domaine..."
                           value="${param.search}">
                    <button type="submit" class="btn btn-primary search-btn">
                        Rechercher
                    </button>
                </div>
            </form>
        </div>

        <!-- Alerts -->
        <% if(session.getAttribute("success") != null) { %>
            <div class="alert alert-success slide-in">
                <span>✓</span>
                <span><%= session.getAttribute("success") %></span>
            </div>
            <% session.removeAttribute("success"); %>
        <% } %>

        <% if(session.getAttribute("error") != null) { %>
            <div class="alert alert-error slide-in">
                <span>⚠️</span>
                <span><%= session.getAttribute("error") %></span>
            </div>
            <% session.removeAttribute("error"); %>
        <% } %>

        <!-- Offres Grid -->
        <div class="grid grid-2">
            <% 
            List<OffreStage> offres = (List<OffreStage>) request.getAttribute("offres");
            if(offres != null && !offres.isEmpty()) {
                for(OffreStage offre : offres) {
            %>
                <div class="card slide-in">
                    <div class="card-header">
                        <h2 class="card-title">
                            <span>💼</span>
                            <span><%= offre.getTitre() %></span>
                        </h2>
                        <span class="badge badge-primary">Actif</span>
                    </div>
                    
                    <div class="card-body">
                        <p style="font-size: 1.1rem; font-weight: 600; color: var(--dark); margin-bottom: 1rem;">
                            🏢 <%= offre.getEntreprise() %>
                        </p>
                        
                        <p style="margin-bottom: 1rem; color: var(--gray); line-height: 1.6;">
                            <%= offre.getDescription() %>
                        </p>
                        
                        <div style="display: grid; grid-template-columns: repeat(2, 1fr); gap: 0.75rem; margin: 1.5rem 0;">
                            <div style="background: var(--light); padding: 0.75rem; border-radius: 8px;">
                                <div style="font-size: 0.75rem; color: var(--gray); margin-bottom: 0.25rem;">
                                    ⏱️ DURÉE
                                </div>
                                <div style="font-weight: 600; color: var(--dark);">
                                    <%= offre.getDuree() %>
                                </div>
                            </div>
                            
                            <div style="background: var(--light); padding: 0.75rem; border-radius: 8px;">
                                <div style="font-size: 0.75rem; color: var(--gray); margin-bottom: 0.25rem;">
                                    📍 LIEU
                                </div>
                                <div style="font-weight: 600; color: var(--dark);">
                                    <%= offre.getLieu() %>
                                </div>
                            </div>
                        </div>
                        
                        <div style="background: linear-gradient(135deg, #e0e7ff, #ddd6fe); padding: 0.75rem; border-radius: 8px; margin-bottom: 1.5rem;">
                            <div style="font-size: 0.75rem; color: var(--dark); margin-bottom: 0.25rem;">
                                🎯 DOMAINE
                            </div>
                            <div style="font-weight: 600; color: var(--primary);">
                                <%= offre.getDomaine() %>
                            </div>
                        </div>
                        
                        <!-- زر التقديم للطلاب فقط -->
                        <% if ("etudiant".equals(session.getAttribute("userRole"))) { %>
                            <button onclick="openModal(<%= offre.getId() %>, '<%= offre.getTitre().replace("'", "\\'") %>')" 
                                    class="btn btn-success" 
                                    style="width: 100%;">
                                <span>✉️</span>
                                <span>Postuler maintenant</span>
                            </button>
                        <% } %>
                        
                        <!-- زر الحذف للأدمن فقط -->
                        <% if ("admin".equals(session.getAttribute("userRole"))) { %>
                            <form method="post" 
                                  action="${pageContext.request.contextPath}/admin/delete-offre" 
                                  style="margin-top: 0.5rem;"
                                  onsubmit="return confirm('⚠️ Êtes-vous sûr de vouloir supprimer cette offre ?\n\nCette action est irréversible et supprimera également toutes les candidatures associées.');">
                                <input type="hidden" name="offreId" value="<%= offre.getId() %>">
                                <button type="submit" class="btn btn-danger" style="width: 100%;">
                                    <span>🗑️</span>
                                    <span>Supprimer l'offre</span>
                                </button>
                            </form>
                        <% } %>
                    </div>
                </div>
            <% 
                }
            } else {
            %>
                <div class="card" style="grid-column: 1 / -1; text-align: center; padding: 3rem;">
                    <div style="font-size: 4rem; margin-bottom: 1rem;">😔</div>
                    <h2 style="color: var(--gray); margin-bottom: 0.5rem;">
                        Aucune offre disponible
                    </h2>
                    <p style="color: var(--gray);">
                        Revenez plus tard ou modifiez vos critères de recherche
                    </p>
                </div>
            <% } %>
        </div>
        
    </div>

    <!-- Modal de candidature -->
    <div id="candidatureModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h2 style="color: var(--primary); margin: 0;">
                    ✉️ Postuler
                </h2>
                <button onclick="closeModal()" class="modal-close">✕</button>
            </div>
            
            <form method="post" action="${pageContext.request.contextPath}/candidature">
                <input type="hidden" name="offreId" id="modalOffreId">
                
                <div style="background: var(--light); padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
                    <p style="color: var(--gray); font-size: 0.875rem; margin-bottom: 0.25rem;">
                        Poste
                    </p>
                    <p id="modalOffreTitre" style="font-weight: 600; color: var(--dark);"></p>
                </div>
                
                <div class="form-group">
                    <label class="form-label">📝 Lettre de motivation</label>
                    <textarea name="lettreMotivation" 
                              class="form-input form-textarea" 
                              required
                              placeholder="Expliquez pourquoi vous êtes le candidat idéal pour ce stage..."></textarea>
                </div>
                
                <div style="display: flex; gap: 1rem;">
                    <button type="button" onclick="closeModal()" class="btn btn-outline" style="flex: 1;">
                        Annuler
                    </button>
                    <button type="submit" class="btn btn-success" style="flex: 1;">
                        <span>✓</span>
                        <span>Envoyer</span>
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function openModal(offreId, titre) {
            document.getElementById('modalOffreId').value = offreId;
            document.getElementById('modalOffreTitre').textContent = titre;
            document.getElementById('candidatureModal').classList.add('active');
        }
        
        function closeModal() {
            document.getElementById('candidatureModal').classList.remove('active');
        }
        
        document.getElementById('candidatureModal').addEventListener('click', function(e) {
            if(e.target === this) {
                closeModal();
            }
        });
    </script>
</body>
</html>