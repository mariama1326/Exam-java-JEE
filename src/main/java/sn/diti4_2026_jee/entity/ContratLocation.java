package sn.diti4_2026_jee.entity;

import jakarta.persistence.*;
import java.util.Date;

@Entity
@Table(name = "contrat_location")
public class ContratLocation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Temporal(TemporalType.DATE)
    @Column(name = "\"dateDebut\"")
    private Date dateDebut;

    @Temporal(TemporalType.DATE)
    @Column(name = "\"dateFin\"")
    private Date dateFin;

    private Double montant;  // Double objet → accepte NULL
    private String statut;

    @ManyToOne
    @JoinColumn(name = "locataire_id")
    private Locataire locataire;

    @ManyToOne
    @JoinColumn(name = "unite_id")
    private UniteLocation unite;

    public ContratLocation() {}

    public Long getId() {
        return id;
    }
    public Date getDateDebut() {
        return dateDebut;
    }
    public Date getDateFin() {
        return dateFin;
    }
    public Double getMontant() {
        return montant;
    }
    public String getStatut() {
        return statut;
    }
    public Locataire getLocataire() {
        return locataire;
    }
    public UniteLocation getUnite() {
        return unite;
    }

    public void setId(Long id) {
        this.id = id;
    }
    public void setDateDebut(Date dateDebut) {
        this.dateDebut = dateDebut;
    }
    public void setDateFin(Date dateFin) {
        this.dateFin = dateFin;
    }
    public void setMontant(Double montant) {
        this.montant = montant;
    }
    public void setStatut(String statut) {
        this.statut = statut;
    }
    public void setLocataire(Locataire locataire) {
        this.locataire = locataire;
    }
    public void setUnite(UniteLocation unite) {
        this.unite = unite;
    }
}