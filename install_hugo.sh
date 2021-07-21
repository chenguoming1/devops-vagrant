#this script will build hugo from source as describe in this url: https://gohugo.io/getting-started/installing
git clone https://github.com/gohugoio/hugo

cd hugo

go get

go build -o hugo main.go

ln -s /home/vagrant/hugo/hugo /usr/local/bin/hugo