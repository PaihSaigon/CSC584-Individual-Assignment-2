
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Student Profile</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">

</head>
<body>

    <!-- Navigation Bar -->

    <nav class="navbar">

        <div class="brand">
            Student Profile System
        </div>

        <div class="nav-links">

            <a href="index.html">
                Register Profile
            </a>

            <a href="ViewProfilesServlet">
                View Profiles
            </a>

        </div>

    </nav>

    <!-- Main Content -->

    <main class="container">

        <div class="card">

            <c:choose>

                <c:when test="${not empty profile}">

                    <div class="success-message">

                        <h2>Profile Saved Successfully!</h2>

                        <p>
                            Your student information has
                            been saved into the database.
                        </p>

                    </div>

                    <h1>Student Information</h1>

                    <p class="subtitle">
                        Review your submitted profile.
                    </p>

                    <div class="profile-row">

                        <div class="profile-label">
                            Full Name
                        </div>

                        <div class="profile-value"><c:out value="${profile.name}"/></div>

                    </div>

                    <div class="profile-row">

                        <div class="profile-label">
                            Student ID
                        </div>

                        <div class="profile-value"><c:out value="${profile.studentID}"/></div>

                    </div>

                    <div class="profile-row">

                        <div class="profile-label">
                            Programme
                        </div>

                        <div class="profile-value"><c:out value="${profile.programme}"/></div>

                    </div>

                    <div class="profile-row">

                        <div class="profile-label">
                            Email Address
                        </div>

                        <div class="profile-value"><c:out value="${profile.email}"/></div>

                    </div>

                    <div class="profile-row">

                        <div class="profile-label">
                            Hobbies
                        </div>

                        <div class="profile-value"><c:out value="${profile.hobbies}"/></div>

                    </div>

                    <div class="profile-row">

                        <div class="profile-label">
                            Introduction
                        </div>

                        <div class="profile-value"><c:out value="${profile.introduction}"/></div>

                    </div>

                </c:when>

                <c:otherwise>

                    <h1>No Profile Selected</h1>

                    <p>
                        Please register a student profile first.
                    </p>

                </c:otherwise>

            </c:choose>

            <div class="button-group">

                <a href="index.html"
                   class="btn btn-primary">

                    Register Another Profile

                </a>

                <a href="ViewProfilesServlet"
                   class="btn btn-secondary">

                    View All Profiles

                </a>

            </div>

        </div>

    </main>

    <footer>
    <p>Student Profile Management System | CSC584</p>
    <p>Developed by <strong>Faiz Nur Iman</strong></p>
    <p>Student ID: 2026137397</p>
    </footer>
</body>
</html>
