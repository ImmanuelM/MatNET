        function mustBeInRange(a,b)
           if any(a(:) < b(1)) || any(a(:) > b(2))
              error(['Value assigned to Data property is not in range ',...
                 num2str(b(1)),'...',num2str(b(2))])
           end
        end