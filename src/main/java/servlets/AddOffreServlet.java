package servlets;

import dao.OffreStageDAO;
import models.OffreStage;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/admin/add-offre")
public class AddOffreServlet extends HttpServlet {
    private OffreStageDAO offreDAO = new OffreStageDAO();
    
    // عرض صفحة إضافة عرض
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userRole"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        request.getRequestDispatcher("/views/admin-add-offre.jsp").forward(request, response);
    }
    
    // إضافة عرض جديد
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userRole"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        try {
            String titre = request.getParameter("titre");
            String entreprise = request.getParameter("entreprise");
            String description = request.getParameter("description");
            String duree = request.getParameter("duree");
            String lieu = request.getParameter("lieu");
            String domaine = request.getParameter("domaine");
            String dateLimite = request.getParameter("dateLimite");
            
            OffreStage offre = new OffreStage();
            offre.setTitre(titre);
            offre.setEntreprise(entreprise);
            offre.setDescription(description);
            offre.setDuree(duree);
            offre.setLieu(lieu);
            offre.setDomaine(domaine);
            offre.setDateLimite(Date.valueOf(dateLimite));
            offre.setStatut("active");
            
            if (offreDAO.addOffre(offre)) {
                session.setAttribute("success", "Offre ajoutée avec succès!");
            } else {
                session.setAttribute("error", "Erreur lors de l'ajout de l'offre");
            }
            
            response.sendRedirect(request.getContextPath() + "/offres");
            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Erreur: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/admin/add-offre");
        }
    }
}