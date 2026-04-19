<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="ma.ac.esi.gameverseacademy.model.Review" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reviews</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: lightblue;
    margin: 0;
    padding: 30px;
}

.container {
    max-width: 900px;
    margin: auto;
}

.page-title {
    text-align: center;
    margin-bottom: 30px;
    color: #1e293b;
}

.section-title {
    color: #1e293b;
    margin-bottom: 15px;
}

.card {
    background: white;
    border-radius: 8px;
    padding: 15px;
    margin-bottom: 15px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

label {
    display: block;
    margin-top: 10px;
    margin-bottom: 6px;
    font-weight: bold;
    color: #1e293b;
}

select {
    width: 180px;
    padding: 10px;
    margin-top: 4px;
    margin-bottom: 14px;
    box-sizing: border-box;
    border: 1px solid #cbd5e1;
    border-radius: 6px;
    font-size: 14px;
    background: white;
}

textarea {
    width: 100%;
    min-height: 120px;
    max-width: 100%;
    padding: 12px;
    margin-top: 4px;
    margin-bottom: 14px;
    box-sizing: border-box;
    border: 1px solid #cbd5e1;
    border-radius: 6px;
    font-size: 14px;
    resize: vertical;
    background: white;
}

button, input[type="submit"] {
    min-width: 150px;
    padding: 10px 18px;
    color: white;
    border: none;
    cursor: pointer;
    border-radius: 6px;
    font-size: 14px;
    font-weight: bold;
}

input[type="submit"] {
    background: #1d4ed8;
}

.small-btn {
    width: auto !important;
    min-width: 150px;
    padding: 10px 18px;
    margin-right: 8px;
    display: inline-block;
    text-decoration: none;
    text-align: center;
    color: white;
    border-radius: 6px;
    border: none;
    cursor: pointer;
    font-size: 14px;
    font-weight: bold;
    box-sizing: border-box;
}

.edit-btn {
    background: #1d4ed8;
}

.delete-btn {
    background: #dc2626;
}

.back-btn {
    display: inline-block;
    margin-bottom: 20px;
    text-decoration: none;
    background: #334155;
    color: white;
    padding: 10px 16px;
    border-radius: 6px;
}

.actions {
    margin-top: 12px;
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
    align-items: center;
}
</style>
</head>

<body>
<div class="container">

    <a class="back-btn" href="<%= request.getContextPath() %>/mods">← Retour aux mods</a>

    <%
        Integer modId = (Integer) request.getAttribute("modId");
        Review reviewToEdit = (Review) request.getAttribute("reviewToEdit");
    %>

    <h1 class="page-title">Reviews du mod</h1>

    <% if (reviewToEdit != null) { %>
        <h2 class="section-title">Modifier la review</h2>
        <form action="<%= request.getContextPath() %>/reviews" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" value="<%= reviewToEdit.getId() %>">
            <input type="hidden" name="modId" value="<%= modId %>">

            <label>Note</label>
            <select name="rating" required>
                <option value="1" <%= reviewToEdit.getRating() == 1 ? "selected" : "" %>>1</option>
                <option value="2" <%= reviewToEdit.getRating() == 2 ? "selected" : "" %>>2</option>
                <option value="3" <%= reviewToEdit.getRating() == 3 ? "selected" : "" %>>3</option>
                <option value="4" <%= reviewToEdit.getRating() == 4 ? "selected" : "" %>>4</option>
                <option value="5" <%= reviewToEdit.getRating() == 5 ? "selected" : "" %>>5</option>
            </select>

            <label>Commentaire</label>
            <textarea name="comment" required><%= reviewToEdit.getComment() %></textarea>

            <input type="submit" value="Mettre à jour la review">
        </form>
        <hr>
    <% } else { %>
        <h2 class="section-title">Ajouter une review</h2>
        <form action="<%= request.getContextPath() %>/reviews" method="post">
            <input type="hidden" name="modId" value="<%= modId %>">

            <label>Note</label>
            <select name="rating" required>
                <option value="1">1</option>
                <option value="2">2</option>
                <option value="3">3</option>
                <option value="4">4</option>
                <option value="5">5</option>
            </select>

            <label>Commentaire</label>
            <textarea name="comment" required></textarea>

            <input type="submit" value="Ajouter une review">
        </form>
        <hr>
    <% } %>

    <%
        List<Review> reviews = (List<Review>) request.getAttribute("reviews");
        if (reviews != null && !reviews.isEmpty()) {
            for (Review review : reviews) {
    %>
        <div class="card">
            <strong><%= review.getUsername() %></strong><br>
            Note : <%= review.getRating() %>/5<br>
            <p><%= review.getComment() %></p>
            <small><%= review.getCreatedAt() %></small>

            <div class="actions">
                <a class="small-btn edit-btn"
                   href="<%= request.getContextPath() %>/reviews?action=edit&id=<%= review.getId() %>&modId=<%= modId %>">
                   Modifier
                </a>

                <form action="<%= request.getContextPath() %>/reviews"
                      method="post"
                      style="display:inline;"
                      onsubmit="return confirm('Êtes-vous sûr de vouloir supprimer cette review ?');">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="id" value="<%= review.getId() %>">
                    <input type="hidden" name="modId" value="<%= modId %>">
                    <button type="submit" class="small-btn delete-btn">Supprimer</button>
                </form>
            </div>
        </div>
    <%
            }
        } else {
    %>
        <p>Aucune review pour ce mod.</p>
    <%
        }
    %>

</div>
</body>
</html>