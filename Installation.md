## Install the dependencies

Currently the Chitra project uses Cairo Graphics and Pango libraries. Once it gets the GIF and animation video creation capabilities, I will update the new dependencies here.

### Ubuntu
```
sudo apt install libcairo2 libcairo2-dev libpango1.0-dev
```
### Fedora
```
sudo yum install cairo-devel pango-devel
```

### Mac

```
brew install cairo pango
```
Once the dependencies installed, add Chitra to your project by running

```
dub add chitra
```