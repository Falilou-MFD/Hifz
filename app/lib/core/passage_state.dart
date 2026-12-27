class PassageStates {
  static const String nouveau = 'nouveau';
  static const String enApprentissage = 'en apprentissage';
  static const String aConsolider = 'à consolider';
  static const String consolide = 'consolidé';
  static const String enRevision = 'en révision';

  static const List<String> all = [
    nouveau,
    enApprentissage,
    aConsolider,
    consolide,
    enRevision,
  ];
}

class PassageTransitions {
  static const Map<String, Set<String>> allowed = {
    PassageStates.nouveau: {PassageStates.enApprentissage},
    PassageStates.enApprentissage: {
      PassageStates.consolide,
      PassageStates.aConsolider,
    },
    PassageStates.aConsolider: {
      PassageStates.consolide,
      PassageStates.enApprentissage,
    },
    PassageStates.consolide: {
      PassageStates.enRevision,
      PassageStates.aConsolider,
    },
    PassageStates.enRevision: {
      PassageStates.enRevision,
      PassageStates.aConsolider,
    },
  };

  static bool canTransition(String from, String to) =>
      allowed[from]?.contains(to) ?? false;
}
