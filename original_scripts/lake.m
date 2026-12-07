% LAKE  Steady states of the lake for q = 2: load a = b*x - x^2/(1+x^2).
% Original version: S. Moghayer, 2010. Figure 1 of the paper is made by
% fig1_lake_response.m, which generalises this script to any q.
function lake(b,en1,en2)
x = linspace(0,en2,10000);
a = b.*x - x.^2./(1 + x.^2);
plot(a,x,'LineWidth',2)
axis([0 en1 0 en2])


% for i=1:length(a)-1
%     if (a(i+1)-a(i))<=0
%         x1_c=x(i);
%         i1=i;
%         a1_c = a(i1);
%         break
%         
%     end
% end
% 
% clear i
% 
% for i=i1:length(a)-1
%     if (a(i+1)-a(i))>=0
%         i2=i;
%         x2_c=x(i2);
%         a2_c = a(i2);
%         break
%     end
% end
% 
% x1 = linspace(0,x1_c,3000); 
% a1 = b.*x1 - x1.^2./(1 + x1.^2);
% plot(a1,x1,'LineWidth',2)
% 
% hold on
% 
% x2 = linspace(x1_c,x2_c,3000); 
% a2 = b.*x2 - x2.^2./(1 + x2.^2);
% plot(a2,x2,':','LineWidth',1)
% hold on
% 
% x3 = linspace(x2_c,en2,3000); 
% a3 = b.*x3 - x3.^2./(1 + x3.^2);
% plot(a3,x3,'LineWidth',2)
% axis([0 en1 0 en2])
% xlabel('a', 'FontSize',25)
% ylabel('x','FontSize',25)
% hold on
% 
% plot(a1_c,x1_c,'k.','MarkerSize',20)
% hold on
% plot(a2_c,x2_c,'k.','MarkerSize',20)

