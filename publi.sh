#! /bin/bash
## file: publi.sh

set -e

# setup github config
git config user.email "joaquin@uniovi.es"
git config user.name "jentrialgo"

# install dependencies
python -m pip install -r requirements.txt

# Clone the theme
git clone https://github.com/alexandrevicenzi/Flex

# pelican commands - install theme put your theme in themes directory
#pelican-themes --install themes/theme-name
pelican

# publish to github pages
ghp-import -m "Generate Pelican site" -b gh-pages output
git push -f origin gh-pages
