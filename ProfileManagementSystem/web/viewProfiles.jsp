
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<!DOCTYPE html>
<html lang="en">
<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>All Student Profiles</title>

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

            <a href="ViewProfilesServlet" class="active">
                View Profiles
            </a>

        </div>

    </nav>

    <!-- Main Content -->

    <main class="container-wide">

        <div class="card">

            <h1>All Student Profiles</h1>

            <p class="subtitle">
                View and search registered student profiles.
            </p>

            <a href="index.html"
               class="btn btn-primary">

                + Register New Profile

            </a>

            <!-- Search Form -->

            <form action="ViewProfilesServlet"
                  method="GET"
                  class="search-form">

                <input type="text"
                       name="keyword"
                       aria-label="Search by Student ID or Name"
                       placeholder="Search by Student ID or Name"
                       value="${fn:escapeXml(keyword)}">

                <button type="submit"
                        class="btn btn-primary">

                    Search

                </button>

                <a href="ViewProfilesServlet"
                   class="btn btn-secondary">

                    Reset

                </a>

            </form>

            <!-- Search Results -->

            <c:if test="${not empty keyword}">

                <p>
                    Search results for:

                    <strong>
                        <c:out value="${keyword}"/>
                    </strong>
                </p>

            </c:if>

            <p class="result-count">

                Total Profiles:

                <strong>
                    <c:out value="${fn:length(profiles)}"/>
                </strong>

            </p>

            <!-- Profile Table -->

            <div class="table-wrapper">

                <table>

                    <thead>

                        <tr>

                            <th>Student ID</th>
                            <th>Full Name</th>
                            <th>Programme</th>
                            <th>Email</th>
                            <th>Hobbies</th>
                            <th>Introduction</th>

                        </tr>

                    </thead>

                    <tbody>

                        <c:forEach var="profile"
                                   items="${profiles}">

                            <tr>

                                <td>
                                    <c:out value="${profile.studentID}"/>
                                </td>

                                <td>
                                    <c:out value="${profile.name}"/>
                                </td>

                                <td>
                                    <c:out value="${profile.programme}"/>
                                </td>

                                <td>
                                    <c:out value="${profile.email}"/>
                                </td>

                                <td>
                                    <c:out value="${profile.hobbies}"/>
                                </td>

                                <td>
                                    <c:out value="${profile.introduction}"/>
                                </td>

                            </tr>

                        </c:forEach>

                        <!-- No Results -->

                        <c:if test="${empty profiles}">

                            <tr>

                                <td colspan="6"
                                    class="no-result">

                                    No student profiles found.

                                </td>

                            </tr>

                        </c:if>

                    </tbody>

                </table>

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
