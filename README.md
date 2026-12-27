# business-landing-page

A responsive business landing page built with Angular 16 and Bootstrap 5, made as a university project.

Live site: https://menna-allah-dev.github.io/business-landing-page/

## How this repository is built

The page is an Angular app, so GitHub Pages cannot serve it as-is. A GitHub Actions workflow builds it on every push to `main` and publishes the compiled output:

- `build.sh` writes out the Angular source files (components, config, index page) and places the stylesheet in `src/`.
- The workflow then runs `npm install` and `ng build` with the `/business-landing-page/` base path.
- The compiled output in `dist/businesstask` is deployed to GitHub Pages.

## Structure of the app

- `navbar` - top navigation
- `home` - hero, features, pricing, testimonials and contact sections
- `footer` - copyright bar
