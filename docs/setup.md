# Computer Setup Guide

## Overview

In this tutorial, we will download, install, and configure the things you need
for this class.

This tutorial is **for mac only**. <br /> If you're using windows go to this
other tutorial. <br/>If you're on linux, you will likely know how to set these
up yourself :)

I've added links to the bottom of the tutorial, if you want to know more about
the tools we're installing.

You will hopefully only need to run a few commands in the terminal, and follow a
few simple steps. If the commands don't work for you, I've included extra
instructions on how to do everything manually.

Setup should take 15-30 minutes.

## The Terminal

We're going to run some commands in the terminal.

![Terminal](terminal.png)

If you know how to do that, great! If you need a hand or refresher with that
task, take this [quick little detour](terminal.md).

You are **not** expected to know what these commands are. You can just run these
incantations and, with some luck, you will install and configure your computers
for this class.

## Docker <img src="docker-logo.png" width="50" height="35">

Docker lets us run a special kind of application quickly and easily without
having to worry about installing things.

#### Install quick way

We can install docker using this command:

```bash
curl -fsSL https://get.docker.com -o /tmp/get-docker.sh && sh /tmp/get-docker.sh
```

#### Install the long way

If the quick way didn't work, go to this link and follow the steps:
https://docs.docker.com/get-docker/

#### Verify

Once installed, you will have an application in your `Applications` directory
called `Docker`. You can run `Docker` like you would any other applications.

Running `Docker` will add an icon to the toolbar on the top-right of your screen
with a little whale on it:
<img src="docker-logo.png" width="50" height="35">

Clicking the icon and selecting `Settings` from the dropdown should open this
application: ![Docker](docker.png)

## Git

Git lets you work on coding projects with multiple people, and stores your code
in the cloud.

As a developer, your general flow will be to:

1. Pull your code from the cloud
2. Work on it
3. Bundle your changes into a "commit"
4. Push that commit back to the cloud for safe keeping

Other people you're working with can then also get your latest changes.

`git` is the name of a commandline tool that does the pulling abd pushing.

`GitHub` is a project owned by microsoft, which is a popular place for
developers to store their code and find other code.

To authenticate with GitHub, you can make a special type of file called and "SSH
Key" and give GitHub a corresponding "lock". Every time you go use `git` to pull
stuff from GitHub, you will be presented with that lock, and your key will open
it.

### 1. Install git

`git` already comes installed with MacOS - horray! 🎉

### 2. Make a Github account

For this class, you'll need to make a github account.

If you already have one, great! You can use that one and move to the next step.

If you don't you can make a free account [here](https://github.com/signup).

### 3. Generate SSH keys

#### The quick way

```bash
bash <(curl -sL https://gist.githubusercontent.com/nradoicic/9eedde6954961525d586994b5c358c28/raw/)
```

You should see an output like this: ![generate ssh key](generate-ssh-keys.png)

#### The long way

In the terminal, run (change the example@example.com to your email address):

```bash
ssh-keygen -t rsa -b 4096 -C "example@example.com"
```

Follow the onscreen prompts, and don't set a password on your SSH key.

Once it's generated, ou can copy that new key using:

```bash
cat ~/.ssh/id_rsa.pub | pbcopy
```

### 4. Add them to GitHub

1. Log in to GitHub
2. In the upper-right corner of any page on GitHub, click your profile photo,
   then click `Settings`.
3. In the "Access" section of the sidebar, click SSH and GPG keys.
4. Click `New SSH key` or `Add SSH key`.
5. In the "Title" field, add a descriptive label for the new key. For example,
   if you're using a personal laptop, you might call this key "Personal laptop".
6. In the "Key" field, paste your public key.
7. Click Add SSH key.
8. If prompted, confirm access to your account on GitHub.

It should look something like this: ![add ssh key](add-ssh.png)

**You are done!**

Now when you work with on GitHub projects on this laptop, your GitHub account
will always know who you are and you won't need to type your password when
pulling or pushing your repo.

If you are lost in any of thes steps, the official GitHub documentation can be
found
[here](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account#adding-a-new-ssh-key-to-your-account).

## Links

You can read about what they are here:

- [git](https://docs.github.com/en/get-started/using-git/about-git)
- [docker](https://docs.docker.com/guides/docker-overview/)
