class AppConstants {
  static const String baseUrl = 'https://eco-snap-delta.vercel.app/api';

  // Auth Endpoints
  static const String register = '$baseUrl/users/register';
  static const String login = '$baseUrl/users/login';


  // Waste Endpoints
  static const String wasteRequest = '$baseUrl/waste/request';
  static const String wasteRequests = '$baseUrl/waste/requests';
  static const String wasteHistory = '$baseUrl/users'; // + /{userId}/history

  // Donation Endpoints
  static const String donationRequest = '$baseUrl/donations';
  static const String assignDonation = '$baseUrl/donations/assign';
  static const String claimDonation = '$baseUrl/donations'; // + /{id}/claim

  // Tasks Endpoints (Worker)
  static const String assignTask = '$baseUrl/tasks/bulk';
  static const String viewTasks = '$baseUrl/tasks';
  static const String employeeTasks = '$baseUrl/tasks/employee'; // + /{employeeId}
  static const String updateTaskStatus = '$baseUrl/tasks'; // + /{taskId}

  // Payment Endpoints
  static const String makePayment = '$baseUrl/payments';
  static const String paymentStatus = '$baseUrl/payments/user'; // + /{userId} (GET)

  // Complaint Endpoints
  static const String userComplaint = '$baseUrl/complaints/user';
  static const String employeeComplaint = '$baseUrl/complaints/employee';
  
  // User Endpoints
  static const String userProfile = '$baseUrl/users'; // + /{id}
  static const String userQrCode = '$baseUrl/users'; // + /{id}/qrcode
  static const String employees = '$baseUrl/users/employees';
}
