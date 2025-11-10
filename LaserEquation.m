clc
clear
close all
woahwoahwoah = [1 2 5 7 10];
w0 = woahwoahwoah * 1e-2; % Define w0 in meters
z = linspace(0, 12, 1000) * 1e3; % Generate z values in meters
lambdas = [4.5e-7 5.32e-7 6.35e-7]; % Define multiple wavelengths
colors = [0 0 1; 0 1 0; 1 0 0;]; % Define specific colors for each lambda: green, red, blue, purple
for i = 1:length(w0)
    figure
    for j = 1:length(lambdas) % Loop through each wavelength
    w = @(z) w0(i)*sqrt(1+((lambdas(j)*z)/(pi*w0(i)^2)).^2); % Update w for each lambda
    w_values = w(z) * 1e2; % Calculate w in cm for the current lambda
    hold on; % Hold the current plot to overlay multiple plots
    plot(z * 1e-3, w_values, 'Color', colors(j, :)); % Plot w vs z with z in km for the current lambda
    end
    legend("450 nm","532 nm","635 nm")
    title(['Beam Width vs Distance for w0 = ' num2str(w0(i)*100) 'cm']);
    xlabel('Distance z (km)');
    ylabel('Beam Width w (cm)');
    xticks(0:1:12); % Set x-axis ticks every 1 km
    grid on; % Enable grid
    hold off
end