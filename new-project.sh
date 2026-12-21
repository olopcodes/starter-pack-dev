#! /bin/bash

# get folder name
read -p "Enter your folder name?: " FOLDER_NAME

# check if folder name exists
if [ -d "$FOLDER_NAME" ]
then
     echo "Folder exists..."
     exit 1
     
else 
     echo "New folder created"
fi

# create src folder and others
mkdir -p "$FOLDER_NAME"/{src/images,src/css,src/js}
touch "$FOLDER_NAME"/src/index.html "$FOLDER_NAME"/src/css/styles.css "$FOLDER_NAME"/src/js/app.js


# create gitignore file and add the following
cat << 'EOF' > $FOLDER_NAME/.gitignore
     node_modules
     .env
     .DS_Store
     dist/
     .fig
EOF

# create new readme
# Create standard files with boilerplate content
cat << 'EOF' > $FOLDER_NAME/README.md
# $FOLDER_NAME
A brief description of what this project does.
EOF

# move into created folder
cd "$FOLDER_NAME"

# init git
git init -q
git add .
git commit -m "First commit"

npm init -y 

echo "✅ '$FOLDER_NAME' starter pack is ready!"

chmod +x new-project.sh
./new-project.sh "$FOLDER_NAME"