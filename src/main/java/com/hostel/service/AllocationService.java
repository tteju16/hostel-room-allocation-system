package com.hostel.service;

import com.hostel.model.Allocation;
import com.hostel.model.Room;
import com.hostel.model.Student;
import com.hostel.repository.AllocationRepository;
import com.hostel.repository.RoomRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Service
public class AllocationService {

    private final AllocationRepository allocationRepository;
    private final RoomRepository roomRepository;

    public AllocationService(AllocationRepository allocationRepository, RoomRepository roomRepository) {
        this.allocationRepository = allocationRepository;
        this.roomRepository = roomRepository;
    }

    public List<Allocation> getActiveAllocations() {
        return allocationRepository.findByStatus(Allocation.AllocationStatus.ACTIVE);
    }

    public List<Allocation> getAllAllocations() {
        return allocationRepository.findAll();
    }

    public long countActive() {
        return allocationRepository.findByStatus(Allocation.AllocationStatus.ACTIVE).size();
    }

    @Transactional
    public String allocate(Student student, Room room) {
        // Check if student already has an active allocation
        if (allocationRepository.existsByStudentAndStatus(student, Allocation.AllocationStatus.ACTIVE)) {
            return "Student already has an active room allocation.";
        }
        // Check room is not under maintenance
        if (room.getStatus() == Room.RoomStatus.MAINTENANCE) {
            return "Room is under maintenance.";
        }
        // Check room has space
        long occupied = allocationRepository.countByRoomAndStatus(room, Allocation.AllocationStatus.ACTIVE);
        if (occupied >= room.getType().getCapacity()) {
            return "Room is fully occupied.";
        }

        Allocation allocation = new Allocation();
        allocation.setStudent(student);
        allocation.setRoom(room);
        allocation.setAllocationDate(LocalDate.now());
        allocation.setStatus(Allocation.AllocationStatus.ACTIVE);
        allocationRepository.save(allocation);

        // Update room status if now full
        long newOccupied = occupied + 1;
        if (newOccupied >= room.getType().getCapacity()) {
            room.setStatus(Room.RoomStatus.OCCUPIED);
            roomRepository.save(room);
        }
        return null; // null = success
    }

    @Transactional
    public void vacate(Long allocationId) {
        Optional<Allocation> opt = allocationRepository.findById(allocationId);
        if (opt.isEmpty()) return;

        Allocation allocation = opt.get();
        allocation.setStatus(Allocation.AllocationStatus.VACATED);
        allocation.setVacatingDate(LocalDate.now());
        allocationRepository.save(allocation);

        // Free up the room
        Room room = allocation.getRoom();
        if (room.getStatus() == Room.RoomStatus.OCCUPIED) {
            room.setStatus(Room.RoomStatus.AVAILABLE);
            roomRepository.save(room);
        }
    }
}
