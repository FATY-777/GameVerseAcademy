<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.ac.esi.gameverseacademy.model.Mod" %>

<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<title>GameVerse Academy — Mods</title>

<style>

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: lightblue;
    color: white;
}

.container {
    max-width: 1200px;
    margin: 40px auto;
    padding: 20px;
}

h1 {
    margin-bottom: 30px;
    color : black;
}

/* GRID */
.grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
    gap: 20px;
}

/* CARD */
.card {
    background: #1E293B;
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 4px 15px rgba(0,0,0,0.3);
    transition: transform 0.2s;
}

.card:hover {
    transform: translateY(-5px);
}

/* IMAGE */
.card img {
    width: 100%;
    height: 180px;
    object-fit: cover;
}

/* CONTENT */
.card-content {
    padding: 15px;
}

.category {
    display: inline-block;
    background: blue;
    padding: 5px 10px;
    border-radius: 20px;
    font-size: 12px;
    margin-bottom: 10px;
}

.title {
    font-size: 18px;
    font-weight: bold;
    margin-bottom: 8px;
}

.author {
    font-size: 13px;
    color: #94A3B8;
}

.downloads {
    margin-top: 10px;
    font-size: 12px;
    color: #94A3B8;
}

</style>

</head>

<body>

<div class="container">
    <h1>🎮 Mods disponibles</h1>

    <% List<Mod> mods = (List<Mod>) request.getAttribute("mods"); %>

    <div class="grid">

    <% for (Mod mod : mods) { %>

        <div class="card">

            <div class="card-content">

                <div class="category"><%= mod.getCategory() %></div>

                <div class="title"><%= mod.getTitle() %></div>

                <div class="author">👤 <%= mod.getAuthor() %></div>

                <div class="downloads">
                    📥 <%= mod.getDownloads() %> téléchargements
                </div>

            </div>
        </div>

    <% } %>

    </div>
    <div class="user-info">
    <i class="bi bi-person-circle"></i>
    <span>
        <%= session.getAttribute("user") != null
              ? session.getAttribute("user") : "Visiteur" %>
    </span>
</div>
<form action="<%= request.getContextPath() %>/LogoutController" method="post">
    <button type="submit" class="logout-btn">
        <i class="bi bi-box-arrow-right"></i> Déconnexion
    </button>
</form>
    
</div>

</body>
</html>