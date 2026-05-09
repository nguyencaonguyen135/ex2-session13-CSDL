UPDATE Appointments 
SET status = 'Completed' 
WHERE appointment_id = 104;

DROP TRIGGER IF EXISTS PreventStatusRevert;

DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Kiểm tra trạng thái GỐC (OLD) của bản ghi
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Lỗi: Tuyệt đối không được phép thay đổi trạng thái của những lịch khám đã Completed!';
    END IF;
END //

DELIMITER ;