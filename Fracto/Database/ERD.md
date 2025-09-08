```mermaid
erDiagram
    Users ||--o{ Appointments : has
    Doctors ||--o{ Appointments : has
    Doctors ||--o{ Ratings : has
    Users ||--o{ Ratings : gives
    Specializations ||--o{ Doctors : has

    Users {
        int UserId PK
        string Username
        string Password
        string Role
    }

    Doctors {
        int DoctorId PK
        string Name
        int SpecializationId FK
        string City
        decimal Rating
    }

    Specializations {
        int SpecializationId PK
        string SpecializationName
    }

    Appointments {
        int AppointmentId PK
        int UserId FK
        int DoctorId FK
        date AppointmentDate
        string TimeSlot
        string Status
    }

    Ratings {
        int RatingId PK
        int DoctorId FK
        int UserId FK
        int Rating
    }
```