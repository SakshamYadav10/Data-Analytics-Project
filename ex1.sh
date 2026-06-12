#!/bin/bash

input="$1"
output="$2"

if [[ "$input" == "students.xml" ]]; then #to check the input file

echo 'student_name,student_id,student_email,programme,year,address,contact,module_id,module_name,module_leader,lecturer1,lecturer2,name,building,room,exam_mark,coursework1,coursework2,coursework3' > "$output" #to write the header row

awk '
BEGIN { RS="</student>" } #to make awk read one whole student block at a time
	/<student>/ { #process only records that contain <student>
		rec=$0 #copy the whole current record into rec
		gsub(/\r/,"",rec) #remove carriage return
		gsub(/\n/," ",rec) #replace newlines with spaces
		   
		gsub(/<lecturer1\/>/,"<lecturer1></lecturer1>",rec) #replace empty XML tags with normal empty pairs
		gsub(/<lecturer2\/>/,"<lecturer2></lecturer2>",rec)
		gsub(/<exam_mark\/>/,"<exam_mark></exam_mark>",rec)
		gsub(/<coursework3\/>/,"<coursework3></coursework3>",rec)

		n=split(rec,a,/[<>]/) #I found the split function in the awk guide and use it to split the XML record using < and > as separators
		
		sn=sid=sem=prg=yr=addr=con=mid=mn=ml=l1=l2=fac=bld=rm=ex=cw1=cw2=cw3="" #create empty variables for every csv field
		
		for (i=1;i<=n;i++){ #we loop through all the split pieces
			val=a[i+1] #to take the next value as the field value
			sub(/^ +/,"",val) #to trim spaces from the start to the end of the value
			sub(/ +$/,"",val)
			
			if(a[i]=="student_name") sn=val #to check which tag it is and store the value
			if(a[i]=="student_id") sid=val
			if(a[i]=="student_email") sem=val
			if(a[i]=="programme") prg=val
			if(a[i]=="year") yr=val
			if(a[i]=="address") addr=val
			if(a[i]=="contact") con=val
			if(a[i]=="module_id") mid=val
			if(a[i]=="module_name") mn=val
			if(a[i]=="module_leader") ml=val
			if(a[i]=="lecturer1") l1=val
			if(a[i]=="lecturer2") l2=val
			if(a[i]=="faculty") fac=val
			if(a[i]=="building") bld=val
			if(a[i]=="room") rm=val
			if(a[i]=="exam_mark") ex=val
			if(a[i]=="coursework1") cw1=val
			if(a[i]=="coursework2") cw2=val
			if(a[i]=="coursework3") cw3=val
		}
		print "\"" sn "\",\"" sid "\",\"" sem "\",\"" prg "\",\"" yr "\",\"" addr "\",\"" con "\",\"" mid "\",\"" mn "\",\"" ml "\",\"" l1 "\",\"" l2 "\",\"" fac "\",\"" bld "\",\"" rm "\",\"" ex "\",\"" cw1 "\",\"" cw2 "\",\"" cw3 "\""
	}' "$input" >> "$output" #to print one complete csv row

elif [[ "$input" == "faculty.xml" ]]; then #to check the input file

echo 'name,building,room,capacity' > "$output" #to write the header for the csv

grep -E '<faculty>.*</faculty>|<building>|<room>|<capacity>' "$input" | #I use the pipe operator and grep to keep the relevant lines
sed -E ' #sed removes the XML tags
s/.*<faculty>(.*)<\/faculty>.*/"\1"/
s/.*<building>(.*)<\/building>.*/"\1"/
s/.*<room>(.*)<\/room>.*/"\1"/
s/.*<capacity>(.*)<\/capacity>.*/"\1"/
' |
paste -d "," - - - - >> "$output" #I found the paste command on Linux guides and use commas as delimiters to join 4 input lines into one line

else
echo "Usage: ./ex1.sh input.xml output.csv" #in case the input file is neither students nor faculty
fi

