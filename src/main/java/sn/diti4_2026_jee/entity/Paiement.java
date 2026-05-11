package sn.diti4_2026_jee.entity;

import jakarta.persistence.*;
import java.util.Date;

@Entity
@Table(name = "paiement")
public class Paiement {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Temporal(TemporalType.DATE)
    @Column(name = "\"datePaiement\"")
    private Date datePaiement;

    private Double montant;  // Double objet → accepte NULL
    private String statut;

    @ManyToOne
    @JoinColumn(name = "contrat_id")
    private ContratLocation contrat;

    public Paiement() {}

    public Long getId() { return id; }
    public Date getDatePaiement() {
        return datePaiement;
    }
    public Double getMontant() {
        return montant;
    }
    public String getStatut() {
        return statut;
    }
    public ContratLocation getContrat() {
        return contrat;
    }

    public void setId(Long id) {
        this.id = id;
    }
    public void setDatePaiement(Date datePaiement) {
        this.datePaiement = datePaiement;
    }
    public void setMontant(Double montant) {
        this.montant = montant;
    }
    public void setStatut(String statut) {
        this.statut = statut;
    }
    public void setContrat(ContratLocation contrat) {
        this.contrat = contrat;
    }
}