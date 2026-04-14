-- orderId phải là duy nhất, không được để NULL nên dùng PRIMARY KEY, thêm AUTO_INCREMENT để ID tự động tăng.
-- orderDate khi người dùng không nhập thì phải lấy ngày hiện tại làm mặc định. Nếu dùng CURRENT_DATE() thì kiểu dữ liệu phải là DATE, 
-- tương tự dùng CURRENT_TIME() thì kiểu dữ liệu là TIME và CURRENT_TIMESTAMP() thì kiểu dữ liệu là DATETIME.
-- Phải có khóa chính ở bảng cha thì khóa ngoại ở bảng con mới có thể liên kết đến được. Tên khóa ngoại cũng phải giống tên khóa chính.


CREATE DATABASE order_management;
USE order_management;

CREATE TABLE CUSTOMER (
	customerId INT PRIMARY KEY,
    customerName VARCHAR(30)
);

CREATE TABLE ORDERS (
	orderId INT PRIMARY KEY AUTO_INCREMENT,
    orderDate DATETIME DEFAULT(CURRENT_TIMESTAMP()),
    totalPrice DECIMAL(10,2),
    customerId INT,
	FOREIGN KEY (customerId) references CUSTOMER(customerId)
);

ALTER TABLE ORDERS MODIFY customerID INT NOT NULL UNIQUE;

SELECT * FROM CUSTOMER;
SELECT * FROM ORDERS;