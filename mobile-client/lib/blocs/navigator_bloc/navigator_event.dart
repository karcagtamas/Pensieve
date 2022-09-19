part of 'navigator_bloc.dart';

abstract class NavigatorEvent extends Equatable {
  const NavigatorEvent();
}

class InitialEvent extends NavigatorEvent {
  @override
  List<Object?> get props => [];

  @override
  String toString() {
    return "InitialEvent";
  }
}

class NavigateToMainEvent extends NavigatorEvent {
  final RouteKey route;

  const NavigateToMainEvent({this.route = RouteKey.Dashboard});

  @override
  List<Object?> get props => [route];

  @override
  String toString() {
    return "NavigateToMainEvent: {$route}";
  }
}

class NavigateToLoginEvent extends NavigatorEvent {
  @override
  List<Object?> get props => [];

  @override
  String toString() {
    return "NavigateToLoginEvent";
  }
}

class NavigateToRegisterEvent extends NavigatorEvent {
  @override
  List<Object?> get props => [];

  @override
  String toString() {
    return "NavigateToRegisterEvent";
  }
}

class NavigateToNotFoundEvent extends NavigatorEvent {
  @override
  List<Object?> get props => [];

  @override
  String toString() {
    return "NavigateToNotFoundEvent";
  }
}

class NavigateToLandingEvent extends NavigatorEvent {
  @override
  List<Object?> get props => [];

  @override
  String toString() {
    return "NavigateToLandingEvent";
  }
}

class NavigateToMemoryEvent extends NavigatorEvent {
  final int memory;

  const NavigateToMemoryEvent(this.memory);

  @override
  List<Object?> get props => [memory];

  @override
  String toString() {
    return "NavigateToMemoryEvent: {$memory}";
  }
}

class NavigatorPop extends NavigatorEvent {
  @override
  List<Object?> get props => [];

  @override
  String toString() {
    return "NavigatorPop";
  }
}

class NavigateToViewerEvent extends NavigatorEvent {
  final ViewerInput input;

  const NavigateToViewerEvent(this.input);

  @override
  List<Object?> get props => [input];

  @override
  String toString() {
    return "NavigateToViewerEvent: {$input}";
  }
}

class NavigateToMemoryMakerEvent extends NavigatorEvent {
  final int timelineId;
  final Function() afterAction;

  const NavigateToMemoryMakerEvent(
    this.timelineId,
    this.afterAction,
  );

  @override
  List<Object?> get props => [timelineId, afterAction];

  @override
  String toString() {
    return "NavigateToMemoryMakerEvent";
  }
}
