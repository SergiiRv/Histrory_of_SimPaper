% READ ME ----------------------------------------------------------------
% REMEMBER TO CHANGE THE PLACE TO SAVE THE FIGURES AGTER EVERY FIGURE
% FORMATION CODE;
%ALSO, CHANGE THE DEFINITIONS OF THE COLORS OF DIFFERENT TRACES IF NEEDED;
% CHANGE THE LIMIT OF UNDESIRED TRACES IN sum(ProbSort(j,:)>5)>=1 LINE;

clear Probabilities ProbClass ProbSort 
Time_preserved = T;
T = [1000, 1250, 1500, 1750, 2000, 2250, 2500, 2750, 3000]; %[1000, 1500, 2000, 2500, 3000];
Probabilities = zeros(indexx, length(T));
ProbSort = zeros(indexx, length(T)+1);
ProbClass = cell(indexx,1);
% calculating the probabilities along the time bids with relation to the
% first non affected region of 1 sec (or 2 sec)
for j =1:indexx
    Probabilities(j,:) = BineriesProb(VlocsM(:,j), V_ISI_M(:,j), T);
end;

ProbSort(:,1) = Probabilities(:,1);
ProbSort(:,2:end) = Probabilities;
% formation of coloring
color_order = {'k','b','c','g','r'}; red =0; blue = 0; black = 0;
for j=1:indexx
    if  Probabilities(j,1)<(mean(Probabilities(j,(length(T)-4):length(T)))) %(Probabilities(j,1)/(mean(Probabilities(j,(length(T)-4):length(T)))))>1
        ProbClass(j) = {'r'};
        red = red+1;
        else
        ProbClass(j) = {'b'};
        blue = blue+1;
    end
end
for j=1:indexx
    if sum(Probabilities(j,(end-4):end))==0
        ProbClass(j) = {'k'};
        black = black+1;
    end
end;

%%
T_=zeros(length(T)+1,1); T_(1) = 0; T_(2:end) = T;

hf = figure('Name','Probabilities over all data ','NumberTitle','off')
for qq = 1:length(color_order)
    sort_indexx = find([ProbClass{:}] == color_order{qq});
    for j=sort_indexx
    if sum(ProbSort(j,:)>5)>=1 
        continue
    end;
    plot(T_,ProbSort(j,:), ProbClass{j});
    hold on
    end;
end;
hold off
title('AP probabilities at different transient parameters changes')
xlabel('time, msec'); set(gcf,'color','w'); set(gca,'fontsize',16); ylabel('Probability, a.u.');
savefig(hf,'C:\the_model\alt_Probabilities_over_all_data.fig');

figure('Name','Probabilities over all set of data (Normalized)','NumberTitle','off')
for j=1:indexx
    if sum((ProbSort(j,:)./ProbSort(j,1))>5)>=1 
        continue
    end;
    plot(T_,ProbSort(j,:)./ProbSort(j,1), ProbClass{j});
    hold on
end
hold off
title('AP probabilities at different transient parameters changes')
xlabel('time, msec'); set(gcf,'color','w'); set(gca,'fontsize',16); ylabel('Probability, a.u.');
saveas(gcf,'C:\the_model\alt_Probabilities over all set of data (Normalized.fig');
%%
figure('Name','AP probabilities ITERPOLATED over all data ','NumberTitle','off')
for j=1:indexx
    if sum(ProbSort(j,:)>5)>=1 
        continue
    end;
    temp_xq = [1000:20:3000];
    temp_V = interp1(T_,ProbSort(j,:),temp_xq,'pchip');
    plot(temp_xq,temp_V, ProbClass{j});
    xlim([1000 3000]);  ylim([0 5]);
    hold on
end
hold off
title('AP probabilities ITERPOLATED at different transient parameters changes')
xlabel('time, msec'); set(gcf,'color','w'); set(gca,'fontsize',16); ylabel('Probability, a.u.');
saveas(gcf,'C:\the_model\alt_Probabilities over all data ITERPOLATED');


% figure('Name','AP probabilities ITERPOLATED over all set of data (Normalized)','NumberTitle','off')
% for j=1:indexx
%     if sum((ProbSort(j,:)./ProbSort(j,1))>5)>=1 
%         continue
%     end;
%     temp_xq = [1000:20:3000];
%     temp_V = interp1(T_,ProbSort(j,:)./ProbSort(j,1),temp_xq,'pchip');
%     plot(temp_xq,temp_V, ProbClass{j});
%     xlim([1000 3000]);  ylim([0 5]);
%     hold on
% end
% hold off
% title('AP Frequencies at different transient parameters changes')
% xlabel('time, msec'); set(gcf,'color','w'); set(gca,'fontsize',16); ylabel('Probability, a.u.');

figure('Name','AP probabilities ITERPOLATED over all set of data (Normalized)','NumberTitle','off')
for qq = 1:length(color_order)
    sort_indexx = find([ProbClass{:}] == color_order{qq});
    for j=sort_indexx
        if sum((ProbSort(j,:)./ProbSort(j,1))>5)>=1 
            continue
        end;
    temp_xq = [1000:20:3000];
    temp_V = interp1(T_,ProbSort(j,:)./ProbSort(j,1),temp_xq,'pchip');
    plot(temp_xq,temp_V, ProbClass{j}); 
    xlim([1000 3000]);  ylim([0 5]);
    hold on
    end;
end;
hold off
title('AP Frequencies at different transient parameters changes')
xlabel('time, msec'); set(gcf,'color','w'); set(gca,'fontsize',16); ylabel('Probability, a.u.');
saveas(gcf,'C:\the_model\alt_Probabilities over all set of data (Normalized) ITERPOLATED');
%%
pie_labels = {'P_i_n_c_r_e_a_s_e', 'P_d_e_c_r_e_a_s_e','P_s_u_p_p_r_e_s_s_i_o_n'};
hf = figure('Name','AP probabilities percentages of different traces','NumberTitle','off')
colormap([1 0 0; 0 0 1; 0 0 1]);
pie([red, blue, black], pie_labels);
set(gcf,'color','w'); set(findall(gcf,'-property','FontSize'),'FontSize',14); %set(gca,'fontsize',14); hf.FontSize = 14;
hold off
title('AP probabilities percentages of different traces');
saveas(gcf,'C:\the_model\alt_AP probabilities percentages of different traces');