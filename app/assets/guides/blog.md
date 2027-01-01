```meta
{
  "title": "Make A Blog",
  "description": "Learn to make a blog using ruby on rails",
  "difficulty": "beginner",
  "tags": ["ruby", "rails", "beginner"],
  "time_estimate": "1-4 hours",
  "finished": true
}
```

# Make a Blog

You're going to build a blog with Ruby on Rails!

~ Heads up: your time gets deflated unless you add your own features <3

## Getting Ruby

First, let's get Ruby ready.

### Downloading Ruby

We'll use mise, which is the recommended way to install it.

Pick your operating system:
- [Windows](#chapter-1-getting-ruby-windows-2)
- [macOS](#chapter-1-getting-ruby-macos-3)
- [Ubuntu or Debian](#chapter-1-getting-ruby-ubuntu-4)

### Windows

On Windows, Rails works best through the Windows Subsystem for Linux (WSL). It runs Ubuntu inside Windows, so you're working in something close to what your production servers will run.

You'll need Windows 11 or Windows 10 version 2004 and higher (Build 19041 and higher).

Open PowerShell or Windows Command Prompt and run:

```
$ wsl --install --distribution Ubuntu-24.04
```

You might have to reboot partway through.

When it's done, open Ubuntu from the Start menu. It'll ask you to pick a username and password.

Then run:

```
# Install dependencies with apt
$ sudo apt update
$ sudo apt install build-essential rustc libssl-dev libyaml-dev zlib1g-dev libgmp-dev git curl

# Install Mise version manager
$ curl https://mise.run | sh
$ echo 'eval "$(~/.local/bin/mise activate bash)"' >> ~/.bashrc
$ source ~/.bashrc

# Install Ruby globally with Mise
$ mise use -g ruby@4.0.10
```

<a title="Next Step - Verify Installation" href="#chapter-1-getting-ruby-check-it-is-installed-5" class="btn btn-secondary">Next Step</a>

### macOS

You'll need macOS Catalina 10.15 or newer to follow these instructions.

Compiling Ruby needs a few dependencies, and you get those with Xcode Command Line Tools and Homebrew.

Open Terminal and run:

```
# Install Xcode Command Line Tools
$ xcode-select --install

# Install Homebrew and dependencies
$ /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
$ echo 'export PATH="/opt/homebrew/bin:$PATH"' >> ~/.zshrc
$ source ~/.zshrc
$ brew install openssl@3 libyaml gmp rust

# Install Mise version manager
$ curl https://mise.run | sh
$ echo 'eval "$(~/.local/bin/mise activate zsh)"' >> ~/.zshrc
$ source ~/.zshrc

# Install Ruby globally with Mise
$ mise use -g ruby@4.0.10
```

<a title="Next Step - Verify Installation" href="#chapter-1-getting-ruby-check-it-is-installed-5" class="btn btn-secondary">Next Step</a>

### Ubuntu

You'll need Ubuntu Jammy 22.04 or newer, or Debian 13 (Trixie) or newer. The same commands work on both.

Open Terminal and run:

```
# Install dependencies with apt
$ sudo apt update
$ sudo apt install build-essential rustc libssl-dev libyaml-dev zlib1g-dev libgmp-dev git curl

# Install Mise version manager
$ curl https://mise.run | sh
$ echo 'eval "$(~/.local/bin/mise activate bash)"' >> ~/.bashrc
$ source ~/.bashrc

# Install Ruby globally with Mise
$ mise use -g ruby@4.0.10
```

<a title="Next Step - Verify Installation" href="#chapter-1-getting-ruby-check-it-is-installed-5" class="btn btn-secondary">Next Step</a>

### Check it is installed

Check that Ruby works:

```
$ ruby --version
ruby 4.0.10
```

If you see `ruby: command not found` or `mise: command not found`, open a new terminal and try again so your shell picks up the activation line you added.

## Installing Rails
Now we've got Ruby, it's time for the main show: Rails!

### The magic of gems
A "gem" is a Ruby library or program packaged up so you can install it. Ruby's `gem` command grabs Rails, plus everything Rails depends on, from RubyGems.org. This guide was tested with Rails 8.1, so install the latest 8.1 release:
```
$ gem install rails --version "~> 8.1.4"
```

### Check Rails is Installed
```
$ rails --version
Rails 8.1.4.1
```

You should see `Rails 8.1.4.1` or a newer `8.1.x` release. If `rails` is not found, open a new terminal and try again.

## Making the Rails App
Time to make the actual app!

### Make the App

Run:

```
$ rails new blog
```

The first time, this also installs the app's gems, and some of them have to be compiled. It can sit there for several minutes printing nothing. Wait for your prompt to come back before you carry on.

Call it whatever you like: just swap `blog` for your app's name (`rails new <name>`).

### Open the folder
You need to be inside your project folder to work on it. Mine is `blog`:

```
$ cd blog
```

Now open this folder in your code editor. If you use VS Code, you can run `code .`

### Start the server

```
$ bin/rails server
```

Open [http://localhost:3000](http://localhost:3000) in your browser. You should see the Rails welcome page!

Leave the server running, and open a **second terminal** in the same folder for the rest of the commands. To stop the server, press `Ctrl + C`.

**Using a remote machine or preview URL?** If you run the app in a container, VM, or cloud workspace, start it with:

```
$ bin/rails server -b 0.0.0.0
```

If your preview URL shows a Rails error page saying `Blocked hosts`, add the preview hostname to `config/environments/development.rb`:

```ruby
config.hosts << ".your-preview-domain.example"
```

Use your preview provider's domain, then restart the server. Don't turn the host check off.

## Creating Posts
A blog needs posts! Rails splits them into three parts: the **model** (your data), the **controller** (the logic) and the **views** (the pages).

### The Post model

```
$ bin/rails generate model Post title:string body:text
$ bin/rails db:migrate
```

The first command describes a `posts` table. The second one creates it in your database.

### Try the console
You can play with your data in the console:

```
$ bin/rails console
```

Then type:

```ruby
Post.create(title: "Hello World", body: "My first post!")
Post.all
exit
```

### Routes
Routes decide which code runs for each URL. Open `config/routes.rb` and add these two lines inside the `do ... end` block:

```ruby
root "posts#index"
resources :posts
```

`resources :posts` gives you every URL you need to list, show, create, edit and delete posts.

### The controller

```
$ bin/rails generate controller Posts --skip-routes
```

IT will look like

```ruby
class PostsController < ApplicationController

end
```

Which is very empty and doesn't do much for us. `:id can be replaced with numbers`
So we are going to put in some methods for it:
- index which is like the overview of the controller usually a path like `/posts`
- show which looks at an individual model usually, like `/posts/:id` the one is the post id
- new which is the page to create a new record would have the path `/post/new`
- edit is the page to edit an existing record would have the path `/post/:id/edit`

Now onto the methods which do all the work, as the previous ones are just user facing and don't recieve any changes as they are `GET` requests.
- create is how we make the record and would share a path with index but instead of doing a `GET` request it does a `POST` request to `/posts`
- update is how it sounds where it can be used to edit a prexisting record in the database table and makes a `PATCH` request to `/posts/:id` :id can be replaced with a number
- destroy the final one which is used for deleting records and sends a `DELETE` request to `/posts/:id` 

### The controller code


Replace everything in `app/controllers/posts_controller.rb` with:

```ruby
class PostsController < ApplicationController
  before_action :set_post, only: %i[show edit update destroy]

  def index
    @posts = Post.order(created_at: :desc)
  end

  def show
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)

    if @post.save
      redirect_to @post, notice: "Post created!"
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to @post, notice: "Post updated!"
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @post.destroy
    redirect_to root_path, notice: "Post deleted.", status: :see_other
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.expect(post: [:title, :body])
  end
end
```

`post_params` is a safety check. Only the title and body get through from the form.

## What the controller does
So lets look at what each function in the controller does

### At the Top
```ruby  
class PostsController < ApplicationController
  before_action :set_post, only: %i[show edit update destroy]
```

Ruby is normally nicely worded using checks like blank? which checks if something is well blank, or empty? which checks if an Array is empty.
In this case before_action runs the function set_post before anything else happens, but at the end it has an `only:` which means it runs before only the listed endpoints: `only: %i[show edit update destroy]` which are the ones which focus on only one post.

### At the bottom
So here you have `set_post` and `post_params`
`set_post` as you've seen runs at the top and sets the post variable `@post` depending on the id parsed through in `/posts/:id`

In rails any variable mentioned with `@` and the begining is a variable which is passed through to the views which is what the user sees, this lets the frontend recieve only certain bits of information from the backend.

`post_params` is used to prevent anyone sending in parameters the model has but we don't want them to edit, such as when it was made.

``` ruby
  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.expect(post: [:title, :body])
  end
```

### The User facing ones

In `index` it has `@posts = Post.order(created_at: :desc)` this can be broken down to `Post` which is the model class `.order()` which orders it based on parameters and `created_at: desc` this orders it by most recent one first which will show you the most recent post.

`show` doesn't have anything is it because `set_post` sets the `@post` for it so it doesn't need anything else.

`new` links to a form which is built around a model so it just creates a new post record as a base for it.

```ruby
  def index
    @posts = Post.order(created_at: :desc)
  end

  def show
  end

  def new
    @post = Post.new
  end

  def edit
  end
```

### The backend actions

`create` is what you expect, it creates the record. So at the start of it it creates a new post using the parameters passed through as the data after ther question `/posts/new?title=example&body=exmaple_body`. Then it redirects if it successfully saved with `@post.save`, with a notification of "Post Created!". If it fails it takes you back to the new post page.

`update` already has `@post` set by `set_post` so it just needs to update the record with the params.

`destroy` takes the post from `set_post` then destroys it which deletes it from the database 


``` ruby
def create
  @post = Post.new(post_params)

  if @post.save
    redirect_to @post, notice: "Post created!"
  else
    render :new, status: :unprocessable_content
  end
end

def update
  if @post.update(post_params)
    redirect_to @post, notice: "Post updated!"
  else
    render :edit, status: :unprocessable_content
  end
end

def destroy
  @post.destroy
  redirect_to root_path, notice: "Post deleted.", status: :see_other
end
```

## Building the Pages


### HTML+ERB but simple
So the format for `.html.erb` is html but with embeded ruby in it this is done with:
`<% %>` which you can put ruby code in that you don't want rendered like an if statement
``` erb
<% if true %>
  <p>Test</p>
<% end %>
```
Or you use `<%= %>` which you can put ruby code in that you do want rendered like the name of the post which is a string so
``` erb
<%= @post.title %>
```

### Making the posts
Create these files inside `app/views/posts/`.

### The home page
`app/views/posts/index.html.erb`

```erb
<h1>My Blog</h1>

<%= link_to "New post", new_post_path %>

<% @posts.each do |post| %>
  <article>
    <h2><%= link_to post.title, post %></h2>
    <p><%= truncate(post.body, length: 150) %></p>
    <small><%= post.created_at.strftime("%d %B %Y") %></small>
  </article>
<% end %>
```

### A single post
`app/views/posts/show.html.erb`

```erb
<h1><%= @post.title %></h1>
<small><%= @post.created_at.strftime("%d %B %Y") %></small>

<%= simple_format @post.body %>

<%= link_to "Edit", edit_post_path(@post) %>
<%= button_to "Delete", @post, method: :delete,
      form: { data: { turbo_confirm: "Are you sure?" } } %>
<%= link_to "Back", root_path %>
```

### The form
New and edit use the same form, so we only write it once. A shared piece like this is called a partial, and its file name starts with `_`.

`app/views/posts/_form.html.erb`

```erb
<%= form_with model: post do |form| %>
  <% if post.errors.any? %>
    <ul>
      <% post.errors.full_messages.each do |message| %>
        <li><%= message %></li>
      <% end %>
    </ul>
  <% end %>

  <div>
    <%= form.label :title %>
    <%= form.text_field :title %>
  </div>

  <div>
    <%= form.label :body %>
    <%= form.textarea :body, rows: 10 %>
  </div>

  <%= form.submit %>
<% end %>
```

### New and Edit

`app/views/posts/new.html.erb`

```erb
<h1>New post</h1>
<%= render "form", post: @post %>
<%= link_to "Back", root_path %>
```

`app/views/posts/edit.html.erb`

```erb
<h1>Edit post</h1>
<%= render "form", post: @post %>
<%= link_to "Back", @post %>
```

### Show messages
To see messages like "Post created!", open `app/views/layouts/application.html.erb` and replace `<%= yield %>` with:

```erb
<main>
  <p class="notice"><%= notice %></p>
  <p class="alert"><%= alert %></p>
  <%= yield %>
</main>
```

Refresh your browser. You can create, edit and delete posts now!

### Stop empty posts
Open `app/models/post.rb` and add some validations:

these validations just ensure that the `title` and `body` are not nil and have a value
and if not throw an error.

```ruby
class Post < ApplicationRecord
  validates :title, presence: true
  validates :body, presence: true
end
```

Try saving an empty post. You should get error messages.

## Adding Comments
Let your readers reply!

### The Comment model

```
$ bin/rails generate model Comment post:references name:string body:text
$ bin/rails db:migrate
```

`post:references` links each comment to a post. The post needs to know about its comments too, so add this line to `app/models/post.rb`, inside the class:

```ruby
has_many :comments, dependent: :destroy
```

And in `app/models/comment.rb`:

```ruby
class Comment < ApplicationRecord
  belongs_to :post

  validates :name, presence: true
  validates :body, presence: true
end
```

### Comment routes
In `config/routes.rb`, change `resources :posts` to:

```ruby
resources :posts do
  resources :comments, only: %i[create destroy]
end
```

### Comment controller

```
$ bin/rails generate controller Comments --skip-routes
```

Replace `app/controllers/comments_controller.rb` with:

```ruby
class CommentsController < ApplicationController
  before_action :set_post
  rate_limit to: 5, within: 1.minute, only: :create

  def create
    comment = @post.comments.new(comment_params)

    if comment.save
      redirect_to @post, notice: "Comment added!"
    else
      redirect_to @post, alert: comment.errors.full_messages.to_sentence
    end
  end

  def destroy
    @post.comments.find(params[:id]).destroy
    redirect_to @post, notice: "Comment deleted.", status: :see_other
  end

  private

  def set_post
    @post = Post.find(params[:post_id])
  end

  def comment_params
    params.expect(comment: [:name, :body])
  end
end
```

`rate_limit` stops someone spamming you with a pile of comments at once.

### Show the comments
Add this to the bottom of `app/views/posts/show.html.erb`:

```erb
<h2>Comments</h2>

<% @post.comments.each do |comment| %>
  <div class="comment">
    <strong><%= comment.name %></strong>
    <p><%= comment.body %></p>
    <%= button_to "Delete comment", [@post, comment], method: :delete %>
  </div>
<% end %>

<h3>Leave a comment</h3>

<%= form_with model: [@post, Comment.new] do |form| %>
  <div>
    <%= form.label :name %>
    <%= form.text_field :name, required: true %>
  </div>

  <div>
    <%= form.label :body, "Comment" %>
    <%= form.textarea :body, required: true %>
  </div>

  <%= form.submit "Post comment" %>
<% end %>
```

## Logging In
Right now anyone can delete your posts! Let's fix that.

### Generate authentication
Rails has a login system built in:

```
$ bin/rails generate authentication
$ bin/rails db:migrate
```

The generator adds the `bcrypt` gem and runs `bundle install`. Let it finish before you carry on.

### Make your account
There's no sign up page, which suits us, since only you should be writing posts. Make your account in the console:

```
$ bin/rails console
```

```ruby
User.create!(email_address: "you@example.com", password: "choose-a-long-password")
exit
```

Use your own email and a long, unique password in place of the example values. Restart your server (`Ctrl + C`, then `bin/rails server`).

The generated login page also has a "Forgot password?" link. This guide doesn't set up email, so reset emails won't arrive until you configure a mailer.

### Let readers in
Every page needs a login now, so we have to say which ones are public.

In `app/controllers/posts_controller.rb`, add this as the first line inside the class:

```ruby
allow_unauthenticated_access only: %i[index show]
```

In `app/controllers/comments_controller.rb`, add:

```ruby
allow_unauthenticated_access only: :create
```

### Hide the admin buttons
Readers shouldn't see buttons they can't use.

In `app/views/posts/index.html.erb`, replace the "New post" link with:

```erb
<% if authenticated? %>
  <%= link_to "New post", new_post_path %>
<% end %>
```

In `app/views/posts/show.html.erb`, wrap the "Edit" link and "Delete" button near the top:

```erb
<% if authenticated? %>
  <%= link_to "Edit", edit_post_path(@post) %>
  <%= button_to "Delete", @post, method: :delete,
        form: { data: { turbo_confirm: "Are you sure?" } } %>
<% end %>
```

Then wrap the "Delete comment" button in the comments block you added earlier:

```erb
<% if authenticated? %>
  <%= button_to "Delete comment", [@post, comment], method: :delete %>
<% end %>
```

### Log in and out
In `app/views/layouts/application.html.erb`, add this just above `<main>`:

```erb
<nav>
  <%= link_to "Home", root_path %>

  <% if authenticated? %>
    <%= button_to "Log out", session_path, method: :delete %>
  <% else %>
    <%= link_to "Log in", new_session_path %>
  <% end %>
</nav>
```

Test it. Log out and check that you can still read and comment, but can't edit or delete.

## Make it Pretty

### Add some style
Open `app/assets/stylesheets/application.css` and add:

```css
body {
  font-family: system-ui, sans-serif;
  max-width: 700px;
  margin: 0 auto;
  padding: 20px;
  line-height: 1.6;
}

nav {
  display: flex;
  justify-content: space-between;
  border-bottom: 1px solid #ddd;
  padding-bottom: 10px;
}

article, .comment {
  border-bottom: 1px solid #eee;
  padding: 10px 0;
}

input[type="text"], input[type="email"], input[type="password"], textarea {
  display: block;
  width: 100%;
  box-sizing: border-box;
  padding: 8px;
  margin-bottom: 12px;
}

.notice { color: green; }
.alert { color: crimson; }
```

Now change the colours and fonts to make it yours!

## Make it Your Own
Remember: time gets deflated unless you add your own features!

### Feature ideas
- **About page**: a page all about you
- **Search**: find posts by title
- **Tags**: group posts by topic
- **Rich text**: bold, links and images with Action Text (`bin/rails action_text:install`)
- **Cover images**: upload a picture for each post with Active Storage
- **Dark mode**: using CSS `prefers-color-scheme`
- **Reading time**: show "3 min read" on each post

### Save it to GitHub
Rails already set up Git for you. If you've never committed on this machine, tell Git who you are (you only do this once):

```
$ git config --global user.name "Your Name"
$ git config --global user.email "you@example.com"
```

Make an empty repository on [GitHub](https://github.com/new), then run (swap in your username and repository name):

```
$ git add .
$ git commit -m "Make my blog"
$ git branch -M main
$ git remote add origin https://github.com/YOUR-USERNAME/blog.git
$ git push -u origin main
```

Keep `config/master.key` secret. Rails' `.gitignore` already leaves it out, so don't force-add it.

GitHub will ask you to sign in. Your account password won't work here, so use a [personal access token](https://github.com/settings/tokens) or the [GitHub CLI](https://cli.github.com).

### You did it!
You made a blog with posts, comments and a login. When you're ready to put it online, have a look at [Kamal](https://kamal-deploy.org), which comes with Rails, or a hosting service that supports Rails.