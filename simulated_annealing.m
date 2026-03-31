function [best_solution, best_cost] = simulated_annealing()

    % Objective function (example: minimize f(x) = x^2)
    objective = @(x) x.^2;

    % Initial solution
    current_solution = randn;  
    current_cost = objective(current_solution);

    % Best solution initialization
    best_solution = current_solution;
    best_cost = current_cost;

    % Parameters
    T = 100;              % Initial temperature
    T_min = 1e-3;         % Minimum temperature
    alpha = 0.9;          % Cooling rate
    max_iter = 100;       % Iterations per temperature

    % Annealing process
    while T > T_min
        for i = 1:max_iter
            
            % Generate new candidate (neighbor)
            new_solution = current_solution + randn * 0.5;
            new_cost = objective(new_solution);

            % Cost difference
            delta = new_cost - current_cost;

            % Acceptance criterion
            if delta < 0 || rand < exp(-delta / T)
                current_solution = new_solution;
                current_cost = new_cost;
            end

            % Update best solution
            if current_cost < best_cost
                best_solution = current_solution;
                best_cost = current_cost;
            end
        end

        % Cool down
        T = T * alpha;
    end

    % Display result
    fprintf('Best Solution: %f\n', best_solution);

end