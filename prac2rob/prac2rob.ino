void setup() {
  // put your setup code here, to run once:
  Serial.begin(115200);
}

void loop() {
  float a = analogRead(33);
  Serial.println(a);

  delay(50);
}