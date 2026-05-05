CREATE DATABASE bai1;
USE bai1;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Full_Name VARCHAR(100) NOT NULL,
    Age INT NOT NULL,
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255)
);



INSERT INTO Patients (Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES 
('Nguyễn Văn A', 30, 101, 'Negative', 'None'),
('Trần Thị B', 45, 102, 'Positive', 'Anxiety'),
('Lê Văn C', 20, 105, 'Negative', 'Depression');



-- Tạo View ẩn các cột nhạy cảm và thiết lập kiểm tra điều kiện tuổi
CREATE VIEW Reception_Patient_View AS
SELECT Patient_ID, Full_Name, Age, Room_Number
FROM Patients
WHERE Age > 0
WITH CHECK OPTION;

-- Truy vấn dữ liệu thông qua View
SELECT * FROM Reception_Patient_View;

