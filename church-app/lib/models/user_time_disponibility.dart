class UserTimeDisponibility {
  final String user;
  final DateTime day;
  final String timeStart;
  final String timeEnd;

  UserTimeDisponibility({required this.user,required this.day,required this.timeStart,required this.timeEnd});

  String timeIntervalToShow (){
    return '$timeStart à $timeEnd';
  }
}