//Global variabel, gemmer skrifttype, så alt er samme skrifttype
PFont myFont;

//Klasse til de forskellige lande
class Country {
  String name;
  PImage flag;

//Landenavne laves til små bogst. så billedfilen kan findes. Billedfiler
//er tilrettet, så de starter med småt
//Loadimage henter flagbillederne ind
  Country (String name) {
    this.name = name;
    String filnavn = name.toLowerCase().replace(" ", "_") + ".png";
    flag = loadImage(filnavn);
  }

//Her laves det hvide rektangel
  void draw (int x, int y, int w, int h) {
    fill(255);
    noStroke();
    rect(x, y, w, h);

//Flag tegnes til venstre
    if (flag !=null) {
      image(flag, x, y, 90, h);
    }

//Og her kommer landets navn, sort skrift, venstrejusteret
    fill(0);
    textAlign(LEFT, CENTER);
    text(name, x+110, y+h/2);
  }
}

//Klasse med grupperne, de forskellige gruppefarver som variabler
class Group {
  String name;
  color groupColor;
  Country[] countries; //array med lande

  //Konstruktør - bruger this. for at gemme værdi, der blev sendt ind i name
  Group(String name, color groupColor, String[] countryName) {
    this.name = name;
    this.groupColor = groupColor;
    countries = new Country[countryName.length];
    for (int i = 0; i <countryName.length; i++) {
      countries[i] = new Country(countryName[i]);
    }
  }
//OVerskrifter, sat til centreret. Sættes til str 20 for overskrifter
//og tilbage til 16 for landenavnene
  void draw (int x, int y, int side) {
    fill(groupColor);
    textAlign(CENTER, TOP);
    textSize(20);
    text(name, x+190, y);
    textSize(16);

//Loop der sætter hver boks-str, med mellemrum på 40 px og højde 35px
//countries[i] lader hvert Country-objekt tegne sig selv på
//pos, x, ypos med størrelse 380,35)
    for (int i=0; i < countries.length; i++) {
      int ypos = y + 35 + i*40;
      countries[i].draw(x, ypos, 380, 35);
      
//Her tegnes den farvede markør til højre og skyggen efter flaget    
//side==0 afgør om det er venstre(0) eller højre. 
      if (side == 0) {
        fill(groupColor);
        rect(x+370, ypos, 10, 35);
        shadowRect(x+90, ypos, 5, 35);      
    }else{
        fill(groupColor);
        rect(x+380, ypos, 10, 35);
        shadowRect(x+90, ypos, 5, 35);
      }
    }
  }
}

Group[] groups;

//Canvas-størrelse, skrifttype, skriftstr. defineres
//De fire grupper oprettes med navn, farve og lande
void setup() {
  size(800, 400);
  myFont = createFont("Arial Bold", 16);
  textFont (myFont);
  textSize(16);

  groups = new Group[] {
    new Group("GROUP A", #27E3F2, new String[] { "RUSSIA", "SAUDI ARABIA", "EGYPT", "URUGUAY" }),
    new Group("GROUP B", #E1F227, new String[] { "PORTUGAL", "SPAIN", "MOROCCO", "IRAN" }),
    new Group("GROUP C", #27E3F2, new String[] { "FRANCE", "AUSTRALIA", "PERU", "DENMARK" }),
    new Group("GROUP D", #E1F227, new String[] { "ARGENTINA", "ICELAND", "CROATIA", "NIGERIA" })
  };
}

//Her defineres skyggens størrelse og udseende
void shadowRect(int x, int y, int w, int h) {
  fill(0, 0, 0, 50);
  noStroke();
  rect(x, y, w, h);
}

//Baggrund på canvas, den hvide midterlinie tegnes
void draw() {
  background (#1A2C5D);
  stroke (255);
  strokeWeight(4);
  line ((width/2), height, 400, 0);
  
  //De fire grupper placeres i et grid, to kolonner, to rækker
  //[0]+[1] er venstre kolonne, start hhv y=10 og y=210
  //[2]+[3] er højre
  //Hard-coded men jeg syntes det er mere overskueligt
  groups[0].draw(10, 10, 0);
  groups[1].draw(10, 210, 0);
  groups[2].draw(410, 10, 1);
  groups[3].draw(410, 210, 1);
}
