<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Allocate Room - Hostel HMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="/"><i class="bi bi-building"></i> Hostel HMS</a>
        <div class="navbar-nav ms-3">
            <a class="nav-link text-white" href="/rooms">Rooms</a>
            <a class="nav-link text-white" href="/students">Students</a>
            <a class="nav-link text-white active" href="/allocations">Allocations</a>
            <a class="nav-link text-white" href="/requests">Requests</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-header bg-dark text-white">Allocate Room to Student</div>
                <div class="card-body">
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">${error}</div>
                    </c:if>
                    <form action="/allocations/add" method="post">
                        <div class="mb-3">
                            <label class="form-label">Student</label>
                            <select name="studentId" class="form-select" required>
                                <option value="">-- Select Student --</option>
                                <c:forEach var="s" items="${students}">
                                    <option value="${s.id}">${s.studentId} - ${s.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Available Room</label>
                            <select name="roomId" class="form-select" required>
                                <option value="">-- Select Room --</option>
                                <c:forEach var="r" items="${availableRooms}">
                                    <option value="${r.id}">Room ${r.roomNumber} (${r.type}, Floor ${r.floor})</option>
                                </c:forEach>
                            </select>
                            <c:if test="${empty availableRooms}">
                                <div class="text-danger mt-1 small">No available rooms at the moment.</div>
                            </c:if>
                        </div>
                        <div class="d-flex gap-2">
                            <button type="submit" class="btn btn-primary" ${empty availableRooms ? 'disabled' : ''}>Allocate</button>
                            <a href="/allocations" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
