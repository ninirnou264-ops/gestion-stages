package servlets;

import dao.CandidatureDAO;
import models.Candidature;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/candidature")
public class CandidatureServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CandidatureDAO candidatureDAO = new CandidatureDAO();
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // تعيين الترميز
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        try {
            int userId = (int) session.getAttribute("userId");
            int offreId = Integer.parseInt(request.getParameter("offreId"));
            String lettreMotivation = request.getParameter("lettreMotivation");
            
            if (lettreMotivation == null || lettreMotivation.trim().isEmpty()) {
                session.setAttribute("error", "La lettre de motivation est obligatoire");
                response.sendRedirect(request.getContextPath() + "/offres");
                return;
            }
            
            if (candidatureDAO.candidatureExists(userId, offreId)) {
                session.setAttribute("error", "Vous avez déjà postulé pour cette offre");
                response.sendRedirect(request.getContextPath() + "/offres");
                return;
            }
            
            Candidature candidature = new Candidature();
            candidature.setUserId(userId);
            candidature.setOffreId(offreId);
            candidature.setLettreMotivation(lettreMotivation);
            
            if (candidatureDAO.addCandidature(candidature)) {
                session.setAttribute("success", "Candidature envoyée avec succès!");
            } else {
                session.setAttribute("error", "Erreur lors de l'envoi");
            }
            
            response.sendRedirect(request.getContextPath() + "/mes-candidatures");
            
        } catch (NumberFormatException e) {
            session.setAttribute("error", "Données invalides");
            response.sendRedirect(request.getContextPath() + "/offres");
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Erreur: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/offres");
        }
    }
}
