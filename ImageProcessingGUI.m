function ImageProcessingGUI

clc; clear;

% -------------------------------
% Create UI Figure
% -------------------------------
fig = uifigure('Name', 'Image Processing GUI', 'Position', [100 100 900 600]);

% -------------------------------
% Buttons
% -------------------------------
btnSelect = uibutton(fig, 'push', ...
    'Text', 'Select Folder', ...
    'Position', [50 550 120 30], ...
    'ButtonPushedFcn', @selectFolder);

btnRun = uibutton(fig, 'push', ...
    'Text', 'Run Processing', ...
    'Position', [200 550 120 30], ...
    'ButtonPushedFcn', @runProcessing);

btnReset = uibutton(fig, 'push', ...
    'Text', 'Reset', ...
    'Position', [350 550 120 30], ...
    'ButtonPushedFcn', @resetGUI);

% -------------------------------
% Axes for Images
% -------------------------------
ax1 = uiaxes(fig, 'Position', [50 300 200 200]);
title(ax1, 'Original');

ax2 = uiaxes(fig, 'Position', [300 300 200 200]);
title(ax2, 'Grayscale');

ax3 = uiaxes(fig, 'Position', [550 300 200 200]);
title(ax3, 'Edges');

ax4 = uiaxes(fig, 'Position', [50 50 200 200]);
title(ax4, 'Resized');

% -------------------------------
% Graph Axis
% -------------------------------
ax5 = uiaxes(fig, 'Position', [300 50 450 200]);
title(ax5, 'Size Comparison');

% -------------------------------
% Text Area
% -------------------------------
txt = uitextarea(fig, ...
    'Position', [600 500 250 80], ...
    'Value', {'Status: Waiting...'});

% -------------------------------
% Variables
% -------------------------------
input_folder = '';
output_folder = 'output';
original_sizes = [];
compressed_sizes = [];

% ===============================
% FUNCTION: Select Folder
% ===============================
function selectFolder(~, ~)
    folder = uigetdir;
    if folder ~= 0
        input_folder = folder;
        txt.Value = {['Folder Selected: ', folder]};
    end
end

% ===============================
% FUNCTION: Run Processing
% ===============================
function runProcessing(~, ~)

    if isempty(input_folder)
        uialert(fig, 'Please select a folder first!', 'Error');
        return;
    end

    if ~exist(output_folder, 'dir')
        mkdir(output_folder);
    end

    images = dir(fullfile(input_folder, '*.jpg'));

    original_sizes = [];
    compressed_sizes = [];

    for i = 1:length(images)

        filename = images(i).name;
        filepath = fullfile(input_folder, filename);

        img = imread(filepath);
        gray = rgb2gray(img);
        edges = edge(gray, 'Canny');
        resized = imresize(img, 0.5);

        % Save compressed
        output_path = fullfile(output_folder, ['compressed_' filename]);
        imwrite(resized, output_path, 'Quality', 50);

        % File size
        original_info = dir(filepath);
        compressed_info = dir(output_path);

        original_sizes(end+1) = original_info.bytes;
        compressed_sizes(end+1) = compressed_info.bytes;

        % Display
        imshow(img, 'Parent', ax1);
        imshow(gray, 'Parent', ax2);
        imshow(edges, 'Parent', ax3);
        imshow(resized, 'Parent', ax4);

        pause(0.5);
    end

    % Plot graph
    plot(ax5, original_sizes, '-o');
    hold(ax5, 'on');
    plot(ax5, compressed_sizes, '-x');
    hold(ax5, 'off');

    legend(ax5, 'Original', 'Compressed');
    xlabel(ax5, 'Image Number');
    ylabel(ax5, 'Size (bytes)');
    grid(ax5, 'on');

    % Display results
    msg = {};
    for i = 1:length(original_sizes)
        msg{end+1} = sprintf('Image %d: Original = %d, Compressed = %d', ...
            i, original_sizes(i), compressed_sizes(i));
    end

    txt.Value = msg;

end

% ===============================
% FUNCTION: Reset
% ===============================
function resetGUI(~, ~)

    cla(ax1); cla(ax2); cla(ax3); cla(ax4); cla(ax5);
    txt.Value = {'Reset Done'};
    input_folder = '';

end

end