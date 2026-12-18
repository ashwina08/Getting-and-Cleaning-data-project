# Getting and Cleaning Data Course Project

## Overview
This repository contains the R script and documentation for the Getting and Cleaning Data course project. The project uses the Human Activity Recognition Using Smartphones Dataset (UCI HAR Dataset).

## Files
- run_analysis.R: R script that downloads/merges and cleans the data and creates the tidy data set
- CodeBook.md: Description of variables, data source, and transformations
- tidy_data.txt: Final tidy data set submitted on Coursera (180 rows, 68 columns)

## How to Run
1. Download and unzip the UCI HAR Dataset so the folder "UCI HAR Dataset" is in your working directory.
2. Run run_analysis.R in R / RStudio.
3. The script will create tidy_data.txt in your working directory.

## Steps Performed in run_analysis.R
1. Merged the training and test sets to create one data set.
2. Extracted only measurements on the mean and standard deviation.
3. Used descriptive activity names to name the activities.
4. Labeled the data set with descriptive variable names.
5. Created a second tidy data set with the average of each variable for each activity and each subject.
