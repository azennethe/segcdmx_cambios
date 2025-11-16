class TurnoController {
  bool isOnDuty = false;

  void checkIn() {
    isOnDuty = true;
  }

  void checkOut() {
    isOnDuty = false;
  }
}
