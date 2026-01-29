package dao;

import models.Candidature;
import utils.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CandidatureDAO {
    
    public boolean addCandidature(Candidature candidature) {
        String sql = "INSERT INTO candidatures (user_id, offre_id, lettre_motivation) VALUES (?, ?, ?)";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, candidature.getUserId());
            stmt.setInt(2, candidature.getOffreId());
            stmt.setString(3, candidature.getLettreMotivation());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean candidatureExists(int userId, int offreId) {
        String sql = "SELECT COUNT(*) FROM candidatures WHERE user_id = ? AND offre_id = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            stmt.setInt(2, offreId);
            
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public List<Candidature> getCandidaturesByUser(int userId) {
        List<Candidature> candidatures = new ArrayList<>();
        String sql = "SELECT c.*, o.titre, o.entreprise FROM candidatures c " +
                     "JOIN offres_stage o ON c.offre_id = o.id " +
                     "WHERE c.user_id = ? ORDER BY c.date_candidature DESC";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Candidature cand = new Candidature();
                cand.setId(rs.getInt("id"));
                cand.setUserId(rs.getInt("user_id"));
                cand.setOffreId(rs.getInt("offre_id"));
                cand.setDateCandidature(rs.getTimestamp("date_candidature"));
                cand.setStatut(rs.getString("statut"));
                cand.setLettreMotivation(rs.getString("lettre_motivation"));
                cand.setTitreOffre(rs.getString("titre"));
                cand.setEntreprise(rs.getString("entreprise"));
                candidatures.add(cand);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return candidatures;
    }
    
    public List<Candidature> getAllCandidatures() {
        List<Candidature> candidatures = new ArrayList<>();
        String sql = "SELECT c.*, u.nom, u.prenom, u.email, o.titre, o.entreprise " +
                     "FROM candidatures c " +
                     "JOIN users u ON c.user_id = u.id " +
                     "JOIN offres_stage o ON c.offre_id = o.id " +
                     "ORDER BY c.date_candidature DESC";
        
        try (Connection conn = DatabaseUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Candidature cand = new Candidature();
                cand.setId(rs.getInt("id"));
                cand.setUserId(rs.getInt("user_id"));
                cand.setOffreId(rs.getInt("offre_id"));
                cand.setDateCandidature(rs.getTimestamp("date_candidature"));
                cand.setStatut(rs.getString("statut"));
                cand.setLettreMotivation(rs.getString("lettre_motivation"));
                cand.setNomEtudiant(rs.getString("prenom") + " " + rs.getString("nom"));
                cand.setEmailEtudiant(rs.getString("email"));
                cand.setTitreOffre(rs.getString("titre"));
                cand.setEntreprise(rs.getString("entreprise"));
                candidatures.add(cand);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return candidatures;
    }
    
    public boolean updateStatut(int candidatureId, String statut) {
        String sql = "UPDATE candidatures SET statut = ? WHERE id = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, statut);
            stmt.setInt(2, candidatureId);
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}