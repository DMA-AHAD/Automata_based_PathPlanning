function Slices = getSlices(env)
    Slices = {};
    for i=1:width(env)
        z1 = zeros(height(env), i-1);
        slice = env(:,i);
        z2 = zeros(height(env), width(env)-i);
        slice = [z1 slice z2];
        Slices{i}= slice;
    end
end