#!/bin/bash

# Termux সেটআপ স্ক্রিপ্ট

# রেপোজিটরি আপডেট
echo "Updating package repositories..."
pkg update -y
pkg upgrade -y

# প্রয়োজনীয় প্যাকেজগুলি ইনস্টল
echo "Installing basic packages..."
pkg install -y git python nodejs curl wget vim tmux zsh

# Git সেটআপ
echo "Setting up Git..."
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# ZSH ইনস্টল এবং সেটআপ
echo "Setting up ZSH..."
pkg install zsh
chsh -s zsh

# Termux এ অটো সাজেশন প্লাগইন ইনস্টল
echo "Installing auto-suggestions for ZSH..."
git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
echo "source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh" >> ~/.zshrc

# Powerline (ভালো প্রদর্শন জন্য)
echo "Installing Powerline for better terminal appearance..."
pip install powerline-status

# উইন্ডো বা টেম্পলেট সেটআপ (অতিরিক্ত কনফিগারেশন)
echo "Setting up your terminal preferences..."
mkdir -p ~/.config/termux
echo "export TERM=xterm-256color" >> ~/.bashrc

# ডিফল্ট শেল হিসেবে ZSH সেট করুন
echo "Changing default shell to ZSH..."
chsh -s zsh

# স্ক্রিপ্ট শেষে মেসেজ
echo "Termux setup complete! Please restart your Termux session."
