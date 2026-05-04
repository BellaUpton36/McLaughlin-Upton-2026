setTool("multipoint");

run("RGB Stack");
run("Reverse");

waitForUser("Click the center point for each patch you intend to measure");

function circle_selection(){
getRawStatistics(count, mean, min, max, std);
return mean/255;
}

getSelectionCoordinates(xCoordinates, yCoordinates);

for(i=0; i<lengthOf(xCoordinates); i++) {
    setResult("X", i, xCoordinates[i]);
    setResult("Y", i, yCoordinates[i]);
    updateResults();
}

len=100;
n=25

title1 = getTitle;
title2 = "["+title1+"]";
f=title2;
run("New... ", "name="+title2+" type=Table");
print(f,"\\Headings: image\t U\t B\t G\t");

U=newArray(n);
B=newArray(n);
G=newArray(n);

//check size of the measurement area
approve = "N";
while (approve == "N") {
 len = getNumber("Enter circle diameter (100 recommended \n for standard 50 recommended for birds):", len);
x=getResult("X",1);
y=getResult("Y",1);
makeOval(x - len / 2, y - len / 2, len, len);
 approve = getString("Does this selection look OK? Y or N", "Y");
}

for(i=0; i<lengthOf(xCoordinates); i++) {
x=getResult("X",i);
y=getResult("Y",i);
makeOval(x - len / 2, y - len / 2, len, len);
	setSlice(1);
	U[i] = circle_selection();
	setSlice(2);
	B[i] = circle_selection();
	setSlice(3);
	G[i] = circle_selection();
print(f,title2+"\t"+U[i]+"\t"+B[i]+"\t"+G[i]); 
run("Add Selection...");
}
run("Remove Overlay");

close("results");

