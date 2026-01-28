# Kirana Hub – Online Grocery Shopping System (.NET)

## Project Overview
Kirana Hub is a web-based online grocery shopping system developed using ASP.NET.  
It allows customers to browse grocery products, add items to a cart, place orders, and receive order confirmation.  
The system also provides an admin panel for managing products, users, and orders.

---

## Administrator Access (For Testing)
For testing and demonstration purposes, the following admin credentials can be used:

**Username:** adminkiranahub@gmail.com  
**Password:** @dmin#

> ?? Note: These credentials are for academic/testing use only.

Customers can sign up using their own email address and create a personal password.

---

## Email Configuration Notice
Email credentials used for sending order confirmation emails are **not real** in this repository.

- Placeholder values are used in `Web.config` for security reasons.
- Real email credentials should be configured locally before deployment.
- This approach follows secure coding and version control best practices.

---

## Troubleshooting Guide

### 1. Database Connection Issues
If the application fails to connect to the database:

- Ensure **SQL Server Express / LocalDB** is installed
- Verify that the database file exists inside the `App_Data` folder
- Check the connection string in `Web.config`
- Ensure the database file path is correct

---

### 2. Login Problems
If login fails:

- Verify the entered username and password
- Reset the password if forgotten
- Ensure the user exists in the database

---

### 3. Mobile Display Issues
If the website does not display properly on mobile devices:

- Refresh the page
- Use a modern browser (Chrome, Edge, Firefox)
- Test responsiveness using **Chrome Developer Tools**
- Ensure responsive design styles are applied

---

## Technologies Used
- ASP.NET Web Forms
- C#
- SQL Server (LocalDB)
- HTML, CSS, JavaScript
- SMTP (Email Notifications)

---

## Security Note
Sensitive information such as email credentials is replaced with placeholder values in the public repository to prevent misuse and maintain security.
