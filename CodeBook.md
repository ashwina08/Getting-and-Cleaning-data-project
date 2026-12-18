# CodeBook

## Data Source
Human Activity Recognition Using Smartphones Dataset (UCI HAR Dataset).
Data collected from 30 subjects performing 6 activities wearing a Samsung Galaxy S II smartphone.

## Variables
- subject: ID of the subject (1 to 30)
- activity: Activity name - WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING
- 66 measurement variables: Average of mean and standard deviation measurements for each subject and activity.

Measurement variables are descriptive names derived from original features:
- time / frequency: time domain or frequency domain signal
- Body / Gravity: body or gravity acceleration signal
- Accelerometer / Gyroscope: sensor used
- Jerk, Magnitude, X, Y, Z: derived signals and axis
- mean() / std(): mean or standard deviation

Examples: timeBodyAccelerometer-mean()-X, frequencyBodyGyroscope-std()-Z

## Transformations
1. Merged training and test sets using rbind.
2. Extracted only mean() and std() measurements (66 variables).
3. Replaced activity codes with descriptive activity names.
4. Renamed variables with descriptive names (t to time, f to frequency, Acc to Accelerometer, Gyro to Gyroscope, Mag to Magnitude).
5. Created tidy data set with average of each variable for each subject and activity using aggregate. Final tidy data has 180 rows (30 subjects x 6 activities) and 68 columns.
