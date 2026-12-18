# Getting and Cleaning Data Course Project
# run_analysis.R

# 1. Merge the training and the test sets to create one data set
features <- read.table("UCI HAR Dataset/features.txt")
activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt")

x_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")

x_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")

x <- rbind(x_train, x_test)
y <- rbind(y_train, y_test)
subject <- rbind(subject_train, subject_test)

# 2. Extract only the measurements on the mean and standard deviation
mean_std <- grep("-(mean|std)\\(\\)", features[, 2])
x <- x[, mean_std]
names(x) <- features[mean_std, 2]

# 3. Use descriptive activity names to name the activities
y[, 1] <- activity_labels[y[, 1], 2]
names(y) <- "activity"
names(subject) <- "subject"

# 4. Appropriately label the data set with descriptive variable names
names(x) <- gsub("^t", "time", names(x))
names(x) <- gsub("^f", "frequency", names(x))
names(x) <- gsub("Acc", "Accelerometer", names(x))
names(x) <- gsub("Gyro", "Gyroscope", names(x))
names(x) <- gsub("Mag", "Magnitude", names(x))
names(x) <- gsub("BodyBody", "Body", names(x))

clean_data <- cbind(subject, y, x)

# 5. Create a tidy data set with the average of each variable
# for each activity and each subject
tidy_data <- aggregate(. ~ subject + activity, clean_data, mean)
tidy_data <- tidy_data[order(tidy_data$subject, tidy_data$activity), ]

write.table(tidy_data, "tidy_data.txt", row.name = FALSE)
