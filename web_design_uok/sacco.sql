CREATE DATABASE sacco CHARACTER SET utf8mb4;
USE sacco;

CREATE TABLE members (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  full_name   VARCHAR(100) NOT NULL,
  national_id CHAR(16) NOT NULL UNIQUE,
  phone       CHAR(10) NOT NULL,
  district    VARCHAR(30) NOT NULL,
  gender      CHAR(1) NOT NULL,
  joined_on   DATE NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE deposits (
  id           INT AUTO_INCREMENT PRIMARY KEY,
  member_id    INT NOT NULL,
  amount       INT NOT NULL,
  deposited_on DATE NOT NULL,
  note         VARCHAR(100) NULL,
  FOREIGN KEY (member_id) REFERENCES members (id)
);

CREATE TABLE loans (
  id        INT AUTO_INCREMENT PRIMARY KEY,
  member_id INT NOT NULL,
  amount    INT NOT NULL,
  rate      DECIMAL(4,1) NOT NULL,
  months    INT NOT NULL,
  purpose   VARCHAR(100) NOT NULL,
  issued_on DATE NOT NULL,
  FOREIGN KEY (member_id) REFERENCES members (id)
);

CREATE TABLE repayments (
  id      INT AUTO_INCREMENT PRIMARY KEY,
  loan_id INT NOT NULL,
  amount  INT NOT NULL,
  paid_on DATE NOT NULL,
  FOREIGN KEY (loan_id) REFERENCES loans (id)
);
