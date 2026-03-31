function sa_tsp()

    clc; clear; close all;

    %% Generate random cities
    nCities = 20;
    cities = rand(nCities, 2); % (x,y) coordinates

    %% Initial solution (random route)
    current_route = randperm(nCities);
    current_cost = route_distance(current_route, cities);

    best_route = current_route;
    best_cost = current_cost;

    %% SA Parameters
    T = 100;
    T_min = 1e-3;
    alpha = 0.95;
    max_iter = 200;

    %% For plotting
    cost_history = [];

    %% Simulated Annealing Loop
    while T > T_min
        for i = 1:max_iter

            % Generate neighbor (swap two cities)
            new_route = current_route;
            idx = randperm(nCities,2);
            new_route(idx) = new_route(fliplr(idx));

            new_cost = route_distance(new_route, cities);

            delta = new_cost - current_cost;

            % Acceptance rule
            if delta < 0 || rand < exp(-delta / T)
                current_route = new_route;
                current_cost = new_cost;
            end

            % Update best
            if current_cost < best_cost
                best_route = current_route;
                best_cost = current_cost;
            end
        end

        cost_history(end+1) = best_cost;
        T = T * alpha;
    end

    %% Display results
    fprintf('Best Distance: %f\n', best_cost);

    %% Plot final route
    figure;
    plot_route(best_route, cities);
    title('Best Route Found');

    %% Plot convergence
    figure;
    plot(cost_history);
    xlabel('Temperature Step');
    ylabel('Distance');
    title('Convergence Curve');

end

%% Function: Calculate total route distance
function d = route_distance(route, cities)
    d = 0;
    for i = 1:length(route)-1
        d = d + norm(cities(route(i),:) - cities(route(i+1),:));
    end
    % return to start
    d = d + norm(cities(route(end),:) - cities(route(1),:));
end

%% Function: Plot route
function plot_route(route, cities)
    ordered = cities(route, :);
    ordered = [ordered; ordered(1,:)]; % close loop

    plot(ordered(:,1), ordered(:,2), '-o');
    grid on;
end