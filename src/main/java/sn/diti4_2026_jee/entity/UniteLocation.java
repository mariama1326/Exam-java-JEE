package sn.diti4_2026_jee.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "unite_location")
public class UniteLocation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "\"nombrePieces\"")
    private int nombre_pieces;

    private double superficie;

    @Column(name = "\"loyerMensuel\"")
    private double loyer_mensuel;

    private String statut;

    @ManyToOne
    @JoinColumn(name = "immeuble_id")
    private Immeuble immeuble;

    public UniteLocation() {}

    public Long getId() { return id; }
    public int getNombre_pieces() { return nombre_pieces; }
    public double getSuperficie() {
        return superficie;
    }
    public double getLoyer_mensuel() {
        return loyer_mensuel;
    }
    public String getStatut() {
        return statut;
    }
    public Immeuble getImmeuble() {
        return immeuble;
    }

    public void setId(Long id) {
        this.id = id;
    }
    public void setNombre_pieces(int nombre_pieces) {
        this.nombre_pieces = nombre_pieces;
    }
    public void setSuperficie(double superficie) {
        this.superficie = superficie;
    }
    public void setLoyer_mensuel(double loyer_mensuel) {
        this.loyer_mensuel = loyer_mensuel;
    }
    public void setStatut(String statut) {
        this.statut = statut;
    }
    public void setImmeuble(Immeuble immeuble) {
        this.immeuble = immeuble;
    }
}