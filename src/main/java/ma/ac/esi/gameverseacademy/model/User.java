package ma.ac.esi.gameverseacademy.model;

public class User {

    private String email;
    private String password;
    private String role;   // ✅ ajouté

    public User(String email, String password) {
        this.email = email;
        this.password = password;
    }

    public User() {} // ✅ constructeur vide (important)

    public String getEmail() {
        return email;
    }
    

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    // ✅ GETTER / SETTER ROLE
    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    @Override
    public String toString() {
        return "User [email=" + email + ", role=" + role + "]";
    }
}