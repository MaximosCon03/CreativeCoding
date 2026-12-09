
class Events {
  
  float bull;
  
  Events() {
    bull = 1.0; 
  }
  
    // Load and count the events
  int dataHandling(boolean Mun) {

    String[] IntEvents = loadStrings("InterestingEvents.txt");
    String[] MunEvents = loadStrings("MundaneEvents.txt");

    int intCount = 0;
    int munCount = 0;

    if (IntEvents != null) {
      intCount = IntEvents.length;
    }

    if (MunEvents != null) {
      munCount = MunEvents.length;
    }

    println("Interesting events: " + intCount);
    println("Mundane events: " + munCount);
    println("Total events: " + (intCount + munCount));

    if (Mun == true) {
      return munCount;
    } else {
      return intCount;
    }
  }

  // Load the descriptions for each event
  String[] FiguredataHandling(boolean Mun) {

    String[] IntFigures = loadStrings("IntDescript.txt");
    String[] MunFigures = loadStrings("MunDescript.txt");

    if (Mun == true) {
      return MunFigures;
    } else {
      return IntFigures;
    }
  }
  
    // Load the descriptions for each event
  String[] eventLoad(boolean Mun) {

    String[] IntEvents = loadStrings("InterestingEvents.txt");
    String[] MunEvents = loadStrings("MundaneEvents.txt");

    if (Mun == true) {
      return IntEvents;
    } else {
      return MunEvents;
    }
  }
}
