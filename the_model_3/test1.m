for i = 1:5%indexx
    %setting up the Flag file
    Flag = 0;
    'zero flag'
    fileID = fopen('C:\the_model\FlagFile.txt','w+');
    fprintf(fileID,'%e',Flag); %fprintf(fileID,'%d\r\n',0);
    fclose(fileID);
    type 'FlagFile.txt'
    % writing down the parameters 
    fileID = fopen('C:\the_model\ParameterFile.txt','w');
    fprintf(fileID,'%1.2f\r\n',ParamMx(i,1:end));
    fclose(fileID);
    type 'C:\the_model\ParameterFile.txt'
    %!C:\nrn\bin\nrniv.exe -nogui C:\the_model\test-7-Transient_Temp_just_soma.hoc &
    !C:\nrn\bin\nrniv.exe -nogui C:\the_model\FlagNRNoutput.hoc &
    % control of execution and prevention of the hoc jamming in execution
    pause(1)
    system('"C:\Windows\System32\taskkill.exe" /im cmd.exe &');
    'new flag'
    type 'FlagFile.txt'
    FListOpen=fopen('all'); %get the names of the open files
        while sum(ismember('C:\the_model\FlagFile.txt',FListOpen)) > 0
            pause(0.5)
        end;
    fileID = fopen('C:\the_model\FlagFile.txt','r');
    Flag = fscanf(fileID,'%e');
    fclose(fileID);
    while Flag == 0
        fileID = fopen('C:\the_model\FlagFile.txt','r');
        Flag = fscanf(fileID,'%e');
        fclose(fileID);
        if Flag == 0
            pause(1)
        end
    end; 
    
    % reading off the result
    % 1-time; 2-Volt; 3-temp; 4-I; 5-Leak
    DATASomaTemp = importfile('DATA_Soma_Temp.txt', 2, 400000);
    indext = find(DATASomaTemp(:,1)>0);
    [Vpks,Vlocs,Vwidths,Vproms] = findpeaks(DATASomaTemp(indext,2),DATASomaTemp(indext,1),'MinPeakProminence',5);
    [Ipks,Ilocs,Iwidths,Iproms] = findpeaks(DATASomaTemp(indext,4),DATASomaTemp(indext,1),'MinPeakProminence',5);
    
    % making the regions of calculus (overall one control region and 6 calc,=> 7 piints)
    dt = DATASomaTemp(10,1) - DATASomaTemp(9,1);
    T1= dt*2000;
    T2= dt*2500;
    T3= dt*3000;
    T4= dt*3500;
    T5= dt*4000;
    T6= dt*4500;
    T7= dt*5000;
    T = [T1, T2, T3, T4, T5, T6, T7];
    if isempty(Vlocs)==0
        %interspike interval
        V_ISI = zeros(1:length(Vlocs));
        V_ISI(1) = Vlocs(1);
        V_ISI(2:end) = Vlocs(1:end-1)-Vlocs(2:end);
        % making the regions of calculus
        Binnies = Bineries(Vlocs, V_ISI, T);
    else
        Binnies = zeros(1,7);
    end
    
    
    
end;


