# AI Resume Builder

AI Resume Builder is a portfolio-grade Flutter concept for creating sharper resumes with AI-assisted writing, scoring, and polished document previews. The app is designed to feel like a premium resume workspace instead of a generic form app.

## Product Idea

The app focuses on helping users turn rough resume content into recruiter-ready output:

- build a role-focused resume workspace
- improve professional summaries and bullet points with AI
- review fit score for the selected target role
- preview the final resume as a polished document

## Main Flow

1. Open resume workspace
2. Review profile summary, target role, and template
3. Edit resume sections
4. Check AI score and suggestions
5. Open final preview layout

## Screens Included

- Home Workspace
- Resume Editor
- Resume Score
- Resume Preview

## Architecture

- `core/`: theme, constants, utilities, services, and network/error layers
- `data/`: models, repositories, and mock data sources
- `domain/`: entities, contracts, and use cases
- `presentation/`: auth flow, home workspace, widgets, and providers
- `controllers/`, `screens/`, `widgets/`: resume-specific flows and UI sections
- `routes/`, `config/`, `l10n/`: navigation, setup, and localization scaffolding

## Highlights

- a distinct visual direction from the study app
- document-style product positioning instead of another dashboard clone
- layered architecture that reads like a serious Flutter project
- multiple screens and preview-oriented flow
- screenshot assets that show both workspace and document views

## Screenshots

![AI Resume Builder Home](assets/screenshots/ai_resume_builder_home.svg)
![AI Resume Builder Preview](assets/screenshots/ai_resume_builder_preview.svg)
