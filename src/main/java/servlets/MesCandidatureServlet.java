package servlets;

import dao.CandidatureDAO;
import models.Candidature;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/mes-candidatures")
public class MesCandidatureServlet extends HttpServlet {
    private CandidatureDAO candidatureDAO = new CandidatureDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        int userId = (int) session.getAttribute("userId");
        List<Candidature> candidatures = candidatureDAO.getCandidaturesByUser(userId);
        
        request.setAttribute("candidatures", candidatures);
        request.getRequestDispatcher("/views/mes-candidatures.jsp").forward(request, response);
    }
}