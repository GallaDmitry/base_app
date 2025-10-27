extension ExceptionX on Exception {
  String get onlyErrorMessage {
    final String message = toString();
    final int index = message.indexOf(':');
    return message.substring(index + 1).trim();
  }

  String get httpErrorMessage {
    if (toString().contains('401')) {
      return 'Non autorizzato';
    } else if (toString().contains('403')) {
      return 'Accesso negato';
    } else if (toString().contains('404')) {
      return 'Risorsa non trovata';
    } else if (toString().contains('500')) {
      return 'Errore interno del server';
    } else {
      return onlyErrorMessage;
    }
  }
}