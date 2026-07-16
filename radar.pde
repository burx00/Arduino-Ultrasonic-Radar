import processing.serial.*;

Serial myPort;

float angle = 0;
float distance = 0;

ArrayList<PVector> detected = new ArrayList<PVector>();

void setup() {

  size(900, 600);
  
  println(Serial.list());

  // YOUR PORT
  myPort = new Serial(this, "/dev/cu.usbserial-140", 9600);
  myPort.bufferUntil('\n');

  smooth();
}


void draw() {

  background(10);

  translate(width/2, height-80);


  drawRadar();

  drawSweep();

  drawObjects();

  drawText();

}



// ---------------- RADAR GRID ----------------

void drawRadar(){

  stroke(0,255,80);
  strokeWeight(1);
  noFill();


  // circles

  arc(0,0,600,600,PI,TWO_PI);
  arc(0,0,450,450,PI,TWO_PI);
  arc(0,0,300,300,PI,TWO_PI);
  arc(0,0,150,150,PI,TWO_PI);



  // angle lines

  for(int i=0;i<=180;i+=30){

    float a=radians(i);

    float x=300*cos(a);
    float y=-300*sin(a);

    line(0,0,x,y);
  }



  // small ticks

  for(int i=0;i<=180;i+=10){

    float a=radians(i);

    float x=320*cos(a);
    float y=-320*sin(a);

    line(
    330*cos(a),
    -330*sin(a),
    x,
    y
    );

  }

}





// ---------------- SWEEP LINE ----------------

void drawSweep(){

  float a=radians(angle);


  stroke(0,255,80);
  strokeWeight(3);


  line(
  0,
  0,
  300*cos(a),
  -300*sin(a)
  );


  // fading green beam

  for(int i=0;i<20;i++){

    stroke(
    0,
    255,
    100,
    100-i*5
    );


    line(
    0,
    0,
    300*cos(a+radians(i)),
    -300*sin(a+radians(i))
    );

  }

}




// ---------------- OBJECTS ----------------


void drawObjects(){

  for(int i=detected.size()-1;i>=0;i--){

    PVector p=detected.get(i);


    float alpha=map(i,0,detected.size(),255,0);


    stroke(
    255,
    0,
    0,
    alpha
    );

    strokeWeight(5);

    point(
    p.x,
    p.y
    );


  }



  // current detection

  if(distance>0 && distance<100){

    float d=map(distance,0,100,0,300);

    float a=radians(angle);


    float x=d*cos(a);
    float y=-d*sin(a);


    detected.add(
    new PVector(x,y)
    );


    if(detected.size()>150)
      detected.remove(0);

  }

}





// ---------------- TEXT ----------------


void drawText(){

 resetMatrix();


 fill(0,255,80);

 textSize(18);


 text(
 "ULTRASONIC RADAR",
 20,
 30
 );


 text(
 "ANGLE: "+int(angle)+"°",
 20,
 55
 );


 text(
 "DISTANCE: "+int(distance)+" cm",
 20,
 80
 );


 text(
 "PORT: /dev/cu.usbserial-140",
 20,
 105
 );


}





// ---------------- SERIAL ----------------


void serialEvent(Serial p){

 String data=p.readStringUntil('\n');


 if(data!=null){

   data=trim(data);


   String values[]=split(data,',');


   if(values.length==2){

     angle=float(values[0]);
     distance=float(values[1]);

   }

 }

}
