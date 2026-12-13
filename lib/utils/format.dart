const List<String> mois = [
  'janvier',
  'février',
  'mars',
  'avril',
  'mai',
  'juin',
  'juillet',
  'août',
  'septembre',
  'octobre',
  'novembre',
  'décembre',
];

String formaterDate(DateTime date) {
  return '${date.day} ${mois[date.month - 1]} ${date.year}';
}

String formaterPeriode(DateTime debut, DateTime fin) {
  if (debut.month == fin.month) {
    return '${debut.day}–${fin.day} ${mois[fin.month - 1]} ${fin.year}';
  }
  return '${debut.day} ${mois[debut.month - 1]} – ${formaterDate(fin)}';
}
