Lap[] laps = new Lap[100];

int count = 0;
int recorded = 0;

float fastest;
float slowest;
float average;

void setup() {
  size(840, 720);

  Table data = loadTable("f1_silverstone_100_laps.csv", "header");

  if (data != null) {
    for (TableRow row : data.rows()) {
      if (count < laps.length) {

        boolean original = row.getString("data_origin").equals("original");

        if (original) {
          recorded++;
        }

        laps[count] = new Lap(
          count + 1,
          row.getFloat("lap_seconds"),
          original
        );

        count++;
      }
    }
  }

  if (count > 0) {
    fastest = laps[0].time;
    slowest = laps[0].time;

    for (int i = 0; i < count; i++) {
      if (laps[i].time < fastest) {
        fastest = laps[i].time;
      }

      if (laps[i].time > slowest) {
        slowest = laps[i].time;
      }
    }

    average = calculateAverage();
  }

  noLoop();
}


float calculateAverage() {
  float total = 0;

  for (int i = 0; i < count; i++) {
    total += laps[i].time;
  }

  return total / count;
}


void draw() {
  background(22, 25, 31);
  scale(0.8);

  fill(245);
  textSize(32);
  text("SILVERSTONE / 100 LAPS", 30, 48);

  textSize(16);
  text("F1 26 Time Trial | " + count + "/100 displayed | "
    + recorded + " recorded | "
    + (count - recorded) + " synthetic", 30, 78);


  if (count > 0) {
    text("Fastest (all): " + nf(fastest, 0, 3)
      + " s", 30, 112);

    text("Average (all): " + nf(average, 0, 3)
      + " s", 365, 112);

    text("Slowest (all): " + nf(slowest, 0, 3)
      + " s", 700, 112);
  }


  for (int i = 0; i < laps.length; i++) {

    int x = 30 + (i % 10) * 99;
    int y = 145 + (i / 10) * 66;

    if (i < count) {
      laps[i].display(x, y);
    } else {
      noFill();
      stroke(65);
      rect(x, y, 91, 58, 5);

      fill(150);
      textSize(12);
      text(i + 1, x + 7, y + 15);
    }
  }

 
  noStroke();
  textSize(14);

  fill(180, 100, 255);
  text("Purple: Fastest lap", 30, 833);

  fill(70, 210, 130);
  text("Green: Faster than or equal to average", 205, 833);

  fill(255, 195, 70);
  text("Yellow: Slower than average", 530, 833);

  fill(180);
  text("Longer stripe = faster lap | Empty box = not yet recorded | Times in seconds | * = synthetic",
    30, 865);
}


class Lap {

  int number;
  float time;
  boolean original;

  Lap(int n, float t, boolean isOriginal) {
    number = n;
    time = t;
    original = isOriginal;
  }

  void display(int x, int y) {

    noStroke();

    fill(38, 42, 50);
    rect(x, y, 91, 58, 5);

    fill(245);
    textSize(12);

    if (original) {
      text(number, x + 7, y + 15);
    } else {
      text(number + " *", x + 7, y + 15);
    }

    text(nf(time, 0, 3), x + 7, y + 32);

    if (time == fastest) {
      fill(180, 100, 255);

    } else if (time <= average) {
      fill(70, 210, 130);

    } else {
      fill(255, 195, 70);
    }

    float barLength = 77;

    if (slowest > fastest) {
      barLength = map(time, fastest, slowest, 77, 10);
    }

    rect(x + 7, y + 42, barLength, 8, 3);
  }
}
