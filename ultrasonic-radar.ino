#include <Servo.h>

Servo radarServo;

#define trigPin 10
#define echoPin 11

int pos = 90;
int direction = -1;

unsigned long previousMillis = 0;
int speedDelay = 75;   // smaller = faster, bigger = slower


void setup() {

  radarServo.attach(9);

  pinMode(trigPin, OUTPUT);
  pinMode(echoPin, INPUT);

  radarServo.write(90);
  delay(500);

  Serial.begin(9600);
}


void loop() {

  // Smooth servo movement
  unsigned long currentMillis = millis();

  if (currentMillis - previousMillis >= speedDelay) {

    previousMillis = currentMillis;

    pos += direction;

    radarServo.write(pos);


    // Reached 0 degrees
    if (pos <= 10) {
      direction = 1;

    }


    // Reached 180 degrees
    if (pos >= 170) {
      direction = -1;

    }

  }


  // Ultrasonic detection
  int distance = getDistance();


  // Send angle and distance to Processing
  Serial.print(pos);
  Serial.print(",");
  Serial.println(distance);

}



int getDistance(){

  digitalWrite(trigPin, LOW);
  delayMicroseconds(2);

  digitalWrite(trigPin, HIGH);
  delayMicroseconds(10);

  digitalWrite(trigPin, LOW);


  long duration = pulseIn(echoPin, HIGH, 30000);


  int distance = duration * 0.034 / 2;


  if(distance == 0){
    distance = 400;
  }


  return distance;

}