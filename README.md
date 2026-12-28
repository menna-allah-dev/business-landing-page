# business-landing-page

A responsive business landing page built with Angular 16 and Bootstrap 5, made as a university project.

Live site: https://menna-allah-dev.github.io/business-landing-page/

The page is written as a demo for a fictional small design studio in Cairo, "Nile & Ink Studio". The studio, the packages, the prices and the sample feedback are illustrative, not a real business, and the footer says so. The contact form has no backend: it opens the visitor's email app with the message prefilled.

## How this repository is built

The page is an Angular app, so GitHub Pages cannot serve it as-is. A GitHub Actions workflow builds it on every push to `main` and publishes the compiled output:

- `build.sh` writes out the Angular source files (components, config, index page) and places the stylesheet in `src/`.
- The workflow then runs `npm install` and `ng build` with the `/business-landing-page/` base path.
- The compiled output in `dist/businesstask` is deployed to GitHub Pages.

## Structure of the app

- `navbar` - top navigation with in-page links to the sections
- `home` - hero, services, packages, sample feedback and the contact block
- `footer` - studio name, demo notice
