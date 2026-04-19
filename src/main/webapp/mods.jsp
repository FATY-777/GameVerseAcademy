<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.ac.esi.gameverseacademy.model.Mod" %>
<%@ page import="ma.ac.esi.gameverseacademy.model.User" %>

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
    color: black;
}

.user-bar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
    padding: 12px 16px;
    background: #1E293B;
    border-radius: 10px;
}

.user-info {
    font-size: 14px;
    color: white;
}

.logout-btn {
    padding: 10px 16px;
    border: none;
    border-radius: 6px;
    background: #dc2626;
    color: white;
    cursor: pointer;
    font-weight: bold;
}

.logout-btn:hover {
    background: #b91c1c;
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
    margin-bottom: 15px;
}

.review-link {
    display: inline-block;
    padding: 8px 12px;
    background: #2563eb;
    color: white;
    text-decoration: none;
    border-radius: 6px;
    font-size: 13px;
}

.review-link:hover {
    background: #1d4ed8;
}

.empty-message {
    color: black;
    font-size: 16px;
}
</style>

</head>

<body>

<div class="container">
    <h1>🎮 Mods disponibles</h1>

    <%
    User connectedUser = (User) session.getAttribute("user");
    %>

    <div class="user-bar">
       <div class="user-info">
          👤
          <%= connectedUser != null
              ? connectedUser.getEmail() + " (" + connectedUser.getRole() + ")"
              : "Visiteur" %>
       </div>

       <form action="<%= request.getContextPath() %>/LogoutController" method="post" style="margin:0;">
           <button type="submit" class="logout-btn">Déconnexion</button>
       </form>
   </div>

    <%
        List<Mod> mods = (List<Mod>) request.getAttribute("mods");
    %>

    <div class="grid">

    <% if (mods != null && !mods.isEmpty()) { %>
        <% for (Mod mod : mods) { %>

            <div class="card">
                <div class="card-content">

                    <div class="category"><%= mod.getCategory() %></div>

                    <div class="title"><%= mod.getTitle() %></div>

                    <div class="author">👤 <%= mod.getAuthor() %></div>

                    <div class="downloads">
                        📥 <%= mod.getDownloads() %> téléchargements
                    </div>

                    <a class="review-link"
                       href="<%= request.getContextPath() %>/reviews?modId=<%= mod.getId() %>">
                        Voir / ajouter les reviews
                    </a>

                </div>
            </div>

        <% } %>
    <% } else { %>
        <p class="empty-message">Aucun mod trouvé.</p>
    <% } %>

    </div>

</div>

</body>
</html>