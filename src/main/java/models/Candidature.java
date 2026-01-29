package models;

import java.sql.Timestamp;

public class Candidature {
    private int id;
    private int userId;
    private int offreId;
    private Timestamp dateCandidature;
    private String statut;
    private String lettreMotivation;
    
    private String nomEtudiant;
    private String emailEtudiant;
    private String titreOffre;
    private String entreprise;
    
    public Candidature() {}
    
    // Getters et Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public int getOffreId() { return offreId; }
    public void setOffreId(int offreId) { this.offreId = offreId; }
    
    public Timestamp getDateCandidature() { return dateCandidature; }
    public void setDateCandidature(Timestamp dateCandidature) { 
        this.dateCandidature = dateCandidature; 
    }
    
    public String getStatut() { return statut; }
    public void setStatut(String statut) { this.statut = statut; }
    
    public String getLettreMotivation() { return lettreMotivation; }
    public void setLettreMotivation(String lettreMotivation) { 
        this.lettreMotivation = lettreMotivation; 
    }
    
    public String getNomEtudiant() { return nomEtudiant; }
    public void setNomEtudiant(String nomEtudiant) { this.nomEtudiant = nomEtudiant; }
    
    public String getEmailEtudiant() { return emailEtudiant; }
    public void setEmailEtudiant(String emailEtudiant) { this.emailEtudiant = emailEtudiant; }
    
    public String getTitreOffre() { return titreOffre; }
    public void setTitreOffre(String titreOffre) { this.titreOffre = titreOffre; }
    
    public String getEntreprise() { return entreprise; }
    public void setEntreprise(String entreprise) { this.entreprise = entreprise; }
}