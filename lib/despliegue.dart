void mostrar1(Map<String, String> agenda) {
  print("Mostrar 1");
  agenda.forEach((key, value) {
    print("$key: $value");
  });
}

void mostrar2(Map<String, String> agenda) {
  print("Mostrar 2");
  for (String nombre in agenda.keys) {
    print("$nombre: ${agenda[nombre]}");
  }
}
