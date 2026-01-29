package dao;

import models.OffreStage;
import utils.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OffreStageDAO {

    // الدالة القديمة - لا تحذفها
    public List<OffreStage> getAllActiveOffres() {
        List<OffreStage> offres = new ArrayList<>();
        String sql = "SELECT * FROM offres_stage WHERE statut = 'active' ORDER BY date_publication DESC";

        try (Connection conn = DatabaseUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                offres.add(extractOffreFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return offres;
    }

    // الدالة القديمة - لا تحذفها
    public List<OffreStage> searchOffres(String keyword) {
        List<OffreStage> offres = new ArrayList<>();
        String sql = "SELECT * FROM offres_stage WHERE statut = 'active' AND " +
                     "(titre LIKE ? OR entreprise LIKE ? OR domaine LIKE ?) " +
                     "ORDER BY date_publication DESC";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            String searchPattern = "%" + keyword + "%";
            stmt.setString(1, searchPattern);
            stmt.setString(2, searchPattern);
            stmt.setString(3, searchPattern);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                offres.add(extractOffreFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return offres;
    }

    // الدالة القديمة - لا تحذفها
    private OffreStage extractOffreFromResultSet(ResultSet rs) throws SQLException {
        OffreStage offre = new OffreStage();
        offre.setId(rs.getInt("id"));
        offre.setTitre(rs.getString("titre"));
        offre.setEntreprise(rs.getString("entreprise"));
        offre.setDescription(rs.getString("description"));
        offre.setDuree(rs.getString("duree"));
        offre.setLieu(rs.getString("lieu"));
        offre.setDomaine(rs.getString("domaine"));
        offre.setDatePublication(rs.getDate("date_publication"));
        offre.setDateLimite(rs.getDate("date_limite"));
        offre.setStatut(rs.getString("statut"));
        return offre;
    }
    
    // ============================================
    // الدوال الجديدة - أضفها هنا في الأسفل
    // ============================================
    
    // إضافة عرض جديد
    public boolean addOffre(OffreStage offre) {
        String sql = "INSERT INTO offres_stage (titre, entreprise, description, duree, lieu, domaine, date_publication, date_limite, statut) " +
                     "VALUES (?, ?, ?, ?, ?, ?, CURRENT_DATE, ?, ?)";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, offre.getTitre());
            stmt.setString(2, offre.getEntreprise());
            stmt.setString(3, offre.getDescription());
            stmt.setString(4, offre.getDuree());
            stmt.setString(5, offre.getLieu());
            stmt.setString(6, offre.getDomaine());
            stmt.setDate(7, offre.getDateLimite());
            stmt.setString(8, offre.getStatut());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // حذف عرض
    public boolean deleteOffre(int id) {
        String sql = "DELETE FROM offres_stage WHERE id = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
