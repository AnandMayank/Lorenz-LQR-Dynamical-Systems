    % Load training dataset
load lettersTrainSet;

% Select 20 random images
perm = randperm(size(XTrain, 4), 20); % Use size to avoid hardcoding 1500

% Display selected images
figure;
for j = 1:20
    subplot(4,5,j);
    imshow(XTrain(:,:,:,perm(j)));
end

% Define the CNN architecture
layers = [
    imageInputLayer([28 28 1]);            % Input layer (28x28 grayscale)
    convolution2dLayer(5, 16);             % Conv layer (5x5 kernel, 16 filters)
    reluLayer();                           % ReLU activation
    maxPooling2dLayer(2, 'Stride', 2);     % Max pooling (2x2, stride 2)
    fullyConnectedLayer(3);                % Fully connected layer (3 output classes)
    softmaxLayer();                        % Softmax activation
    classificationLayer()                  % Classification output
];

% Define training options
options = trainingOptions('sgdm', ...
    'InitialLearnRate', 0.01, ...
    'MaxEpochs', 30, ...
    'MiniBatchSize', 64, ...
    'Shuffle', 'every-epoch', ...
    'Verbose', true);

% Ensure reproducibility
rng('default');

% Train the network
net = trainNetwork(XTrain, TTrain, layers, options);

% Load test dataset
load lettersTestSet;

% Classify test images
YTest = classify(net, XTest);

% Calculate accuracy
accuracy = sum(YTest == TTest) / numel(TTest);
fprintf('Test Accuracy: %.2f%%\n', accuracy * 100);
