void main(List<String> args) {
  Map<String, String> agenda = {
    "Ana": "3000",
    "Felipe": "2000",
    "Cristina": "67",
  };
  agenda["Tania"] = "176";
  agenda.remove("Ana");

  print("Ana: ${agenda["Ana"]}");
  print("Angie: ${agenda["Felipe"]}");
  print("Cristina: ${agenda["Cristina"]}");

  agenda["Thania"] = "666";

  agenda.remove("Ana");

  if (agenda.containsValue("67")) {
    print("Encontrado");
  } else {
    print("No encontrado");
  }
}
