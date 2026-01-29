package servlets;

import dao.CandidatureDAO;
import models.Candidature;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/dashboard")
public class DashboardAdminServlet extends HttpServlet {
    private CandidatureDAO candidatureDAO = new CandidatureDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userRole"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        List<Candidature> candidatures = candidatureDAO.getAllCandidatures();
        request.setAttribute("candidatures", candidatures);
        request.getRequestDispatcher("/views/admin-dashboard.jsp").forward(request, response);
    }
}