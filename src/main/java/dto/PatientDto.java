package dto;

import models.Patient;

import java.io.Serializable;
import java.time.Instant;
import java.time.LocalDate;
import java.util.Objects;

public class PatientDto implements Serializable {
    private final Integer id;
    private final String nom;
    private final String prenoms;
    private final String dateNaissance;
    private final String lieuNaissance;
    private final String sexeLibelle;
    private final String adresse;
    private final String telephone;
    private final String email;

    public PatientDto(Patient p ){
        this.id = p.getId();
        this.nom = p.getNom();
        this.prenoms = p.getPrenoms();
        this.dateNaissance = p.getDateNaissance().toString();
        this.lieuNaissance = p.getLieuNaissance();
        this.sexeLibelle = p.getSexe().getLibelle();
        this.adresse = p.getAdresse();
        this.telephone = p.getTelephone();
        this.email = p.getEmail();
    }
    public PatientDto(Integer id, String nom, String prenoms, LocalDate dateNaissance, String lieuNaissance, String sexeLibelle, String adresse, String telephone, String email) {
        this.id = id;
        this.nom = nom;
        this.prenoms = prenoms;
        this.dateNaissance = dateNaissance.toString();
        this.lieuNaissance = lieuNaissance;
        this.sexeLibelle = sexeLibelle;
        this.adresse = adresse;
        this.telephone = telephone;
        this.email = email;
    }

    public Integer getId() {
        return id;
    }

    public String getNom() {
        return nom;
    }

    public String getPrenoms() {
        return prenoms;
    }

    public String getDateNaissance() {
        return dateNaissance;
    }

    public String getLieuNaissance() {
        return lieuNaissance;
    }

    public String getSexeLibelle() {
        return sexeLibelle;
    }

    public String getAdresse() {
        return adresse;
    }

    public String getTelephone() {
        return telephone;
    }

    public String getEmail() {
        return email;
    }


    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        PatientDto entity = (PatientDto) o;
        return Objects.equals(this.id, entity.id) &&
                Objects.equals(this.nom, entity.nom) &&
                Objects.equals(this.prenoms, entity.prenoms) &&
                Objects.equals(this.dateNaissance, entity.dateNaissance) &&
                Objects.equals(this.lieuNaissance, entity.lieuNaissance) &&
                Objects.equals(this.sexeLibelle, entity.sexeLibelle) &&
                Objects.equals(this.adresse, entity.adresse) &&
                Objects.equals(this.telephone, entity.telephone) &&
                Objects.equals(this.email, entity.email);
    }

    @Override
    public int hashCode() {
        return Objects.hash(id, nom, prenoms, dateNaissance, lieuNaissance, sexeLibelle, adresse, telephone, email);
    }

    @Override
    public String toString() {
        return getClass().getSimpleName() + "(" +
                "id = " + id + ", " +
                "nom = " + nom + ", " +
                "prenoms = " + prenoms + ", " +
                "dateNaissance = " + dateNaissance + ", " +
                "lieuNaissance = " + lieuNaissance + ", " +
                "sexeLibelle = " + sexeLibelle + ", " +
                "adresse = " + adresse + ", " +
                "telephone = " + telephone + ", " +
                "email = " + email + ")";
    }
}