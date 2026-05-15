<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Form - Hostel HMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="/"><i class="bi bi-building"></i> Hostel HMS</a>
        <div class="navbar-nav ms-3">
            <a class="nav-link text-white" href="/rooms">Rooms</a>
            <a class="nav-link text-white active" href="/students">Students</a>
            <a class="nav-link text-white" href="/allocations">Allocations</a>
            <a class="nav-link text-white" href="/requests">Requests</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-header bg-dark text-white">
                    <c:choose>
                        <c:when test="${student.id != null}">Edit Student</c:when>
                        <c:otherwise>Register New Student</c:otherwise>
                    </c:choose>
                </div>
                <div class="card-body">
                    <c:set var="action" value="${student.id != null ? '/students/edit/'.concat(student.id) : '/students/add'}"/>
                    <form action="${action}" method="post">
                        <div class="mb-3">
                            <label class="form-label">Student ID</label>
                            <input type="text" name="studentId" class="form-control"
                                   value="${student.studentId}" required placeholder="e.g. STU001">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Full Name</label>
                            <input type="text" name="name" class="form-control"
                                   value="${student.name}" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" name="email" class="form-control"
                                   value="${student.email}">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Phone</label>
                            <input type="text" name="phone" class="form-control"
                                   value="${student.phone}">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Gender</label>
                            <select name="gender" class="form-select">
                                <option value="">-- Select --</option>
                                <c:forEach var="g" items="${genders}">
                                    <option value="${g}" ${student.gender == g ? 'selected' : ''}>${g}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="d-flex gap-2">
                            <button type="submit" class="btn btn-primary">Save</button>
                            <a href="/students" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
