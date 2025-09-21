
void draw () {
  background (#1A2C5D);
  stroke (255);
  strokeWeight (4);
  line (width/2, height, 400, 0);

  //Overskrift i blå, venstre side
  fill(#27E3F2);
  textAlign(LEFT, TOP);
  textSize(20);
  text("GROUP A", width/5, 10);
  
  //Overskrift i gul, venstre side
  fill(#E1F227);
  textAlign(LEFT, TOP);
  textSize(20);
  text("GROUP A", width/5, 210);
     
//VENSTRE SIDE
  //indsæt hvid rektangel med tekst
  countriesWhiteRect(10, 35, 380, 35, "RUSSIA");
  countriesWhiteRect(10, 75, 380, 35, "SAUDI ARABIA");
  countriesWhiteRect(10, 115, 380, 35, "EGYPT");
  countriesWhiteRect(10, 155, 380, 35, "URUGUAY");
  countriesWhiteRect(10, 235, 380, 35, "PORTUGAL");
  countriesWhiteRect(10, 275, 380, 35, "SPAIN");
  countriesWhiteRect(10, 315, 380, 35, "MOROCCO");
  countriesWhiteRect(10, 355, 380, 35, "IRAN");
  //små blå rektangler for enden
  blueRect (380, 35, 10, 35);
  blueRect (380, 75, 10, 35);
  blueRect (380, 115, 10, 35);
  blueRect (380, 155, 10, 35);
  //små gule rektangler for enden
  yellowRect (380, 235, 10, 35);
  yellowRect (380, 275, 10, 35);
  yellowRect (380, 315, 10, 35);
  yellowRect (380, 355, 10, 35);
  //Skygger som grå, fordijeg ikke kan huske hvordan man laver skygge
  shadowRect (100, 35, 5, 35);
  shadowRect (100, 75, 5, 35);
  shadowRect (100, 115, 5, 35);
  shadowRect (100, 155, 5, 35);
  shadowRect (100, 235, 5, 35);
  shadowRect (100, 275, 5, 35);
  shadowRect (100, 315, 5, 35);
  shadowRect (100, 355, 5, 35);
//HØJRE SIDE
  //indsæt hvid rektangel med tekst
  countriesWhiteRect(410, 35, 380, 35, "FRANCE");
  countriesWhiteRect(410, 75, 380, 35, "AUSTRALIA");
  countriesWhiteRect(410, 115, 380, 35, "PERU");
  countriesWhiteRect(410, 155, 380, 35, "DENMARK");
  countriesWhiteRect(410, 235, 380, 35, "ARGENTINA");
  countriesWhiteRect(410, 275, 380, 35, "ICELAND");
  countriesWhiteRect(410, 315, 380, 35, "CROATIA");
  countriesWhiteRect(410, 355, 380, 35, "NIGERIA");
   //små blå rektangler for enden
  blueRect (780, 35, 10, 35);
  blueRect (780, 75, 10, 35);
  blueRect (780, 115, 10, 35);
  blueRect (780, 155, 10, 35);
  //små gule rektangler for enden
  yellowRect (780, 235, 10, 35);
  yellowRect (780, 275, 10, 35);
  yellowRect (780, 315, 10, 35);
  yellowRect (780, 355, 10, 35);
  //Skygger som grå, fordijeg ikke kan huske hvordan man laver skygge
  shadowRect (500, 35, 5, 35);
  shadowRect (500, 75, 5, 35);
  shadowRect (500, 115, 5, 35);
  shadowRect (500, 155, 5, 35);
  shadowRect (500, 235, 5, 35);
  shadowRect (500, 275, 5, 35);
  shadowRect (500, 315, 5, 35);
  shadowRect (500, 355, 5, 35);
}
