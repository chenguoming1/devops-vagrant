git clone https://github.com/rbenv/rbenv.git ~/.rbenv
echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
echo 'eval "$(rbenv init -)"' >> ~/.bashrc


mkdir -p ~/.rbenv/plugins/ruby-build
git clone https://github.com/rbenv/ruby-build.git ~/.rbenv/plugins/ruby-build
echo 'export PATH="$HOME/.rbenv/plugins/ruby-build/bin:$PATH"' >> ~/.bashrc

/home/vagrant/.rbenv/bin/rbenv install 3.0.1
/home/vagrant/.rbenv/bin/rbenv global 3.0.1

/home/vagrant/.rbenv/shims/gem install bundler
/home/vagrant/.rbenv/bin/rbenv rehash