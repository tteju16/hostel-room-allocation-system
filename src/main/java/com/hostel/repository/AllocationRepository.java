package com.hostel.repository;

import com.hostel.model.Allocation;
import com.hostel.model.Room;
import com.hostel.model.Student;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;

public interface AllocationRepository extends JpaRepository<Allocation, Long> {
    List<Allocation> findByStatus(Allocation.AllocationStatus status);
    long countByRoomAndStatus(Room room, Allocation.AllocationStatus status);
    boolean existsByStudentAndStatus(Student student, Allocation.AllocationStatus status);
    Optional<Allocation> findByStudentAndStatus(Student student, Allocation.AllocationStatus status);
}
