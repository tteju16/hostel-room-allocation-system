package com.hostel;

import com.hostel.model.Room;
import com.hostel.model.Student;
import com.hostel.repository.RoomRepository;
import com.hostel.repository.StudentRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataLoader implements CommandLineRunner {

    private final RoomRepository roomRepository;
    private final StudentRepository studentRepository;

    public DataLoader(RoomRepository roomRepository, StudentRepository studentRepository) {
        this.roomRepository = roomRepository;
        this.studentRepository = studentRepository;
    }

    @Override
    public void run(String... args) {
        // Seed rooms
        addRoom("101", Room.RoomType.SINGLE, 1);
        addRoom("102", Room.RoomType.SINGLE, 1);
        addRoom("201", Room.RoomType.DOUBLE, 2);
        addRoom("202", Room.RoomType.DOUBLE, 2);
        addRoom("301", Room.RoomType.TRIPLE, 3);
        addRoom("302", Room.RoomType.TRIPLE, 3);
        addRoom("103", Room.RoomType.SINGLE, 1, Room.RoomStatus.MAINTENANCE);

        // Seed students
        addStudent("STU001", "Alice Johnson", "alice@example.com", "9876543210", Student.Gender.FEMALE);
        addStudent("STU002", "Bob Smith", "bob@example.com", "9876543211", Student.Gender.MALE);
        addStudent("STU003", "Carol White", "carol@example.com", "9876543212", Student.Gender.FEMALE);
        addStudent("STU004", "David Brown", "david@example.com", "9876543213", Student.Gender.MALE);
    }

    private void addRoom(String number, Room.RoomType type, int floor) {
        addRoom(number, type, floor, Room.RoomStatus.AVAILABLE);
    }

    private void addRoom(String number, Room.RoomType type, int floor, Room.RoomStatus status) {
        Room room = new Room();
        room.setRoomNumber(number);
        room.setType(type);
        room.setFloor(floor);
        room.setStatus(status);
        roomRepository.save(room);
    }

    private void addStudent(String studentId, String name, String email, String phone, Student.Gender gender) {
        Student s = new Student();
        s.setStudentId(studentId);
        s.setName(name);
        s.setEmail(email);
        s.setPhone(phone);
        s.setGender(gender);
        studentRepository.save(s);
    }
}
