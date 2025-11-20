# README

## Overview

This Rails application is a learning exercise for practicing models, migrations, and automated testing using RSpec.  

**Goal:**  

1. Clone the repository.  
2. Install all dependencies.  
3. Set up the database.  
4. Run the RSpec test suite.  
5. Modify the model(s) until all tests pass.  

This exercise will strengthen your understanding of Rails models, validations, associations, and test-driven development (TDD).

---

## Setup Instructions

1. **Clone the repository**

```
git clone git@github.com:jctbog9/Active-Record-Practice-WoW.git
cd wow-data-practice
```

2. **Install Dependencies**
```
bundle install
```

3. **Setup Database**
```
rails db:create
rails db:migrate
rails db:seed
```

4. **Run the test suite to make sure all tests fail**
```
bundle exec rspec
```

## Workflow

Check failing tests:
```
bundle exec rspec
```

Open the corresponding model file in `lib\active_record_tasks.rb`

Finish all the empty methods one by one. Make sure to run the tests before moving on to the next method. The failing test total should reduce by 1 when you've written the correct code.

To run tests: `bundle exec rspec lib\active_record_tasks.rb`

Repeat until all tests pass.

## Rules: ##

Do not modify the test files.