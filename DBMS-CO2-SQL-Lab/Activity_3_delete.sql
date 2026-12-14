#Delete a registration using RegistrationID
DELETE FROM Registrations
WHERE RegistrationID = 310;

SELECT * FROM Registrations
WHERE RegistrationID = 310;

#Delete all cancelled registrations
DELETE FROM Registrations
WHERE Status = 'Cancelled';

SELECT * FROM Registrations
WHERE Status = 'Cancelled';

#Delete registrations belonging to a particular programme
DELETE FROM Registrations
WHERE ProgramID = 204;

SELECT * FROM Registrations
WHERE ProgramID = 204;

#Verify all remaining registrations
SELECT * FROM Registrations;

#Attempt to delete a student who has an associated registration
DELETE FROM Students
WHERE StudentID = 101;

SELECT * FROM Registrations
WHERE StudentID = 101;

