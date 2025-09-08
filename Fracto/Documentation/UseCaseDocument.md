# Fracto - Use Case Document

This document outlines the key use cases for the Fracto online doctor appointment booking platform.

## 1. User Authentication

### Use Case: User Registration
**Actor:** User
**Description:** Allows a new user to create an account on the platform.
**Preconditions:** User is not logged in.
**Flow:**
1. User navigates to the registration page.
2. User provides a unique username, password, and confirms password.
3. System validates input (e.g., password strength, unique username).
4. System creates a new user account with 'User' role.
5. System redirects user to login page or logs them in automatically.
**Postconditions:** User account is created and stored in the database.

### Use Case: Admin Registration
**Actor:** Admin
**Description:** Allows a new admin to create an account on the platform.
**Preconditions:** User is not logged in. Admin has a valid invitation code.
**Flow:**
1. Admin navigates to the registration page.
2. Admin provides a unique username, password, confirms password, and an invitation code.
3. System validates input (e.g., password strength, unique username, valid invitation code).
4. System creates a new user account with 'Admin' role.
5. System redirects admin to login page or logs them in automatically.
**Postconditions:** Admin account is created and stored in the database.

### Use Case: User Login
**Actor:** User, Admin
**Description:** Allows an existing user or admin to log into their account.
**Preconditions:** User has an existing account.
**Flow:**
1. User navigates to the login page.
2. User enters their username and password.
3. System authenticates credentials against the database.
4. If successful, system generates a JWT token and redirects user to their respective dashboard (User Dashboard or Admin Dashboard).
5. If unsuccessful, system displays an error message.
**Postconditions:** User is authenticated and has access to platform functionalities based on their role.

### Use Case: User Logout
**Actor:** User, Admin
**Description:** Allows a logged-in user or admin to log out of their account.
**Preconditions:** User is logged in.
**Flow:**
1. User clicks on the logout option.
2. System invalidates the user's session/JWT token.
3. System redirects user to the login page.
**Postconditions:** User is logged out and their session is terminated.

## 2. Doctor Selection and Search

### Use Case: Select City
**Actor:** User
**Description:** Allows the user to specify the city for doctor search from a predefined list.
**Preconditions:** User is logged in. The city dropdown is populated with cities where doctors are registered.
**Flow:**
1. User navigates to the doctor search page.
2. User selects a city from the dropdown.
3. System updates the search criteria.
**Postconditions:** City is set as a search filter.

### Use Case: Select Specialization
**Actor:** User
**Description:** Allows the user to specify the medical specialization for doctor search from a predefined list.
**Preconditions:** User is logged in. The specialization dropdown is populated with specializations that have registered doctors.
**Flow:**
1. User selects a specialization from the dropdown.
2. System updates the search criteria.
**Postconditions:** Specialization is set as a search filter.

### Use Case: Select Appointment Date
**Actor:** User
**Description:** Allows the user to specify the desired date for the appointment.
**Preconditions:** User is logged in. Past dates cannot be selected.
**Flow:**
1. User selects a date from a calendar or date picker.
2. System updates the search criteria.
**Postconditions:** Appointment date is set as a search filter.

### Use Case: View Available Doctors
**Actor:** User
**Description:** Displays a list of doctors based on selected criteria (city, specialization, date, min rating).
**Preconditions:** User has selected at least one search criterion. Doctors are considered 'available' if they do not have existing appointments on the selected date.
**Flow:**
1. User initiates a search (e.g., clicks search button or criteria change triggers search).
2. System queries the database for doctors matching the criteria, excluding those with existing appointments on the selected date.
3. System displays a list of doctors, including their name, specialization, city, and rating.
**Postconditions:** A list of available doctors is presented to the user.

### Use Case: Filter Doctors by Ratings
**Actor:** User
**Description:** Allows the user to refine the list of available doctors based on their ratings.
**Preconditions:** A list of available doctors is displayed.
**Flow:**
1. User selects a minimum rating threshold (e.g., 4 stars and above).
2. System filters the currently displayed doctors to show only those meeting the rating criteria.
**Postconditions:** The displayed doctor list is filtered by rating.

## 3. Appointment Management

