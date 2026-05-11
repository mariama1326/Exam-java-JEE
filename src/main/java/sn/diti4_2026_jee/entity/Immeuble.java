package sn.diti4_2026_jee.entity;

import jakarta.persistence.*;
import lombok.Getter;

import java.util.List;

@Entity
@Table(name = "immeuble")
public class Immeuble {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nom;
    private String adresse;

    @Column(name = "\"nombreUnites\"")
    private int nombre_unites;

    @Getter
    private String equipements;

    @OneToMany(mappedBy = "immeuble")
    private List<UniteLocation> unites;

    public Immeuble() {}

    public Long getId() {
        return id;
    }
    public String getNom() {
        return nom;
    }
    public String getAdresse() {
        return adresse;
    }
    public int getNombre_unites() {
        return nombre_unites;
    }

    public void setId(Long id) {
        this.id = id;
    }
    public void setNom(String nom) {
        this.nom = nom;
    }
    public void setAdresse(String adresse) {
        this.adresse = adresse;
    }
    public void setNombre_unites(int nombre_unites) {
        this.nombre_unites = nombre_unites;
    }
    public void setEquipements(String equipements) {
        this.equipements = equipements;
    }
}