#!/bin/bash

# Converts HTML from the Dir geiven below to Markdown
# Source: https://gist.github.com/d6y/3092041

SOURCE_DIR=xwiki-html
#SOURCE_DIR=C:\\Users\\dnestle\\Documents\\temp\\xwiki-conversion\\xwiki-html\\OGEMA-Alliance
#SOURCE_DIR=C:/Users/dnestle/Documents/temp/xwiki-conversion/xwiki-html/Experimental
# C:\\Users\\dnestle\\Documents\\temp\\xwiki-conversion\\xwiki-html

echo $SOURCE_DIR/*.html
for file in $SOURCE_DIR/*.html
do
	echo $file

	# The filename without the path:
	basefile=`basename $file`
	echo $basefile

	# Remove the hh:mm:ss- part
	shortfile=${basefile}
	
	# Remove the .html part
	withoutext=${shortfile%.html}
	echo $withoutext
	
	# The output filename e.g., yyyy-mm-dd-slug.md
	mdfile=${withoutext}.md
	
	echo mdfile: $mdfile
	
	# MAGIC!
	#pandoc --reference-links -s -f html -t markdown $file > $mdfile
	pandoc $file -s -f html -t markdown_strict -s -o $mdfile

	# The first line is a comment followed by the title
	mdtitle=`head -1 $mdfile`
	title=${mdtitle:1}

	# Write meta data to the start of the file
	#echo "title: $title" > $mdfile
	#echo "date: $pubdate" >> $mdfile
	#echo "alias: /$slug" >> $mdfile

	# Append the rest of the markdown without the title (as I don't need it)
	#tail +7 $mdfile.tmp >> $mdfile
	#rm $mdfile.tmp

done
