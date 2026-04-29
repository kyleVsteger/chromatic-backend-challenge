# Chromatic Backend Technical Assessment

Hello! Welcome to the API for our extremely popular app, Projectator, which provides our customers with cutting-edge Project™️ creation.

Our API allows customers to create projects, but there are some additional features they are looking for. That's where you come in! The feature we're looking for is described below.

### Connect a Project™️ to a GitHub Repository

A customer would like to sync the project name from a GitHub repository.

## Product Requirements

- Customers already authenticate with GitHub, so we will want to store their token when creating a user (assume the UI can pass it along in the create user flow)
- The API for creating a project should accept the repository’s name and owner
- The project’s name should be changed to the repository name and stay in sync
  - When the repository name changes in GitHub, the project name should be updated as well
- The project’s owner should be emailed a note that syncing with GitHub has been enabled
- The only catch is that if the project is of type `e2e` , then we do not want to allow it to be connected to a repository

## Additionally

We’ve noticed that the API feels very slow since we’ve added some recent features. Do you see why? Will this new feature make it even slower? Can we avoid that?

Our engineers have also reported that working on the code is getting a bit difficult, and there are some bugs. Do you have some ideas on how to structure things to make it more maintainable and potentially speedier?

Please work ideas about these questions into your work and/or document things that would help. We're not looking for full implementation around these concepts -- comments are good, new functions and/or files even with stubbed and commented behavior also good.

I think that covers everything for now. Thanks and good luck!

## One last thing

Treat the files in `fake-deps` like they are external dependencies that you'd install to use to communicate with third party APIs. They are not code that we control.

## Logistics and how to share your solution

- Clone this repository
- Create a new private repository and push up the code
- You can then push any changes to your new repository
- Please invite your interviewers to the repo when you are ready, so we can look at it with you and discuss!
  - [Todd: `tevanoff`](https://github.com/tevanoff)
  - [Victor: `vbabel`](https://github.com/vbabel)

## Our Expectations

**_We are not looking to deliver a complete solution_** **_at the end of the two-hour period_**, but to gain an understanding of your technical skills and judgement, your collaboration mindset, and your approach to problem-solving.

- Your solution should support the expected product requirements.
- Your solution should take into account what simple, maintainable code looks like. In our opinion, the current project is simple but not maintainable.
- If you notice problems with the current design or architectural patterns/pieces that you think are needed to achieve some of the goals stated above, feel free to leave descriptive comments for our discussion.
- Don’t worry about GitHub OAuth. You can assume that the create user mutation will be passed the user’s plaintext oauth token. There’s a fake GitHub API module, so a real token is not necessary.
- Working code is great, but so are pseudocode and placeholder functions (with input/output) written with descriptive comments in the intended places.
- For simplicity, the external APIs are faked out in the repo. Assume those are external dependencies (like the Octokit library) and not our code to change (unless you need to change the fake responses for the purposes of the exercise)

We are available on Slack if you need us to answer any questions or clarify any of the requirements.