### Use Case: Select Doctor
**Actor:** User
**Description:** Allows the user to choose a specific doctor from the search results to view their time slots.
**Preconditions:** A list of available doctors is displayed.
**Flow:**
1. User clicks on a specific doctor from the list.
2. System navigates to the doctor's profile or appointment booking page.
**Postconditions:** The selected doctor's details are loaded for appointment booking.

### Use Case: View Available Time Slots
**Actor:** User
**Description:** Displays the available time slots for a selected doctor on a specific date.
**Preconditions:** A doctor and an appointment date have been selected.
**Flow:**
1. System queries the database for existing appointments for the selected doctor on the chosen date.
2. System calculates and displays available time slots.
**Postconditions:** A list of available time slots for the doctor is presented.

### Use Case: Book Appointment
**Actor:** User
**Description:** Allows the user to book an appointment with a selected doctor at an available time slot.
**Preconditions:** User has selected a doctor, date, and an available time slot.
**Flow:**
1. User confirms the selected time slot.
2. System creates a new appointment record in the database with 'Booked' status.
3. System sends a confirmation message to the user.
4. (Optional) System sends a real-time notification to the user and/or admin.
**Postconditions:** Appointment is booked, and confirmation is provided.

### Use Case: Cancel Appointment
**Actor:** User, Admin
**Description:** Allows a user to cancel their own existing appointment, or an admin to cancel any existing appointment.
**Preconditions:** An appointment exists and is not yet completed.
**Flow:**
1. User/Admin navigates to their appointments list.
2. User/Admin selects an appointment to cancel.
3. User/Admin confirms cancellation.
4. System updates the appointment status to 'Cancelled' in the database.
5. System sends a cancellation confirmation/notification.
**Postconditions:** Appointment is cancelled, and its status is updated.

## 4. Admin Functionalities

### Use Case: Manage Users (CRUD)
**Actor:** Admin
**Description:** Allows the admin to create, read, update, and delete user records.
**Preconditions:** Admin is logged in.
**Flow:**
1. Admin navigates to the user management section.
2. Admin can:
    - Create: Add new user details (username, password, role, invitation code for admin role).
    - Read: View a list of all users and their details.
    - Update: Modify existing user details (username, role, password).
    - Delete: Remove a user record.
3. System performs the requested operation and updates the database.
**Postconditions:** User records are managed as per admin's actions.

### Use Case: Manage Doctors (CRUD)
**Actor:** Admin
**Description:** Allows the admin to create, read, update, and delete doctor records.
**Preconditions:** Admin is logged in.
**Flow:**
1. Admin navigates to the doctor management section.
2. Admin can:
    - Create: Add new doctor details (name, specialization, city, initial rating).
    - Read: View a list of all doctors and their details.
    - Update: Modify existing doctor details.
    - Delete: Remove a doctor record.
3. System performs the requested operation and updates the database.
**Postconditions:** Doctor records are managed as per admin's actions.

### Use Case: Manage Specializations (CRUD)
**Actor:** Admin
**Description:** Allows the admin to create, read, update, and delete medical specialization records.
**Preconditions:** Admin is logged in.
**Flow:**
1. Admin navigates to the specialization management section.
2. Admin can:
    - Create: Add new specialization name.
    - Read: View a list of all specializations.
    - Update: Modify existing specialization name.
    - Delete: Remove a specialization.
3. System performs the requested operation and updates the database.
**Postconditions:** Specialization records are managed as per admin's actions.

### Use Case: Admin Send Confirmation (Not Implemented)
**Actor:** Admin
**Description:** (Future Feature) Allows the admin to manually send confirmation messages for appointments.
**Preconditions:** Admin is logged in, an appointment exists.
**Flow:**
1. Admin navigates to the appointment management section.
2. Admin selects an appointment.
3. Admin triggers a 'send confirmation' action.
4. System sends a confirmation message/notification.
**Postconditions:** Confirmation message is sent for the selected appointment.

## 5. Ratings and Reviews

### Use Case: Rate Doctor
**Actor:** User
**Description:** Allows a user to provide a rating for a doctor after an appointment.
**Preconditions:** User has completed an appointment with a doctor.
**Flow:**
1. User navigates to their past appointments or a rating section.
2. User selects a doctor to rate.
3. User provides a rating (e.g., 1-5 stars).
4. System records the rating in the database.
5. System updates the doctor's overall average rating.
**Postconditions:** Doctor's rating is recorded and updated.