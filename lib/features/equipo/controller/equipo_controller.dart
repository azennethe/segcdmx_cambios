class EquipoController {
  final Map<String, bool> _assigned = {
    'Radio A-01': true,
    'Linterna B-02': false,
    'Botiquín C-03': true,
  };

  Map<String, bool> get assigned => Map.from(_assigned);

  void toggle(String key) {
    _assigned[key] = !(_assigned[key] ?? false);
  }
}
