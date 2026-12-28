# Commands Line Tools for Debian 12 and Debian 13 (64-bit AMD64)

## Software installed
| Software	    | Installation                       | 
|---------------|------------------------------------|
| Node.js	    | Node.js 24 LTS                     | 
| npm	        | Included with Node.js              | 
| Python 3	    | Debian APT                         | 
| pip	        | Python package manager             | 
| venv	        | Python virtual environments        | 
| Anaconda	    | Official Anaconda Distribution     | 
| Angular CLI	| Global npm package                 | 


## Verify installations
After restarting your terminal:

```bash
node --version
npm --version

python3 --version
pip3 --version

conda --version

ng version
````

## Create your first projects
Angular application

```bash
ng new my-angular-app
cd my-angular-app
ng serve --open
```
Open your browser at:

```
http://localhost:4200
```

## Python virtual environment
```bash
mkdir python-project
cd python-project

python3 -m venv venv
source venv/bin/activate

pip install requests pandas numpy

python
```

## Anaconda environment
```bash
conda create -n development python=3.12 -y

conda activate development

python --version

conda deactivate
```

## Official documentation
- [Node.js](https://nodejs.org/en/download)
- [Python](https://www.python.org/)
- [Anaconda Distribution](https://www.anaconda.com/download)
- [Angular installation](https://angular.dev/installation)
- [NodeSource Debian installation](https://github.com/nodesource/distributions/blob/master/scripts/deb/setup_24.x)



# [README](./../../README.md)