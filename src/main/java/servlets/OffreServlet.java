package servlets;

import dao.OffreStageDAO;
import models.OffreStage;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/offres")
public class OffreServlet extends HttpServlet {
    private OffreStageDAO offreDAO = new OffreStageDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String search = request.getParameter("search");
        List<OffreStage> offres;
        
        if (search != null && !search.trim().isEmpty()) {
            offres = offreDAO.searchOffres(search);
        } else {
            offres = offreDAO.getAllActiveOffres();
        }
        
        request.setAttribute("offres", offres);
        request.getRequestDispatcher("/views/offres.jsp").forward(request, response);
    }
}