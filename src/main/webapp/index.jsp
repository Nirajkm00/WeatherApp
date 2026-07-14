<%--
  Created by IntelliJ IDEA.
  User: NIRAJ
  Date: 13-07-2026
  Time: 03:41 pm
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Skyline Weather App</title>
    <!-- Google Fonts for modern typography -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <!-- Font Awesome for clean weather & detail icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Linking our external style sheet -->
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="app-container">
    <!-- Main Application Card -->
    <div class="weather-box">
        <h1 class="app-title"><i class="fa-solid fa-cloud-sun-rain"></i> Skyline Weather</h1>
        <p class="app-subtitle">Enter a city name to get real-time weather analytics</p>

        <!-- Search Form -->
        <form action="MyServlet" method="post" class="search-form">
            <div class="search-input-wrapper">
                <i class="fa-solid fa-location-dot input-icon"></i>
                <!-- The value attribute is now safely inside the main form input -->
                <input type="text" name="city" placeholder="e.g., London, New Delhi, New York..." required value="${city}">
            </div>
            <button type="submit" class="search-btn">
                <i class="fa-solid fa-magnifying-glass"></i> Search
            </button>
        </form>

        <!-- Dynamic Weather Content Display -->
        <div class="weather-display-card ${empty city ? 'hidden' : ''}">
            <hr class="divider">

            <div class="main-info">
                <h2 class="city-name">${city}</h2>
                <p class="timestamp"><i class="fa-regular fa-clock"></i> As of: ${date}</p>

                <div class="temp-condition-row">
                    <div class="temp-badge">
                        <span class="temp-value">${temperature}</span><span class="temp-unit">°C</span>
                    </div>
                    <div class="condition-badge">
                        <i class="fa-solid fa-cloud"></i>
                        <span class="condition-text">${weatherCondition}</span>
                    </div>
                </div>
            </div>

            <!-- Detailed Analytics Grid -->
            <div class="details-grid">
                <div class="detail-item">
                    <div class="detail-icon"><i class="fa-solid fa-droplet"></i></div>
                    <div class="detail-info">
                        <span class="detail-label">Humidity</span>
                        <span class="detail-value">${humidity}%</span>
                    </div>
                </div>
                <div class="detail-item">
                    <div class="detail-icon"><i class="fa-solid fa-wind"></i></div>
                    <div class="detail-info">
                        <span class="detail-label">Wind Speed</span>
                        <span class="detail-value">${windSpeed} m/s</span>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <footer class="app-footer">
        <p>Developed by Niraj | Dynamic Java Servlet & JSP Dashboard © 2026</p>
    </footer>
</div>

</body>
</html>