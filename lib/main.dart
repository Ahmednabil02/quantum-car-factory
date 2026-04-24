abstract class Engine {
  int speed = 0;

  void increase() {
    speed++;
  }

  void decrease() {
    if (speed > 0) speed--;
  }

  void advise(int carSpeed);

  void start();
  void stop();

  void syncTo(int target) {
    while (speed < target) {
      increase();
    }
    while (speed > target) {
      decrease();
    }
  }
}

class GasolineEngine extends Engine {
  @override
  void start() {
    print("Gas engine started");
  }

  @override
  void stop() {
    syncTo(0);
    print("Gas engine stopped");
  }

  @override
  void advise(int carSpeed) {
    syncTo(carSpeed);
    print("Gas engine speed = $speed");
  }
}

class ElectronicEngine extends Engine {
  @override
  void start() {
    print("Electric engine started");
  }

  @override
  void stop() {
    syncTo(0);
    print("Electric engine stopped");
  }

  @override
  void advise(int carSpeed) {
    syncTo(carSpeed);
    print("Electric engine speed = $speed");
  }
}

class MixedHybridEngine extends Engine {
  GasolineEngine gas = GasolineEngine();
  ElectronicEngine electric = ElectronicEngine();

  int threshold = 50;
  bool usingElectric = true;

  @override
  void start() {
    usingElectric = true;
    electric.start();
    print("Hybrid using Electric");
  }

  @override
  void stop() {
    gas.stop();
    electric.stop();
    speed = 0;
    print("Hybrid stopped");
  }

  @override
  void advise(int carSpeed) {
    if (carSpeed < threshold) {
      if (!usingElectric) {
        gas.stop();
        electric.start();
        usingElectric = true;
        print("Switch to Electric");
      }
      electric.advise(carSpeed);
    } else {
      if (usingElectric) {
        electric.stop();
        gas.start();
        usingElectric = false;
        print("Switch to Gas");
      }
      gas.advise(carSpeed);
    }

    speed = carSpeed;
    print("Hybrid speed = $speed");
  }
}

class Car {
  Engine engine;
  int speed = 0;
  bool running = false;

  int maxSpeed = 200;
  int step = 20;

  Car(this.engine);

  void setEngine(Engine e) {
    engine = e;
    print("Engine changed");
  }

  void start() {
    if (running) return;

    speed = 0;
    running = true;
    engine.start();
    print("Car started");
  }

  void stop() {
    if (!running) return;

    if (speed != 0) {
      print("Stop car after speed = 0");
      return;
    }

    running = false;
    engine.stop();
    print("Car stopped");
  }

  void accelerate() {
    if (!running) return;
    if (speed >= maxSpeed) return;

    speed += step;
    engine.advise(speed);
    print("Car speed = $speed");
  }

  void brake() {
    if (!running) return;
    if (speed <= 0) return;

    speed -= step;
    engine.advise(speed);
    print("Car speed = $speed");
  }
}

enum EngineType { gas, electric, hybrid }

class CarFactory {
  static Engine createEngine(EngineType type) {
    if (type == EngineType.gas) {
      return GasolineEngine();
    } else if (type == EngineType.electric) {
      return ElectronicEngine();
    } else {
      return MixedHybridEngine();
    }
  }

  static Car createCar(EngineType type) {
    return Car(createEngine(type));
  }

  static void replaceEngine(Car car, EngineType type) {
    car.setEngine(createEngine(type));
  }
}

void main() {
  Car car = CarFactory.createCar(EngineType.hybrid);

  car.start();
  car.accelerate();
  car.accelerate();
  car.accelerate();
  car.brake();
  car.brake();
  car.brake();
  car.stop();
}