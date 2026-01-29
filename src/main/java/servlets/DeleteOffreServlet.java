package servlets;

import dao.OffreStageDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/delete-offre")
public class DeleteOffreServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OffreStageDAO offreDAO = new OffreStageDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // التحقق من الجلسة والصلاحيات
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userRole"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        try {
            // الحصول على ID العرض المراد حذفه
            int offreId = Integer.parseInt(request.getParameter("offreId"));
            
            // حذف العرض من قاعدة البيانات
            if (offreDAO.deleteOffre(offreId)) {
                session.setAttribute("success", "Offre supprimée avec succès!");
            } else {
                session.setAttribute("error", "Erreur lors de la suppression de l'offre");
            }
            
        } catch (NumberFormatException e) {
            session.setAttribute("error", "ID d'offre invalide");
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Erreur: " + e.getMessage());
        }
        
        // إعادة التوجيه لصفحة العروض
        response.sendRedirect(request.getContextPath() + "/offres");
    }
}

