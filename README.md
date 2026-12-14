# Image Processing and Compression System Using MATLAB

## Project Overview
This project demonstrates basic image processing and compression techniques using MATLAB. It processes multiple images and displays their original, grayscale, edge-detected, and resized versions. It also compares the original and compressed image file sizes.

The project includes two implementations:
- A script-based implementation.
- A graphical user interface (GUI) implementation.

## Features
- Image selection and loading.
- RGB to grayscale conversion.
- Edge detection using the Canny method.
- Image resizing to 50% of the original dimensions.
- Image compression through resizing and JPEG quality reduction.
- Comparison of original and processed image file sizes to evaluate compression.
- Visual comparison of original and processed images.
- Graphical visualization of processed images.

## Technologies Used
- MATLAB
- Image Processing Toolbox

## Project Structure
```text
MATLAB-Image-Processing-and-Compression/
│
├── image_project.m
├── ImageProcessingGUI.m
├── meow/
│   └── Original images
├── output/
│   └── Processed and compressed images
└── Image Processing GUI using MATLAB Lab Report.docx
```

## How to Run

### 1. Script-Based Implementation
1. Open MATLAB.
2. Set the Current Folder to the project directory.
3. Open `image_project.m`.
4. Click Run.
5. The script processes the JPG images stored in the `meow` folder and saves the results in `output`.

### 2. GUI Implementation
1. Open MATLAB.
2. Open `ImageProcessingGUI.m`.
3. Run the function `ImageProcessingGUI`.
4. Click **Select Folder** and choose a folder containing JPG images.
5. Click **Run Processing** to process the images.
6. Use **Reset** to clear the interface.

## Requirements
- MATLAB
- Image Processing Toolbox

## Documentation
The repository also includes the project lab report in DOCX format.

## Purpose
This project was developed for academic and learning purposes to understand image processing operations, image compression, graphical interfaces, and file-size comparison using MATLAB.
