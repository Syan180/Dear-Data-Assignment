Table table; // holds all rows in csv file
float kcalPerStep = 0.04; // estimate how many calories per step lost

void setup() {
  size(1000, 600); // x = 1000, y = 600
  table = loadTable("steps.csv", "header"); // load my steps file into the table
}

float estimateCalories(int steps) { // method using steps as parameter
  return steps * kcalPerStep; // steps times 0.04 and returns value
}

void draw() {
  background(255); // white bg

  int n = table.getRowCount(); // days counted from file

  int maxSteps = 0;
  for (int i = 0; i < n; i = i + 1) { // go through each day one by one
    int s = table.getRow(i).getInt("steps"); // retreives steps
    if (s > maxSteps) {
      maxSteps = s; // stores as new biggest day
    }
  }

  float left = 60; // bar chart from left side
  float right = width - 30; // right side
  float bottom = height - 60; // bottom
  float top = 80; // highest point
  float barWidth = (right - left) / n; // width

  int hovered = -1; // no bar == no stpes
  if (mouseX >= left && mouseX < right && mouseY >= top && mouseY <= bottom) { // mouse in chart or not
    hovered = int((mouseX - left) / barWidth); // bar num
  }

  for (int i = 0; i < n; i = i+1) { // go through every day to draw the bars
    int steps = table.getRow(i).getInt("steps"); // steps for day

    float barHeight = map(steps, 0, maxSteps, 0, bottom - top); // map()*
    float x = left + i * barWidth;
    float y = bottom - barHeight;

    if (i == hovered) { // detects whether hovering over bar
      fill(255, 140, 0); // orange
    } else {
      fill(60, 120, 220); // blue
    }
    noStroke();
    rect(x, y, barWidth - 1, barHeight);
  }

  stroke(0);
  line(left, bottom, right, bottom); // bottom line
  line(left, top, left, bottom); // left side

  fill(0);
  textSize(20);
  text("Steps per day (140 days)", left, 40);
  textSize(12);
  text(maxSteps + " steps", 5, top + 5); // biggest steps at top
  text("0", 40, bottom);
  text("13 Jul 2026", left, bottom + 20);
  text("29 Nov 2026", right - 60, bottom + 20);

  float totalSteps = 0;
  for (int i = 0; i < n; i = i +1) {
    totalSteps += table.getRow(i).getInt("steps"); // add to total
  }
  float avgKcal = estimateCalories(int(totalSteps / n)); // calc average
  text("Average: about " + int(avgKcal) + " estimated kcal per day", left, height - 15); // display avg

  if (hovered > 0) {
    drawInfoBox(hovered); // draw box after hovering
  }
}

void drawInfoBox(int i) {
  Day day = new Day(table.getRow(i).getString("date"), table.getRow(i).getInt("steps")); // make Day object from row i
  String date = day.date; // find date
  int steps = day.steps; // find steps
  int kcal = int(day.calories()); // calc calories using Day method

  float boxW = 200;
  float boxH = 75;

  float boxX = constrain(mouseX + 15, 0, width - boxW); // constrain()*
  float boxY = constrain(mouseY + 15, 0, height - boxH); // keeps box within given parameters

  fill(255);
  stroke(0);
  rect(boxX, boxY, boxW, boxH);

  fill(0);
  noStroke();
  textSize(14);
  text("Date: " + date, boxX + 10, boxY + 20);
  text("Steps: " + steps, boxX + 10, boxY + 42);
  text("Est. calories: " + kcal + " kcal", boxX + 10, boxY + 65);
}

class Day {
  String date; // date of the day - field
  int steps; // steps for the day - field

  Day(String date, int steps) { // constructor, sets up a new Day
    this.date = date;
    this.steps = steps;
  }

  float calories() { // calc calories for this day
    return steps * kcalPerStep;
  }
}
