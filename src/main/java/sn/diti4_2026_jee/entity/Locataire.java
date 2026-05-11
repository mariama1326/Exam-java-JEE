package sn.diti4_2026_jee.entity;


import sn.diti4_2026_jee.entity.ContratLocation;
import jakarta.persistence.*;
import java.util.List;


@Entity
@Table(name="locataire")
public class Locataire {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nom;
    private String prenom;
    private String email;
    private String telephone;


    @OneToMany(mappedBy = "locataire")
    private List<ContratLocation> contrats;
    // constructeur vide obligatoire
    public Locataire() {
    }

    // getters

    public Long getId() {
        return id;
    }

    public String getEmail() {
        return email;
    }

    public String getNom() {
        return nom;
    }

    public String getPrenom() {
        return prenom;
    }

    public String getTelephone() {
        return telephone;
    }

    public List<ContratLocation> getContrats() {
        return contrats;
    }

    // setters

    public void setId(Long id) {
        this.id = id;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }

    public void setTelephone(String telephone) {
        this.telephone = telephone;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setContrats(List<ContratLocation> contrats) {
        this.contrats = contrats;
    }


}