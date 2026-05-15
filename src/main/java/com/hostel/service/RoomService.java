package com.hostel.service;

import com.hostel.model.Allocation;
import com.hostel.model.Room;
import com.hostel.repository.AllocationRepository;
import com.hostel.repository.RoomRepository;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class RoomService {

    private final RoomRepository roomRepository;
    private final AllocationRepository allocationRepository;

    public RoomService(RoomRepository roomRepository, AllocationRepository allocationRepository) {
        this.roomRepository = roomRepository;
        this.allocationRepository = allocationRepository;
    }

    public List<Room> getAllRooms() {
        return roomRepository.findAll();
    }

    public Optional<Room> getRoomById(Long id) {
        return roomRepository.findById(id);
    }

    public Room saveRoom(Room room) {
        return roomRepository.save(room);
    }

    public void deleteRoom(Long id) {
        roomRepository.deleteById(id);
    }

    public List<Room> getAvailableRooms() {
        return roomRepository.findByStatus(Room.RoomStatus.AVAILABLE);
    }

    public long countByStatus(Room.RoomStatus status) {
        return roomRepository.findByStatus(status).size();
    }

    public long countAll() {
        return roomRepository.count();
    }

    /** Returns the number of occupied beds in a room */
    public long getOccupiedCount(Room room) {
        return allocationRepository.countByRoomAndStatus(room, Allocation.AllocationStatus.ACTIVE);
    }
}
