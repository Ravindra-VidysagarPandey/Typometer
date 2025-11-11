<%-- 
    Document   : logic.jsp
    Created on : 9 Nov 2025, 9:10:57 PM
    Author     : Ravindra V. Pandey
--%>

<%@ page import="java.text.DecimalFormat" %>
<%
try {
    String sampleText = request.getParameter("sampleText");
    String typedText = request.getParameter("typedText");
    int timeTaken = Integer.parseInt(request.getParameter("timeTaken")); // in seconds

    if (sampleText == null || typedText == null || timeTaken <= 0) {
        response.sendRedirect("error.jsp");
        return;
    }

    // --- Clean up and ensure no extra spaces ---
    sampleText = sampleText.trim();
    typedText = typedText.trim();

    // --- Character-level calculations ---
    int totalTypedChars = typedText.length();
    int totalExpectedChars = sampleText.length();

    // Count matching characters up to the length of the shorter text
    int correctChars = 0;
    int minLength = Math.min(totalTypedChars, totalExpectedChars);
    for (int i = 0; i < minLength; i++) {
        if (typedText.charAt(i) == sampleText.charAt(i)) {
            correctChars++;
        }
    }

    // Characters that were incorrect or missing
    int incorrectChars = totalTypedChars - correctChars;
    if (incorrectChars < 0) incorrectChars = 0;

    // --- Convert time to minutes ---
    double minutes = timeTaken / 60.0;

    // --- Compute stats (Monkeytype-style) ---
    double grossWPM = (totalTypedChars / 5.0) / minutes;
    double netWPM = ((totalTypedChars - incorrectChars) / 5.0) / minutes;
    if (netWPM < 0) netWPM = 0; // prevent negative
    double accuracy = (correctChars * 100.0) / totalTypedChars;

    // --- Format output ---
    DecimalFormat df = new DecimalFormat("0.0");

    String comment;
    if (netWPM < 15) comment = " Bunty tera sabun itna slow kyu hai?!";
    else if (netWPM < 20) comment = " Keyboard soch raha hai tu meditation kar raha hai.";
    else if (netWPM < 30) comment = "? Bunty tera sabun itna slow kyu hai?!";
    else if (netWPM < 40) comment = " Now we?re talking! not bad.";
    else if (netWPM < 60) comment = " Ab toh keyboard bhi bol raha hai ? 'Bas kar paaji!'";
    else comment = " LEGEND! Keyboard dhuaan chhod raha hai!";

%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Typing Results</title>
<style>
:root {
    --background: #282c34;
    --foreground: #abb2bf;
    --accent: #61afef;
    --container-bg: #21252b;
}

body {
    background-color: var(--background);
    color: var(--foreground);
    font-family: 'Fira Code', 'Roboto Mono', 'Consolas', monospace;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    margin: 0;
    padding: 20px;
    line-height: 1.6;
}

.container {
    background: var(--container-bg);
    padding: 3rem 4rem;
    text-align: center;
    max-width: 600px;
    width: 100%;
    border-radius: 8px; 
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.4);
}

a {
    color: var(--accent);
    text-decoration: none;
    transition: color 0.15s ease-in-out;
}

a:hover {
    color: #98c379;
}
</style>
</head>
<body>
<div class="container">
    <h2>? Typing Results</h2>
    <p><strong>Total Typed Characters:</strong> <%= totalTypedChars %></p>
    <p><strong>Correct Characters:</strong> <%= correctChars %></p>
    <p><strong>Incorrect Characters:</strong> <%= incorrectChars %></p>
    <p><strong>Accuracy:</strong> <%= df.format(accuracy) %>%</p>
    <p><strong>Gross Speed:</strong> <%= df.format(grossWPM) %> WPM</p>
    <p><strong>Net Speed:</strong> <%= df.format(netWPM) %> WPM</p>
    <p><strong>Comment:</strong> <%= comment %></p>
    <br>
    <a href="index.html">? Try Again</a>
</div>
</body>
</html>

<%
} catch (Exception e) {
    response.sendRedirect("error.jsp");
}
%>
