package ma.ac.esi.gameverseacademy.model;

import java.sql.Timestamp;

public class Review {
    private int id;
    private int modId;
    private String username;
    private int rating;
    private String comment;
    private Timestamp createdAt;

    public Review() {   
    }

    public Review(int id, int modId, String username, int rating, String comment, Timestamp createdAt) {
        this.id = id;
        this.modId = modId;
        this.username = username;
        this.rating = rating;
        this.comment = comment;
        this.createdAt = createdAt;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getModId() {
        return modId;
    }

    public void setModId(int modId) {
        this.modId = modId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public String getComment() {
        return comment;
    }

    public void setComment(String comment) {
        this.comment = comment;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}