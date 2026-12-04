#! /bin/bash
## file: publi.sh

set -e

# setup github config
git config user.email "joaquin@uniovi.es"
git config user.name "jentrialgo"

# install dependencies
python -m pip install -r requirements.txt

# Clone the theme if it is not already present
if [ ! -d Flex ]; then
    git clone --depth 1 https://github.com/alexandrevicenzi/Flex
fi

# pelican commands - install theme put your theme in themes directory
#pelican-themes --install themes/theme-name
pelican content -o output -s publishconf.py

# publish to github pages
ghp-import -m "Generate Pelican site" -b gh-pages output
git push -f origin gh-pages
