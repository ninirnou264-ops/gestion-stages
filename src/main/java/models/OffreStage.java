package models;

import java.sql.Date;

public class OffreStage {
    private int id;
    private String titre;
    private String entreprise;
    private String description;
    private String duree;
    private String lieu;
    private String domaine;
    private Date datePublication;
    private Date dateLimite;
    private String statut;
    
    public OffreStage() {}
    
    // Getters et Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getTitre() { return titre; }
    public void setTitre(String titre) { this.titre = titre; }
    
    public String getEntreprise() { return entreprise; }
    public void setEntreprise(String entreprise) { this.entreprise = entreprise; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public String getDuree() { return duree; }
    public void setDuree(String duree) { this.duree = duree; }
    
    public String getLieu() { return lieu; }
    public void setLieu(String lieu) { this.lieu = lieu; }
    
    public String getDomaine() { return domaine; }
    public void setDomaine(String domaine) { this.domaine = domaine; }
    
    public Date getDatePublication() { return datePublication; }
    public void setDatePublication(Date datePublication) { this.datePublication = datePublication; }
    
    public Date getDateLimite() { return dateLimite; }
    public void setDateLimite(Date dateLimite) { this.dateLimite = dateLimite; }
    
    public String getStatut() { return statut; }
    public void setStatut(String statut) { this.statut = statut; }
}