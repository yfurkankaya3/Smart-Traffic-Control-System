# Intelligent Traffic Light Control System Using Image Processing

This repository contains a MATLAB-based simulation for an **Intelligent Traffic Light Control System**. The project utilizes computer vision techniques, specifically **Canny Edge Detection**, to analyze traffic density in real-time and dynamically adjust traffic light timings.

## 🚦 Project Overview

Traffic congestion is a growing problem in urban areas. This project proposes an automated system that:
* **Replaces physical sensors:** Uses camera images instead of expensive loop detectors or sensors.
* **Detects Density:** Analyzes road images using **Image Matching** to classify traffic as Low, Moderate, or Heavy.
* **Optimizes Flow:** Dynamically adjusts the green light duration and pedestrian crossing time.

**Author:** Yusuf Furkan Kaya
**Tech Stack:** MATLAB, Image Processing Toolbox

## ⚙️ Methodology & Algorithm

The system follows a pipeline to process visual data and make decisions (as shown in Fig. 2):


[Image of Block Diagram for Image Processing]


1.  **Image Acquisition:** Captures the live feed of the road.
2.  **Preprocessing:**
    * **RGB to Grayscale Conversion:** Simplifies the data.
    * **Image Resizing/Scaling:** Adjusts the image to a fixed resolution.
    * **Image Enhancement:** Applies **Power-Law Transformation** to improve contrast.
3.  **Feature Extraction:** **Canny Edge Detection** is applied to identify the edges of vehicles.
4.  **Decision Making:** **Image Matching** compares the captured image against a reference image to determine congestion.

### Logic Flowchart


[Image of Block Diagram for Image Matching]


## 📊 Scenarios and Results

The system classifies traffic into three categories and adjusts the timer logic according to your original report's findings:

| Traffic Density | Stop Duration (Red) | Pedestrian Walk Time |
| :--- | :---: | :---: |
| **Low Traffic** | **2 Seconds** | **20 Seconds** |
| **Moderate Traffic** | **10 Seconds** | **20 Seconds** |
| **Heavy Traffic** | **10 Seconds** | **20 Seconds** |

### 1. Low Traffic Detection
*System detects few edges compared to the reference.*
![Low Traffic](images/less.jpg)

### 2. Moderate Traffic Detection
*System detects a medium density of vehicles.*
![Moderate Traffic](images/moderate.jpg)

### 3. Heavy Traffic Detection
*High edge density detected; adjusted light duration allocated.*
![Heavy Traffic](images/more.jpg)

## 🚀 How to Run

1.  Clone this repository.
2.  Open MATLAB and navigate to the `src` folder.
3.  Run the main script (e.g., `Traffic_Light_Control.m`).
4.  Ensure input images (`less.jpg`, `moderate.jpg`, etc.) are present in the **`images`** folder.

## 📚 References
* Gonzalez, R.C., Woods, R.E., "Digital Image Processing".
* Original Project Report by Yusuf Furkan Kaya, Kocaeli University.