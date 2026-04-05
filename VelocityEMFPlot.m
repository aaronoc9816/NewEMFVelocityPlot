clear all;clc;clf

data=readtable('RecordedFaradayData');

peakemf=table2array(data(3:11,12));
velocity=table2array(data(3:11,15));
error=table2array(data(3:11,17));

figure(1)
hold on
errorbar(velocity,peakemf,error,'ko','MarkerFaceColor','k','MarkerSize',7)

grid on

ax=gca;

ax.XAxisLocation='origin';
ax.YAxisLocation='origin';

set(gca,'FontSize',20)
grid on

xlabel('Velocity(m/s)')
ylabel('Peak EMF(mV)')
title('Peak EMF vs Velocity')

p1=polyfit(velocity,peakemf,1);
emffit=polyval(p1,velocity);

plot(velocity,emffit,'b-','LineWidth',2)


figure(2)

res=peakemf-emffit;

hold on
plot(peakemf,res,'ko','MarkerFaceColor','b','MarkerSize',8)
yline(0,'k--')

xlabel('Fitted Values')
ylabel('Residuals')
title('Residuals')

grid on
set(gca,'FontSize',20);

