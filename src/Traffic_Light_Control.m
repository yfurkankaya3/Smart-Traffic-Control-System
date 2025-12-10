clc;
clear all;
close all; % Closes any open figure windows

%% 1. Image Acquisition
% Note: Ensure your images are stored in an 'images' folder within the project directory.
% Uncomment the specific line for the scenario you want to test.

filename = 'images/less.jpg';      % Scenario 1: Low Traffic
% filename = 'images/moderate.jpg';  % Scenario 2: Moderate Traffic
% filename = 'images/more.jpg';      % Scenario 3: Heavy Traffic

try
    originalImage = imread(filename);
catch
    error('Image file not found. Please check the "images" folder path.');
end

%% 2. Pre-processing
% Resize image to specific dimensions for consistent processing
desiredHeight = 300; 
desiredWidth = 400; 
scaledImage = imresize(originalImage, [desiredHeight, desiredWidth]);

% Convert RGB image to Grayscale
if size(scaledImage, 3) == 3
    grayImage = rgb2gray(scaledImage);
else
    grayImage = scaledImage; % Image is already grayscale
end

%% 3. Image Enhancement (Power-Law Transformation)
% Parameters for Power-Law (Gamma Correction)
c = 1;      % Constant
gamma = 0.5; % Gamma value

% Apply Power-Law Transformation
enhancedImage = c * double(grayImage).^gamma;
% Normalize to [0, 255] range for display
enhancedImage = uint8(255 * mat2gray(enhancedImage));

%% 4. Edge Detection & Gradient Calculation
% Apply Canny Edge Detection
edgeImage = edge(enhancedImage, 'canny');

% Calculate Gradient Magnitude using Sobel operator
[gradientX, gradientY] = imgradient(double(grayImage), 'sobel');
gradientNorm = sqrt(gradientX.^2 + gradientY.^2);

%% 5. Thresholding
% Apply binary thresholding based on gradient norm
thresholdValue = 250; % Defined threshold value
binaryImage = imbinarize(gradientNorm, thresholdValue);

%% 6. Visualization
% Display all results in a single figure
figure('Name', 'Traffic Density Analysis', 'NumberTitle', 'off');

subplot(4, 2, [1 2]);
imshow(originalImage);
title('Original Image');

subplot(4, 2, 3);
imshow(scaledImage);
title('Scaled Image');

subplot(4, 2, 4);
imshow(grayImage);
title('Grayscale Image');

subplot(4, 2, 5);
imshow(enhancedImage);
title('Enhanced Image (Gamma Correction)');

subplot(4, 2, 6);
imshow(edgeImage);
title('Canny Edge Detection');

subplot(4, 2, 7);
imshow(gradientNorm, []);
title('Gradient Magnitude');

subplot(4, 2, 8);
imshow(binaryImage);
title('Thresholded Output');