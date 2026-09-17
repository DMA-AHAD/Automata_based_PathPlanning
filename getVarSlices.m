function res = getVarSlices(cells, slices)

    res = zeros(size(slices{1}));
    for i = cells
        res = res | slices{i};
    end

end